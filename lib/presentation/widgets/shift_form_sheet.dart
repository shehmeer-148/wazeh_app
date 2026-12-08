import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';
import '../../domain/models/shift_model.dart';

class ShiftFormSheet extends StatefulWidget {
  final ShiftModel? existingShift;
  final List<String> factories;
  final ValueChanged<ShiftModel> onSave;

  const ShiftFormSheet({
    this.existingShift,
    required this.factories,
    required this.onSave,
    super.key,
  });

  @override
  State<ShiftFormSheet> createState() => _ShiftFormSheetState();
}

class _ShiftFormSheetState extends State<ShiftFormSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _beginTimeController;
  late final TextEditingController _endTimeController;
  late final TextEditingController _commentsController;

  String? _selectedFactory;
  late Set<String> _selectedDays;
  bool _dayValidationError = false;

  static const List<String> _weekDays = [
    'Mo',
    'Tu',
    'We',
    'Th',
    'Fr',
    'Sa',
    'Su',
  ];

  @override
  void initState() {
    super.initState();
    final s = widget.existingShift;
    _nameController = TextEditingController(text: s?.name ?? '');
    _beginTimeController = TextEditingController(text: s?.beginTime ?? '');
    _endTimeController = TextEditingController(text: s?.endTime ?? '');
    _commentsController = TextEditingController(text: s?.comments ?? '');
    _selectedFactory = (widget.factories.contains(s?.factory)) ? s?.factory : null;
    _selectedDays = s != null ? Set<String>.from(s.days) : <String>{};
  }

  Future<void> _pickTime(TextEditingController controller) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryNavy,
              secondary: AppColors.accentOrange,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && mounted) {
      setState(() {
        controller.text = picked.format(context);
      });
    }
  }

  void _submit() {
    final formValid = _formKey.currentState!.validate();
    final daysValid = _selectedDays.isNotEmpty;

    setState(() {
      _dayValidationError = !daysValid;
    });

    if (!formValid || !daysValid) return;

    final orderedDays = _weekDays
        .where((d) => _selectedDays.contains(d))
        .toList();

    final model = ShiftModel(
      id:
          widget.existingShift?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      factory: _selectedFactory!,
      beginTime: _beginTimeController.text.trim(),
      endTime: _endTimeController.text.trim(),
      days: orderedDays,
      comments: _commentsController.text.trim(),
    );

    widget.onSave(model);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _beginTimeController.dispose();
    _endTimeController.dispose();
    _commentsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingShift != null;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      margin: const EdgeInsets.only(top: 52),
      decoration: const BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: const BoxDecoration(
              color: AppColors.primaryNavy,
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Text(
              isEditing ? 'EDIT SHIFT' : 'ADD SHIFT',
              textAlign: TextAlign.center,
              style: AppTextTheme.style(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: AppColors.textWhite,
                letterSpacing: 0.8,
              ),
            ),
          ),
          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + bottomInset),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabeledField(
                      label: 'Shift Name*',
                      child: TextFormField(
                        controller: _nameController,
                        decoration: _decoration('Enter Shift Name'),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Factory*',
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedFactory,
                        decoration: _decoration('Select Factory'),
                        items: widget.factories
                            .map(
                              (f) => DropdownMenuItem(value: f, child: Text(f)),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => _selectedFactory = v),
                        validator: (v) => v == null ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Begin Time*',
                            child: TextFormField(
                              controller: _beginTimeController,
                              readOnly: true,
                              onTap: () => _pickTime(_beginTimeController),
                              decoration: _decoration('Select Begin Time')
                                  .copyWith(
                                    suffixIcon: const Icon(
                                      Icons.access_time_filled_rounded,
                                      color: AppColors.primaryNavy,
                                      size: 18,
                                    ),
                                  ),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'End Time*',
                            child: TextFormField(
                              controller: _endTimeController,
                              readOnly: true,
                              onTap: () => _pickTime(_endTimeController),
                              decoration: _decoration('Select End Time')
                                  .copyWith(
                                    suffixIcon: const Icon(
                                      Icons.access_time_filled_rounded,
                                      color: AppColors.primaryNavy,
                                      size: 18,
                                    ),
                                  ),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Days*',
                      style: AppTextTheme.style(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _weekDays.map((day) {
                        final checked = _selectedDays.contains(day);
                        return FilterChip(
                          label: Text(day),
                          selected: checked,
                          selectedColor: AppColors.primaryNavy,
                          checkmarkColor: AppColors.textWhite,
                          labelStyle: AppTextTheme.style(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: checked
                                ? AppColors.textWhite
                                : AppColors.textPrimary,
                          ),
                          onSelected: (val) {
                            setState(() {
                              if (val) {
                                _selectedDays.add(day);
                              } else {
                                _selectedDays.remove(day);
                              }
                              _dayValidationError = _selectedDays.isEmpty;
                            });
                          },
                        );
                      }).toList(),
                    ),
                    if (_dayValidationError) ...[
                      const SizedBox(height: 5),
                      Text(
                        'At least one day must be selected',
                        style: AppTextTheme.style(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.statusCritical,
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),
                    _buildLabeledField(
                      label: 'Comments',
                      child: TextFormField(
                        controller: _commentsController,
                        maxLines: 3,
                        decoration: _decoration('Comments'),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryNavy,
                            foregroundColor: AppColors.textWhite,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'CANCEL',
                            style: AppTextTheme.style(
                              fontWeight: FontWeight.w700,
                              color: AppColors.textWhite,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryNavy,
                            foregroundColor: AppColors.textWhite,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            isEditing ? 'SAVE' : 'ADD',
                            style: AppTextTheme.style(
                              fontWeight: FontWeight.w700,
                              color: AppColors.textWhite,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabeledField({required String label, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextTheme.style(fontWeight: FontWeight.w700)),
        const SizedBox(height: 5),
        child,
      ],
    );
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextTheme.style(
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
      filled: true,
      fillColor: AppColors.cardSurface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.borderSubtle),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.borderSubtle),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.primaryNavy, width: 1.5),
      ),
    );
  }
}
