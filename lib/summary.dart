import 'package:final_project_coffee/details.dart';
import 'package:final_project_coffee/signin.dart';
import 'package:flutter/material.dart';
Widget summaryDisplay(String title, String subtitle) {
  return Row(
    children: [
      Text(
        title,
        style: TextStyle(
          color: Colors.brown,
          fontSize: 20,
        ),
      ),
      Spacer(),
      Text(
        subtitle,
        style: TextStyle(
          color: Colors.brown,
          fontSize: 20,
        ),
      )
    ],
  );
}
class Summary extends StatelessWidget {
  const Summary({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
            onTap: (() => Navigator.push(context, MaterialPageRoute(builder: (context){return Details();}))),
            child: Icon(Icons.arrow_back_ios_new)),
        title: Text(
          "Summary",
          style: TextStyle(
            color: Colors.brown,
            fontSize: 30,
          ),
        ),
        backgroundColor: Colors.brown[50],
        elevation: 0,
        toolbarHeight: 100,
      ),
      body: content(context),
    );
  }

  Widget content(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 200,
              child: Image.asset('assets/image.png'),
            ),
            SizedBox(
              height: 20,
            ),
            Column(
              children: [
                Text(
                  "Order :",
                  style: TextStyle(
                    color: Colors.brown,
                    fontSize: 20,
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Row(
                    children: [
                      Text(
                        "Latte",
                        style: TextStyle(
                          color: Colors.brown,
                          fontSize: 20,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "x1",
                        style: TextStyle(
                          color: Colors.brown,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 50,
                ),
                Text(
                  "---------------------------------------------"*4,
                  style: TextStyle(color: Colors.brown),
                ),
                SizedBox(
                  height: 20,
                ),
                summaryDisplay("Total", "XXX.XX"),
                SizedBox(
                  height: 20,
                ),
                summaryDisplay("Tax", "XX.XX"),
                SizedBox(
                  height: 20,
                ),
                summaryDisplay("Discount", "X.XX"),
                SizedBox(
                  height: 100,
                ),
                GestureDetector(
                  onTap: (() => Navigator.push(context, MaterialPageRoute(builder: (context){return SignIn();}))),
                  child: Container(
                    height: 60,
                    width: 130,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20), color: Colors.brown),
                    child: Center(
                      child: Text(
                        "Pay",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

