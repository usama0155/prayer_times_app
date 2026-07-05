import 'package:flutter/material.dart';

class PrayerHeroCard extends StatelessWidget {
  final String nextPrayer;
  final Map<String, String> timings;
  final String timeRemaining;
  final String readableDate;
  final String hijriDate;
  const PrayerHeroCard({
    super.key,
    required this.nextPrayer,
    required this.timings,
    required this.timeRemaining,
    required this.readableDate,
    required this.hijriDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Color(0XFF1D9E75),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Next Prayer",
            style: TextStyle(
              fontSize: 11,
              color: Colors.white70,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(height: 4),
          Text(
            nextPrayer,
            style: TextStyle(
              fontSize: 28,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            timings[nextPrayer]!,
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),
          SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Time Remaining",
                  style: TextStyle(fontSize: 10, color: Colors.white70),
                ),
                Text(
                  timeRemaining,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                readableDate,
                style: TextStyle(fontSize: 11, color: Colors.white70),
              ),
              Text(
                hijriDate,
                style: TextStyle(fontSize: 11, color: Colors.white70),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
