import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Responsive Flutter App',
      debugShowCheckedModeBanner: false,
      home: ResponsiveHomePage(),
    );
  }
}

class ResponsiveHomePage extends StatelessWidget {
  // Breakpoints for different screen sizes
  static const int mobileBreakpoint = 600;
  static const int tabletBreakpoint = 1200;

  @override
  Widget build(BuildContext context) {
    // Get screen width using MediaQuery
    double screenWidth = MediaQuery.of(context).size.width;

    // Determine which layout to display based on screen width
    if (screenWidth < mobileBreakpoint) {
      return MobileLayout();
    } else if (screenWidth < tabletBreakpoint) {
      return TabletLayout();
    } else {
      return DesktopLayout();
    }
  }
}

// Mobile Layout
class MobileLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mobile Layout"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              color: Colors.blue,
              height: 200,
              child: Center(child: Text("Mobile Header", style: TextStyle(color: Colors.white, fontSize: 20))),
            ),
            SizedBox(height: 16),
            Container(
              color: Colors.green,
              height: 200,
              child: Center(child: Text("Mobile Main Content", style: TextStyle(color: Colors.white, fontSize: 18))),
            ),
            SizedBox(height: 16),
            Container(
              color: Colors.orange,
              height: 100,
              child: Center(child: Text("Mobile Footer", style: TextStyle(color: Colors.white, fontSize: 18))),
            ),
          ],
        ),
      ),
    );
  }
}

// Tablet Layout
class TabletLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tablet Layout"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              color: Colors.blue,
              height: 250,
              child: Center(child: Text("Tablet Header", style: TextStyle(color: Colors.white, fontSize: 24))),
            ),
            SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.green,
                    height: 250,
                    child: Center(child: Text("Left Panel", style: TextStyle(color: Colors.white, fontSize: 18))),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Container(
                    color: Colors.orange,
                    height: 250,
                    child: Center(child: Text("Right Panel", style: TextStyle(color: Colors.white, fontSize: 18))),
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

// Desktop Layout
class DesktopLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Desktop Layout"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(32),
        child: Row(
          children: [
            NavigationRail(
              selectedIndex: 0,
              destinations: [
                NavigationRailDestination(
                  icon: Icon(Icons.home),
                  label: Text("Home"),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.settings),
                  label: Text("Settings"),
                ),
              ],
            ),
            SizedBox(width: 32),
            Expanded(
              child: Column(
                children: [
                  Container(
                    color: Colors.blue,
                    height: 250,
                    child: Center(child: Text("Desktop Header", style: TextStyle(color: Colors.white, fontSize: 24))),
                  ),
                  SizedBox(height: 32),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          color: Colors.green,
                          height: 250,
                          child: Center(child: Text("Main Content", style: TextStyle(color: Colors.white, fontSize: 18))),
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Container(
                          color: Colors.orange,
                          height: 250,
                          child: Center(child: Text("Sidebar", style: TextStyle(color: Colors.white, fontSize: 18))),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
