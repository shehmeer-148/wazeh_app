import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_theme.dart';
import '../../../domain/models/equipment_model.dart';
import '../../widgets/equipment_form_sheet.dart';

class EquipmentsMasterScreen extends StatefulWidget {
  const EquipmentsMasterScreen({super.key});

  static const routeName = '/master-data/equipments';

  @override
  State<EquipmentsMasterScreen> createState() => _EquipmentsMasterScreenState();
}

class _EquipmentsMasterScreenState extends State<EquipmentsMasterScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _itemsPerPage = 10;
  int _currentPage = 0;

  final Map<String, List<String>> _factoryGroupsMap = {
    'Wazah': ['floor', 'Line A', 'Line B'],
    '123': ['floor'],
    'Wazah_pakistan': ['G1', 'G2'],
    'test': ['CAD_G'],
    'Wazah-mobile': ['Mobile-floor'],
  };

  final List<EquipmentModel> _equipments = [
    const EquipmentModel(
      id: '1',
      equipmentName: 'M1',
      equipmentType: 'Injection Molding',
      factory: 'Wazah',
      group: 'floor',
      setupMinutes: 15,
      make: 'Haitian',
      model: 'm2089',
      year: '2024',
      sortOrder: '1',
      capacityTonnage: '250T',
      deviceId: 'WAZ-S1-6464',
      energyMeterConnected: true,
      runtime: '142h 30m',
    ),
    const EquipmentModel(
      id: '2',
      equipmentName: 'M2',
      equipmentType: 'Injection Molding',
      factory: 'Wazah',
      group: 'floor',
      setupMinutes: 20,
      make: 'Engel',
      model: 'S234',
      year: '2023',
      sortOrder: '2',
      capacityTonnage: '320T',
      deviceId: 'WAZ-S1-6466',
      energyMeterConnected: true,
      runtime: '128h 15m',
    ),
    const EquipmentModel(
      id: '3',
      equipmentName: 'M3',
      equipmentType: 'Extruder',
      factory: 'Wazah',
      group: 'floor',
      setupMinutes: 30,
      make: 'KraussMaffei',
      model: 'S-23444',
      year: '2025',
      sortOrder: '31',
      capacityTonnage: '400T',
      deviceId: 'WAZ-S1-8907',
      energyMeterConnected: true,
      runtime: '96h 10m',
    ),
    const EquipmentModel(
      id: '4',
      equipmentName: 'M4',
      equipmentType: 'CNC Machine',
      factory: 'Wazah',
      group: 'floor',
      setupMinutes: 10,
      make: 'Haas',
      model: 'm-3456',
      year: '2024',
      sortOrder: '5',
      capacityTonnage: '180T',
      deviceId: 'WAZ-S1-8906',
      energyMeterConnected: true,
      runtime: '110h 45m',
    ),
    const EquipmentModel(
      id: '5',
      equipmentName: 'M9',
      equipmentType: 'Blow Molding',
      factory: 'Wazah',
      group: 'floor',
      setupMinutes: 25,
      model: '',
      sortOrder: '',
      deviceId: 'WAZ-S1-8901',
      energyMeterConnected: false,
      runtime: '0h 0m',
    ),
    const EquipmentModel(
      id: '6',
      equipmentName: 'M10',
      equipmentType: 'Injection Molding',
      factory: 'Wazah',
      group: 'floor',
      setupMinutes: 15,
      model: 'M67828',
      sortOrder: '27',
      deviceId: 'WAZ-S1-7291',
      energyMeterConnected: true,
      runtime: '84h 20m',
    ),
    const EquipmentModel(
      id: '7',
      equipmentName: 'M11',
      equipmentType: 'Packaging Line',
      factory: 'Wazah',
      group: 'floor',
      setupMinutes: 12,
      model: '',
      sortOrder: '33',
      deviceId: 'WAZ-S1-9120',
      energyMeterConnected: false,
      runtime: '64h 05m',
    ),
    const EquipmentModel(
      id: '8',
      equipmentName: 'd1',
      equipmentType: 'Injection Molding',
      factory: 'Wazah',
      group: 'floor',
      setupMinutes: 15,
      deviceId: 'WAZ-S1-2781',
      energyMeterConnected: true,
      runtime: '52h 10m',
    ),
    const EquipmentModel(
      id: '9',
      equipmentName: '544',
      equipmentType: 'Assembly Station',
      factory: 'Wazah',
      group: 'floor',
      setupMinutes: 10,
      deviceId: 'WAZ-S1-7661',
      energyMeterConnected: false,
      runtime: '18h 40m',
    ),
    const EquipmentModel(
      id: '10',
      equipmentName: 'yyy',
      equipmentType: 'Testing Rig',
      factory: 'Wazah',
      group: 'floor',
      setupMinutes: 5,
      deviceId: 'WAZ-S1-7777',
      energyMeterConnected: false,
      runtime: '12h 00m',
    ),
  ];

  List<EquipmentModel> get _filteredEquipments {
    if (_searchQuery.trim().isEmpty) return _equipments;
    final q = _searchQuery.toLowerCase();
    return _equipments
        .where(
          (e) =>
              e.equipmentName.toLowerCase().contains(q) ||
              e.deviceId.toLowerCase().contains(q) ||
              e.factory.toLowerCase().contains(q) ||
              e.group.toLowerCase().contains(q) ||
              e.model.toLowerCase().contains(q),
        )
        .toList();
  }

  void _openEquipmentForm({EquipmentModel? existing}) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (ctx) => EquipmentFormSheet(
        existingEquipment: existing,
        factoryGroupsMap: _factoryGroupsMap,
        onSave: (saved) {
          setState(() {
            if (existing != null) {
              final idx = _equipments.indexWhere(
                (item) => item.id == existing.id,
              );
              if (idx != -1) _equipments[idx] = saved;
            } else {
              _equipments.add(saved);
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColors.dashboardNavy,
              content: Text(
                existing != null
                    ? 'Updated equipment "${saved.equipmentName}"'
                    : 'Added equipment "${saved.equipmentName}"',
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

  void _confirmDeleteEquipment(EquipmentModel eq) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.cardSurface,
        title: Text(
          'Delete Equipment',
          style: AppTextTheme.style(
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          'Remove equipment "${eq.equipmentName}" (${eq.deviceId}) from the system?',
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
                _equipments.removeWhere((item) => item.id == eq.id);
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: AppColors.statusCritical,
                  content: Text('Deleted "${eq.equipmentName}"'),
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
    final filtered = _filteredEquipments;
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
              'Equipments',
              style: AppTextTheme.style(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.textWhite,
              ),
            ),
            Text(
              'Master Data • Search by equipment name/device id',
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
                    (eq) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildEquipmentCard(eq),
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
                onPressed: () => _openEquipmentForm(),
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


  Widget _buildEquipmentCard(EquipmentModel eq) {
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
                  Icons.precision_manufacturing_outlined,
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
                        Text(
                          eq.equipmentName,
                          style: AppTextTheme.style(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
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
                            eq.deviceId,
                            style: AppTextTheme.style(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryNavy,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Icon(
                          Icons.bolt_rounded,
                          size: 13,
                          color: eq.energyMeterConnected
                              ? AppColors.statusNormal
                              : AppColors.submenuCardOpen,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          eq.energyMeterConnected
                              ? 'Energy Meter Connected'
                              : 'No Energy Meter',
                          style: AppTextTheme.style(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: eq.energyMeterConnected
                                ? AppColors.statusNormal
                                : AppColors.submenuCardOpen,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Edit Equipment',
                visualDensity: VisualDensity.compact,
                onPressed: () => _openEquipmentForm(existing: eq),
                icon: const Icon(
                  Icons.edit_square,
                  color: AppColors.accentOrange,
                  size: 20,
                ),
              ),
              IconButton(
                tooltip: 'Delete Equipment',
                visualDensity: VisualDensity.compact,
                onPressed: () => _confirmDeleteEquipment(eq),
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
              _buildMetaItem('Factory', eq.factory),
              _buildMetaItem('Group', eq.group),
              _buildMetaItem('Model', eq.model.isEmpty ? '—' : eq.model),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _buildMetaItem('Setup Mins', '${eq.setupMinutes} min'),
              _buildMetaItem('Runtime', eq.runtime),
              _buildMetaItem(
                'Sort Order',
                eq.sortOrder.isEmpty ? '—' : eq.sortOrder,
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
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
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
            'No matching equipments found',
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
// ADD / EDIT EQUIPMENT MODAL SHEET
// ============================================================================
