import 'package:flutter/material.dart';
import 'dart:async';

class TimeApp extends StatefulWidget {
  const TimeApp({super.key});

  @override
  State<TimeApp> createState() => _TimeAppState();
}

class _TimeAppState extends State<TimeApp> {

  int timeLeft = 1;
  Timer? _timer; //global
  final TextEditingController _controller = TextEditingController();

  void _startCountDown(){
    _timer?.cancel();
    if (_controller.text.isNotEmpty){
      timeLeft = int.tryParse(_controller.text) ?? timeLeft;
    }

    _timer = Timer.periodic(Duration(seconds: 1), (timer){
      setState(() {
        timeLeft -= 1;
        if (timeLeft <= 0){
          timer.cancel();
        }
      });
    });
  }

  void _stopCountDown(){
    
    setState(() {
      _timer?.cancel();
      timeLeft = timeLeft;
      
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              timeLeft == 0 ? "DONE" : timeLeft.toString(), 
              style: TextStyle(fontSize: 70),
            ),

            SizedBox(
              width: 200,
              child: TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter the period (s): ",
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            MaterialButton(
              onPressed: _startCountDown,
              child: Text("START", style: TextStyle(fontSize: 30),),
              color: Colors.green[300],
            ),

            MaterialButton(
              onPressed: _stopCountDown,
              child: const Text("STOP", style: TextStyle(fontSize: 30)),
              color: Colors.red[300],
            )
          ],
        ),
      ),
    );
  }
}