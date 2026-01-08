import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:agrobiz_simulator/models/simulation_provider.dart';
import 'package:agrobiz_simulator/widgets/input_section.dart';
import 'package:agrobiz_simulator/widgets/result_card.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F2), // Softer Mint/Grey
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.eco, color: Colors.white),
            const SizedBox(width: 10),
            Text(
              "AgroBiz Simulator",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1B5E20),
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Reset Simulasi',
            onPressed: () {
              context.read<SimulationProvider>().reset();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Simulasi di-reset ke awal"),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Color(0xFF1B5E20),
                ),
              );
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 900) {
                // Desktop/Web View
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 5,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                        child: _buildInputColumn(context),
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Container(
                        margin: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.all(32),
                            child: _buildResultColumn(context),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              } else {
                // Mobile View
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                       // Animated Summary Header
                      _buildSummaryHeader(context),
                      const SizedBox(height: 24),
                      _buildInputColumn(context),
                      const SizedBox(height: 48),
                      // Detail Charts bottom
                      Container(
                        padding: const EdgeInsets.all(24),
                         decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                             BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0,4))
                          ]
                        ),
                        child: _buildResultColumn(context, simple: true),
                      ),
                      const SizedBox(height: 50),
                    ],
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
  
  // New Header for Mobile to show immediate feedback
  Widget _buildSummaryHeader(BuildContext context) {
    var data = context.watch<SimulationProvider>().data;
    final currencyFormat = NumberFormat.compactCurrency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 1);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF43A047)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
           BoxShadow(
              color: Color(0xFF1B5E20).withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, 8),
            ),
        ]
      ),
      child: Column(
        children: [
          Text("Estimasi Net Profit (Bulan)", style: GoogleFonts.inter(color: Colors.white70)),
          const SizedBox(height: 8),
          Text(currencyFormat.format(data.netProfit), style: GoogleFonts.poppins(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
             children: [
               _headerStat("ROI", "${data.roi.toStringAsFixed(1)}%"),
               Container(width: 1, height: 30, color: Colors.white30),
               _headerStat("BEP Unit", "${data.bepUnit.toStringAsFixed(0)}"),
             ],
          )
        ],
      ),
    );
  }
  
  Widget _headerStat(String label, String value) {
    return Column(
      children: [
        Text(label, style: GoogleFonts.inter(color: Colors.white70, fontSize: 12)),
        Text(value, style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }

  Widget _buildInputColumn(BuildContext context) {
    var provider = context.watch<SimulationProvider>();
    var data = provider.data;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Parameter Input", style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600, color: Color(0xFF2E7D32))),
        const SizedBox(height: 16),
        _animatedInputCard(
          delay: 0,
          child: InputSection(
            title: "1. Modal Awal (CAPEX)",
            children: [
              InputField(
                label: "Harga Mesin",
                value: data.machineCost,
                onChanged: provider.updateMachineCost,
                max: 500000000,
              ),
              InputField(
                label: "Renovasi Bangunan",
                value: data.renovationCost,
                onChanged: provider.updateRenovationCost,
                max: 200000000,
              ),
              InputField(
                label: "Perizinan",
                value: data.permitCost,
                onChanged: provider.updatePermitCost,
                max: 50000000,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _animatedInputCard(
          delay: 100,
          child: InputSection(
            title: "2. Biaya Operasional (OPEX Bulanan)",
            children: [
              InputField(
                label: "Bahan Baku",
                value: data.rawMaterialCost,
                onChanged: provider.updateRawMaterialCost,
                max: 100000000,
              ),
              InputField(
                label: "Tenaga Kerja",
                value: data.laborCost,
                onChanged: provider.updateLaborCost,
                max: 50000000,
              ),
              InputField(
                label: "Listrik & Energi",
                value: data.energyCost,
                onChanged: provider.updateEnergyCost,
                max: 20000000,
              ),
              InputField(
                label: "Kemasan",
                value: data.packagingCost,
                onChanged: provider.updatePackagingCost,
                max: 20000000,
              ),
              InputField(
                label: "Lain-lain",
                value: data.otherOpex,
                onChanged: provider.updateOtherOpex,
                max: 10000000,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _animatedInputCard(
          delay: 200,
          child: InputSection(
            title: "3. Target Produksi",
            children: [
              InputField(
                label: "Kapasitas Produksi (Unit/Bulan)",
                value: data.productionCapacity,
                onChanged: provider.updateProductionCapacity,
                max: 100000,
                isCurrency: false,
              ),
              InputField(
                label: "Harga Jual (per Unit)",
                value: data.sellingPrice,
                onChanged: provider.updateSellingPrice,
                max: 500000,
              ),
            ],
          ),
        ),
      ],
    );
  }
  
  Widget _animatedInputCard({required int delay, required Widget child}) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: 600),
      curve: Curves.easeOut,
      builder: (context, double value, _) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - value)),
            child: Card(
              elevation: 4,
              shadowColor: Colors.black12,
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildResultColumn(BuildContext context, {bool simple = false}) {
    var data = context.watch<SimulationProvider>().data;
    final currencyFormat = NumberFormat.compactCurrency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 1);
    final fullCurrencyFormat = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!simple)
        Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: Text(
            "Analisis Kelayakan",
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1B5E20),
            ),
          ),
        ),
        
        if (!simple) // On mobile, these are in header
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          childAspectRatio: 1.4, // Adjusted for new card content
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
             ResultCard(
               title: "Net Profit",
               value: currencyFormat.format(data.netProfit),
               subtitle: "per Bulan",
               icon: Icons.monetization_on_rounded,
               color: data.netProfit >= 0 ? const Color(0xFF43A047) : const Color(0xFFE53935), // Green : Red
             ),
             ResultCard(
               title: "ROI",
               value: "${data.roi.toStringAsFixed(1)}%",
               subtitle: "Return on Investment",
               icon: Icons.trending_up_rounded,
               color: const Color(0xFF1E88E5), // Blue
               isCurrency: false,
             ),
             ResultCard(
               title: "BEP (Omzet)",
               value: currencyFormat.format(data.bepRupiah),
               subtitle: "Titik Impas Rupiah",
               icon: Icons.store_rounded,
               color: const Color(0xFFFB8C00), // Orange
             ),
              ResultCard(
               title: "BEP (Unit)",
               value: "${data.bepUnit.toStringAsFixed(0)}",
               subtitle: "Unit Terjual",
               icon: Icons.inventory_2_rounded,
               color: const Color(0xFF8E24AA), // Purple
               isCurrency: false,
             ),
          ],
        ),

        if (!simple) const SizedBox(height: 32),
        
        Text(
          "Distribusi Biaya Operasional",
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        if (simple)
           Text("Proporsi pengeluaran bulanan", style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),

        const SizedBox(height: 24),
        
        AspectRatio(
          aspectRatio: 1.3,
          child: PieChart(
            PieChartData(
              sectionsSpace: 4,
              centerSpaceRadius: 40,
              sections: _getSections(data),
            ),
          ),
        ),
        const SizedBox(height: 16),
        _buildLegend(data),
      ],
    );
  }

  List<PieChartSectionData> _getSections(data) {
    if (data.totalVariableCost == 0) {
      return [PieChartSectionData(color: Colors.grey[200], value: 100, title: '', radius: 40)];
    }
    
    // Helper to make section
    PieChartSectionData makeSection(Color color, double val, String title) {
      final isLarge = val / data.totalVariableCost > 0.2; // if > 20%, make it pop
      return PieChartSectionData(
        color: color,
        value: val,
        title: '${(val/data.totalVariableCost * 100).toStringAsFixed(0)}%',
        radius: isLarge ? 60 : 50,
        titleStyle: GoogleFonts.inter(
          fontSize: isLarge ? 14 : 12, 
          fontWeight: FontWeight.bold, 
          color: Colors.white
        ),
        badgeWidget: isLarge ? _Badge(title, color) : null,
        badgePositionPercentageOffset: .98,
      );
    }

    return [
      makeSection(const Color(0xFF1E88E5), data.rawMaterialCost, "Bahan"),
      makeSection(const Color(0xFFE53935), data.laborCost, "Gaji"),
      makeSection(const Color(0xFFFB8C00), data.energyCost, "Energi"),
      makeSection(const Color(0xFF8E24AA), data.packagingCost, "Pack"),
      makeSection(const Color(0xFF00897B), data.otherOpex, "Lain"),
    ];
  }

  Widget _buildLegend(data) {
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: [
        _legendItem(const Color(0xFF1E88E5), "Bahan Baku"),
        _legendItem(const Color(0xFFE53935), "Tenaga Kerja"),
        _legendItem(const Color(0xFFFB8C00), "Energi"),
        _legendItem(const Color(0xFF8E24AA), "Kemasan"),
        _legendItem(const Color(0xFF00897B), "Lain-lain"),
      ],
    );
  }

  Widget _legendItem(Color color, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(text, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final Color color;

  const _Badge(this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Icon(Icons.check, size: 10, color: color), // Placeholder or specific icon
    );
  }
}
