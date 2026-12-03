import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_theme.dart';
import '../../../domain/models/factory_area_model.dart';
import '../../widgets/factory_area_form_sheet.dart';

class FactoryAreaMasterScreen extends StatefulWidget {
  const FactoryAreaMasterScreen({super.key});

  static const routeName = '/master-data/factory-area';

  @override
  State<FactoryAreaMasterScreen> createState() =>
      _FactoryAreaMasterScreenState();
}

class _FactoryAreaMasterScreenState extends State<FactoryAreaMasterScreen> {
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

  final List<FactoryAreaModel> _areas = [
    const FactoryAreaModel(
      id: '1',
      factory: 'Wazah',
      areaName: 'gulberg3',
      networkId: 'NET-GLB-03',
      length: '120.00',
      width: '90.00',
    ),
    const FactoryAreaModel(
      id: '2',
      factory: 'test-desc',
      areaName: 'gulberg',
      networkId: 'NET-GLB-01',
      length: '',
      width: '',
    ),
  ];

  List<FactoryAreaModel> get _filteredAreas {
    if (_searchQuery.trim().isEmpty) return _areas;
    final q = _searchQuery.toLowerCase();
    return _areas
        .where(
          (a) =>
              a.areaName.toLowerCase().contains(q) ||
              a.factory.toLowerCase().contains(q) ||
              a.networkId.toLowerCase().contains(q),
        )
        .toList();
  }

  void _openAreaForm({FactoryAreaModel? existing}) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (ctx) => FactoryAreaFormSheet(
        existingArea: existing,
        factories: _factories,
        onSave: (saved) {
          setState(() {
            if (existing != null) {
              final idx = _areas.indexWhere((item) => item.id == existing.id);
              if (idx != -1) _areas[idx] = saved;
            } else {
              _areas.add(saved);
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColors.dashboardNavy,
              content: Text(
                existing != null
                    ? 'Updated area "${saved.areaName}"'
                    : 'Added area "${saved.areaName}"',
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

  void _confirmDeleteArea(FactoryAreaModel area) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.cardSurface,
        title: Text(
          'Delete Factory Area',
          style: AppTextTheme.style(
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          'Delete area "${area.areaName}" from "${area.factory}"?',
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
                _areas.removeWhere((item) => item.id == area.id);
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: AppColors.statusCritical,
                  content: Text('Deleted "${area.areaName}"'),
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
    final filtered = _filteredAreas;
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
              'Factory Area',
              style: AppTextTheme.style(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.textWhite,
              ),
            ),
            Text(
              'Master Data • Search by factory area',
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
                    (area) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildAreaCard(area),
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
                onPressed: () => _openAreaForm(),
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


  Widget _buildAreaCard(FactoryAreaModel area) {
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
                  Icons.location_on_outlined,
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
                      area.areaName,
                      style: AppTextTheme.style(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.submenuCardOpen,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Factory: ${area.factory}',
                      style: AppTextTheme.style(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.submenuCardOpen,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Edit Area',
                visualDensity: VisualDensity.compact,
                onPressed: () => _openAreaForm(existing: area),
                icon: const Icon(
                  Icons.edit_square,
                  color: AppColors.accentOrange,
                  size: 20,
                ),
              ),
              IconButton(
                tooltip: 'Delete Area',
                visualDensity: VisualDensity.compact,
                onPressed: () => _confirmDeleteArea(area),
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
              _buildMetaItem('Network ID', area.networkId),
              _buildMetaItem('Length', area.length.isEmpty ? '—' : area.length),
              _buildMetaItem('Width', area.width.isEmpty ? '—' : area.width),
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
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.submenuCardOpen,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextTheme.style(
              fontSize: 12,
              fontWeight: FontWeight.w600,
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
                  fontWeight: FontWeight.w600,
                  color: AppColors.submenuCardOpen,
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
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.submenuCardOpen,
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
            'No matching factory areas found',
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
// ADD / EDIT FACTORY AREA MODAL SHEET
// ============================================================================
