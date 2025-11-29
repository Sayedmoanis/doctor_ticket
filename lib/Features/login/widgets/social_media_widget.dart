import 'package:flutter/material.dart';

class SocialLoginSection extends StatelessWidget {
  const SocialLoginSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: Divider(thickness: 1, color: Colors.grey)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                "Or sign in with",
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
            ),
            const Expanded(child: Divider(thickness: 1, color: Colors.grey)),
          ],
        ),

        const SizedBox(height: 20),

        Image.asset("assets/images/social_media.png", height: 60),
      ],
    );
  }
}
