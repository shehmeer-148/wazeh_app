import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';
import '../../domain/models/factory_area_model.dart';

class FactoryAreaFormSheet extends StatefulWidget {
  final FactoryAreaModel? existingArea;
  final List<String> factories;
  final ValueChanged<FactoryAreaModel> onSave;

  const FactoryAreaFormSheet({
    this.existingArea,
    required this.factories,
    required this.onSave,
    super.key,
  });

  @override
  State<FactoryAreaFormSheet> createState() => _FactoryAreaFormSheetState();
}

class _FactoryAreaFormSheetState extends State<FactoryAreaFormSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _areaNameController;
  late final TextEditingController _networkIdController;
  late final TextEditingController _lengthController;
  late final TextEditingController _widthController;
  String? _selectedFactory;

  @override
  void initState() {
    super.initState();
    final a = widget.existingArea;
    _areaNameController = TextEditingController(text: a?.areaName ?? '');
    _networkIdController = TextEditingController(text: a?.networkId ?? '');
    _lengthController = TextEditingController(text: a?.length ?? '');
    _widthController = TextEditingController(text: a?.width ?? '');
    _selectedFactory = (widget.factories.contains(a?.factory)) ? a?.factory : null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final model = FactoryAreaModel(
      id:
          widget.existingArea?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      factory: _selectedFactory!,
      areaName: _areaNameController.text.trim(),
      networkId: _networkIdController.text.trim(),
      length: _lengthController.text.trim(),
      width: _widthController.text.trim(),
    );

    widget.onSave(model);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _areaNameController.dispose();
    _networkIdController.dispose();
    _lengthController.dispose();
    _widthController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingArea != null;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      margin: const EdgeInsets.only(top: 56),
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
              isEditing ? 'EDIT FACTORY AREA' : 'ADD FACTORY AREA',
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
                      label: 'Area Name*',
                      child: TextFormField(
                        controller: _areaNameController,
                        decoration: _decoration('Enter Area Name'),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Network ID*',
                      child: TextFormField(
                        controller: _networkIdController,
                        decoration: _decoration('Enter Network ID'),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Length',
                      child: TextFormField(
                        controller: _lengthController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: _decoration('Enter Length'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Width',
                      child: TextFormField(
                        controller: _widthController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: _decoration('Enter Width'),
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
      hintStyle: AppTextTheme.style(fontWeight: FontWeight.w700),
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
