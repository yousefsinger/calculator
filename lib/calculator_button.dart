import 'package:flutter/material.dart';

class CalculatorButoon extends StatelessWidget{
  String text;
  Function onButtonClick;
  CalculatorButoon({required this.text,required this.onButtonClick});
  @override
  Widget build(BuildContext context) {
   return Expanded(
       child: Container(
         margin: EdgeInsets.all(2),
         child: ElevatedButton(style: ButtonStyle(
             backgroundColor: WidgetStateProperty.all(Colors.blue),
             foregroundColor: WidgetStatePropertyAll(Colors.white),
             shape: WidgetStateProperty.all(RoundedRectangleBorder(
                 borderRadius: BorderRadius.circular(8)))),
           onPressed: (){
           onButtonClick(text);
           }, child: Text(text,style: TextStyle(
             fontSize: 30,
           ),),),
       ),
     );
  }

}
// void onDigitClick(String text ){
//   resText += text;
//   setState(() {
//
//   });
// }
// String lhs = '';
// String operator ='';
// void onOperatorClick(String clickedOperator){
//   if(operator.isEmpty)
//   {
//     lhs =resText;
//   }
//   else{
//     String rhs =resText;
//     lhs = calculate(lhs,operator,rhs);
//   }
//   operator = clickedOperator;
//   resText = '';
//   setState(() {
//
//   });
// }
// void onEqualClick(String equalClicked){
//   String rhs =resText;
//   resText = calculate(lhs, operator, rhs);
//   lhs = '';
//   operator = '';
//   setState(() {
//
//   });
// }
// }
// String calculate(String lhs, String operator, String rhs) {
//   double num1 =double.parse(lhs);
//   double num2 =double.parse(rhs);
//   double res =0.0;
//   if(operator == '+'){
//     res =num1 + num2;
//   }
//   else if(operator == '-'){
//     res = num1 - num2 ;
//   }
//   else if(operator == '*'){
//     res = num1 * num2 ;
//   }
//   else if(operator == '/'){
//     res = num1 / num2 ;
//   }
//   return res.toString();
//
// }
