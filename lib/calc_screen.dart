import 'package:calculator/calculator_button.dart';
import 'package:flutter/material.dart';
import 'dart:math';


class CalculatorScreen extends StatefulWidget{
  static const String routeName = 'calc_screen'; 
  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String resText = '';
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       backgroundColor: Colors.blue,
       centerTitle: true,
       title: Text('Calculator',
       style: TextStyle(fontWeight: FontWeight.bold),),
     ),
     body:
     Column(
       children: [
         Expanded(
             child: Row(
               children: [
                 Text(resText,style: TextStyle(fontSize: 20),),
               ],
             )),
         Expanded(
           child: Row(
             crossAxisAlignment: CrossAxisAlignment.stretch,
             children: [
               CalculatorButoon(text: '²',onButtonClick: onOperatorClick,),
               CalculatorButoon(text: '√',onButtonClick: onOperatorClick),
               CalculatorButoon(text: 'C',onButtonClick: onClearTextClick),
               CalculatorButoon(text: '⌫',onButtonClick: onBackSpaceClick),
             ],
           ),
         ),
         Expanded(

           child: Row(
             crossAxisAlignment: CrossAxisAlignment.stretch,
             children: [
               CalculatorButoon(text: '7',onButtonClick: onDigitClick,),
               CalculatorButoon(text: '8',onButtonClick: onDigitClick),
               CalculatorButoon(text: '9',onButtonClick: onDigitClick),
               CalculatorButoon(text: '*',onButtonClick: onOperatorClick),
             ],
           ),
         ),
         Expanded(
           child: Row(
             crossAxisAlignment: CrossAxisAlignment.stretch,
             children: [
               CalculatorButoon(text: '4',onButtonClick: onDigitClick),
               CalculatorButoon(text: '5',onButtonClick: onDigitClick),
               CalculatorButoon(text: '6',onButtonClick: onDigitClick),
               CalculatorButoon(text: '/',onButtonClick: onOperatorClick),
             ],
           ),
         ),
         Expanded(
           child: Row(
             crossAxisAlignment: CrossAxisAlignment.stretch,
             children: [
               CalculatorButoon(text: '1',onButtonClick: onDigitClick),
               CalculatorButoon(text: '2',onButtonClick: onDigitClick),
               CalculatorButoon(text: '3',onButtonClick: onDigitClick),
               CalculatorButoon(text: '+',onButtonClick: onOperatorClick),
             ],
           ),
         ),
         Expanded(
           child: Row(
             crossAxisAlignment: CrossAxisAlignment.stretch,
             children: [
               CalculatorButoon(text: '0',onButtonClick: onDigitClick),
               CalculatorButoon(text: '.',onButtonClick: onDigitClick),
               CalculatorButoon(text: '=',onButtonClick: onEqualClick),
               CalculatorButoon(text: '-',onButtonClick: onOperatorClick),
             ],
           ),
         ),
       ],

     ),
   );
  }
void onDigitClick(String text ){
    resText += text;
    setState(() {

    });
}
  String lhs = '';
  String operator = '';
  void onOperatorClick(String clickedOperator){
    if(resText.isEmpty) return;
    if(clickedOperator == '²'){
      double num =double.parse(resText);
      resText =(num * num).toString();
      setState(() {
      });
      return ;
    }
    if(clickedOperator == '√'){
      double num =double.parse(resText);
      resText =sqrt(num).toString();
      setState(() {
      });
      return ;
    if(operator.isEmpty){
      lhs = resText;

    }
    else {
      String rhs = resText;
      lhs = calculate(lhs,operator,rhs);
    }
    operator = clickedOperator;
    resText= '';
    setState(() {

    });
}}
void onEqualClick(String equalClicked){
  String rhs =resText;
    resText =calculate(lhs, operator, rhs);
    lhs = '';
    operator ='';
    setState(() {

    });
}
void onClearTextClick(String text){
    resText = '';
    lhs = '';
    operator = '';
    setState(() {

    });
  }
  void onBackSpaceClick(String text){
    if(resText.isNotEmpty){
      resText = resText.substring(0,resText.length -1);
      setState(() {

      });
    }
  }
}

String calculate(String lhs, String operator, String rhs) {
 double num1 = double.parse(lhs);
 double num2 = double.parse(rhs);
 double res = 0.0;
 if(operator == '+'){
   res =num1 + num2;
 }
 else if(operator == '-'){
   res = num1 - num2;
 }
 else if(operator == '*'){
   res = num1 * num2;
 }
 else if(operator == '/'){
   res = num1 / num2;
 }
 return res.toString();
}
