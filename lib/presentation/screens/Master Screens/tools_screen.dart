import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_theme.dart';
import '../../../domain/models/tool_model.dart';
import '../../widgets/tool_form_sheet.dart';

class ToolsMasterScreen extends StatefulWidget {
  const ToolsMasterScreen({super.key});

  static const routeName = '/master-data/tools';

  @override
  State<ToolsMasterScreen> createState() => _ToolsMasterScreenState();
}

class _ToolsMasterScreenState extends State<ToolsMasterScreen> {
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

  final List<ToolModel> _tools = [
    const ToolModel(
      id: '1',
      toolName: 'chair_alpha',
      factory: 'Wazah',
      description: 'Quality A Chair manufacturing',
      toolWeightKg: 1.45,
      toolCavity: 4,
      measurementUnit: 'kg',
      costedUnitTime: 18.5,
      location: 'Bay 1 - Mold Rack A',
      customer: 'Apex Seating',
      runnerWeight: 0.12,
      toolShots: 42150,
      toolLifetimeMaxShots: 500000,
      manufacturingDate: '2025-04-12',
    ),
    const ToolModel(
      id: '2',
      toolName: 'mouse_alpha',
      factory: 'Wazah',
      description: 'Quality A Mouse manufacturing',
      toolWeightKg: 0.32,
      toolCavity: 8,
      measurementUnit: 'kg',
      costedUnitTime: 11.2,
      location: 'Bay 2 - Mold Rack C',
      customer: 'Kinetix Peripherals',
      runnerWeight: 0.05,
      toolShots: 118900,
      toolLifetimeMaxShots: 1000000,
      manufacturingDate: '2024-11-03',
    ),
    const ToolModel(
      id: '3',
      toolName: 'switch',
      factory: 'Wazah',
      description: '',
      toolWeightKg: 0.18,
      toolCavity: 16,
      measurementUnit: 'kg',
      costedUnitTime: 8.0,
      toolShots: 64200,
      toolLifetimeMaxShots: 750000,
    ),
    const ToolModel(
      id: '4',
      toolName: 'AC_panel',
      factory: 'Wazah',
      description: 'Ac panel',
      toolWeightKg: 2.10,
      toolCavity: 2,
      measurementUnit: 'Kg',
      costedUnitTime: 24.0,
      toolShots: 19400,
      toolLifetimeMaxShots: 300000,
    ),
    const ToolModel(
      id: '5',
      toolName: 'mou11',
      factory: '123',
      description: 'Example',
      toolWeightKg: 0.45,
      toolCavity: 4,
      measurementUnit: 'parts',
      costedUnitTime: 14.0,
    ),
    const ToolModel(
      id: '6',
      toolName: '1122',
      factory: '123',
      description: 'Example',
      toolWeightKg: 1.20,
      toolCavity: 2,
      measurementUnit: 'Meter',
      costedUnitTime: 16.5,
    ),
  ];

  List<ToolModel> get _filteredTools {
    if (_searchQuery.trim().isEmpty) return _tools;
    final q = _searchQuery.toLowerCase();
    return _tools
        .where(
          (t) =>
              t.toolName.toLowerCase().contains(q) ||
              t.factory.toLowerCase().contains(q) ||
              t.description.toLowerCase().contains(q) ||
              t.customer.toLowerCase().contains(q),
        )
        .toList();
  }

  void _openToolForm({ToolModel? existing}) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (ctx) => ToolFormSheet(
        existingTool: existing,
        factories: _factories,
        onSave: (saved) {
          setState(() {
            if (existing != null) {
              final idx = _tools.indexWhere((item) => item.id == existing.id);
              if (idx != -1) _tools[idx] = saved;
            } else {
              _tools.add(saved);
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColors.dashboardNavy,
              content: Text(
                existing != null
                    ? 'Updated tool "${saved.toolName}"'
                    : 'Added tool "${saved.toolName}"',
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

  void _confirmDeleteTool(ToolModel tool) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.cardSurface,
        title: Text(
          'Delete Tool',
          style: AppTextTheme.style(
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          'Are you sure you want to delete tool "${tool.toolName}"?',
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
                _tools.removeWhere((item) => item.id == tool.id);
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: AppColors.statusCritical,
                  content: Text('Deleted "${tool.toolName}"'),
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
    final filtered = _filteredTools;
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
              'Tools',
              style: AppTextTheme.style(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.textWhite,
              ),
            ),
            Text(
              'Master Data • Search by Tool Name/Factory',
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
                    (tool) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildToolCard(tool),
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
                onPressed: () => _openToolForm(),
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

  Widget _buildToolCard(ToolModel tool) {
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
                  Icons.build_outlined,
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
                      tool.toolName,
                      style: AppTextTheme.style(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      tool.description.isEmpty
                          ? 'No description provided'
                          : tool.description,
                      style: AppTextTheme.style(
                        color: tool.description.isEmpty
                            ? AppColors.submenuCardOpen
                            : AppColors.textPrimary,
                        fontSize: 12,
                        fontStyle: tool.description.isEmpty
                            ? FontStyle.italic
                            : FontStyle.normal,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Edit Tool',
                visualDensity: VisualDensity.compact,
                onPressed: () => _openToolForm(existing: tool),
                icon: const Icon(
                  Icons.edit_square,
                  color: AppColors.accentOrange,
                  size: 20,
                ),
              ),
              IconButton(
                tooltip: 'Delete Tool',
                visualDensity: VisualDensity.compact,
                onPressed: () => _confirmDeleteTool(tool),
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
              _buildMetaItem('Factory', tool.factory),
              _buildMetaItem('Cavity', '${tool.toolCavity}'),
              _buildMetaItem('Weight (Kg)', '${tool.toolWeightKg}'),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _buildMetaItem('Costed Unit Time', '${tool.costedUnitTime}s'),
              _buildMetaItem('Unit', tool.measurementUnit),
              _buildMetaItem(
                'Shots',
                tool.toolLifetimeMaxShots > 0
                    ? '${tool.toolShots}/${tool.toolLifetimeMaxShots}'
                    : '${tool.toolShots}',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetaItem(String label, String value) {
    return Expanded(
      child: Column(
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
      ),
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
            'No matching tools found',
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
// ADD / EDIT TOOL MODAL SHEET
// ============================================================================
