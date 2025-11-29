import 'package:doctor_ticket/core/theming/styles.dart';
import 'package:flutter/material.dart';

class TopbarSection extends StatelessWidget {
  const TopbarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Cities & Governorates', style: TextStyles.font18darkBlueBold),
        const SizedBox(height: 8),
        Text(
          'This screen shows the cities and governorates where doctors are available.',
          style: TextStyles.font12grayRegular,
        ),
      ],
    );
  }
}
