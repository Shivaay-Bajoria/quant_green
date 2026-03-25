import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy Data
    const double currentCarbon = 145.0;
    const double limitCarbon = 200.0;
    const double percentage = currentCarbon / limitCarbon; // 0.725 (73%)

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(
            left: 24,
            right: 24,
            top: 20,
            bottom: 100,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- 1. Header Section ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hello, User",
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Track your environmental impact",
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryGreen,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        "U",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // --- 2. The Custom Gauge Card ---
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.grey.shade100),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Stack holds the painted gauge and the text in the center
                    Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        // The Painted Semi-Circle Gauge
                        SizedBox(
                          height: 120, // Height is half of the width
                          width: 240,
                          child: CustomPaint(
                            painter: GaugePainter(percentage: percentage),
                          ),
                        ),
                        // The Text inside the Gauge
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "${currentCarbon.toInt()} kg",
                              style: GoogleFonts.poppins(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                height: 1.1,
                              ),
                            ),
                            Text(
                              "of ${limitCarbon.toInt()} kg limit",
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: Colors.grey.shade500,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ), // Space to keep text above the needle base
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // The "73% Used" Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "${(percentage * 100).toInt()}% Used",
                        style: GoogleFonts.inter(
                          color: Colors.orange.shade800,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // --- 3. "This Month" Cards ---
              Text(
                "This Month",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  // Card 1: Spent
                  Expanded(
                    child: _buildInfoCard(
                      icon: FontAwesomeIcons.wallet,
                      iconBgColor: Colors.blue.shade50,
                      iconColor: Colors.blue.shade400,
                      title: "Spent",
                      value: "₹12,500",
                      valueColor: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Card 2: Footprint
                  Expanded(
                    child: _buildInfoCard(
                      icon: FontAwesomeIcons.cloud,
                      iconBgColor: AppTheme.primaryGreen.withOpacity(0.1),
                      iconColor: AppTheme.primaryGreen,
                      title: "Footprint",
                      value: "${currentCarbon.toInt()} kg",
                      valueColor: AppTheme.primaryGreen,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper Widget for the bottom two cards
  Widget _buildInfoCard({
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required String title,
    required String value,
    required Color valueColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ========================================================
// CUSTOM PAINTER FOR THE SEMI-CIRCLE GAUGE
// ========================================================
class GaugePainter extends CustomPainter {
  final double percentage;

  GaugePainter({required this.percentage});

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Setup the brush for the arcs
    final Paint arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    final Rect rect = Rect.fromLTRB(0, 0, size.width, size.height * 2);
    const double startAngle = math.pi;

    // 2. Draw Green Arc (0% to 50%)
    arcPaint.color = const Color(0xFF388E3C);
    canvas.drawArc(rect, startAngle, math.pi * 0.5, false, arcPaint);

    // 3. Draw Yellow Arc (50% to 80%)
    arcPaint.color = Colors.orange;
    // We adjust the start angle slightly so the rounded caps don't completely overlap weirdly
    canvas.drawArc(
      rect,
      startAngle + (math.pi * 0.5),
      math.pi * 0.3,
      false,
      arcPaint,
    );

    // 4. Draw Red Arc (80% to 100%)
    arcPaint.color = Colors.red.shade600;
    canvas.drawArc(
      rect,
      startAngle + (math.pi * 0.8),
      math.pi * 0.2,
      false,
      arcPaint,
    );

    // 5. Draw the Needle
    final Paint needlePaint = Paint()
      ..color = Colors.black87
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final Offset center = Offset(size.width / 2, size.height);
    final double needleLength =
        size.width / 2 - 25; // slightly shorter than the arc

    // Calculate angle based on percentage (clamps at 100%)
    final double clampedPercent = percentage > 1.0 ? 1.0 : percentage;
    final double needleAngle = math.pi + (clampedPercent * math.pi);

    // Calculate the end point of the needle using trigonometry
    final Offset needleEnd = Offset(
      center.dx + needleLength * math.cos(needleAngle),
      center.dy + needleLength * math.sin(needleAngle),
    );

    // Draw the line (needle)
    canvas.drawLine(center, needleEnd, needlePaint);

    // Draw a small dot at the base of the needle
    final Paint dotPaint = Paint()..color = Colors.black87;
    canvas.drawCircle(center, 6, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true; // Repaint if data changes
  }
}
