import 'package:flutter/material.dart';
import 'package:fixly_app/theme/theme.dart';
import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';

class _Stage {
  final String title;
  final String subtitle;
  const _Stage(this.title, this.subtitle);
}

const List<_Stage> _storeStages = [
  _Stage('Order Placed', 'Confirmed'),
  _Stage('Waiting for Confirmation', 'Current status · demonstration'),
  _Stage('Preparing Order', 'Not yet started'),
  _Stage('Out for Delivery', 'Not yet started'),
  _Stage('Delivered', 'Not yet started'),
];

const List<_Stage> _serviceStages = [
  _Stage('Request Submitted', 'Confirmed'),
  _Stage('Waiting for Technician', 'Current status · demonstration'),
  _Stage('Technician Assigned', 'Not yet started'),
  _Stage('In Progress', 'Not yet started'),
  _Stage('Completed', 'Not yet started'),
];

/// صفحة Track Request Status.
/// [currentStep] = رقم المرحلة الحالية (0..4). الافتراضي 1 = Waiting for Technician.
class TrackingPage extends StatelessWidget {
  final TrackedRequest request;
  /// editable = true: صفحة الشركة، بتضغط على أي مرحلة لتغييرها
  final bool editable;

  const TrackingPage({super.key, required this.request, this.editable = false});

  int get currentStep => request.step;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: requestsStore,
        builder: (context, _) => _page(context),
      );

  Widget _page(BuildContext context) {
    final stages = request.isStore ? _storeStages : _serviceStages;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        titleSpacing: 0,
        title: const Text(
          'Track Request Status',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryDark,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '#${request.id}',
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: AppColors.primaryDark,
                      ),
                    ),
                  ),
                  _StatusChip(label: request.status),
                ],
              ),
              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryDark.withValues(alpha: 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.service,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      request.subtitle,
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              for (var i = 0; i < stages.length; i++)
                _TimelineRow(
                  stage: stages[i],
                  // لما الطلب يوصل آخر مرحلة (Delivered / Completed) بيعتبر منتهي،
                  // فآخر مرحلة بتصير ✓ مش ساعة
                  state: (i < currentStep || currentStep >= stages.length - 1)
                      ? _StepState.done
                      : i == currentStep
                          ? _StepState.current
                          : _StepState.upcoming,
                  isLast: i == stages.length - 1,
                  onTap: editable && i >= 1
                      ? () {
                          if (!requestsStore.setStep(request, i)) {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content:
                                        Text('Not enough stock for this order.')));
                          }
                        }
                      : null,
                  subtitle: (i < currentStep || currentStep >= stages.length - 1)
                      ? (i == 0 ? stages[i].subtitle : 'Done')
                      : i == currentStep && i != 1
                          ? 'Current status'
                          : stages[i].subtitle,
                ),

              const SizedBox(height: 20),
              if (editable)
                const Text(
                  'Tap a stage to update the status the customer sees.',
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                )
              else
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  icon: const Icon(Icons.phone_outlined, size: 18),
                  label: Text(
                      request.isStore
                          ? 'Contact Support'
                          : 'Contact Technician',
                      style: const TextStyle(fontSize: 13)),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Demo — contacting ${request.isStore ? 'support' : request.technician} is not available yet.'),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  const _StatusChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.lightPink,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: const BoxDecoration(
                color: AppColors.red, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryDark,
            ),
          ),
        ],
      ),
    );
  }
}

enum _StepState { done, current, upcoming }

class _TimelineRow extends StatelessWidget {
  final _Stage stage;
  final String subtitle;
  final _StepState state;
  final bool isLast;
  final VoidCallback? onTap;

  const _TimelineRow({
    this.onTap,
    required this.stage,
    required this.subtitle,
    required this.state,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final upcoming = state == _StepState.upcoming;

    final Widget dot = switch (state) {
      _StepState.done => Container(
          width: 32,
          height: 32,
          decoration: const BoxDecoration(
              color: AppColors.lightPink, shape: BoxShape.circle),
          child: const Icon(Icons.check, size: 16, color: AppColors.green),
        ),
      _StepState.current => Container(
          width: 32,
          height: 32,
          decoration: const BoxDecoration(
              color: AppColors.primary, shape: BoxShape.circle),
          child: const Icon(Icons.access_time_rounded,
              size: 18, color: Colors.white),
        ),
      _StepState.upcoming => Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border),
          ),
          child: const Center(
            child: SizedBox(
              width: 8,
              height: 8,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border:
                      Border.fromBorderSide(BorderSide(color: Color(0xFFB4BED0))),
                ),
              ),
            ),
          ),
        ),
    };

    return InkWell(
      onTap: onTap,
      child: IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 32,
            child: Column(
              children: [
                dot,
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: AppColors.border,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 2, bottom: isLast ? 0 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stage.title,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: upcoming
                          ? AppColors.textSecondary
                          : AppColors.primaryDark,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}