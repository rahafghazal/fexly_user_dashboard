import 'package:flutter/material.dart';
import 'package:fixly_app/theme/theme.dart';
import 'step_widgets.dart';

// TODO: بيانات تجريبية، بدّليها بالأرقام والتقييمات والمسافات الحقيقية.
const Map<String, ({String phone, double rating, double km})> technicianInfo = {
  'Mohammad Ali': (phone: '0790000001', rating: 4.7, km: 5.2),
  'Omar Khalil': (phone: '0790000002', rating: 4.9, km: 3.8),
  'Khaled Hassan': (phone: '0790000003', rating: 4.5, km: 1.4),
};

/// معلومات الفني، ورقمه بيبين بعد كبسة Contact Technician.
void _showTechnician(BuildContext context, String name, String service) {
  var showPhone = false;
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.white,
    builder: (_) => StatefulBuilder(
      builder: (context, setSheetState) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(radius: 30, child: Icon(Icons.person)),
              const SizedBox(height: 10),
              Text(name,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              Text('Verified Technician · ★ ${technicianInfo[name]?.rating ?? '-'}'),
              Text('$service · Amman, Jordan'),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: showPhone
                    ? SelectableText(
                        technicianInfo[name]?.phone ?? 'No phone number',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary),
                      )
                    : OutlinedButton.icon(
                        onPressed: () =>
                            setSheetState(() => showPhone = true),
                        icon: const Icon(Icons.phone_outlined),
                        label: const Text('Contact Technician'),
                      ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class Step6Technicians extends StatefulWidget {
  final String service;
  final List<String> technicians;
  final String selected;
  final ValueChanged<String> onSelect;

  const Step6Technicians({
    super.key,
    required this.service,
    required this.technicians,
    required this.selected,
    required this.onSelect,
  });

  @override
  State<Step6Technicians> createState() => _Step6TechniciansState();
}

class _Step6TechniciansState extends State<Step6Technicians> {
  String _filter = 'All';

  List<String> get _sorted {
    final list = [...widget.technicians];
    if (_filter == 'Nearest') {
      list.sort((a, b) => (technicianInfo[a]?.km ?? double.infinity)
          .compareTo(technicianInfo[b]?.km ?? double.infinity));
    } else if (_filter == 'Top Rated') {
      list.sort((a, b) => (technicianInfo[b]?.rating ?? 0)
          .compareTo(technicianInfo[a]?.rating ?? 0));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            stepHeading('Available Technicians', '${widget.service} · Amman, Jordan'),
            const SizedBox(height: 14),
            stepInfo('Select a technician to continue.'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                for (final option in const ['All', 'Nearest', 'Top Rated'])
                  ChoiceChip(
                    label: Text(option),
                    selected: _filter == option,
                    onSelected: (_) => setState(() => _filter = option),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            ..._sorted.map((name) {
              final isSelected = name == widget.selected;
              return GestureDetector(
                onTap: () {
                  widget.onSelect(name);
                  _showTechnician(context, name, widget.service);
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.border,
                      width: isSelected ? 1.6 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(child: Icon(Icons.person)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            Text(
                                'Verified · ★ ${technicianInfo[name]?.rating ?? '-'} · ${technicianInfo[name]?.km ?? '-'} km'),
                          ],
                        ),
                      ),
                      Text(
                        isSelected ? 'Selected' : 'Select',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      );
}
