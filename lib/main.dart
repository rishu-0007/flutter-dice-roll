import 'package:flutter/material.dart';
import 'dart:math';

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
//           flex: 2, //meaning 2x the size of the original
//           child: Image(
//             image: AssetImage('images/dice1.png'),
//           ),
//         ),
//         SizedBox(
//           width: 10.0,
//         ),
//         Expanded(
//           flex: 1, //meaning 1x the size of the original
//           child: Image.asset('images/dice1.png'),  //more shorter approach
//           ),
//       ],
//     );
//   }
// }


// class DicePage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Row(
//         children: [
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Image(
//                 image: AssetImage('images/dice1.png'),
//               ),
//             ),
//           ),
//
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Image.asset('images/dice1.png'),
//             ),  //more shorter approach
//             ),
//         ],
//       ),
//     );
//   }
// }

//implementing Button i.e TextButton for the functioanlity; STATELESS WIDGET

// class DicePage extends StatelessWidget {
//
//   @override
//   Widget build(BuildContext context) {
//     int leftDiceNumber=4; //the number 3 will be replacedd in $leftDiceNumber
//     return Center(
//       child: Row(
//         children: [
//           Expanded(
//               child: TextButton(
//                 onPressed: (){
//                   print("left button got pressed");
//                 },  //void call back function
//                 child: Image(
//                   image: AssetImage('images/dice1.png'),
//                 ),
//               ),
//             ),
//
//           Expanded(
//               child: TextButton(
//                 onPressed: (){
//                   print("right button got pressed");
//                 },
//                 child: Image.asset('images/dice$leftDiceNumber.png'),
//               ),
//             ),  //more shorter approach
//         ],
//       ),
//     );
//   }
// }

//since we are using button and it cannot be done using stateless widget so we are making a STATEFUL widget
// class DicePage extends StatefulWidget {
//   const DicePage({super.key});
//
//   @override
//   State<DicePage> createState() => _DicePageState();
// }
//
// class _DicePageState extends State<DicePage> {
//   int leftDiceNumber=1; //the number 3 will be replaced in $leftDiceNumber
//   @override
//   Widget build(BuildContext context) {
//
//     return Center(
//       child: Row(
//         children: [
//           Expanded(
//             child: TextButton(
//               onPressed: (){
//
//                 setState(() {   //here we have to change everytime affter hot reload
//                   leftDiceNumber=3;
//                   print('diceNumber=$leftDiceNumber');
//                 });
//               },  //void call back function
//               child: Image(
//                 image: AssetImage('images/dice$leftDiceNumber.png'),
//               ),
//             ),
//           ),
//
//           Expanded(
//             child: TextButton(
//               onPressed: (){
//                 print("right button got pressed");
//               },
//               child: Image.asset('images/dice1.png'),
//             ),
//           ),  //more shorter approach
//         ],
//       ),
//     );
//   }
// }


//to randomise the process we have to import a package dart:math
// class DicePage extends StatefulWidget {
//   const DicePage({super.key});
//
//   @override
//   State<DicePage> createState() => _DicePageState();
// }
//
// class _DicePageState extends State<DicePage> {
//   int leftDiceNumber=1; //the number 3 will be replaced in $leftDiceNumber
//   int rightDiceNumber=1;
//   @override
//   Widget build(BuildContext context) {
//
//     return Center(
//       child: Row(
//         children: [
//           Expanded(
//             child: TextButton(
//               onPressed: (){
//
//                 setState(() {
//                   //leftDiceNumber = Random().nextInt(max);
//                   //leftDiceNumber = Random().nextInt(6); //0-5 but we cannot have 0 in dice so
//                   leftDiceNumber = Random().nextInt(6) + 1;
//                 });
//               },  //void call back function
//               child: Image(
//                 image: AssetImage('images/dice$leftDiceNumber.png'),
//               ),
//             ),
//           ),
//
//           Expanded(
//             child: TextButton(
//               onPressed: (){
//                 setState(() {
//                   rightDiceNumber = Random().nextInt(6) + 1;
//                 });
//               },
//               child: Image.asset('images/dice$rightDiceNumber.png'),
//             ),
//           ),  //more shorter approach
//         ],
//       ),
//     );
//   }
// }


//In the previous method with a single click both the dice aren't updating we have to cllick seperately to update the dice.
// class DicePage extends StatefulWidget {
//   const DicePage({super.key});
//
//   @override
//   State<DicePage> createState() => _DicePageState();
// }
//
// class _DicePageState extends State<DicePage> {
//   int leftDiceNumber=1; //the number 3 will be replaced in $leftDiceNumber
//   int rightDiceNumber=1;
//   @override
//   Widget build(BuildContext context) {
//
//     return Center(
//       child: Row(
//         children: [
//           Expanded(
//             child: TextButton(
//               onPressed: (){
//
//                 setState(() {
//                   //leftDiceNumber = Random().nextInt(max);
//                   //leftDiceNumber = Random().nextInt(6); //0-5 but we cannot have 0 in dice so
//                   leftDiceNumber = Random().nextInt(6) + 1; //on a single click on any of the dice both gets updated
//                   rightDiceNumber = Random().nextInt(6) + 1;
//                 });
//               },  //void call back function
//               child: Image(
//                 image: AssetImage('images/dice$leftDiceNumber.png'),
//               ),
//             ),
//           ),
//
//           Expanded(
//             child: TextButton(
//               onPressed: (){
//                 setState(() {
//                   rightDiceNumber = Random().nextInt(6) + 1;
//                   leftDiceNumber = Random().nextInt(6) + 1;
//                 });
//               },
//               child: Image.asset('images/dice$rightDiceNumber.png'),
//             ),
//           ),  //more shorter approach
//         ],
//       ),
//     );
//   }
// }


//now lets do the dice number generation with same single function.
class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  int leftDiceNumber=1; //the number 3 will be replaced in $leftDiceNumber
  int rightDiceNumber=1;

  //Creating the function for dice face change
  void changeDiceFace(){
    setState(() {
      rightDiceNumber = Random().nextInt(6) + 1;
      leftDiceNumber = Random().nextInt(6) + 1;
    });
  }
  @override
  Widget build(BuildContext context) {

    return Center(
      child: Row(
        children: [
          Expanded(
            child: TextButton(
              onPressed: (){
                changeDiceFace();
              },  //void call back function
              child: Image(
                image: AssetImage('images/dice$leftDiceNumber.png'),
              ),
            ),
          ),

          Expanded(
            child: TextButton(
              onPressed: (){
                changeDiceFace();
              },
              child: Image.asset('images/dice$rightDiceNumber.png'),
            ),
          ),  //more shorter approach
        ],
      ),
    );
  }
}
