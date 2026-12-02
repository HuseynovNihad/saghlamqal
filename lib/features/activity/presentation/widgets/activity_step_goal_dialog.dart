import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/l10n/localization_extension.dart';

class ActivityStepGoalDialog extends StatefulWidget {
  const ActivityStepGoalDialog({super.key, required this.initialGoal});
  final int initialGoal;

  static Future<int?> show(BuildContext context, {required int currentGoal}) {
    return showDialog<int>(
      context: context,
      builder: (_) => ActivityStepGoalDialog(initialGoal: currentGoal),
    );
  }

  @override
  State<ActivityStepGoalDialog> createState() => _ActivityStepGoalDialogState();
}

class _ActivityStepGoalDialogState extends State<ActivityStepGoalDialog> {
  late final TextEditingController _controller;
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text:
          '${widget.initialGoal >= 1000 && widget.initialGoal <= 50000 ? widget.initialGoal : 10000}',
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final goal = int.tryParse(_controller.text.trim());
    if (goal == null || goal < 1000 || goal > 50000) {
      setState(() => _error = context.l10n.activityGoalValidation);
      return;
    }
    Navigator.pop(context, goal);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22.r)),
      title: Text(context.l10n.activityGoalTitle, style: AppTextStyles.h3),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.activityGoalPrompt,
            style: AppTextStyles.bodyMedium,
          ),
          SizedBox(height: 18.h),
          TextField(
            controller: _controller,
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(5),
            ],
            decoration: InputDecoration(
              labelText: context.l10n.activityStepCount,
              suffixText: context.l10n.activityStepUnit,
              errorText: _error,
              filled: true,
              fillColor: AppColors.disabledSurface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            context.l10n.commonCancel,
            style: AppTextStyles.bodyMedium,
          ),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
          onPressed: _save,
          child: Text(context.l10n.activitySave),
        ),
      ],
    );
  }
}
