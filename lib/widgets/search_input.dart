import 'package:flutter/material.dart';

class SearchInput extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final bool theme;
  final bool isSearching;
  final void Function() onPressed;
  const SearchInput(this.label, this.theme, this.isSearching, {required this.controller, required this.onPressed, super.key});

  @override
  State<SearchInput> createState() => _SearchInputState();
}

class _SearchInputState extends State<SearchInput> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: widget.isSearching ? false : false,
      cursorColor: widget.theme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
      keyboardType: TextInputType.emailAddress,
      controller: widget.controller,
      decoration: InputDecoration(
        label: Text(
          widget.label,
          style: TextStyle(color: widget.theme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED)),
        ),
        suffixIcon: IconButton(
          onPressed: widget.onPressed,
          icon: Icon(
            widget.isSearching ? Icons.close : Icons.search,
          color: widget.theme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: widget.theme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: widget.theme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: widget.theme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
            width: 2,
          ),
        ),
      ),
      style: TextStyle(color: widget.theme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED)),
    );
  }
}
