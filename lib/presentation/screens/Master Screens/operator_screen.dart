import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_theme.dart';
import '../../../domain/models/operator_model.dart';
import '../../widgets/operator_form_sheet.dart';

class OperatorsMasterScreen extends StatefulWidget {
  const OperatorsMasterScreen({super.key});

  static const routeName = '/master-data/operators';

  @override
  State<OperatorsMasterScreen> createState() => _OperatorsMasterScreenState();
}

class _OperatorsMasterScreenState extends State<OperatorsMasterScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _itemsPerPage = 10;
  int _currentPage = 0;

  final List<String> _departments = [
    'Admin',
    'Production',
    'Maintenance',
    'Quality Assurance',
    'Logistics',
  ];

  final List<String> _factories = [
    'Wazah',
    '123',
    'test-desc',
    'test',
    'Wazah_pakistan',
    'hh',
    'Wazah-mobile',
  ];

  final List<OperatorModel> _operators = [
    const OperatorModel(
      id: '1',
      employeeId: 'Emp_002',
      jobTitle: 'HR',
      firstName: 'Maria',
      lastName: 'John',
      department: 'Admin',
      factory: '123',
      phone: '+923336789123',
      email: 'mariajohn@gmail.com',
    ),
    const OperatorModel(
      id: '2',
      employeeId: 'Emp_003',
      jobTitle: 'Line Supervisor',
      firstName: 'Baria',
      lastName: 'Khan',
      department: 'Production',
      factory: 'test',
      phone: '+923001122334',
      email: 'baria@gmail.com',
    ),
    const OperatorModel(
      id: '3',
      employeeId: 'Emp_001',
      jobTitle: 'Machine Operator',
      firstName: 'Tst',
      lastName: 'Anseal',
      department: 'Production',
      factory: 'Wazah',
      phone: '+923214455667',
      email: 'tstanseal@gmail.com',
    ),
    const OperatorModel(
      id: '4',
      employeeId: 'Emp_019',
      jobTitle: 'IoT Technician',
      firstName: 'Bilal',
      lastName: 'Ahmed',
      department: 'Maintenance',
      factory: 'Wazah',
      phone: '+923019876543',
      email: 'bilal@amsiot.com',
    ),
  ];

  List<OperatorModel> get _filteredOperators {
    if (_searchQuery.trim().isEmpty) return _operators;
    final q = _searchQuery.toLowerCase();
    return _operators
        .where(
          (op) =>
              op.employeeId.toLowerCase().contains(q) ||
              op.fullName.toLowerCase().contains(q) ||
              op.jobTitle.toLowerCase().contains(q) ||
              op.department.toLowerCase().contains(q) ||
              op.factory.toLowerCase().contains(q) ||
              op.email.toLowerCase().contains(q),
        )
        .toList();
  }

  void _openOperatorForm({OperatorModel? existing}) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (ctx) => OperatorFormSheet(
        existingOperator: existing,
        departments: _departments,
        factories: _factories,
        onSave: (saved) {
          setState(() {
            if (existing != null) {
              final idx = _operators.indexWhere(
                (item) => item.id == existing.id,
              );
              if (idx != -1) _operators[idx] = saved;
            } else {
              _operators.add(saved);
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColors.dashboardNavy,
              content: Text(
                existing != null
                    ? 'Updated operator "${saved.fullName}"'
                    : 'Added operator "${saved.fullName}"',
                style: AppTextTheme.style(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textWhite,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _confirmDeleteOperator(OperatorModel op) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.cardSurface,
        title: Text(
          'Delete Operator',
          style: AppTextTheme.style(
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          'Remove operator "${op.fullName}" (${op.employeeId})?',
          style: AppTextTheme.style(
            fontSize: 13,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'Cancel',
              style: AppTextTheme.style(color: AppColors.textPrimary),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentOrange,
              foregroundColor: AppColors.textWhite,
            ),
            onPressed: () {
              setState(() {
                _operators.removeWhere((item) => item.id == op.id);
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: AppColors.statusCritical,
                  content: Text('Deleted "${op.fullName}"'),
                ),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredOperators;
    final start = (_currentPage * _itemsPerPage).clamp(0, filtered.length);
    final end = (start + _itemsPerPage).clamp(0, filtered.length);
    final pageItems = filtered.sublist(start, end);

    return Scaffold(
      backgroundColor: AppColors.panelBackground,
      appBar: AppBar(
        backgroundColor: AppColors.dashboardNavy,
        foregroundColor: AppColors.textWhite,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Operators',
              style: AppTextTheme.style(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.textWhite,
              ),
            ),
            Text(
              'Master Data • Search by operator Id/ Name',
              style: AppTextTheme.style(
                fontSize: 11,
                color: AppColors.textWhite70,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              children: [
                Text(
                  'Shehmeer',
                  style: AppTextTheme.style(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.accentOrange,
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  radius: 14,
                  backgroundColor: AppColors.accentOrange,
                  child: Text(
                    'S',
                    style: AppTextTheme.style(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textWhite,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchAndAddBar(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 20),
              children: [
                const SizedBox(height: 10),
                if (pageItems.isEmpty)
                  _buildEmptyState()
                else
                  ...pageItems.map(
                    (op) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildOperatorCard(op),
                    ),
                  ),
                const SizedBox(height: 6),
                _buildPaginationBar(filtered.length, start, end),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndAddBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: const BoxDecoration(
        color: AppColors.cardSurface,
        border: Border(bottom: BorderSide(color: AppColors.borderMuted)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 8,
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                  _currentPage = 0;
                });
              },
              style: AppTextTheme.style(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              decoration: InputDecoration(
                isDense: true,
                hintText: 'Search...',
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: AppColors.textPrimary,
                  size: 20,
                ),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                            _currentPage = 0;
                          });
                        },
                      )
                    : null,
                filled: true,
                fillColor: AppColors.panelBackground,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 40,
              child: ElevatedButton(
                onPressed: () => _openOperatorForm(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.dashboardNavy,
                  foregroundColor: AppColors.textWhite,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.add_rounded,
                      size: 18,
                      color: AppColors.textWhite,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Add',
                      style: AppTextTheme.style(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textWhite,
                      ),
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


  Widget _buildOperatorCard(OperatorModel op) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderMuted),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.primaryNavy.withValues(alpha: 0.1),
                child: const Icon(
                  Icons.engineering_outlined,
                  color: AppColors.primaryNavy,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            op.fullName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextTheme.style(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.panelBackground,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            op.employeeId,
                            style: AppTextTheme.style(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryNavy,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${op.jobTitle} • ${op.department}',
                      style: AppTextTheme.style(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Edit Operator',
                visualDensity: VisualDensity.compact,
                onPressed: () => _openOperatorForm(existing: op),
                icon: const Icon(
                  Icons.edit_square,
                  color: AppColors.accentOrange,
                  size: 20,
                ),
              ),
              IconButton(
                tooltip: 'Delete Operator',
                visualDensity: VisualDensity.compact,
                onPressed: () => _confirmDeleteOperator(op),
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.accentOrange,
                  size: 20,
                ),
              ),
            ],
          ),
          const Divider(height: 18, color: AppColors.dividerSubtle),
          Row(
            children: [
              Expanded(child: _buildMetaItem('Factory', op.factory)),
              Expanded(
                child: _buildMetaItem(
                  'Phone',
                  op.phone.isEmpty ? '—' : op.phone,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildMetaItem('Email', op.email),
        ],
      ),
    );
  }

  Widget _buildMetaItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextTheme.style(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: AppColors.submenuCardOpen,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextTheme.style(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: AppColors.submenuCardOpen,
          ),
        ),
      ],
    );
  }

  Widget _buildPaginationBar(int total, int start, int end) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderMuted),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                'Items per page:',
                style: AppTextTheme.style(
                  fontSize: 11.5,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 8),
              DropdownButton<int>(
                value: _itemsPerPage,
                isDense: true,
                underline: const SizedBox.shrink(),
                style: AppTextTheme.style(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
                items: [5, 10, 20]
                    .map((n) => DropdownMenuItem(value: n, child: Text('$n')))
                    .toList(),
                onChanged: (val) {
                  if (val != null) {
                    setState(() {
                      _itemsPerPage = val;
                      _currentPage = 0;
                    });
                  }
                },
              ),
            ],
          ),
          Row(
            children: [
              Text(
                total == 0 ? '0 of 0' : '${start + 1} - $end of $total',
                style: AppTextTheme.style(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: _currentPage > 0
                    ? () => setState(() => _currentPage--)
                    : null,
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: end < total
                    ? () => setState(() => _currentPage++)
                    : null,
                icon: const Icon(Icons.chevron_right_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderMuted),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.search_off_rounded,
            size: 36,
            color: AppColors.submenuCardOpen,
          ),
          const SizedBox(height: 8),
          Text(
            'No matching operators found',
            style: AppTextTheme.style(
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// ADD / EDIT OPERATOR MODAL SHEET
// ============================================================================
