import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_theme.dart';

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  bool _showHighRisk = false; // Toggle state

  // Dummy data for Sprint 1 UI
  final List<Map<String, dynamic>> _allTransactions = [
    {
      "title": "Indian Oil Station",
      "category": "Fuel",
      "amount": 2500,
      "co2": 57.5,
      "date": "Today, 10:30 AM",
      "icon": FontAwesomeIcons.gasPump,
      "color": Colors.orange,
      "isHighRisk": true,
    },
    {
      "title": "Zomato Delivery",
      "category": "Food & Dining",
      "amount": 450,
      "co2": 2.2,
      "date": "Yesterday, 8:15 PM",
      "icon": FontAwesomeIcons.utensils,
      "color": Colors.redAccent,
      "isHighRisk": false,
    },
    {
      "title": "IndiGo Flight (DEL-BOM)",
      "category": "Travel",
      "amount": 6500,
      "co2": 120.0,
      "date": "Feb 20, 6:00 PM",
      "icon": FontAwesomeIcons.plane,
      "color": Colors.blue,
      "isHighRisk": true,
    },
    {
      "title": "H&M Shopping",
      "category": "Shopping",
      "amount": 3200,
      "co2": 15.4,
      "date": "Feb 18, 2:00 PM",
      "icon": FontAwesomeIcons.bagShopping,
      "color": Colors.purple,
      "isHighRisk": false,
    },
    {
      "title": "Electricity Board",
      "category": "Utility",
      "amount": 1800,
      "co2": 45.0,
      "date": "Feb 15, 9:00 AM",
      "icon": FontAwesomeIcons.bolt,
      "color": Colors.yellow.shade700,
      "isHighRisk": true,
    },
    {
      "title": "Starbucks Coffee",
      "category": "Food & Dining",
      "amount": 350,
      "co2": 1.5,
      "date": "Feb 14, 4:30 PM",
      "icon": FontAwesomeIcons.mugHot,
      "color": Colors.brown,
      "isHighRisk": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Filter the list dynamically based on the toggle switch
    final displayedTransactions = _showHighRisk
        ? _allTransactions.where((txn) => txn['isHighRisk'] == true).toList()
        : _allTransactions;

    return Scaffold(
      backgroundColor: const Color(
        0xFFF4F6F9,
      ), // Match Profile/Add screen background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Activity",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // --- 1. Custom Toggle Switch ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Container(
              height: 50,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _showHighRisk = false),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        decoration: BoxDecoration(
                          color: !_showHighRisk
                              ? Colors.white
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(21),
                          boxShadow: !_showHighRisk
                              ? [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ]
                              : [],
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "All Activity",
                          style: GoogleFonts.inter(
                            fontWeight: !_showHighRisk
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: !_showHighRisk
                                ? Colors.black
                                : Colors.grey.shade600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _showHighRisk = true),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        decoration: BoxDecoration(
                          color: _showHighRisk
                              ? Colors.white
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(21),
                          boxShadow: _showHighRisk
                              ? [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ]
                              : [],
                        ),
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              FontAwesomeIcons.circleExclamation,
                              size: 14,
                              color: _showHighRisk
                                  ? Colors.red.shade400
                                  : Colors.grey.shade500,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "High Risk",
                              style: GoogleFonts.inter(
                                fontWeight: _showHighRisk
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: _showHighRisk
                                    ? Colors.red.shade400
                                    : Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          // --- 2. Transaction List ---
          Expanded(
            child: displayedTransactions.isEmpty
                ? Center(
                    child: Text(
                      "No high-risk transactions found.",
                      style: GoogleFonts.inter(color: Colors.grey.shade500),
                    ),
                  )
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      bottom: 100,
                    ), // Bottom padding for GNav
                    itemCount: displayedTransactions.length,
                    itemBuilder: (context, index) {
                      final txn = displayedTransactions[index];
                      final isRisk = txn['isHighRisk'] as bool;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.grey.shade100),
                        ),
                        child: Row(
                          children: [
                            // Icon Container
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: txn['color'].withOpacity(0.1),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Center(
                                child: Icon(
                                  txn['icon'],
                                  color: txn['color'],
                                  size: 22,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),

                            // Title & Date
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    txn['title'],
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                      color: Colors.black87,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    txn['date'],
                                    style: GoogleFonts.inter(
                                      color: Colors.grey.shade500,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Amount & CO2 Badge
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "- ₹${txn['amount']}",
                                  style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    // Red badge for high risk, Green for normal
                                    color: isRisk
                                        ? Colors.red.shade50
                                        : AppTheme.primaryGreen.withOpacity(
                                            0.1,
                                          ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        isRisk
                                            ? FontAwesomeIcons.arrowTrendUp
                                            : Icons.eco,
                                        size: 10,
                                        color: isRisk
                                            ? Colors.red.shade400
                                            : AppTheme.primaryGreen,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        "${txn['co2']} kg",
                                        style: GoogleFonts.inter(
                                          color: isRisk
                                              ? Colors.red.shade500
                                              : AppTheme.primaryGreen,
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
