import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class InputSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const InputSection({
    Key? key,
    required this.title,
    required this.children,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1B5E20), // Dark Green
            ),
          ),
        ),
        ...children,
      ],
    );
  }
}

class InputField extends StatefulWidget {
  final String label;
  final double value;
  final Function(double) onChanged;
  final double max;
  final bool isCurrency;

  const InputField({
    Key? key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.max = 1000000000,
    this.isCurrency = true,
  }) : super(key: key);

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _formatValue(widget.value));
  }

  @override
  void didUpdateWidget(InputField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      if (!_controller.selection.isValid) { // Only update if not typing
         _controller.text = _formatValue(widget.value);
      }
    }
  }

  String _formatValue(double value) {
    return value.toStringAsFixed(0);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.label,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                width: 150,
                height: 40,
                child: TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.right,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    prefixText: widget.isCurrency ? "Rp " : null,
                  ),
                  onSubmitted: (val) {
                    double? parsed = double.tryParse(val.replaceAll(RegExp(r'[^0-9]'), ''));
                    if (parsed != null) {
                      widget.onChanged(parsed);
                    }
                  },
                ),
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: const Color(0xFF2E7D32),
              thumbColor: const Color(0xFF1B5E20),
            ),
            child: Slider(
              value: widget.value.clamp(0, widget.max),
              min: 0,
              max: widget.max,
              onChanged: widget.onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
