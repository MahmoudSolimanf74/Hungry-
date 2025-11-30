import 'package:flutter/material.dart';
import 'package:hungry/features/orderHistory/widgets/history_item.dart';

class OrderHistoryViews extends StatelessWidget {
  const OrderHistoryViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: ListView.builder(
        itemCount: 1,
        itemBuilder: (context, index) => HistoryItem(),
      ),
    );
  }
}
