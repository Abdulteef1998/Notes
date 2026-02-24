// import 'package:flutter/material.dart';

// class CustomtextformSign extends StatelessWidget {
//   final String? Function(String?) valid;
//   final String hint;
//   final TextEditingController myController;
//   const CustomtextformSign({
//     super.key,
//     required this.hint,
//     required this.myController,
//     required this.valid,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       child: TextFormField(
//         validator: valid,
//         controller: myController,
//         decoration: InputDecoration(
//           hintText: hint,
//           contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.all(Radius.circular(10)),
//             borderSide: BorderSide(color: Colors.black, width: 1),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class CustomtextformSign extends StatefulWidget {
  final String? Function(String?) valid;
  final String hint;
  final TextEditingController myController;
  final bool isPassword; // 👈 جديد

  const CustomtextformSign({
    super.key,
    required this.hint,
    required this.myController,
    required this.valid,
    this.isPassword = false, // افتراضي false
  });

  @override
  State<CustomtextformSign> createState() => _CustomtextformSignState();
}

class _CustomtextformSignState extends State<CustomtextformSign> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        validator: widget.valid,
        controller: widget.myController,
        obscureText: widget.isPassword ? _obscureText : false,
        decoration: InputDecoration(
          hintText: widget.hint,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 8,
            horizontal: 10,
          ),
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: Colors.black, width: 1),
          ),
          suffixIcon: widget.isPassword
              ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }
}
