import 'package:flutter/material.dart';
import 'package:fixly_app/theme/theme.dart';
import '../home_screens/maintenance_model.dart';
import '/widgets/request_progress_bar.dart';
import 'step2_image.dart';
import 'step3_location.dart';
import 'step5_availableTech.dart';
import 'step6_confirmTech.dart';
import 'step7_esPrice.dart';
import 'step8_review.dart';
import 'confirmation.dart';
import '../home_screens/location_picker_page.dart';
import '../home_screens/trackRequest.dart';

const List<String> availableTechnicians = [
  'Mohammad Ali',
  'Omar Khalil',
  'Khaled Hassan',
];

class RequestStepPage extends StatefulWidget {
  final int step;
  final String categoryTitle;
  final MaintenanceService service;
  final String problem;

  /// الفني المختار (بيتمرر للصفحات التالية بعد خطوة اختيار الفني).
  final String technician;

  const RequestStepPage({
    super.key,
    required this.step,
    required this.categoryTitle,
    required this.service,
    required this.problem,
    this.technician = 'Mohammad Ali',
  });

  @override
  State<RequestStepPage> createState() => _RequestStepPageState();
}

class _RequestStepPageState extends State<RequestStepPage> {
  late String _technician = widget.technician;
  bool _hasMedia = false; // الخطوة 2: اليوزر اختار صور/فيديو؟

  int get step => widget.step;

  String get title {
    switch (step) {
      case 2:
        return 'Upload Problem Photos';
      case 3:
        return 'Where Do You Need Service?';
      case 4:
        return 'Available Technicians';
      case 5:
        return 'Confirm Technician';
      case 6:
        return 'Estimated Service Price';
      case 7:
        return 'Review Maintenance Request';
      default:
        return 'Service Request';
    }
  }

  void next(BuildContext context) {
    if (step == 7) {
      final request = TrackedRequest(
        id: TrackedRequest.nextId(),
        service: widget.service.title,
        description: widget.problem,
        technician: _technician,
        location: LocationSelection.selectedLocation.value?.address ??
            'Amman, Jordan',
      );
      requestsStore.add(request);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ConfirmationPage(request: request),
        ),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RequestStepPage(
          step: step + 1,
          categoryTitle: widget.categoryTitle,
          service: widget.service,
          problem: widget.problem,
          technician: _technician,
        ),
      ),
    );
  }

  Widget content() {
    switch (step) {
      case 2:
        return Step2UploadPhotos(
          onChanged: (media) => setState(() => _hasMedia = media.isNotEmpty),
        );
      case 3:
        return Step4ServiceLocation();
      case 4:
        return Step6Technicians(
          service: widget.service.title,
          technicians: availableTechnicians,
          selected: _technician,
          onSelect: (name) => setState(() => _technician = name),
        );
      case 5:
        return Step7ConfirmTechnician(
            service: widget.service.title, technician: _technician);
      case 6:
        return Step8EstimatedPrice(
            service: widget.service.title, technician: _technician);
      case 7:
        return Step9ReviewRequest(
            service: widget.service.title,
            problem: widget.problem,
            technician: _technician);
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(
            title,
            style: const TextStyle(
                color: AppColors.textPrimary, fontWeight: FontWeight.bold),
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RequestProgressBar(step: step),
                const SizedBox(height: 10),
                Text('STEP $step OF 7',
                    style: const TextStyle(
                        fontSize: 10, color: AppColors.textSecondary)),
                const SizedBox(height: 22),
                Expanded(child: content()),
                const SizedBox(height: 12),
                ValueListenableBuilder<SelectedLocation?>(
                  valueListenable: LocationSelection.selectedLocation,
                  builder: (context, location, _) => SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white),
                      // الخطوة 2: Continue بس بعد ما يختار ملف، غير هيك Skip
                      // الخطوة 3: لازم يختار موقع
                      onPressed: ((step == 2 && !_hasMedia) ||
                              (step == 3 && location == null))
                          ? null
                          : () => next(context),
                      child: Text(step == 7
                          ? 'Submit Maintenance Request →'
                          : 'Continue →'),
                    ),
                  ),
                ),
                if (step == 2 && !_hasMedia)
                  Center(
                    child: TextButton(
                      onPressed: () => next(context),
                      child: const Text('Skip'),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
}