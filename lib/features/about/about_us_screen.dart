import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  final String section;

  const AboutUsScreen({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    String content = '';
    switch (section) {
      case 'background':
        content = 'This is our background...';
        break;
      case 'mission':
        content = 'Our mission is...';
        break;
      case 'vision':
        content = 'Our vision is...';
        break;
      case 'structure':
        content = 'Organization structure details...';
        break;
      case 'branches':
        content = 'Our branches are located at...';
        break;
      case 'suppliers':
        content = 'We work with the following suppliers...';
        break;
      default:
        content = 'About Us information';
    }

    return Scaffold(
      appBar: AppBar(title: const Text('About Us')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(content, style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}
