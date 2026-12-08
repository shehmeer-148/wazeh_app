import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';
import '../../domain/models/product_model.dart';

class ProductFormSheet extends StatefulWidget {
  final ProductModel? existingProduct;
  final List<String> factories;
  final List<String> tools;
  final ValueChanged<ProductModel> onSave;

  const ProductFormSheet({
    this.existingProduct,
    required this.factories,
    required this.tools,
    required this.onSave,
    super.key,
  });

  @override
  State<ProductFormSheet> createState() => _ProductFormSheetState();
}

class _ProductFormSheetState extends State<ProductFormSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _codeController;
  late final TextEditingController _cycleTimeController;
  late final TextEditingController _weightGramsController;
  late final TextEditingController _operatorsController;
  late final TextEditingController _descriptionController;

  String? _selectedFactory;
  String? _selectedUnit;
  String? _selectedTool;

  final List<String> _units = ['Units', 'Pieces', 'Kg', 'Sets', 'Meters'];

  @override
  void initState() {
    super.initState();
    final p = widget.existingProduct;
    _nameController = TextEditingController(text: p?.productName ?? '');
    _codeController = TextEditingController(text: p?.productCode ?? '');
    _cycleTimeController = TextEditingController(
      text: p != null ? '${p.costedUnitTime}' : '',
    );
    _weightGramsController = TextEditingController(
      text: p != null ? '${p.weightGrams}' : '',
    );
    _operatorsController = TextEditingController(
      text: p != null ? '${p.noOfOperators}' : '',
    );
    _descriptionController = TextEditingController(text: p?.description ?? '');

    _selectedFactory = (widget.factories.contains(p?.factory)) ? p?.factory : null;
    _selectedUnit = (_units.contains(p?.measurementUnit)) ? p?.measurementUnit : null;
    _selectedTool = (widget.tools.contains(p?.tool)) ? p?.tool : null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final model = ProductModel(
      id:
          widget.existingProduct?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      productName: _nameController.text.trim(),
      productCode: _codeController.text.trim(),
      factory: _selectedFactory!,
      measurementUnit: _selectedUnit!,
      tool: _selectedTool!,
      costedUnitTime: double.tryParse(_cycleTimeController.text.trim()) ?? 0,
      weightGrams: double.tryParse(_weightGramsController.text.trim()) ?? 0,
      noOfOperators: int.tryParse(_operatorsController.text.trim()) ?? 1,
      description: _descriptionController.text.trim(),
    );

    widget.onSave(model);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    _cycleTimeController.dispose();
    _weightGramsController.dispose();
    _operatorsController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingProduct != null;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      margin: const EdgeInsets.only(top: 48),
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
              isEditing ? 'EDIT PRODUCT' : 'ADD PRODUCT',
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
                      label: 'Product Name*',
                      child: TextFormField(
                        controller: _nameController,
                        decoration: _decoration('Enter Product Name'),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Product Code*',
                      child: TextFormField(
                        controller: _codeController,
                        decoration: _decoration('Enter Product Code'),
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
                        validator: (v) =>
                            v == null ? 'This field is required' : null,
                      ),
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
                    _buildLabeledField(
                      label: 'Tools*',
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedTool,
                        decoration: _decoration('Select Tool'),
                        items: widget.tools
                            .map(
                              (t) => DropdownMenuItem(value: t, child: Text(t)),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => _selectedTool = v),
                        validator: (v) => v == null ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Costed Unit Time',
                      child: TextFormField(
                        controller: _cycleTimeController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: _decoration('Enter standard cycle time'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Weight per Unit in Grams*',
                            child: TextFormField(
                              controller: _weightGramsController,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              decoration: _decoration(
                                'Enter product weight in grams',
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
                            label: 'No of Operator',
                            child: TextFormField(
                              controller: _operatorsController,
                              keyboardType: TextInputType.number,
                              decoration: _decoration(
                                'Enter Number of Operators',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Description',
                      child: TextFormField(
                        controller: _descriptionController,
                        maxLines: 2,
                        decoration: _decoration('Enter Description'),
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
