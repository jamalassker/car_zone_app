import 'package:car_zone/ui/components/custom_clipper.dart';
import 'package:flutter/material.dart';

class ClipTest extends StatefulWidget {
  const ClipTest({super.key});

  @override
  State<ClipTest> createState() => _ClipTestState();
}

class _ClipTestState extends State<ClipTest> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox()),
          SliverToBoxAdapter(
            child: ClipPath(
              clipper: CustomClip(),
              child: Container(height: 200, color: Colors.indigo),
            ),
          ),
          SliverList.builder(
            itemBuilder: (ctx, index) {
              return Container(
                margin: EdgeInsets.only(bottom: 10),
                height: 100,
                color: Colors.blue,
              );
            },
            itemCount: 10,
          ),
        ],
      ),
    );
  }
}
