import 'package:flutter/material.dart';
import 'package:fixly_app/screens/adminDash/admin_notification.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:fixly_app/screens/userDash/profile/complaints.dart';

/// للإشعارات: الشكاوى اللي لسا Open.
List<({String code, String author, String date})> openComplaints() => [
      for (final c in complaintsStore.complaints)
        if (c.status.toLowerCase() == 'open')
          (code: c.code, author: c.author, date: c.date),
    ];

class ManageComplaintsPage extends StatefulWidget {
  const ManageComplaintsPage({super.key});

  @override
  State<ManageComplaintsPage> createState() => _ManageComplaintsPageState();
}

class _ManageComplaintsPageState extends State<ManageComplaintsPage> {
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    complaintsStore.addListener(_onStoreChanged);
  }

  @override
  void dispose() {
    complaintsStore.removeListener(_onStoreChanged);
    super.dispose();
  }

  void _onStoreChanged() {
    if (mounted) setState(() {});
    adminNotifications.refresh();
  }

  static const List<String> _filters = [
    'All',
    'Open',
    'Under Review',
    'In Progress',
  ];


  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'resolved':
        return const Color(0xFF16A34A);
      case 'under review':
        return AppThemeConstants.royalBlue;
      case 'in progress':
      case 'open':
      default:
        return AppThemeConstants.vibrantOrange;
    }
  }

  String _normalizeStatusForCard(String status) {
    switch (status.toLowerCase()) {
      case 'open':
        return 'Open';
      case 'under review':
        return 'Under Review';
      case 'resolved':
        return 'Resolved';
      case 'in progress':
        return 'In Progress';
      default:
        return status;
    }
  }

  Future<void> _openComplaintSheet(Complaint complaint) async {
    String selectedStatus = complaint.status.toLowerCase();
    final responseController = TextEditingController(text: complaint.response);

    const statusOptions = [
      ('open', 'Open'),
      ('under review', 'Under Review'),
      ('resolved', 'Resolved'),
    ];

    final updated = await showModalBottomSheet<Complaint>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (sheetContext, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
              ),
              child: Container(
                decoration: const BoxDecoration(
                  color: AppThemeConstants.backgroundWhite,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${complaint.code} · ${complaint.author}',
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: AppThemeConstants.navyBlue,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () => Navigator.of(ctx).pop(),
                          borderRadius: BorderRadius.circular(16),
                          child: const Padding(
                            padding: EdgeInsets.all(4),
                            child: Icon(
                              Icons.close,
                              size: 20,
                              color: AppThemeConstants.navyBlue,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // نص الشكوى وتاريخ الإرسال
                    Container(
                      padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF6F7F9),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            complaint.message,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                              color: AppThemeConstants.navyBlue,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Submitted ${complaint.date}',
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppThemeConstants.subtitleGrey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    const Text(
                      'Status',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppThemeConstants.navyBlue,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: statusOptions.map((option) {
                        final key = option.$1;
                        final label = option.$2;
                        final isSelected = selectedStatus == key;
                        return InkWell(
                          onTap: () =>
                              setModalState(() => selectedStatus = key),
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFF1D4ED8)
                                  : AppThemeConstants.backgroundWhite,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFF1D4ED8)
                                    : AppThemeConstants.royalBlue
                                        .withValues(alpha: 0.65),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              label,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? AppThemeConstants.backgroundWhite
                                    : AppThemeConstants.navyBlue,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 14),

                    // حقل الرد على العميل
                    const Text(
                      'Response to customer',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppThemeConstants.navyBlue,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF6F7F9),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextField(
                        controller: responseController,
                        maxLines: 3,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.35,
                          color: AppThemeConstants.navyBlue,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(12),
                          hintText: 'Write your response to customer...',
                          hintStyle: TextStyle(
                            fontSize: 12,
                            color: AppThemeConstants.subtitleGrey,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // زر Submit Response
                    SizedBox(
                      height: 44,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(ctx).pop(
                            complaint.copyWith(
                              status:
                                  _normalizeStatusForCard(selectedStatus),
                              response: responseController.text.trim(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppThemeConstants.vibrantOrange,
                          foregroundColor: AppThemeConstants.backgroundWhite,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Submit Response',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    responseController.dispose();

    if (updated != null && mounted) {
      complaintsStore.update(
        updated.code,
        status: updated.status,
        response: updated.response,
      );
      _showSnack('Response saved for ${updated.code}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredComplaints = complaintsStore.complaints.where((c) {
      if (_selectedFilter == 'All') return true;
      return c.status == _selectedFilter;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: Column(
        children: [
          // الهيدر العلوي
          Container(
            width: double.infinity,
            color: AppThemeConstants.backgroundWhite,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppThemeConstants.horizontalPadding,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      borderRadius: BorderRadius.circular(20),
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          Icons.arrow_back,
                          size: 22,
                          color: AppThemeConstants.navyBlue,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Manage Complaints',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppThemeConstants.navyBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          //  قائمة الشكاوى
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppThemeConstants.horizontalPadding,
                14,
                AppThemeConstants.horizontalPadding,
                22,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _filters.map((filter) {
                      final isSelected = _selectedFilter == filter;
                      return InkWell(
                        onTap: () => setState(() => _selectedFilter = filter),
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppThemeConstants.backgroundWhite,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: isSelected
                                  ? AppThemeConstants.royalBlue
                                  : AppThemeConstants.navyBlue
                                      .withValues(alpha: 0.55),
                              width: isSelected ? 1.3 : 1,
                            ),
                          ),
                          child: Text(
                            filter,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: isSelected
                                  ? AppThemeConstants.royalBlue
                                  : AppThemeConstants.navyBlue,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 16),

                  // بطاقات الشكاوى
                  if (filteredComplaints.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppThemeConstants.backgroundWhite,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Center(
                        child: Text(
                          'No complaints in this status',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppThemeConstants.subtitleGrey,
                          ),
                        ),
                      ),
                    )
                  else
                    ...filteredComplaints.map((item) {
                      final badgeColor = _statusColor(item.status);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: InkWell(
                          onTap: () => _openComplaintSheet(item),
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                            decoration: BoxDecoration(
                              color: AppThemeConstants.backgroundWhite,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: const [
                                BoxShadow(
                                  color: AppThemeConstants.shadowColor,
                                  blurRadius: 8,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.code,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: AppThemeConstants.royalBlue,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            item.author,
                                            style: const TextStyle(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w700,
                                              color: AppThemeConstants.navyBlue,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppThemeConstants.backgroundWhite,
                                        borderRadius: BorderRadius.circular(14),
                                        border: Border.all(
                                          color: badgeColor,
                                          width: 1,
                                        ),
                                      ),
                                      child: Text(
                                        item.status,
                                        style: TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w600,
                                          color: badgeColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.message,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    height: 1.35,
                                    color: AppThemeConstants.subtitleGrey,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.calendar_today_outlined,
                                      size: 14,
                                      color: AppThemeConstants.subtitleGrey,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      item.date,
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        color: AppThemeConstants.subtitleGrey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
