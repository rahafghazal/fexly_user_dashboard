import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/screens/userDash/profile/complaints.dart';
import 'package:fixly_app/screens/userDash/profile/profile_page.dart'
    show userProfile;
import 'package:fixly_app/theme/theme.dart';
import 'package:flutter/material.dart';

/// تقييم اليوزر للفني على طلب منجز.
class TechnicianRating {
  final String requestId;
  final int stars; // 1..5
  final String notes;
  final List<String> complaintTypes;
  final String complaint;
  final DateTime sentAt;

  TechnicianRating({
    required this.requestId,
    required this.stars,
    this.notes = '',
    this.complaintTypes = const [],
    this.complaint = '',
    DateTime? sentAt,
  }) : sentAt = sentAt ?? DateTime.now();

  bool get hasComplaint => complaintTypes.isNotEmpty || complaint.isNotEmpty;
}

/// كل التقييمات (id الطلب -> التقييم) — مشتركة بكل التطبيق.
class RatingsStore extends ChangeNotifier {
  final Map<String, TechnicianRating> _ratings = {};

  TechnicianRating? forRequest(String requestId) => _ratings[requestId];

  /// بدون notify — للبيانات التجريبية (بتنادى أثناء الـ build).
  void seed(TechnicianRating rating) => _ratings[rating.requestId] = rating;

  void submit(TechnicianRating rating) {
    _ratings[rating.requestId] = rating;
    notifyListeners();
  }
}

final RatingsStore ratingsStore = RatingsStore();

/// بيانات تجريبية: بتظهر بس إذا ما في طلبات منجزة حقيقية بالـ store.
/// خليها false أو احذف _demoCompleted لما تربط الفني.
const bool kShowDemoRatings = true;

List<TrackedRequest> _demoCompleted() => [
      TrackedRequest(
        id: 'FLX1031',
        service: 'Plumbing',
        technician: 'Mohammad Ali',
        description: 'Kitchen sink is leaking.',
        step: 4,
        createdAt: DateTime(2026, 12, 18),
      ),
      TrackedRequest(
        id: 'FLX1028',
        service: 'Electrical',
        technician: 'Omar Khalil',
        description: 'Living room lights stopped working.',
        step: 4,
        createdAt: DateTime(2026, 12, 15),
      ),
      TrackedRequest(
        id: 'FLX1026',
        service: 'AC Maintenance',
        technician: 'Khaled Hassan',
        kind: RequestKind.emergency,
        description: 'The air conditioner is not cooling.',
        step: 4,
        createdAt: DateTime(2026, 12, 10),
      ),
    ];

final List<TrackedRequest> _demoRequests = _demoCompleted();

void _seedDemoRatings() {
  if (ratingsStore.forRequest('FLX1028') != null) return;
  ratingsStore.seed(TechnicianRating(
    requestId: 'FLX1028',
    stars: 5,
    notes: 'Fast and very professional.',
  ));
  ratingsStore.seed(TechnicianRating(
    requestId: 'FLX1026',
    stars: 2,
    notes: 'Fixed it, but took a long time.',
    complaintTypes: const ['Late arrival'],
    complaint: 'Arrived 2 hours after the agreed time.',
  ));
}

const _complaintOptions = [
  'Late arrival',
  'Poor quality',
  'Rude behavior',
  'Overcharged',
  'Left a mess',
  'Other',
];

/// صفحة Ratings: الطلبات المنجزة، وبالكبس على أي طلب بيتقيّم الفني.
class RatingsPage extends StatelessWidget {
  const RatingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Ratings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        foregroundColor: AppColors.textPrimary,
      ),
      body: ListenableBuilder(
        listenable:
            Listenable.merge([requestsStore, ratingsStore, complaintsStore]),
        builder: (context, _) {
          // الطلبات المنجزة اللي إلها فني (صيانة / طوارئ) — مش طلبات المتجر
          var completed = requestsStore.requests
              .where((r) => !r.isStore && r.step >= 4)
              .toList();
          if (completed.isEmpty && kShowDemoRatings) {
            _seedDemoRatings();
            completed = _demoRequests;
          }

          if (completed.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No completed requests yet.\nOnce a technician finishes your request, you can rate them here.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text(
                'Completed Requests',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Tap a request to rate the technician.',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 15),
              for (final r in completed)
                _CompletedCard(
                  request: r,
                  rating: ratingsStore.forRequest(r.id),
                ),
            ],
          );
        },
      ),
    );
  }
}

Color complaintStatusColor(String status) {
  switch (status.toLowerCase()) {
    case 'resolved':
      return AppColors.green;
    case 'under review':
      return AppColors.primary;
    default: // Open / In Progress
      return AppColors.orange;
  }
}

class _ComplaintStatusChip extends StatelessWidget {
  final String status;
  const _ComplaintStatusChip(this.status);

  @override
  Widget build(BuildContext context) {
    final color = complaintStatusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(28),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color),
      ),
      child: Text(
        status,
        style: TextStyle(
            fontSize: 11, fontWeight: FontWeight.w700, color: color),
      ),
    );
  }
}

class _CompletedCard extends StatelessWidget {
  final TrackedRequest request;
  final TechnicianRating? rating;
  const _CompletedCard({required this.request, this.rating});

  String get _date {
    final d = request.createdAt;
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.day)}/${two(d.month)}/${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final rated = rating != null;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => RateTechnicianPage(request: request)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                request.isEmergency ? Icons.emergency_rounded : Icons.build,
                color: request.isEmergency ? AppColors.red : AppColors.primary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.service,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 2),
                    Text('#${request.id} · $_date',
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.textSecondary)),
                    if (request.technician.isNotEmpty)
                      Text('Technician: ${request.technician}',
                          style: const TextStyle(fontSize: 12)),
                    const SizedBox(height: 6),
                    if (rated)
                      Row(
                        children: [
                          for (int i = 1; i <= 5; i++)
                            Icon(
                              i <= rating!.stars
                                  ? Icons.star_rounded
                                  : Icons.star_outline_rounded,
                              size: 18,
                              color: AppColors.orange,
                            ),
                          if (rating!.hasComplaint) ...[
                            const SizedBox(width: 8),
                            const Icon(Icons.flag_rounded,
                                size: 16, color: AppColors.red),
                            if (complaintsStore.forRequest(request.id)
                                case final c?) ...[
                              const SizedBox(width: 6),
                              _ComplaintStatusChip(c.status),
                            ],
                          ],
                        ],
                      )
                    else
                      const Text(
                        'Tap to rate',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}

/// شاشة تقييم الفني: نجوم من 5 ← ملاحظات ← شكوى ← Send
class RateTechnicianPage extends StatefulWidget {
  final TrackedRequest request;
  const RateTechnicianPage({super.key, required this.request});

  @override
  State<RateTechnicianPage> createState() => _RateTechnicianPageState();
}

class _RateTechnicianPageState extends State<RateTechnicianPage> {
  int _stars = 0;
  final _notes = TextEditingController();
  final _complaint = TextEditingController();
  final Set<String> _types = {};

  TechnicianRating? get _existing => ratingsStore.forRequest(widget.request.id);
  bool get _locked => _existing != null; // انبعت قبل، عرض فقط

  @override
  void initState() {
    super.initState();
    final e = _existing;
    if (e != null) {
      _stars = e.stars;
      _notes.text = e.notes;
      _complaint.text = e.complaint;
      _types.addAll(e.complaintTypes);
    }
  }

  @override
  void dispose() {
    _notes.dispose();
    _complaint.dispose();
    super.dispose();
  }

  void _send() {
    final complaintText = [
      _types.join(', '),
      _complaint.text.trim(),
    ].where((t) => t.isNotEmpty).join(' — ');
    if (complaintText.isNotEmpty) {
      // بتوصل للأدمن بـ Manage Complaints (حالتها Open)
      complaintsStore.submit(
        requestId: widget.request.id,
        author: userProfile.name.trim(),
        message: complaintText,
      );
    }
    ratingsStore.submit(
      TechnicianRating(
        requestId: widget.request.id,
        stars: _stars,
        notes: _notes.text.trim(),
        complaintTypes: _types.toList(),
        complaint: _complaint.text.trim(),
      ),
    );
    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    messenger.showSnackBar(
      const SnackBar(content: Text('Thank you! Your rating was sent.')),
    );
  }

  static const _starLabels = ['', 'Poor', 'Fair', 'Good', 'Very good', 'Excellent'];

  @override
  Widget build(BuildContext context) {
    final r = widget.request;
    final firstName = r.technician.trim().split(' ').first;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Rate Technician',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        foregroundColor: AppColors.textPrimary,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.check_circle,
                          color: AppColors.green, size: 18),
                      SizedBox(width: 6),
                      Text('Service completed',
                          style: TextStyle(
                              color: AppColors.green,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('${r.service} · #${r.id}',
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  if (r.technician.isNotEmpty)
                    Text('Technician: ${r.technician}',
                        style: const TextStyle(
                            color: AppColors.textSecondary, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // 1) النجوم
            _card(
              Column(
                children: [
                  Text(
                    firstName.isEmpty
                        ? 'How was the technician?'
                        : 'How was $firstName?',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      for (int star = 1; star <= 5; star++)
                        IconButton(
                          tooltip: '$star out of 5',
                          iconSize: 36,
                          onPressed:
                              _locked ? null : () => setState(() => _stars = star),
                          icon: Icon(
                            star <= _stars
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            color: star <= _stars
                                ? AppColors.orange
                                : AppColors.textSecondary,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(
                    height: 18,
                    child: Text(
                      _starLabels[_stars],
                      style: const TextStyle(
                          color: AppColors.orange, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 2) الملاحظات
            _label('Notes (optional)'),
            _field(_notes, 'How was the service? Anything we should know?'),
            const SizedBox(height: 16),

            // 3) الشكاوي
            _label('Complaint (optional)'),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final t in _complaintOptions)
                  FilterChip(
                    label: Text(t),
                    selected: _types.contains(t),
                    selectedColor: AppColors.lightPink,
                    checkmarkColor: AppColors.red,
                    side: const BorderSide(color: AppColors.border),
                    onSelected: _locked
                        ? null
                        : (on) => setState(() {
                              on ? _types.add(t) : _types.remove(t);
                            }),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            _field(_complaint, 'Tell us what went wrong'),
            const SizedBox(height: 18),

            // 4) حالة الشكوى (الأدمن هو اللي بيغيّرها) أو Send
            if (_locked) ...[
              ListenableBuilder(
                listenable: complaintsStore,
                builder: (context, _) {
                  final c = complaintsStore.forRequest(r.id);
                  if (c == null) return const SizedBox.shrink();
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: _card(
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.flag_rounded,
                                  size: 18, color: AppColors.red),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  'Complaint #${c.code}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textPrimary),
                                ),
                              ),
                              _ComplaintStatusChip(c.status),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text('Submitted ${c.date}',
                              style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 12)),
                          if (c.response.isNotEmpty) ...[
                            const SizedBox(height: 10),
                            const Text('Response from Fixly',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary)),
                            const SizedBox(height: 4),
                            Text(c.response,
                                style: const TextStyle(fontSize: 13)),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
              const Center(
                child: Text(
                  'You already rated this request.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ),
            ] else
              ElevatedButton.icon(
                onPressed: _stars == 0 ? null : _send,
                icon: const Icon(Icons.send_rounded, size: 18),
                label: const Text('Send',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: AppColors.primary.withAlpha(110),
                  disabledForegroundColor: Colors.white,
                  elevation: 0,
                  minimumSize: const Size(0, 48),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary),
        ),
      );

  Widget _field(TextEditingController c, String hint) => TextField(
        controller: c,
        readOnly: _locked,
        minLines: 3,
        maxLines: 4,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
              color: AppColors.textSecondary, fontSize: 13),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      );

  Widget _card(Widget child) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: child,
      );
}
