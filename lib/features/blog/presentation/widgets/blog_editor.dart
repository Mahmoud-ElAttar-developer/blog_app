import 'package:flutter/material.dart';

class BlogEditor extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController contentController;
  const BlogEditor({
    super.key,
    required this.titleController,
    required this.contentController,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: contentController,
      maxLines: null,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter some content';
        }
        return null;
      },
      decoration: const InputDecoration(
        hintText: 'Write your blog content here...',
        border: InputBorder.none,
      ),
    );
  }
}
