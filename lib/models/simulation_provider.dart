import 'package:flutter/material.dart';
import 'package:agrobiz_simulator/models/simulation_data.dart';
import 'package:agrobiz_simulator/utils/calculator.dart';

class SimulationProvider with ChangeNotifier {
  SimulationData _data = SimulationData();

  SimulationData get data => _data;

  void updateMachineCost(double value) {
    _data.machineCost = value;
    _calculate();
  }

  void updateRenovationCost(double value) {
    _data.renovationCost = value;
    _calculate();
  }

  void updatePermitCost(double value) {
    _data.permitCost = value;
    _calculate();
  }

  void updateRawMaterialCost(double value) {
    _data.rawMaterialCost = value;
    _calculate();
  }

  void updateLaborCost(double value) {
    _data.laborCost = value;
    _calculate();
  }

  void updateEnergyCost(double value) {
    _data.energyCost = value;
    _calculate();
  }

  void updatePackagingCost(double value) {
    _data.packagingCost = value;
    _calculate();
  }

  void updateOtherOpex(double value) {
    _data.otherOpex = value;
    _calculate();
  }

  void updateProductionCapacity(double value) {
    _data.productionCapacity = value;
    _calculate();
  }

  void updateSellingPrice(double value) {
    _data.sellingPrice = value;
    _calculate();
  }

  void _calculate() {
    _data = Calculator.calculate(_data);
    notifyListeners();
  }

  void reset() {
    _data.reset();
    notifyListeners();
  }
}
