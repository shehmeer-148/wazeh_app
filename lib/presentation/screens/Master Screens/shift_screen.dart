import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_theme.dart';
import '../../../domain/models/shift_model.dart';
import '../../widgets/shift_form_sheet.dart';

class ShiftsMasterScreen extends StatefulWidget {
  const ShiftsMasterScreen({super.key});

  static const routeName = '/master-data/shifts';

  @override
  State<ShiftsMasterScreen> createState() => _ShiftsMasterScreenState();
}

class _ShiftsMasterScreenState extends State<ShiftsMasterScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _itemsPerPage = 10;
  int _currentPage = 0;

  final List<String> _factories = [
    'Wazah',
    '123',
    'test-desc',
    'test',
    'Wazah_pakistan',
    'hh',
    'Wazah-mobile',
  ];

  final List<ShiftModel> _shifts = [
    const ShiftModel(
      id: '1',
      name: 'Morning Shift',
      factory: 'Wazah',
      beginTime: '06:00 AM',
      endTime: '02:00 PM',
      days: ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'],
      comments: 'Primary day production shift',
    ),
    const ShiftModel(
      id: '2',
      name: 'Evening Shift',
      factory: 'Wazah',
      beginTime: '02:00 PM',
      endTime: '10:00 PM',
      days: ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'],
      comments: 'Afternoon molding & assembly',
    ),
    const ShiftModel(
      id: '3',
      name: 'Night Shift',
      factory: 'Wazah_pakistan',
      beginTime: '10:00 PM',
      endTime: '06:00 AM',
      days: ['Mo', 'Tu', 'We', 'Th', 'Fr'],
      comments: 'Overnight automated batch run',
    ),
  ];

  List<ShiftModel> get _filteredShifts {
    if (_searchQuery.trim().isEmpty) return _shifts;
    final q = _searchQuery.toLowerCase();
    return _shifts
        .where(
          (s) =>
              s.name.toLowerCase().contains(q) ||
              s.factory.toLowerCase().contains(q) ||
              s.days.any((d) => d.toLowerCase().contains(q)),
        )
        .toList();
  }

  void _openShiftForm({ShiftModel? existing}) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (ctx) => ShiftFormSheet(
        existingShift: existing,
        factories: _factories,
        onSave: (saved) {
          setState(() {
            if (existing != null) {
              final idx = _shifts.indexWhere((item) => item.id == existing.id);
              if (idx != -1) _shifts[idx] = saved;
            } else {
              _shifts.add(saved);
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColors.dashboardNavy,
              content: Text(
                existing != null
                    ? 'Updated shift "${saved.name}"'
                    : 'Added shift "${saved.name}"',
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

  void _confirmDeleteShift(ShiftModel shift) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.cardSurface,
        title: Text(
          'Delete Shift',
          style: AppTextTheme.style(
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          'Are you sure you want to delete "${shift.name}" (${shift.factory})?',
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
                _shifts.removeWhere((item) => item.id == shift.id);
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: AppColors.statusCritical,
                  content: Text('Deleted "${shift.name}"'),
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
    final filtered = _filteredShifts;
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
              'Shifts',
              style: AppTextTheme.style(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.textWhite,
              ),
            ),
            Text(
              'Master Data • Search by shift name',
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
                  _buildEmptyState('No shifts configured yet')
                else
                  ...pageItems.map(
                    (shift) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildShiftCard(shift),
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
                onPressed: () => _openShiftForm(),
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


  Widget _buildShiftCard(ShiftModel shift) {
    const allDays = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];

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
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: AppColors.primaryNavy.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.schedule_rounded,
                  color: AppColors.primaryNavy,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      shift.name,
                      style: AppTextTheme.style(
                        fontSize: 11.5,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Factory: ${shift.factory}',
                      style: AppTextTheme.style(
                        fontSize: 11.5,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Edit Shift',
                visualDensity: VisualDensity.compact,
                onPressed: () => _openShiftForm(existing: shift),
                icon: const Icon(
                  Icons.edit_square,
                  color: AppColors.accentOrange,
                  size: 20,
                ),
              ),
              IconButton(
                tooltip: 'Delete Shift',
                visualDensity: VisualDensity.compact,
                onPressed: () => _confirmDeleteShift(shift),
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
              Expanded(child: _buildMetaItem('Begin Time', shift.beginTime)),
              Expanded(child: _buildMetaItem('End Time', shift.endTime)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Active Days',
            style: AppTextTheme.style(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: AppColors.submenuCardOpen,
            ),
          ),
          const SizedBox(height: 5),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: allDays.map((day) {
              final active = shift.days.contains(day);
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: active
                      ? AppColors.statusNormal
                      : AppColors.panelBackground,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  day,
                  style: AppTextTheme.style(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: active
                        ? AppColors.textWhite
                        : AppColors.submenuCardOpen,
                  ),
                ),
              );
            }).toList(),
          ),
          if (shift.comments.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              shift.comments,
              style: AppTextTheme.style(
                fontSize: 11.5,
                color: AppColors.textPrimary,
              ),
            ),
          ],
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
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTextTheme.style(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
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
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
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
                  fontWeight: FontWeight.w700,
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

  Widget _buildEmptyState(String msg) {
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
            Icons.event_busy_rounded,
            size: 36,
            color: AppColors.submenuCardOpen,
          ),
          const SizedBox(height: 8),
          Text(
            msg,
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
// ADD / EDIT SHIFT MODAL SHEET
// ============================================================================
