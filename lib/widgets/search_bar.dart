import 'package:flutter/material.dart';

class RaahdanSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onMicTap;
  final String hintText;

  const RaahdanSearchBar({
    super.key,
    required this.controller,
    this.onChanged,
    this.onMicTap,
    this.hintText = 'Search services or artisans',
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),

          Icon(
            Icons.search,
            color: Colors.grey.shade500,
          ),

          const SizedBox(width: 8),

          // TEXT FIELD
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: hintText,
                hintStyle: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade500,
                ),
              ),
              onSubmitted: (value) {
                if (onChanged != null) {
                  onChanged!(value);
                }
              },
            ),
          ),

          // MIC BUTTON
          IconButton(
            onPressed: onMicTap ?? () {},
            icon: Icon(
              Icons.mic,
              color: theme.colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}