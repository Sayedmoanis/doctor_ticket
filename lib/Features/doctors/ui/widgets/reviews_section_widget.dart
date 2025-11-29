import 'package:flutter/material.dart';

class ReviewsSectionWidget extends StatelessWidget {
  const ReviewsSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        ReviewTile(
          name: "Jane Cooper",
          review:
              "As someone living in a remote area, this app has been amazing...",
        ),
        ReviewTile(
          name: "Robert Fox",
          review: "Very helpful doctor. I highly recommend this clinic...",
        ),
        ReviewTile(
          name: "Jacob Jones",
          review: "Doctor was kind and the service was excellent...",
        ),
      ],
    );
  }
}

class ReviewTile extends StatelessWidget {
  final String name;
  final String review;

  const ReviewTile({super.key, required this.name, required this.review});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(radius: 25, backgroundColor: Colors.blue[200]),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: List.generate(
                    5,
                    (_) =>
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                  ),
                ),
                const SizedBox(height: 6),
                Text(review),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
