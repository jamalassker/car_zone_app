// import 'package:flutter/material.dart';
//
// import 'custom_header.dart';
//
// class CustomSearch extends StatelessWidget {
//   late Function(String)? onChanged;
//   CustomSearch({this.onChanged});
//
//   @override
//   Widget build(BuildContext context) {
//     String selectedValue = "";
//     return
//
//       TextField(
//       style: const TextStyle(color: Colors.white),
//       onChanged: (value) async {
//         selectedValue = value;
//         CustomHeader(value: selectedValue);
//         if (onChanged != null) onChanged!(value);
//       },
//       decoration: InputDecoration(
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: const BorderSide(color: Colors.white, width: 2),
//         ),
//         focusedBorder: const OutlineInputBorder(
//           borderSide: BorderSide(color: Colors.white, width: 2),
//         ),
//
//         label: const Text(
//           "Search for cars",
//           style: TextStyle(color: Colors.white),
//         ),
//         hint: const Text("Search", style: TextStyle(color: Colors.white)),
//       ),
//     );
//   }
// }
