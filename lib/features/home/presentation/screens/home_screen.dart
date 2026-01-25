import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Good morning",
                        style: TextStyle(color: Color(0xFF1A202C), fontSize: 24, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        "Make a difference today",
                        style: TextStyle(color: Color(0xFF757575), fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(100), color: Color(0xFF2563EB)),
                    child: Text("JD", style: TextStyle(color: Colors.white, fontSize: 24)),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(color: Color(0xFF2563EB), borderRadius: BorderRadius.circular(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.favorite_rounded, color: Colors.white, size: 20),
                            SizedBox(width: 3),
                            Text("Monthly Subscription", style: TextStyle(fontSize: 14, color: Colors.white)),
                          ],
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                          decoration: BoxDecoration(color: Color(0x33FFFFFF), borderRadius: BorderRadius.circular(10)),
                          child: Text("Active", style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "\$1.00",
                          style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w600),
                        ),
                        Text(
                          "per month • Renews on Feb 18, 2026",
                          style: TextStyle(fontSize: 14, color: Color(0xFFEBF8FF)),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(color: Color(0x1AFFFFFF), borderRadius: BorderRadius.circular(12)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Total donated this month", style: TextStyle(color: Colors.white)),
                          Text("\$1.00", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
