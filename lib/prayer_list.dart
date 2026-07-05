import 'package:flutter/material.dart';

class PrayerList extends StatelessWidget {
  final List<String> prayers;
  final String nextPrayer;
  final Map<String, String> timings;
  const PrayerList({
    super.key,
    required this.prayers,
    required this.nextPrayer,
    required this.timings,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: prayers.length,
        itemBuilder: (context, index) {
          final prayer = prayers[index];
          final isNext = prayer == nextPrayer;

          return Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: isNext
                  ? BorderRadius.circular(10)
                  : BorderRadius.circular(0),
              color: isNext ? Color(0XFFE1F5EE) : Color(0xFFF5F5F5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  prayer,
                  style: TextStyle(
                    color: isNext ? Color(0xFF0F6E56) : Colors.black87,
                  ),
                ),
                if (isNext)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: isNext ? Color(0xFFE1F5EE) : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "NEXT",
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                Text(
                  timings[prayer]!,
                  style: TextStyle(
                    color: isNext ? Color(0xFF0F6E56) : Colors.grey,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
