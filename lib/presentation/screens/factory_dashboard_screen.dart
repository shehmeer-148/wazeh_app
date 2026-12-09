import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';
import '../widgets/shared_widgets/core_dashboard_app_bar.dart';
import '../widgets/factory_dashboard_widgets.dart';
import '../widgets/dashboard_chart_painters.dart';

class FactoryDashboardScreen extends StatefulWidget {
  const FactoryDashboardScreen({super.key, this.onOpenDrawer});

  static const routeName = '/dashboard';

  final VoidCallback? onOpenDrawer;

  @override
  State<FactoryDashboardScreen> createState() => _FactoryDashboardScreenState();
}

class _FactoryDashboardScreenState extends State<FactoryDashboardScreen> {
  String _selectedFactory = 'All Factories';
  String _selectedPeriod = 'Last Month';
  int _selectedKpiTab = 0; // 0 = Jobs KPI, 1 = Maintenance

  final List<String> _factories = [
    'All Factories',
    'Factory A - North',
    'Factory B - South',
  ];

  final List<String> _periods = [
    'Last Month',
    'This Week',
    'Last Quarter',
    'Year to Date',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildFilterHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const RepaintBoundary(
                    child: OeeSummaryCard(
                      oee: 59.68,
                      availability: 56.62,
                      performance: 97.24,
                      quality: 99.99,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const RepaintBoundary(child: DashboardKpiGrid()),
                  const SizedBox(height: 16),
                  RepaintBoundary(child: _buildJobsAndMaintenanceCard()),
                  const SizedBox(height: 16),
                  _buildSectionLabel('ANALYSIS REPORTS'),
                  const SizedBox(height: 8),
                  RepaintBoundary(child: _buildAnalysisReportGrid()),
                  const SizedBox(height: 16),
                  RepaintBoundary(child: _buildEnergyConsumptionCard()),
                  const SizedBox(height: 16),
                  RepaintBoundary(child: _buildAvailabilityCard()),
                  const SizedBox(height: 16),
                  RepaintBoundary(child: _buildProductiveTimeCard()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return CoreDashboardAppBar(
      title: 'Factory Dashboard',
      subtitle: 'Real-time overview of all factory',
      onOpenDrawer: widget.onOpenDrawer,
      userInitial: 'S',
    );
  }

  Widget _buildFilterHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildDropdownChip(
              label: 'VIEW FACTORY',
              value: _selectedFactory,
              items: _factories,
              onChanged: (val) => setState(() => _selectedFactory = val!),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildDropdownChip(
              label: 'PERIOD',
              value: _selectedPeriod,
              items: _periods,
              onChanged: (val) => setState(() => _selectedPeriod = val!),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownChip({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: Color(0xFF64748B),
              letterSpacing: 0.5,
            ),
          ),
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isDense: true,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF0F172A),
              ),
              items: items
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJobsAndMaintenanceCard() {
    final rows = _selectedKpiTab == 0
        ? [
            ('Total Jobs Planned', '19'),
            ('Total Delayed Jobs', '19'),
            ('Longest Planned Machines', 'M3'),
          ]
        : [
            ('Total Maintenance Jobs', '4'),
            ('Total Jobs in Progress', '1'),
            ('Maintenance Jobs Planned', '0'),
          ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                _buildSegmentTab('JOBS KPI', 0),
                _buildSegmentTab('MAINTENANCE', 1),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...rows.map(
            (row) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 7),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    row.$1,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF334155),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    row.$2,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentTab(String label, int index) {
    final isSelected = _selectedKpiTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedKpiTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF070B52) : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isSelected ? Colors.white : const Color(0xFF64748B),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnalysisReportGrid() {
    final buttons = [
      ('OEE', Icons.pie_chart_outline_rounded),
      ('Performance', Icons.trending_up_rounded),
      ('Downtime', Icons.timer_off_outlined),
      ('Rejection', Icons.cancel_outlined),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: buttons.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 3.1,
      ),
      itemBuilder: (context, index) {
        return ElevatedButton.icon(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.dashboardNavy,
            foregroundColor: AppColors.textWhite,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          icon: Icon(buttons[index].$2, size: 16, color: AppColors.textWhite),
          label: Text(
            buttons[index].$1,
            style: AppTextTheme.style(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textWhite,
            ),
          ),
        );
      },
    );
  }

  Widget _buildEnergyConsumptionCard() {
    final machines = [
      ('M4', 900.0),
      ('CD2', 780.0),
      ('CD1', 710.0),
      ('M2', 575.0),
      ('R2', 560.0),
      ('M3', 555.0),
      ('R1', 515.0),
      ('M1', 240.0),
      ('M10', 8.0),
      ('M9', 8.0),
      ('M11', 8.0),
    ];

    return _buildChartCard(
      title: 'Energy Consumption',
      subtitle: 'Hungry Machines — All Factories (kWh)',
      child: SizedBox(
        height: 190,
        child: CustomPaint(
          size: Size.infinite,
          painter: EnergyBarChartPainter(machines),
        ),
      ),
    );
  }

  Widget _buildAvailabilityCard() {
    return _buildChartCard(
      title: 'Availability',
      subtitle: 'Aggregated Run Hours LTM 220.43',
      child: SizedBox(
        height: 170,
        child: CustomPaint(
          size: Size.infinite,
          painter: AvailabilityAreaChartPainter(),
        ),
      ),
    );
  }

  Widget _buildProductiveTimeCard() {
    return _buildChartCard(
      title: 'Productive Time',
      subtitle: 'Time Breakdown vs Variance Target (Hours)',
      child: Column(
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 6,
            children: const [
              _LegendDot('Total / Subtotal', Color(0xFF7B8794)),
              _LegendDot('Planned Downtime', Color(0xFF00BCD4)),
              _LegendDot('On/Ahead of Target', Color(0xFF3E9C7C)),
              _LegendDot('Moderate Loss', Color(0xFFF59E0B)),
              _LegendDot('Significant Loss', Color(0xFFD92D20)),
            ],
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 580,
              height: 185,
              child: CustomPaint(painter: ProductiveTimeChartPainter()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartCard({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return RepaintBoundary(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFFD97706),
              ),
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.8,
        color: Color(0xFF64748B),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final String label;
  final Color color;
  const _LegendDot(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 10, color: Color(0xFF475569)),
        ),
      ],
    );
  }
}
