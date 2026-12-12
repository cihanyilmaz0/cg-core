import 'package:flutter/material.dart';

class MonthlyTrendItem {
  final int year;
  final int month;
  final String label;
  final int personnelCents;
  final int vehicleCents;
  final int generalCents;
  final int incomeCents;

  MonthlyTrendItem({
    required this.year,
    required this.month,
    required this.label,
    required this.personnelCents,
    required this.vehicleCents,
    required this.generalCents,
    this.incomeCents = 0,
  });

  int get totalCents => personnelCents + vehicleCents + generalCents;
  int get netProfitCents => incomeCents - totalCents;
}

class CategoryBreakdownItem {
  final String name;
  final int amountCents;
  final Color color;

  CategoryBreakdownItem({
    required this.name,
    required this.amountCents,
    required this.color,
  });
}

class EntityCostItem {
  final String id;
  final String title;
  final String subtitle;
  final int amountCents;

  EntityCostItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amountCents,
  });
}

class ReportSummaryModel {
  final int year;
  final int month;
  final int monthlyTotalCents;
  final int yearlyTotalCents;
  final int monthlyIncomeCents;
  final int yearlyIncomeCents;
  final int monthlyNetProfitCents;
  final int yearlyNetProfitCents;
  final double profitMarginPercent;
  final int monthlyPersonnelCents;
  final int monthlyVehicleCents;
  final int monthlyGeneralCents;
  final List<MonthlyTrendItem> monthlyTrends;
  final List<CategoryBreakdownItem> categoryBreakdown;
  final List<EntityCostItem> personnelCosts;
  final List<EntityCostItem> vehicleCosts;

  ReportSummaryModel({
    required this.year,
    required this.month,
    required this.monthlyTotalCents,
    required this.yearlyTotalCents,
    this.monthlyIncomeCents = 0,
    this.yearlyIncomeCents = 0,
    this.monthlyNetProfitCents = 0,
    this.yearlyNetProfitCents = 0,
    this.profitMarginPercent = 0.0,
    required this.monthlyPersonnelCents,
    required this.monthlyVehicleCents,
    required this.monthlyGeneralCents,
    required this.monthlyTrends,
    required this.categoryBreakdown,
    required this.personnelCosts,
    required this.vehicleCosts,
  });
}
