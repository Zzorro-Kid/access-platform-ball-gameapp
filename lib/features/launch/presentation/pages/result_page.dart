import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/routes/app_router.dart';

class ResultPage extends StatelessWidget {
  final String result;

  const ResultPage({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingLarge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildResultField(),
            const SizedBox(height: AppDimensions.paddingLarge),
            _buildPlayButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildResultField() {
    return TextField(
      readOnly: true,
      controller: TextEditingController(text: result),
      maxLines: null,
      decoration: const InputDecoration(border: OutlineInputBorder()),
    );
  }

  Widget _buildPlayButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () =>
          Navigator.pushReplacementNamed(context, AppRouter.gamePage),
      child: const Text(AppStrings.play),
    );
  }
}
