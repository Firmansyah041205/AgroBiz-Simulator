import 'package:agrobiz_simulator/models/simulation_data.dart';

class Calculator {
  static SimulationData calculate(SimulationData data) {
    // 1. Calculate Total Investment (CAPEX)
    double totalInvestment = data.machineCost + data.renovationCost + data.permitCost;

    // 2. Calculate Costs
    // Assumptions:
    // - Fixed Costs: Renovation + Permit (Amortized? usually investment, but for simple monthly BEP often treated differently)
    // - BUT according to TOR definition: "BEP: Titik di mana pendapatan sama dengan modal yang dikeluarkan (Balik Modal Operasional)."
    // - Common Simple Factory Model:
    //   Total Variable Cost (TVC) = (RawMaterial + Labor + Energy + Packaging + Other) * Capacity ?? 
    //   OR are the inputs ALREADY total monthly costs? 
    //   TOR says "Input OPEX... Harga Bahan Baku, Upah...". Usually these are Total Monthly Costs at that capacity.
    
    // Let's assume the Inputs are TOTAL MONTHLY costs at the Target Capacity.
    double totalMonthlyVariableCost = data.rawMaterialCost + data.laborCost + data.energyCost + data.packagingCost + data.otherOpex;
    
    // Total Revenue
    double totalRevenue = data.productionCapacity * data.sellingPrice;

    // 3. BEP Calculation
    // BEP Unit = Fixed Cost / (Price - Variable Cost per Unit)
    // However, we might treat CAPEX as the "Fixed Cost" to recover, OR we use monthly Fixed Costs.
    // TOR Definition: "Titik di mana pendapatan sama dengan modal yang dikeluarkan" -> This usually implies Break Even on Investment.
    // But then Output says "Estimasi Laba Bersih Bulanan".
    
    // Interpretation for this context (Simple KM/Student Project):
    // BEP (Unit) usually refers to Operational Break Even Point per Month if we have monthly fixed costs.
    // But here we have CAPEX (One time) and OPEX (Recurring).
    
    // Let's calculate:
    // Margin per unit = Price - (Total Variable Cost / Capacity)
    double variableCostPerUnit = data.productionCapacity > 0 ? totalMonthlyVariableCost / data.productionCapacity : 0;
    double marginPerUnit = data.sellingPrice - variableCostPerUnit;

    // BEP Unit (Operational) usually requires Fixed Operational Costs (Rent, Salaries of management).
    // If not provided, we might assume BEP here refers to "How many units to sell to cover the INVESTMENT?" -> BEP Investment.
    // OR BEP Operational where Fixed Cost is 0 (unlikely).
    // Let's assume standard formula: BEP = Fixed Cost / Contribution Margin.
    // If no monthly fixed cost is input (Labor is usually variable or fixed? In simple factory, Labor is often treated as OPEX/Variable).
    
    // Re-reading TOR: "Titik Impas (BEP), Estimasi Laba Bersih Bulanan, ROI"
    // Let's assume standard Gross Profit first.
    double grossProfit = totalRevenue - totalMonthlyVariableCost;
    
    // Net Profit (Monthly)
    // Without specific tax or depreciation, Net Profit ~= Gross Profit.
    double netProfit = grossProfit;

    // ROI = (Annual Profit / Total Investment) * 100%
    // Annual Profit = Net Profit * 12
    double annualProfit = netProfit * 12;
    double roi = totalInvestment > 0 ? (annualProfit / totalInvestment) * 100 : 0;

    // BEP (Titik Impas)
    // Often for these projects, BEP is "When do I get my money back?" (Time) OR "How much strictly to cover costs".
    // Let's calculate BEP Rupiah (Operational) if valid, otherwise BEP Investment (Time).
    // Given the fields "BEP Unit, BEP Rupiah", it strongly suggests Operational BEP.
    // IMPLICIT ASSUMPTION: Some of the OPEX might be Fixed, but usually "Raw Material, Packaging" are Variable. "Labor, Energy" can be mixed.
    // FOR SIMPLICITY in this Student Project:
    // We will treat ALL OPEX as Variable costs proportional to production, OR we treat them as Total Monthly Expenses to cover.
    // Let's stick to: Revenue must cover Total Monthly OPEX.
    // BEP Rupiah (Monthly) = Total Monthly OPEX (The point where Money In = Money Out).
    // BEP Unit (Monthly) = Total Monthly OPEX / Selling Price.
    // This is "Cashflow Breakeven" (ignoring CAPEX recovery).
    
    double bepRupiah = totalMonthlyVariableCost;
    double bepUnit = data.sellingPrice > 0 ? bepRupiah / data.sellingPrice : 0;

    // Update Data
    data.bepUnit = bepUnit;
    data.bepRupiah = bepRupiah;
    data.netProfit = netProfit;
    data.roi = roi;
    data.totalFixedCost = 0; // Not explicitly input
    data.totalVariableCost = totalMonthlyVariableCost;

    return data;
  }
}
