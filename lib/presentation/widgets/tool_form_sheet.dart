import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';
import '../../domain/models/tool_model.dart';

class ToolFormSheet extends StatefulWidget {
  final ToolModel? existingTool;
  final List<String> factories;
  final ValueChanged<ToolModel> onSave;

  const ToolFormSheet({
    this.existingTool,
    required this.factories,
    required this.onSave,
    super.key,
  });

  @override
  State<ToolFormSheet> createState() => _ToolFormSheetState();
}

class _ToolFormSheetState extends State<ToolFormSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _toolNameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _weightController;
  late final TextEditingController _cavityController;
  late final TextEditingController _costedUnitTimeController;
  late final TextEditingController _locationController;
  late final TextEditingController _customerController;
  late final TextEditingController _runnerWeightController;
  late final TextEditingController _toolShotsController;
  late final TextEditingController _maxShotsController;
  late final TextEditingController _commentsController;
  late final TextEditingController _mfgDateController;

  String? _selectedFactory;
  String? _selectedUnit;

  final List<String> _units = ['kg', 'Kg', 'parts', 'Meter', 'g', 'lbs'];

  @override
  void initState() {
    super.initState();
    final t = widget.existingTool;
    _toolNameController = TextEditingController(text: t?.toolName ?? '');
    _descriptionController = TextEditingController(text: t?.description ?? '');
    _weightController = TextEditingController(
      text: t != null ? '${t.toolWeightKg}' : '',
    );
    _cavityController = TextEditingController(
      text: t != null ? '${t.toolCavity}' : '',
    );
    _costedUnitTimeController = TextEditingController(
      text: t != null ? '${t.costedUnitTime}' : '',
    );
    _locationController = TextEditingController(text: t?.location ?? '');
    _customerController = TextEditingController(text: t?.customer ?? '');
    _runnerWeightController = TextEditingController(
      text: t != null ? '${t.runnerWeight}' : '',
    );
    _toolShotsController = TextEditingController(
      text: t != null ? '${t.toolShots}' : '',
    );
    _maxShotsController = TextEditingController(
      text: t != null ? '${t.toolLifetimeMaxShots}' : '',
    );
    _commentsController = TextEditingController(text: t?.comments ?? '');
    _mfgDateController = TextEditingController(
      text: t?.manufacturingDate ?? '',
    );

    _selectedFactory = (widget.factories.contains(t?.factory)) ? t?.factory : null;
    _selectedUnit = (_units.contains(t?.measurementUnit)) ? t?.measurementUnit : null;
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1990),
      lastDate: DateTime(2100),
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
      final m = picked.month.toString().padLeft(2, '0');
      final d = picked.day.toString().padLeft(2, '0');
      setState(() => _mfgDateController.text = '${picked.year}-$m-$d');
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final model = ToolModel(
      id:
          widget.existingTool?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      toolName: _toolNameController.text.trim(),
      factory: _selectedFactory!,
      description: _descriptionController.text.trim(),
      toolWeightKg: double.tryParse(_weightController.text.trim()) ?? 0,
      toolCavity: int.tryParse(_cavityController.text.trim()) ?? 1,
      measurementUnit: _selectedUnit!,
      costedUnitTime:
          double.tryParse(_costedUnitTimeController.text.trim()) ?? 0,
      location: _locationController.text.trim(),
      customer: _customerController.text.trim(),
      runnerWeight: double.tryParse(_runnerWeightController.text.trim()) ?? 0,
      toolShots: int.tryParse(_toolShotsController.text.trim()) ?? 0,
      toolLifetimeMaxShots: int.tryParse(_maxShotsController.text.trim()) ?? 0,
      comments: _commentsController.text.trim(),
      manufacturingDate: _mfgDateController.text.trim(),
    );

    widget.onSave(model);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _toolNameController.dispose();
    _descriptionController.dispose();
    _weightController.dispose();
    _cavityController.dispose();
    _costedUnitTimeController.dispose();
    _locationController.dispose();
    _customerController.dispose();
    _runnerWeightController.dispose();
    _toolShotsController.dispose();
    _maxShotsController.dispose();
    _commentsController.dispose();
    _mfgDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingTool != null;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      margin: const EdgeInsets.only(top: 44),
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
              isEditing ? 'EDIT TOOL' : 'ADD TOOL',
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
                      label: 'Tool Name*',
                      child: TextFormField(
                        controller: _toolNameController,
                        decoration: _decoration('Enter Tool Name'),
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
                    _buildLabeledField(
                      label: 'Description',
                      child: TextFormField(
                        controller: _descriptionController,
                        decoration: _decoration('Enter description'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Tool Weight (Kg)*',
                            child: TextFormField(
                              controller: _weightController,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              decoration: _decoration('Enter tool weight'),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Tool Cavity*',
                            child: TextFormField(
                              controller: _cavityController,
                              keyboardType: TextInputType.number,
                              decoration: _decoration('Enter tool cavity'),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Measurement Unit*',
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedUnit,
                        decoration: _decoration('Select Measurement Unit'),
                        items: _units
                            .map(
                              (u) => DropdownMenuItem(value: u, child: Text(u)),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => _selectedUnit = v),
                        validator: (v) => v == null ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Costed Unit Time*',
                            child: TextFormField(
                              controller: _costedUnitTimeController,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              decoration: _decoration('Enter costed unit time'),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Location',
                            child: TextFormField(
                              controller: _locationController,
                              decoration: _decoration('Enter location'),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Customer',
                            child: TextFormField(
                              controller: _customerController,
                              decoration: _decoration('Enter customer name'),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Runner Weight',
                            child: TextFormField(
                              controller: _runnerWeightController,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              decoration: _decoration('Enter runner weight'),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Tool Shots',
                            child: TextFormField(
                              controller: _toolShotsController,
                              keyboardType: TextInputType.number,
                              decoration: _decoration('Enter tool shots'),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Tool Lifetime Maximum Shots',
                            child: TextFormField(
                              controller: _maxShotsController,
                              keyboardType: TextInputType.number,
                              decoration: _decoration(
                                'Enter tool maximum shoot',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Comments',
                      child: TextFormField(
                        controller: _commentsController,
                        maxLines: 2,
                        decoration: _decoration('Enter comments'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Tool Manufacturing Date',
                      child: TextFormField(
                        controller: _mfgDateController,
                        readOnly: true,
                        onTap: _pickDate,
                        decoration: _decoration('Select Date').copyWith(
                          suffixIcon: const Icon(
                            Icons.calendar_today_rounded,
                            size: 16,
                            color: AppColors.primaryNavy,
                          ),
                        ),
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
        Text(
          label,
          style: AppTextTheme.style(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 5),
        child,
      ],
    );
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextTheme.style(
        fontSize: 12.5,
        color: AppColors.textHint,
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
