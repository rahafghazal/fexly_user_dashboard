import 'package:flutter/material.dart';
import 'homeTech.dart';

class RateReviewScreen extends StatefulWidget {
  final Request request;

  const RateReviewScreen({super.key, required this.request});

  @override
  State<RateReviewScreen> createState() {
    return _RateReviewScreenState();
  }
}

class _RateReviewScreenState extends State<RateReviewScreen> {
  int rating = 0;
  final TextEditingController reviewController = TextEditingController();

  @override
  void initState() {
    super.initState();

    rating = widget.request.rating ?? 0;
    reviewController.text = widget.request.review ?? '';
  }

  @override
  void dispose() {
    reviewController.dispose();
    super.dispose();
  }

  void submitReview() {
    widget.request.rating = rating;
    widget.request.review = reviewController.text.trim();

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final Request request = widget.request;
    final String firstName = request.customer.trim().split(' ').first;

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: blue,
        title: const Text(
          'Rate Customer',
          style: TextStyle(fontSize: 16),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            serviceCard(request),
            const SizedBox(height: 14),
            ratingCard(firstName),
            const SizedBox(height: 16),
            const Text(
              'Written review (optional)',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: reviewController,
              minLines: 4,
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 14),
            ElevatedButton(
              onPressed: rating == 0 ? null : submitReview,
              style: ElevatedButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: Colors.white,
                disabledBackgroundColor: blue.withAlpha(130),
                disabledForegroundColor: Colors.white,
                elevation: 0,
                minimumSize: const Size(0, 44),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Submit Review',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget serviceCard(Request request) {
    return whiteCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.check_box_outlined, color: green, size: 18),
              SizedBox(width: 6),
              Text(
                'Service completed',
                style: TextStyle(
                  color: green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${request.service} · ${request.id}',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            '${request.location} · ${request.date}',
            style: const TextStyle(color: grey, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget ratingCard(String firstName) {
    String initials = '';

    for (final word in widget.request.customer.trim().split(' ')) {
      if (word.isNotEmpty && initials.length < 2) {
        initials += word[0].toUpperCase();
      }
    }

    return whiteCard(
      Column(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: const Color(0xFFCFDBF8),
            child: Text(
              initials,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            firstName.isEmpty
                ? 'How was the customer?'
                : 'How was $firstName?',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              for (int star = 1; star <= 5; star++)
                IconButton(
                  tooltip: '$star out of 5',
                  onPressed: () {
                    setState(() {
                      rating = star;
                    });
                  },
                  icon: Icon(
                    star <= rating ? Icons.star : Icons.star_border,
                    color: star <= rating ? orange : Colors.black87,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget whiteCard(Widget content) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: content,
    );
  }
}