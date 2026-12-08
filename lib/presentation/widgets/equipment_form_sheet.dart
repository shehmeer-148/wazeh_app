import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';
import '../../domain/models/equipment_model.dart';

class EquipmentFormSheet extends StatefulWidget {
  final EquipmentModel? existingEquipment;
  final Map<String, List<String>> factoryGroupsMap;
  final ValueChanged<EquipmentModel> onSave;

  const EquipmentFormSheet({
    this.existingEquipment,
    required this.factoryGroupsMap,
    required this.onSave,
    super.key,
  });

  @override
  State<EquipmentFormSheet> createState() => _EquipmentFormSheetState();
}

class _EquipmentFormSheetState extends State<EquipmentFormSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _setupMinutesController;
  late final TextEditingController _makeController;
  late final TextEditingController _modelController;
  late final TextEditingController _yearController;
  late final TextEditingController _sortOrderController;
  late final TextEditingController _capacityController;
  late final TextEditingController _deviceIdController;

  String? _selectedEquipmentType;
  String? _selectedFactory;
  String? _selectedGroup;
  bool _energyMeterConnected = false;

  final List<String> _equipmentTypes = [
    'Injection Molding',
    'Extruder',
    'Blow Molding',
    'CNC Machine',
    'Packaging Line',
    'Assembly Station',
    'Testing Rig',
  ];

  @override
  void initState() {
    super.initState();
    final e = widget.existingEquipment;
    _nameController = TextEditingController(text: e?.equipmentName ?? '');
    _setupMinutesController = TextEditingController(
      text: e != null ? '${e.setupMinutes}' : '',
    );
    _makeController = TextEditingController(text: e?.make ?? '');
    _modelController = TextEditingController(text: e?.model ?? '');
    _yearController = TextEditingController(text: e?.year ?? '');
    _sortOrderController = TextEditingController(text: e?.sortOrder ?? '');
    _capacityController = TextEditingController(text: e?.capacityTonnage ?? '');
    _deviceIdController = TextEditingController(text: e?.deviceId ?? '');

    _selectedEquipmentType = (_equipmentTypes.contains(e?.equipmentType)) ? e?.equipmentType : null;
    _selectedFactory = (widget.factoryGroupsMap.containsKey(e?.factory)) ? e?.factory : null;
    _selectedGroup = (_availableGroupsForSelectedFactory.contains(e?.group)) ? e?.group : null;
    _energyMeterConnected = e?.energyMeterConnected ?? false;
  }

  List<String> get _availableGroupsForSelectedFactory {
    if (_selectedFactory == null) return [];
    return widget.factoryGroupsMap[_selectedFactory] ?? ['floor'];
  }

  Future<void> _pickYear() async {
    final currentYear = DateTime.now().year;
    final years = List.generate(30, (i) => (currentYear - i).toString());

    final chosen = await showDialog<String>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(
          'Select Manufacture Year',
          style: AppTextTheme.style(
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
        children: years
            .map(
              (y) => SimpleDialogOption(
                onPressed: () => Navigator.pop(ctx, y),
                child: Text(
                  y,
                  style: AppTextTheme.style(fontSize: 14),
                ),
              ),
            )
            .toList(),
      ),
    );
    if (chosen != null && mounted) {
      setState(() => _yearController.text = chosen);
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final model = EquipmentModel(
      id:
          widget.existingEquipment?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      equipmentName: _nameController.text.trim(),
      equipmentType: _selectedEquipmentType!,
      factory: _selectedFactory!,
      group: _selectedGroup!,
      setupMinutes: int.tryParse(_setupMinutesController.text.trim()) ?? 0,
      make: _makeController.text.trim(),
      model: _modelController.text.trim(),
      year: _yearController.text.trim(),
      sortOrder: _sortOrderController.text.trim(),
      capacityTonnage: _capacityController.text.trim(),
      deviceId: _deviceIdController.text.trim(),
      energyMeterConnected: _energyMeterConnected,
      runtime: widget.existingEquipment?.runtime ?? '0h 0m',
    );

    widget.onSave(model);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _setupMinutesController.dispose();
    _makeController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _sortOrderController.dispose();
    _capacityController.dispose();
    _deviceIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingEquipment != null;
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
              isEditing ? 'EDIT EQUIPMENT' : 'ADD EQUIPMENT',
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
                      label: 'Equipment Name*',
                      child: TextFormField(
                        controller: _nameController,
                        decoration: _decoration('Enter Equipment Name'),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Equipment Type*',
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedEquipmentType,
                        decoration: _decoration('Select Equipment Type'),
                        items: _equipmentTypes
                            .map(
                              (t) => DropdownMenuItem(value: t, child: Text(t)),
                            )
                            .toList(),
                        onChanged: (v) =>
                            setState(() => _selectedEquipmentType = v),
                        validator: (v) => v == null ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Factory*',
                            child: DropdownButtonFormField<String>(
                              initialValue: _selectedFactory,
                              isExpanded: true,
                              decoration: _decoration('Select Factory'),
                              items: widget.factoryGroupsMap.keys
                                  .map(
                                    (f) => DropdownMenuItem(
                                      value: f,
                                      child: Text(f),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (v) {
                                setState(() {
                                  _selectedFactory = v;
                                  _selectedGroup = null;
                                });
                              },
                              validator: (v) => v == null ? 'Required' : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Group*',
                            child: DropdownButtonFormField<String>(
                              initialValue: _selectedGroup,
                              isExpanded: true,
                              decoration: _decoration('Select Group'),
                              items: _availableGroupsForSelectedFactory
                                  .map(
                                    (g) => DropdownMenuItem(
                                      value: g,
                                      child: Text(g),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (v) =>
                                  setState(() => _selectedGroup = v),
                              validator: (v) => v == null ? 'Required' : null,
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
                            label: 'Setup Minutes*',
                            child: TextFormField(
                              controller: _setupMinutesController,
                              keyboardType: TextInputType.number,
                              decoration: _decoration('Enter Setup Minute'),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Make',
                            child: TextFormField(
                              controller: _makeController,
                              decoration: _decoration('Enter Make'),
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
                            label: 'Model',
                            child: TextFormField(
                              controller: _modelController,
                              decoration: _decoration('Enter machine model'),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Year',
                            child: TextFormField(
                              controller: _yearController,
                              readOnly: true,
                              onTap: _pickYear,
                              decoration: _decoration('Year').copyWith(
                                suffixIcon: const Icon(
                                  Icons.calendar_today_rounded,
                                  size: 16,
                                  color: AppColors.primaryNavy,
                                ),
                              ),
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
                            child: TextFormField(
                              controller: _sortOrderController,
                              keyboardType: TextInputType.number,
                              decoration: _decoration('Enter Sort Order'),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Capacity/Tonnage',
                            child: TextFormField(
                              controller: _capacityController,
                              decoration: _decoration('Enter Capacity'),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'Device ID*',
                      child: TextFormField(
                        controller: _deviceIdController,
                        decoration: _decoration('Enter Device ID'),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Material(
                      color: AppColors.cardSurface,
                      child: CheckboxListTile(
                        value: _energyMeterConnected,
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        activeColor: AppColors.primaryNavy,
                        title: Text(
                          'Energy Meter Connected',
                          style: AppTextTheme.style(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        onChanged: (val) => setState(
                          () => _energyMeterConnected = val ?? false,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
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
