import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'CW2', home: MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int num = 0;
  String num1 = "";
  String num2 = "";
  String operator = "";
  String ShowVal = "0";
  double result = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculator"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              ShowVal,
              style: TextStyle(fontSize: 40, color: Colors.redAccent),
            ),
            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: "7",
                  shape: CircleBorder(),
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "7";
                        ShowVal = num1;
                      } else {
                        num2 += "7";
                        ShowVal = num2;
                      }
                    });
                  },
                  child: Text("7", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "8",
                  shape: CircleBorder(),
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "8";
                        ShowVal = num1;
                      } else {
                        num2 += "8";
                        ShowVal = num2;
                      }
                    });
                  },
                  child: Text("8", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "9",
                  shape: CircleBorder(),
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "9";
                        ShowVal = num1;
                      } else {
                        num2 += "9";
                        ShowVal = num2;
                      }
                    });
                  },
                  child: Text("9", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "plus",
                  shape: CircleBorder(),
                  onPressed: () {
                    operator = "+";
                  },
                  child: Text("+", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),

            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: "4",
                  shape: CircleBorder(),
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "4";
                        ShowVal = num1;
                      } else {
                        num2 += "4";
                        ShowVal = num2;
                      }
                    });
                  },
                  child: Text("4", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "5",
                  shape: CircleBorder(),
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "5";
                        ShowVal = num1;
                      } else {
                        num2 += "5";
                        ShowVal = num2;
                      }
                    });
                  },
                  child: Text("5", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "6",
                  shape: CircleBorder(),
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "6";
                        ShowVal = num1;
                      } else {
                        num2 += "6";
                        ShowVal = num2;
                      }
                    });
                  },
                  child: Text("6", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "minus",
                  shape: CircleBorder(),
                  onPressed: () {
                    operator = "-";
                  },
                  child: Text("-", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),

            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: "1",
                  shape: CircleBorder(),
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "1";
                        ShowVal = num1;
                      } else {
                        num2 += "1";
                        ShowVal = num2;
                      }
                    });
                  },
                  child: Text("1", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "2",
                  shape: CircleBorder(),
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "2";
                        ShowVal = num1;
                      } else {
                        num2 += "2";
                        ShowVal = num2;
                      }
                    });
                  },
                  child: Text("2", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "3",
                  shape: CircleBorder(),
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "3";
                        ShowVal = num1;
                      } else {
                        num2 += "3";
                        ShowVal = num2;
                      }
                    });
                  },
                  child: Text("3", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "mul",
                  shape: CircleBorder(),
                  onPressed: () {
                    operator = "*";
                  },
                  child: Text("*", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),

            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: "0",
                  shape: StadiumBorder(),
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "0";
                        ShowVal = num1;
                      } else {
                        num2 += "0";
                        ShowVal = num2;
                      }
                    });
                  },
                  child: Text("0", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "C",
                  backgroundColor: Colors.deepPurple,
                  shape: CircleBorder(),
                  onPressed: () {
                    setState(() {
                      num1 = "";
                      num2 = "";
                      operator = "";
                      ShowVal = "0";
                    });
                  },
                  child: Text(
                    "C",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "eq",
                  shape: CircleBorder(),
                  onPressed: () {
                    setState(() {
                      if (num1 == "" || num2 == "") return;
                      if (operator == "+")
                        result = double.parse(num1) + double.parse(num2);
                      else if (operator == "-")
                        result = double.parse(num1) - double.parse(num2);
                      else if (operator == "*")
                        result = double.parse(num1) * double.parse(num2);
                      else if (operator == "/")
                        result = double.parse(num1) / double.parse(num2);
                      else if (operator == "%")
                        result =
                            (double.parse(num1) / 100.0) * double.parse(num2);
                      else if (operator == "^") {
                        double n1 = double.parse(num1);
                        int n2 = double.parse(num2).toInt();
                        double value = 1;
                        for (int i = 0; i < n2; i++) value *= n1;
                        result = value;
                      }
                      ShowVal = result.toString();
                      num1 = result.toString();
                      num2 = "";
                      operator = "";
                    });
                  },
                  child: Text("=", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "div",
                  shape: CircleBorder(),
                  onPressed: () {
                    operator = "/";
                  },
                  child: Text("/", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),

            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: "del",
                  backgroundColor: Colors.lightBlue,
                  shape: CircleBorder(),
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        if (num1.isNotEmpty) {
                          num1 = num1.substring(0, num1.length - 1);
                          ShowVal = num1.isEmpty ? "0" : num1;
                        }
                      } else {
                        if (num2.isNotEmpty) {
                          num2 = num2.substring(0, num2.length - 1);
                          ShowVal = num2.isEmpty ? "0" : num2;
                        }
                      }
                    });
                  },
                  child: Text(
                    "DEL",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "per",
                  backgroundColor: Colors.redAccent,
                  shape: CircleBorder(),
                  onPressed: () {
                    operator = "%";
                  },
                  child: Text(
                    "%",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "pow",
                  backgroundColor: Colors.redAccent,
                  shape: CircleBorder(),
                  onPressed: () {
                    operator = "^";
                  },
                  child: Text(
                    "^",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: "sqrt",
                  backgroundColor: Colors.redAccent,
                  shape: CircleBorder(),
                  onPressed: () {
                    operator = "√";
                    setState(() {
                      if (num1.isEmpty) return;
                      double x = double.parse(num1);
                      double sqrt = x;
                      for (int i = 1; i <= 10; i++) {
                        sqrt = 0.5 * (sqrt + x / sqrt);
                      }
                      result = sqrt;
                      ShowVal = result.toString();
                      num1 = result.toString();
                      num2 = "";
                      operator = "";
                    });
                  },
                  child: Text(
                    "√",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
