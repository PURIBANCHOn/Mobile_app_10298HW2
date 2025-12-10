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

  // ------------------------------
  //   ปุ่มขนาดเท่ากันทุกปุ่ม 60x60
  // ------------------------------
  Widget buildButton(
    String text, {
    Color bg = Colors.blue,
    Function()? onTap,
    Color textColor = Colors.white,
  }) {
    return SizedBox(
      width: 60, // ทุกปุ่มกว้างเท่ากัน
      height: 60, // ทุกปุ่มสูงเท่ากัน
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10), // มุมโค้งนิดหน่อย
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: onTap,
        child: Text(text, style: TextStyle(fontSize: 20, color: textColor)),
      ),
    );
  }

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

            // Row 1
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildButton(
                  "7",
                  onTap: () {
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
                ),
                SizedBox(width: 10),
                buildButton(
                  "8",
                  onTap: () {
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
                ),
                SizedBox(width: 10),
                buildButton(
                  "9",
                  onTap: () {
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
                ),
                SizedBox(width: 10),
                buildButton(
                  "+",
                  bg: Colors.orange,
                  onTap: () {
                    operator = "+";
                  },
                ),
              ],
            ),

            SizedBox(height: 10),

            // Row 2
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildButton(
                  "4",
                  onTap: () {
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
                ),
                SizedBox(width: 10),
                buildButton(
                  "5",
                  onTap: () {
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
                ),
                SizedBox(width: 10),
                buildButton(
                  "6",
                  onTap: () {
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
                ),
                SizedBox(width: 10),
                buildButton(
                  "-",
                  bg: Colors.orange,
                  onTap: () {
                    operator = "-";
                  },
                ),
              ],
            ),

            SizedBox(height: 10),

            // Row 3
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildButton(
                  "1",
                  onTap: () {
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
                ),
                SizedBox(width: 10),
                buildButton(
                  "2",
                  onTap: () {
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
                ),
                SizedBox(width: 10),
                buildButton(
                  "3",
                  onTap: () {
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
                ),
                SizedBox(width: 10),
                buildButton(
                  "*",
                  bg: Colors.orange,
                  onTap: () {
                    operator = "*";
                  },
                ),
              ],
            ),

            SizedBox(height: 10),

            // Row 4
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildButton(
                  "0",
                  onTap: () {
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
                ),
                SizedBox(width: 10),
                buildButton(
                  "C",
                  bg: Colors.purple,
                  onTap: () {
                    setState(() {
                      num1 = "";
                      num2 = "";
                      operator = "";
                      ShowVal = "0";
                    });
                  },
                ),
                SizedBox(width: 10),
                buildButton(
                  "=",
                  bg: Colors.green,
                  onTap: () {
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
                ),
                SizedBox(width: 10),
                buildButton(
                  "/",
                  bg: Colors.orange,
                  onTap: () {
                    operator = "/";
                  },
                ),
              ],
            ),

            SizedBox(height: 10),

            // Row 5
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildButton(
                  "DEL",
                  bg: Colors.red,
                  onTap: () {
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
                ),
                SizedBox(width: 10),
                buildButton(
                  "%",
                  bg: Colors.green,
                  onTap: () {
                    operator = "%";
                  },
                ),
                SizedBox(width: 10),
                buildButton(
                  "^",
                  bg: Colors.green,
                  onTap: () {
                    operator = "^";
                  },
                ),
                SizedBox(width: 10),
                buildButton(
                  "√",
                  bg: Colors.green,
                  onTap: () {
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
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
