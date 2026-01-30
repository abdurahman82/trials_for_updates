// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import '../models/expense.dart';
// import '../models/expense_provider.dart';
// import '../models/testing.dart';

// // --- ADDED SCANNER INPUT WIDGET ---
// class ScannerInput extends StatefulWidget {
//   final Function(String) onScan; // Callback to send data to parent

//   const ScannerInput({super.key, required this.onScan});

//   @override
//   State<ScannerInput> createState() => _ScannerInputState();
// }

// class _ScannerInputState extends State<ScannerInput> {
//   final _controller = TextEditingController();
//   final _focusNode = FocusNode();

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _focusNode.requestFocus();
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     _focusNode.dispose();
//     super.dispose();
//   }

//   void _handleScan(String value) {
//     if (value.isEmpty) return;

//     print('SCANNED: $value');
//     widget.onScan(value); // Pass the value to the parent

//     _controller.clear();
//     _focusNode.requestFocus(); 
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () => _focusNode.requestFocus(),
//       child: Opacity(
//         opacity: 0, // Keep it invisible but active
//         child: SizedBox(
//           width: 1,
//           height: 1,
//           child: TextField(
//             autofocus: true,
//             focusNode: _focusNode,
//             controller: _controller,
//             onSubmitted: _handleScan,
//           ),
//         ),
//       ),
//     );
//   }
// }
