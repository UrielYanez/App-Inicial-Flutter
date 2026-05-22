import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  static const String name = 'progress-indicator';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Progress Indicator')),
      body: _ProgressView(),
    );
  }
}

class _ProgressView extends StatelessWidget {
  const _ProgressView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          SizedBox(height: 30),
          Text('Circular Progress Indicator'),
          SizedBox(height: 10),
          CircularProgressIndicator(
            strokeWidth: 2,
            backgroundColor: Colors.black26,
            valueColor: AlwaysStoppedAnimation(Colors.green),
          ),
          StreamBuilder<double>(
            stream: Stream.periodic(Duration(milliseconds: 300), (value) {
              return (value * 2) / 100;
            }).takeWhile((value) => value <= 1),
            builder: (context, snapshot) {
              final progressValue = snapshot.data ?? 0.0;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  children: [
                    CircularProgressIndicator(
                      value: progressValue,
                      strokeWidth: 2,
                      backgroundColor: Colors.black26,
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: LinearProgressIndicator(value: progressValue),
                    ),
                    SizedBox(width: 20),
                    Text('${(progressValue * 100).toInt()} %'),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
