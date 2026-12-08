import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';
import '../../domain/models/operator_model.dart';

class OperatorFormSheet extends StatefulWidget {
  final OperatorModel? existingOperator;
  final List<String> departments;
  final List<String> factories;
  final ValueChanged<OperatorModel> onSave;

  const OperatorFormSheet({
    this.existingOperator,
    required this.departments,
    required this.factories,
    required this.onSave,
    super.key,
  });

  @override
  State<OperatorFormSheet> createState() => _OperatorFormSheetState();
}

class _OperatorFormSheetState extends State<OperatorFormSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _empIdController;
  late final TextEditingController _jobTitleController;
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;

  String? _selectedDepartment;
  String? _selectedFactory;
  String _selectedImageName = '';

  @override
  void initState() {
    super.initState();
    final op = widget.existingOperator;
    _empIdController = TextEditingController(text: op?.employeeId ?? '');
    _jobTitleController = TextEditingController(text: op?.jobTitle ?? '');
    _firstNameController = TextEditingController(text: op?.firstName ?? '');
    _lastNameController = TextEditingController(text: op?.lastName ?? '');
    _phoneController = TextEditingController(text: op?.phone ?? '');
    _emailController = TextEditingController(text: op?.email ?? '');
    _selectedDepartment = (widget.departments.contains(op?.department)) ? op?.department : null;
    _selectedFactory = (widget.factories.contains(op?.factory)) ? op?.factory : null;
    _selectedImageName = op?.imageName ?? '';
  }

  void _pickMockImage() {
    // Hook up `image_picker` or `file_picker` here in production.
    setState(() {
      _selectedImageName =
          'operator_${DateTime.now().millisecondsSinceEpoch % 1000}.png';
    });
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final model = OperatorModel(
      id:
          widget.existingOperator?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      employeeId: _empIdController.text.trim(),
      jobTitle: _jobTitleController.text.trim(),
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      department: _selectedDepartment!,
      factory: _selectedFactory!,
      phone: _phoneController.text.trim(),
      email: _emailController.text.trim(),
      imageName: _selectedImageName,
    );

    widget.onSave(model);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _empIdController.dispose();
    _jobTitleController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingOperator != null;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85,
        ),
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
                isEditing ? 'EDIT OPERATOR' : 'ADD OPERATOR',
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
                padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Employee ID*',
                            child: TextFormField(
                              controller: _empIdController,
                              decoration: _decoration('Enter Employee Id'),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Job Title*',
                            child: TextFormField(
                              controller: _jobTitleController,
                              decoration: _decoration('Enter Job Title'),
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
                            label: 'First Name*',
                            child: TextFormField(
                              controller: _firstNameController,
                              decoration: _decoration('Enter First Name'),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Last Name*',
                            child: TextFormField(
                              controller: _lastNameController,
                              decoration: _decoration('Enter Last Name'),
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
                            label: 'Department*',
                            child: DropdownButtonFormField<String>(
                              initialValue: _selectedDepartment,
                              isExpanded: true,
                              decoration: _decoration('Select Department'),
                              items: widget.departments
                                  .map(
                                    (d) => DropdownMenuItem(
                                      value: d,
                                      child: Text(d),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (v) =>
                                  setState(() => _selectedDepartment = v),
                              validator: (v) => v == null ? 'Required' : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Factory*',
                            child: DropdownButtonFormField<String>(
                              initialValue: _selectedFactory,
                              isExpanded: true,
                              decoration: _decoration('Select Factory'),
                              items: widget.factories
                                  .map(
                                    (f) => DropdownMenuItem(
                                      value: f,
                                      child: Text(f),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (v) =>
                                  setState(() => _selectedFactory = v),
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
                            label: 'Phone',
                            child: TextFormField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              decoration: _decoration('e.g. +92333-0292020'),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildLabeledField(
                            label: 'Email*',
                            child: TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: _decoration('e.g. john.di@rge.com'),
                              validator: (v) {
                                if (v == null || v.trim().isEmpty) {
                                  return 'Required';
                                }
                                if (!v.contains('@')) {
                                  return 'Invalid email';
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Upload Image',
                      style: AppTextTheme.style(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        OutlinedButton(
                          onPressed: _pickMockImage,
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.panelBackground,
                            foregroundColor: AppColors.textPrimary,
                            side: const BorderSide(
                              color: AppColors.borderSlate,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          child: Text(
                            'Choose File',
                            style: AppTextTheme.style(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _selectedImageName.isEmpty
                                ? 'No file chosen'
                                : _selectedImageName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextTheme.style(
                              fontSize: 12,
                              color: _selectedImageName.isEmpty
                                  ? AppColors.submenuCardOpen
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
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
    ),
  );
  }

  Widget _buildLabeledField({required String label, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextTheme.style(fontSize: 12, color: AppColors.textHint)),
        const SizedBox(height: 5),
        child,
      ],
    );
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextTheme.style(fontSize: 12, color: AppColors.textHint),
      filled: true,
      fillColor: AppColors.cardSurface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
