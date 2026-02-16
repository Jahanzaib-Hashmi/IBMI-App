import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ibmi/utils/calculate.dart';
import 'package:ibmi/widgets/info_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BmiPage extends StatefulWidget {
  const BmiPage({super.key});

  @override
  State<BmiPage> createState() => _BmiPageState();
}

class _BmiPageState extends State<BmiPage> {

  double? _deviceHeight, _deviceWidth;

  int _age = 25, _weight = 160, _height = 70, _gender = 0;

  @override
  Widget build(BuildContext context) {
    _deviceHeight = MediaQuery.of(context).size.height;
    _deviceWidth = MediaQuery.of(context).size.width;
    return CupertinoPageScaffold(
        child: Center(
          child: Container(
            height: _deviceHeight! * 0.85,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 10,),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _ageSelectContainer(),
                    _weightSelectContainer(),
                  ],
                ),
                _heightSelectionContainer(),
                _genderSelectContainer(),
                _calculateBMIButton(),
              ],
            ),
          ),
        )
    );
  }

  Widget _ageSelectContainer() {
    return InfoCard(
      width: _deviceWidth! * 0.45,
      height: _deviceHeight! * 0.20,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("Your Age", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400, color: Colors.black)),
          Text(_age.toString(), style: TextStyle(fontSize: 45, fontWeight: FontWeight.w700, color: Colors.black)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 50,
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    setState(() {
                      _age--;
                    });
                  },
                  child: Text('-', style: TextStyle(fontSize: 25, color: Colors.red)),
                ),
              ),
              SizedBox(
                width: 50,
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    setState(() {
                      _age++;
                    });
                  },
                  child: Text('+', style: TextStyle(fontSize: 25, color: Colors.blue)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _weightSelectContainer() {
    return InfoCard(
      width: _deviceWidth! * 0.45,
      height: _deviceHeight! * 0.20,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("Your Weight(lbs)", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400, color: Colors.black)),
          Text(_weight.toString(), style: TextStyle(fontSize: 45, fontWeight: FontWeight.w700, color: Colors.black)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 50,
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    setState(() {
                      _weight--;
                    });
                  },
                  child: Text('-', style: TextStyle(fontSize: 25, color: Colors.red)),
                ),
              ),
              SizedBox(
                width: 50,
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    setState(() {
                      _weight++;
                    });
                  },
                  child: Text('+', style: TextStyle(fontSize: 25, color: Colors.blue)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _heightSelectionContainer() {
    return InfoCard(
      width: _deviceWidth! * 0.90,
      height: _deviceHeight! * 0.20,
      child: Column(
        children: [
          Text("Your Height(inches)", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400, color: Colors.black)),
          Text(_height.toString(), style: TextStyle(fontSize: 45, fontWeight: FontWeight.w700, color: Colors.black)),
          SizedBox(
            width: _deviceWidth! * 0.80,
            child: CupertinoSlider(
              min: 0,
              max: 96,
              divisions: 96,
              value: _height.toDouble(),
              onChanged: (_value) {
                setState(() {
                  _height = _value.toInt();
                });
              },
            ),
          )
        ],
      ),
    );
  }

  Widget _genderSelectContainer() {
    return InfoCard(
      width: _deviceWidth! * 0.90,
      height: _deviceHeight! * 0.15,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            "Gender",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: Colors.black,
            ),
          ),
          CupertinoSlidingSegmentedControl(
            groupValue: _gender,
            children: {
              0: Text('Male'),
              1: Text('Female'),
            },
            onValueChanged: (_value) {
              setState(() {
                _gender = _value as int;
              });
            },
          )
        ],
      ),
    );
  }

  Widget _calculateBMIButton() {
    return Container(
      height: _deviceHeight! * 0.08,
      child: CupertinoButton.filled(
        child: Text("Calculate BMI", style: TextStyle(color: Colors.black)),
        onPressed: () {
          if (_height > 0 && _weight > 0 && _age > 0) {
            double _bmi = calculateBMI(_height, _weight);
            _showResultDialog(_bmi);
          }
        },
      ),
    );
  }

  void _showResultDialog(double _bmi) {
    String? _status;
    if (_bmi < 18.5) {
      _status = "UnderWeight";
    } else if (_bmi >= 18.5 && _bmi < 25) {
      _status = "Normal";
    } else if (_bmi >= 25 && _bmi < 30) {
      _status = "OverWeight";
    } else if (_bmi > 30) {
      _status = "Obese";
    }
    showCupertinoDialog(
        context: context,
        builder: (BuildContext _context) {
          return CupertinoAlertDialog(
            title: Text(_status!),
            content: Text(_bmi.toStringAsFixed(2)),
            actions: [
              CupertinoDialogAction(
                child: Text('OK!'),
                onPressed: () {
                  _saveResult(_bmi.toString(), _status!);
                  Navigator.pop(_context);
                },
              )
            ],
          );
        });
  }

  void _saveResult(String _bmi, String _status) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("bmi_date", DateTime.now().toString());
    await prefs.setStringList("bmi_data", <String>[_bmi, _status]);
  }

}
