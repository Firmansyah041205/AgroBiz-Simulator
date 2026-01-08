class SimulationData {
  // CAPEX Inputs
  double machineCost;
  double renovationCost;
  double permitCost;

  // OPEX Inputs (Monthly)
  double rawMaterialCost;
  double laborCost;
  double energyCost;
  double packagingCost;
  double otherOpex;

  // Production Targets
  double productionCapacity; // Units per month
  double sellingPrice; // Price per unit
  
  // Calculated Results
  double bepUnit;
  double bepRupiah;
  double netProfit;
  double roi;
  double totalFixedCost;
  double totalVariableCost;

  SimulationData({
    this.machineCost = 0,
    this.renovationCost = 0,
    this.permitCost = 0,
    this.rawMaterialCost = 0,
    this.laborCost = 0,
    this.energyCost = 0,
    this.packagingCost = 0,
    this.otherOpex = 0,
    this.productionCapacity = 0,
    this.sellingPrice = 0,
    this.bepUnit = 0,
    this.bepRupiah = 0,
    this.netProfit = 0,
    this.roi = 0,
    this.totalFixedCost = 0,
    this.totalVariableCost = 0,
  });

  // Helper to reset data
  void reset() {
    machineCost = 0;
    renovationCost = 0;
    permitCost = 0;
    rawMaterialCost = 0;
    laborCost = 0;
    energyCost = 0;
    packagingCost = 0;
    otherOpex = 0;
    productionCapacity = 0;
    sellingPrice = 0;
    bepUnit = 0;
    bepRupiah = 0;
    netProfit = 0;
    roi = 0;
    totalFixedCost = 0;
    totalVariableCost = 0;
  }
}
