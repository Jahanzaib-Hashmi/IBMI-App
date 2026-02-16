import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ibmi/pages/bmi_page.dart';
import 'package:ibmi/pages/history_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  final List<Widget> _tabs = [BmiPage(), HistoryPage()];

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text("IBMI",),
      ),
      child: CupertinoTabScaffold(
          tabBar: CupertinoTabBar(
              items: [
                BottomNavigationBarItem(
                  icon: Icon(
                      CupertinoIcons.home
                  ),
                  label: "BMI"
                ),
                BottomNavigationBarItem(
                    icon: Icon(
                        CupertinoIcons.person
                    ),
                    label: "History"
                )
              ],
          ),
        tabBuilder: (context, index) {
            return CupertinoTabView(
              builder: (context) {
                return _tabs[index];
              },
            );
        },
      )
    );
  }
}
