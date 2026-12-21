import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:fixly_app/theme/theme.dart';

class SelectedLocation {
  final String address;
  final double latitude;
  final double longitude;

  const SelectedLocation({
    required this.address,
    required this.latitude,
    required this.longitude,
  });
}

/// In-memory location state for now. It resets when the app process restarts.
/// Later this can be replaced with a database-backed repository.
class LocationSelection {
  static final ValueNotifier<SelectedLocation?> selectedLocation =
      ValueNotifier<SelectedLocation?>(null);
}

class LocationPickerPage extends StatefulWidget {
  /// true (الافتراضي): بيحدّث [LocationSelection] المشترك (موقع اليوزر).
  /// false: بيرجّع النتيجة بس عبر Navigator.pop (مثلاً لموقع الفني).
  final bool updateSharedSelection;

  const LocationPickerPage({super.key, this.updateSharedSelection = true});

  @override
  State<LocationPickerPage> createState() => _LocationPickerPageState();
}

class _LocationPickerPageState extends State<LocationPickerPage> {
  static const LatLng _ammanCenter = LatLng(31.9539, 35.9106);

  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();

  LatLng _mapCenter = _ammanCenter;
  LatLng? _selectedPoint;
  String? _selectedAddress;
  bool _isSearching = false;
  bool _isResolvingAddress = false;

  @override
  void dispose() {
    _searchController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  Future<void> _searchLocation() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      _showMessage('Please enter an address or area name.');
      return;
    }

    setState(() => _isSearching = true);
    try {
      // This is an explicit search (not autocomplete). The public Nominatim
      // service has a usage policy and should not be queried on every keystroke.
      final uri = Uri.https('nominatim.openstreetmap.org', '/search', {
        'q': query,
        'format': 'jsonv2',
        'limit': '5',
        'addressdetails': '1',
      });

      final response = await http.get(
        uri,
        headers: const {'User-Agent': 'FixlyApp/1.0'},
      );

      if (response.statusCode != 200) {
        throw Exception('Search service is unavailable.');
      }

      final List<dynamic> results = jsonDecode(response.body) as List<dynamic>;
      if (!mounted) return;

      if (results.isEmpty) {
        _showMessage('No matching locations found. Try another search.');
        return;
      }

      await _showSearchResults(results);
    } catch (_) {
      if (mounted) {
        _showMessage('Could not search right now. Please try again.');
      }
    } finally {
      if (mounted) setState(() => _isSearching = false);
    }
  }

  Future<void> _showSearchResults(List<dynamic> results) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return SafeArea(
          child: ListView.separated(
            shrinkWrap: true,
            padding: const EdgeInsets.all(16),
            itemCount: results.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final item = results[index] as Map<String, dynamic>;
              final displayName =
                  (item['display_name'] as String?) ?? 'Selected location';
              return ListTile(
                leading: const Icon(Icons.place_outlined),
                title: Text(
                  displayName,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () {
                  final point = LatLng(
                    double.parse(item['lat'].toString()),
                    double.parse(item['lon'].toString()),
                  );
                  Navigator.pop(sheetContext);
                  _setSelectedLocation(
                    point,
                    address: displayName,
                    moveMap: true,
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  Future<void> _handleMapTap(TapPosition tapPosition, LatLng point) async {
    await _setSelectedLocation(point, moveMap: false);
  }

  Future<void> _setSelectedLocation(
    LatLng point, {
    String? address,
    required bool moveMap,
  }) async {
    setState(() {
      _selectedPoint = point;
      _selectedAddress = address;
      _isResolvingAddress = address == null;
    });

    if (moveMap) {
      _mapController.move(point, 15);
    }

    if (address != null) return;

    try {
      final uri = Uri.https('nominatim.openstreetmap.org', '/reverse', {
        'lat': point.latitude.toString(),
        'lon': point.longitude.toString(),
        'format': 'jsonv2',
      });
      final response = await http.get(
        uri,
        headers: const {'User-Agent': 'FixlyApp/1.0'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        if (!mounted) return;
        setState(() {
          _selectedAddress =
              (data['display_name'] as String?) ??
              '${point.latitude.toStringAsFixed(5)}, ${point.longitude.toStringAsFixed(5)}';
          _isResolvingAddress = false;
        });
        return;
      }
    } catch (_) {
      // Coordinates remain usable even if reverse geocoding is unavailable.
    }

    if (mounted) {
      setState(() {
        _selectedAddress =
            '${point.latitude.toStringAsFixed(5)}, ${point.longitude.toStringAsFixed(5)}';
        _isResolvingAddress = false;
      });
    }
  }

  void _confirmLocation() {
    final point = _selectedPoint;
    if (point == null) {
      _showMessage('Search for a place or tap the map to choose a location.');
      return;
    }

    final address = _selectedAddress ??
        '${point.latitude.toStringAsFixed(5)}, ${point.longitude.toStringAsFixed(5)}';

    final selected = SelectedLocation(
      address: address,
      latitude: point.latitude,
      longitude: point.longitude,
    );
    if (widget.updateSharedSelection) {
      LocationSelection.selectedLocation.value = selected;
    }
    Navigator.pop(context, selected);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Choose your location'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => _searchLocation(),
                    decoration: InputDecoration(
                      hintText: 'Search area, street or address',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  height: 48,
                  width: 48,
                  child: FilledButton(
                    onPressed: _isSearching ? null : _searchLocation,
                    style: FilledButton.styleFrom(
                      padding: EdgeInsets.zero,
                      backgroundColor: AppColors.primary,
                    ),
                    child: _isSearching
                        ? const SizedBox(
                            width: 19,
                            height: 19,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.search, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Or tap anywhere on the map to drop a pin.',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: _mapCenter,
                initialZoom: 12,
                onTap: _handleMapTap,
                onPositionChanged: (camera, hasGesture) {
                  _mapCenter = camera.center;
                },
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.fixly_app',
                ),
                if (_selectedPoint != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: _selectedPoint!,
                        width: 48,
                        height: 48,
                        child: const Icon(
                          Icons.location_pin,
                          color: AppColors.red,
                          size: 46,
                        ),
                      ),
                    ],
                  ),
                const RichAttributionWidget(
                  attributions: [
                    TextSourceAttribution('© OpenStreetMap contributors'),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _isResolvingAddress
                      ? 'Finding address...'
                      : (_selectedAddress ?? 'No location selected yet'),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _selectedPoint == null || _isResolvingAddress
                        ? null
                        : _confirmLocation,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      'Confirm location',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}