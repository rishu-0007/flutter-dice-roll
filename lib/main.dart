import 'package:flutter/material.dart';

void main() {
  return runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.red,
        appBar: AppBar(
          title: Text('Dicee'),
          backgroundColor: Colors.orange,
        ),
        body: DicePage(),
      ),
    ),
  );
}

// class DicePage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           flex: 2,
//           child: Image(
//             image: AssetImage('images/dice1.png'),
//           ),
//         ),
//         SizedBox(
//           width: 10.0,
//         ),
//         Expanded(
//           flex: 1,
//           child: Image.asset('images/dice1.png'),  //more shorter approach
//           ),
//       ],
//     );
//   }
// }


class DicePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: [
          Expanded(
            child: Image(
              image: AssetImage('images/dice1.png'),
            ),
          ),
          SizedBox(
            width: 10.0,
          ),
          Expanded(
            child: Image.asset('images/dice1.png'),  //more shorter approach
            ),
        ],
      ),
    );
  }
}
