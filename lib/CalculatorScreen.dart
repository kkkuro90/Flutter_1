import 'package:calculator_lab1/buttons_values.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String number1=""; // . 0-9
  String operand=""; // + - * /
  String number2="";  // . 0-9
  @override
  Widget build(BuildContext context) {
    final screenSize=MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(children: [
          // Вывод
          Expanded(
            child: SingleChildScrollView(
              reverse: true,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: EdgeInsets.all(16),
                child: Text(
                  "$number1$operand$number2".isEmpty?"0":"$number1$operand$number2", 
                  style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 48,
                  ),
                  textAlign: TextAlign.end,
                ),
              ),
            ),
          ),



          // Кнопки
          Wrap(
            children: Btn.buttonValues
            .map(
              (value) => SizedBox(
                // Расположение кнопок на экране
                width:value==Btn.n0?screenSize.width/2
                : (value == Btn.calculate ? screenSize.width /1 :
                screenSize.width / 4),
                height: screenSize.width / 5,
                child: buildButton(value)),
            )
            .toList(),
          )
        ],
        ),
      ),
    );
  }
  // ######
  Widget buildButton(value) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Material(
        color: getBtnColor(value),
        // Эффект при нажатии на кнопку
        clipBehavior: Clip.hardEdge,
        shape: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Colors.white24,
          ),
          // Кнопки обёрнуты в круглый бордер
          borderRadius: BorderRadius.circular(100)
        ),
        child: InkWell(
          // Получаем нажатую кнопку из BuildButton
          onTap: () => onBtnTap(value),
          child: Center(
            child: Text(
              value, 
              style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              ),
              )
          ),
        ),
      ),
    );
  }


  // ##########
  void onBtnTap(String value){
    if(value==Btn.del){
      delete();
      return;
    }

    if(value==Btn.clr){
      clearAll();
      return;
    }

    if(value==Btn.per){
      convertToPercentage();
      return;
    }

    if(value==Btn.calculate){
      calculate();
      return;
    }
    if(value == Btn.sqrt){ // Добавлена обработка корня
    calculateSquareRoot();
    return;
  }

    appendValue(value);
  }

  //#######
  // считать корень
  void calculateSquareRoot(){
  if(number1.isEmpty) return;
  
  // Если есть второе число и операнд, сначала вычисляем выражение
  if(operand.isNotEmpty && number2.isNotEmpty){
    calculate();
  }
  
  double num = double.parse(number1);
  
  // отрицательное ?
  if(num < 0){
    setState(() {
      number1 = "Error";
      operand = "";
      number2 = "";
    });
    return;
  }
  double result = sqrt(num);
  setState(() {
    number1 = "$result";
    if(number1.endsWith(".0")){
      number1 = number1.substring(0, number1.length - 2);
    }
    operand = "";
    number2 = "";
  });
}
  //#######
  
  //#######
  //посчитать результат
  void calculate(){
    if(number1.isEmpty) return;
    if(operand.isEmpty) return;
    if(number2.isEmpty) return;

    double num1 = double.parse(number1);
    double num2 = double.parse(number2);

    var result = 0.0;
    switch (operand) {
      case Btn.add:
        result = num1 + num2;
        break;
      case Btn.substract:
        result = num1 - num2;
        break;
      case Btn.multiply:
        result = num1 * num2;
        break;
      case Btn.divide:
        result = num1 / num2;
        break;
      default:
    }

    setState(() {
      number1 = "$result";
      
      if(number1.endsWith(".0")){
        number1 = number1.substring(0, number1.length - 2);
      }

      operand = "";
      number2 = "";
    });
  }
  //#######

  //#######
  // перевести в проценты
  void convertToPercentage(){
    if(number1.isNotEmpty&&operand.isNotEmpty&&number2.isNotEmpty){
      // number1 = результат
      calculate();
    }
    if(operand.isNotEmpty){
      return; // Не может быть конвертирован в проценты
    }
    final number = double.parse(number1);
    setState(() {
      number1 = "${(number / 100)}";
      operand = "";
      number2 = "";
    });
  }
  //#######

  //########
  // очистить всё
  void clearAll(){
    setState(() {
      number1='';
      operand='';
      number2='';
    });
  }
  //########

  // ########
  // удалить с конца
  void delete(){
    if(number2.isNotEmpty){
      number2 = number2.substring(0, number2.length-1);
    }else if(operand.isNotEmpty) {
      operand = "";
    }else if(number1.isNotEmpty){
      number1 = number1.substring(0, number1.length-1);
    }

    setState(() {});
  }


  // #########
  // Добавить значение в конец
  void appendValue(String value){
    // Проверка что это не цифра и не "."
    if(value!=Btn.dot&&int.tryParse(value)==null){
      // Выражение полное ?
      if(operand.isNotEmpty && number2.isNotEmpty){
        calculate();
      }
      operand = value;
      //Если операнд пустой, добавляем цифры к number1
    }
    else if (number1.isEmpty || operand.isEmpty) {
      if(value==Btn.dot && number1.contains(Btn.dot)) return;
      if(value==Btn.dot && (number1.isEmpty || number1==Btn.n0)){
        value="0."; //Если ставим точку в начале, то "0." и дальше добавляем цифры 
      }
      number1 += value;
    }
    //Если операнд пустой, добавляем цифры к number2
    else{
      if(value==Btn.dot && number2.contains(Btn.dot))return;
      if(value==Btn.dot && (number2.isEmpty || number2==Btn.n0)){
        value="0."; //Если ставим точку в начале, то "0." и дальше добавляем цифры 
      }
      number2 += value;
    }
    setState(() {});
  }
  // ##########

  Color getBtnColor(value){
    return [Btn.del, Btn.clr].contains(value)
        ? Colors.blueGrey
        : [
          Btn.per,
          Btn.multiply,
          Btn.add,
          Btn.substract,
          Btn.divide,
          Btn.calculate,
          ].contains(value)
            ?Colors.orange
            :Colors.black87;
  }
}