import 'package:flutter/material.dart';
import 'package:fixly_app/theme/theme.dart';
import 'step_widgets.dart';

class Step6Technicians extends StatelessWidget {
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
  Widget build(BuildContext context) => SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            stepHeading('Available Technicians', '$service · Amman, Jordan'),
            const SizedBox(height: 14),
            stepInfo('Select a technician to continue.'),
            const SizedBox(height: 12),
            ...technicians.map((name) {
              final isSelected = name == selected;
              return GestureDetector(
                onTap: () => onSelect(name),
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
                            const Text('Verified Technician · ★ 4.9'),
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
