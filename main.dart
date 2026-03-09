import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  var wtController = TextEditingController();
  var ftController = TextEditingController();
  var inController = TextEditingController();
  var result = "";
  var bgColor = Colors.indigo.shade300;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Your BMI')),
      body: Container(
        color: bgColor,
        child: Center(
          child: Container(
            width: 300,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'BMI',
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.w700),
                ),

                TextField(
                  controller: wtController,
                  decoration: InputDecoration(
                    label: Text('Enter Your Weight'),
                    prefixIcon: Icon(Icons.line_weight),
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 11),
                TextField(
                  controller: ftController,
                  decoration: InputDecoration(
                    label: Text('Enter your Height(feet)'),
                    prefixIcon: Icon(Icons.height),
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 11),
                TextField(
                  controller: inController,
                  decoration: InputDecoration(
                    label: Text('Enter your Height(Inches)'),
                    prefixIcon: Icon(Icons.height),
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 21),
                ElevatedButton(
                  onPressed: () {
                    var wt = wtController.text.toString(),
                        ft = ftController.text.toString(),
                        inch = inController.text.toString();
                    if (wt != "" && ft != "" && inch != "") {
                      //   BMI Calculation
                      var iwt = double.parse(wt);
                      var ift = double.parse(ft);
                      var iinch = double.parse(inch);
                      var tinch = (ift * 12) + iinch;
                      var tcm = tinch * 2.54;
                      var tM = tcm / 100;
                      var bmi = iwt / (tM * tM);
                      var msg = "";
                      if (bmi > 25) {
                        msg = "You are OVERWEIGHT!";
                        bgColor = Colors.red.shade300;
                      } else if (bmi < 18.5) {
                        msg = "You are UNDERWEIGHT!";
                        bgColor = Colors.blue.shade300;
                      } else {
                        msg = "You are HEALTHY!";
                        bgColor = Colors.green.shade300;
                      }
                      setState(() {
                        result =
                            "$msg \n Your BMI is ${bmi.toStringAsFixed(2)}";
                      });
                    } else {
                      setState(() {
                        result = " Please fill all the required blanks";
                      });
                    }
                  },
                  child: Text('Calculate'),
                ),
                Text(result, style: TextStyle(fontSize: 19)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
