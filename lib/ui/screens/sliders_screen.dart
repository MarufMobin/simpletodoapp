import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:simpletodoapp/asserts_path.dart';
import 'package:simpletodoapp/ui/widgets/background.dart';

class SliderScreen extends StatelessWidget {
  const SliderScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundScreen(
        child: Column(
          children: [
            SizedBox(height: 80),
            SvgPicture.asset(AssetsPath.notePad),
            Text(
              'Plan your tasks to do, that \n'
                  'way you’ll stay organized, \n'
                  'and you won’t skip any',
              style: TextStyle(color: Colors.white, fontSize: 20),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        shape: CircleBorder(side: BorderSide.none),
        isExtended: true,
        child: Icon(Icons.arrow_right_alt, size: 32, color: Colors.black),
      ),
    );
  }
}
