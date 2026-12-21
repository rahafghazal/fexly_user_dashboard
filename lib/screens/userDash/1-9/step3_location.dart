import 'package:fixly_app/screens/userDash/home_screens/location_picker_page.dart';
import 'package:fixly_app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'step_widgets.dart';

/// الخطوة 3: موقع الخدمة. بتستخدم نفس LocationPickerPage وLocationSelection
/// المستخدمين بالصفحة الرئيسية، فالموقع مشترك بين الاثنين.
class Step4ServiceLocation extends StatelessWidget {
  const Step4ServiceLocation({super.key});

  Future<void> _openPicker(BuildContext context) => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const LocationPickerPage()),
      );

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        child: ValueListenableBuilder<SelectedLocation?>(
          valueListenable: LocationSelection.selectedLocation,
          builder: (context, location, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              stepHeading(
                'Where Do You Need Service?',
                'Choose the location for your service.',
              ),
              const SizedBox(height: 20),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 210,
                  width: double.infinity,
                  child: location == null
                      ? _emptyMap(context)
                      : _previewMap(context, location),
                ),
              ),
              const SizedBox(height: 12),
              if (location != null) ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.place, color: AppColors.red, size: 20),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        location.address,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              OutlinedButton.icon(
                onPressed: () => _openPicker(context),
                icon: Icon(location == null ? Icons.map : Icons.edit_location_alt),
                label: Text(location == null
                    ? 'Choose Location on Map'
                    : 'Change Location'),
              ),
              const SizedBox(height: 18),
              const Text('Address details'),
              const SizedBox(height: 8),
              const TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 'Building, floor, apartment... (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
      );

  Widget _emptyMap(BuildContext context) => InkWell(
        onTap: () => _openPicker(context),
        child: Container(
          color: AppColors.lightBlue,
          alignment: Alignment.center,
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.location_pin, size: 55, color: AppColors.primary),
              SizedBox(height: 6),
              Text('Tap to choose your location',
                  style: TextStyle(color: AppColors.textSecondary)),
            ],
          ),
        ),
      );

  /// خريطة صغيرة بدون تفاعل — الكبس عليها بيفتح الـ picker.
  Widget _previewMap(BuildContext context, SelectedLocation l) {
    final point = LatLng(l.latitude, l.longitude);
    return Stack(
      children: [
        FlutterMap(
          key: ValueKey('${l.latitude},${l.longitude}'),
          options: MapOptions(
            initialCenter: point,
            initialZoom: 15,
            interactionOptions:
                const InteractionOptions(flags: InteractiveFlag.none),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.fixly_app',
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: point,
                  width: 48,
                  height: 48,
                  child: const Icon(Icons.location_pin,
                      color: AppColors.red, size: 46),
                ),
              ],
            ),
          ],
        ),
        Positioned.fill(
          child: Material(
            color: Colors.transparent,
            child: InkWell(onTap: () => _openPicker(context)),
          ),
        ),
      ],
    );
  }
}