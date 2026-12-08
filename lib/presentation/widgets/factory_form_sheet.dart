import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';
import '../../domain/models/factory_model.dart';

class FactoryFormSheet extends StatefulWidget {
  final FactoryModel? existingFactory;
  final String currentUser;
  final ValueChanged<FactoryModel> onSave;

  const FactoryFormSheet({
    this.existingFactory,
    required this.currentUser,
    required this.onSave,
    super.key,
  });

  @override
  State<FactoryFormSheet> createState() => _FactoryFormSheetState();
}

class _FactoryFormSheetState extends State<FactoryFormSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _availabilityController;
  late final TextEditingController _performanceController;
  late final TextEditingController _qualityController;
  late final TextEditingController _oeeController;
  late final TextEditingController _costPerKwController;
  late final TextEditingController _createdByController;

  String? _selectedCurrency;
  String? _selectedTimeZone;
  String? _selectedSortOrder;
  String? _selectedFactoryType;

  final List<String> _currencies = ['USD', 'PKR', 'CAD', 'AFN', 'EUR'];
  final List<String> _timeZones = [
    'Asia/Karachi',
    'America/Toronto',
    'America/New_York',
    'Africa/Accra',
    'Europe/London',
  ];
  final List<String> _sortOrders = ['1', '2', '3', '4', '5'];
  final List<String> _factoryTypes = [
    'Manufacturing',
    'Assembly',
    'Testing',
    'Processing',
  ];

  @override
  void initState() {
    super.initState();
    final f = widget.existingFactory;
    _nameController = TextEditingController(text: f?.name ?? '');
    _descriptionController = TextEditingController(text: f?.description ?? '');
    _availabilityController = TextEditingController(
      text: (f?.availabilityTarget ?? 0).toString(),
    );
    _performanceController = TextEditingController(
      text: (f?.performanceTarget ?? 0).toString(),
    );
    _qualityController = TextEditingController(
      text: (f?.qualityTarget ?? 0).toString(),
    );
    _oeeController = TextEditingController(
      text: (f?.oeeTarget ?? 0).toString(),
    );
    _costPerKwController = TextEditingController(
      text: (f?.costPerKw ?? 0).toString(),
    );
    _createdByController = TextEditingController(
      text: f?.createdBy ?? widget.currentUser,
    );

    _selectedCurrency = _currencies.contains(f?.currency) ? f?.currency : null;
    _selectedTimeZone = _timeZones.contains(f?.timeZone) ? f?.timeZone : null;
    _selectedSortOrder = (f?.sortOrder.isNotEmpty ?? false) && _sortOrders.contains(f!.sortOrder)
        ? f.sortOrder
        : null;
    _selectedFactoryType = _factoryTypes.contains(f?.factoryType) ? f?.factoryType : null;
  }

  void _recalculateOee() {
    final a = double.tryParse(_availabilityController.text) ?? 0;
    final p = double.tryParse(_performanceController.text) ?? 0;
    final q = double.tryParse(_qualityController.text) ?? 0;
    final computed = (a / 100) * (p / 100) * (q / 100) * 100;
    _oeeController.text = computed.toStringAsFixed(2);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _availabilityController.dispose();
    _performanceController.dispose();
    _qualityController.dispose();
    _oeeController.dispose();
    _costPerKwController.dispose();
    _createdByController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final model = FactoryModel(
      id:
          widget.existingFactory?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      currency: _selectedCurrency ?? 'USD',
      timeZone: _selectedTimeZone ?? 'Asia/Karachi',
      costPerKw: double.tryParse(_costPerKwController.text.trim()) ?? 0,
      description: _descriptionController.text.trim(),
      availabilityTarget:
          double.tryParse(_availabilityController.text.trim()) ?? 0,
      performanceTarget:
          double.tryParse(_performanceController.text.trim()) ?? 0,
      qualityTarget: double.tryParse(_qualityController.text.trim()) ?? 0,
      oeeTarget: double.tryParse(_oeeController.text.trim()) ?? 0,
      sortOrder: _selectedSortOrder ?? '',
      factoryType: _selectedFactoryType ?? 'Manufacturing',
      createdBy: _createdByController.text.trim(),
    );

    widget.onSave(model);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingFactory != null;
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
              isEditing ? 'EDIT FACTORY' : 'ADD FACTORY',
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
                      label: 'Factory Name*',
                      child: TextFormField(
                        controller: _nameController,
                        decoration: _decoration('Enter Factory Name'),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Currency*',
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedCurrency,
                        decoration: _decoration('Select Currency'),
                        items: _currencies
                            .map(
                              (c) => DropdownMenuItem(value: c, child: Text(c)),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => _selectedCurrency = v),
                        validator: (v) => v == null ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Time Zone (City Name)*',
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedTimeZone,
                        decoration: _decoration('Select Time Zone'),
                        items: _timeZones
                            .map(
                              (z) => DropdownMenuItem(value: z, child: Text(z)),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => _selectedTimeZone = v),
                        validator: (v) => v == null ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Description',
                      child: TextFormField(
                        controller: _descriptionController,
                        decoration: _decoration('Enter Factory Description'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Availability (%)',
                            child: TextFormField(
                              controller: _availabilityController,
                              keyboardType: TextInputType.number,
                              decoration: _decoration('0'),
                              onChanged: (_) => _recalculateOee(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Performance (%)',
                            child: TextFormField(
                              controller: _performanceController,
                              keyboardType: TextInputType.number,
                              decoration: _decoration('0'),
                              onChanged: (_) => _recalculateOee(),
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
                            label: 'Quality (%)',
                            child: TextFormField(
                              controller: _qualityController,
                              keyboardType: TextInputType.number,
                              decoration: _decoration('0'),
                              onChanged: (_) => _recalculateOee(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'OEE (%)*',
                            subHint:
                                'OEE = Availability × Performance × Quality',
                            child: TextFormField(
                              controller: _oeeController,
                              keyboardType: TextInputType.number,
                              decoration: _decoration('0'),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Required'
                                  : null,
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
                            label: 'Sort Order',
                            child: DropdownButtonFormField<String>(
                              initialValue: _selectedSortOrder,
                              decoration: _decoration('Select Order'),
                              items: _sortOrders
                                  .map(
                                    (o) => DropdownMenuItem(
                                      value: o,
                                      child: Text(o),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (v) =>
                                  setState(() => _selectedSortOrder = v),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Cost Per kW*',
                            child: TextFormField(
                              controller: _costPerKwController,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              decoration: _decoration('0'),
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
                      label: 'Factory Type*',
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedFactoryType,
                        decoration: _decoration('Select Factory Type'),
                        items: _factoryTypes
                            .map(
                              (t) => DropdownMenuItem(value: t, child: Text(t)),
                            )
                            .toList(),
                        onChanged: (v) =>
                            setState(() => _selectedFactoryType = v),
                        validator: (v) => v == null ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Created By',
                      child: TextFormField(
                        controller: _createdByController,
                        readOnly: true,
                        decoration: _decoration(widget.currentUser),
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

  Widget _buildLabeledField({
    required String label,
    String? subHint,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextTheme.style(
            fontSize: 9.5,
            color: AppColors.submenuCardOpen,
          ),
        ),
        if (subHint != null) ...[
          const SizedBox(height: 2),
          Text(
            subHint,
            style: AppTextTheme.style(
              fontSize: 9.5,
              color: AppColors.submenuCardOpen,
            ),
          ),
        ],
        const SizedBox(height: 5),
        child,
      ],
    );
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextTheme.style(
        fontSize: 9.5,
        color: AppColors.submenuCardOpen,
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
