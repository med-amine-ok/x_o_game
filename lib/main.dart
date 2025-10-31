import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';

// Define text styles at the app level for consistent use throughout
final TextStyle appTitleStyle = GoogleFonts.pressStart2p(
  textStyle: const TextStyle(color: Colors.white, fontSize: 24),
);

final TextStyle appButtonStyle = GoogleFonts.pressStart2p(
  textStyle: const TextStyle(color: Colors.white, fontSize: 14),
);

final TextStyle appScoreStyle = GoogleFonts.pressStart2p(
  textStyle: const TextStyle(color: Colors.white, letterSpacing: 3, fontSize: 15),
);

final TextStyle appGridTextStyle = GoogleFonts.pressStart2p(
  textStyle: const TextStyle(color: Colors.white, letterSpacing: 3, fontSize: 25),
);

final TextStyle appDialogTextStyle = GoogleFonts.pressStart2p(
  textStyle: const TextStyle(color: Colors.white, letterSpacing: 3, fontSize: 15),
);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TIC TAC TOE',
      home: const EntryScreen(),
    );
  }
}

class EntryScreen extends StatelessWidget {
  const EntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'TIC TAC TOE',
              style: appTitleStyle,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SizeSelectionScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.grey[800],
                textStyle: appButtonStyle,
              ),
              child: const Text('START GAME'),
            ),
          ],
        ),
      ),
    );
  }
}

class SizeSelectionScreen extends StatelessWidget {
  const SizeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white60,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'SELECT BOARD SIZE',
              style: appTitleStyle.copyWith(fontSize: 18),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MyHomePage(gridSize: 3)),
                );
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.grey[800],
                textStyle: appButtonStyle,
              ),
              child: const Text('3X3 (CLASSIC)'),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MyHomePage(gridSize: 4)),
                );
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.grey[800],
                textStyle: appButtonStyle,
              ),
              child: const Text('4X4'),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MyHomePage(gridSize: 5)),
                );
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.grey[800],
                textStyle: appButtonStyle,
              ),
              child: const Text('5X5'),
            ),
          ],
        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final int gridSize;

  const MyHomePage({super.key, required this.gridSize});

  @override
  State<MyHomePage> createState() => _MyHomePageState();

}

class _MyHomePageState extends State<MyHomePage> {

  bool ohTurn = true;
  late List<String> displayExoh;
  final Random _random = Random();
  bool _flippedBoard = false;
  bool _darkMode = false;
  bool _rainbowMode = false;
  int _eventCounter = 0;

  int ohScore = 0;
  int exScore = 0;
  int Boxtapped = 0;

  Color _getRandomColor() {
    return Color.fromRGBO(
      _random.nextInt(256),
      _random.nextInt(256),
      _random.nextInt(256),
      1,
    );
  }

  @override
  void initState() {
    super.initState();
    displayExoh = List.filled(widget.gridSize * widget.gridSize, '');
  }

  void _triggerRandomEvent() {
    _eventCounter++;
    if (_eventCounter % 3 == 0) {
      int eventType = _random.nextInt(5);

      switch (eventType) {
        case 0:
          setState(() {
            _flippedBoard = !_flippedBoard;
          });
          _showEventMessage("BOARD FLIPPED!");
          break;
        case 1:
          setState(() {
            _darkMode = !_darkMode;
          });
          _showEventMessage(_darkMode ? "DARK MODE!" : "NORMAL MODE!");
          break;
        case 2:
          setState(() {
            _rainbowMode = !_rainbowMode;
          });
          _showEventMessage(_rainbowMode ? "RAINBOW MODE!" : "COLORS NORMALIZED!");
          break;
        case 3:
          if (displayExoh.where((element) => element.isNotEmpty).length >= 2) {
            List<int> filledIndices = [];
            for (int i = 0; i < displayExoh.length; i++) {
              if (displayExoh[i].isNotEmpty) {
                filledIndices.add(i);
              }
            }
            filledIndices.shuffle();
            setState(() {
              String temp = displayExoh[filledIndices[0]];
              displayExoh[filledIndices[0]] = displayExoh[filledIndices[1]];
              displayExoh[filledIndices[1]] = temp;
            });
            _showEventMessage("PIECES SWAPPED!");
          }
          break;
        case 4:
          if (displayExoh.where((element) => element.isNotEmpty).isNotEmpty) {
            List<int> filledIndices = [];
            for (int i = 0; i < displayExoh.length; i++) {
              if (displayExoh[i].isNotEmpty) {
                filledIndices.add(i);
              }
            }
            filledIndices.shuffle();
            setState(() {
              displayExoh[filledIndices[0]] = '';
              Boxtapped--;
            });
            _showEventMessage("RANDOM CLEAR!");
          }
          break;
      }
    }
  }

  void _showEventMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: appButtonStyle),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _darkMode ? Colors.black : Colors.white,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: Container(
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Text('PLAYER O',
                                style: appScoreStyle.copyWith(
                                    color: _rainbowMode ? _getRandomColor() : Colors.grey[800]
                                )),
                            Text(ohScore.toString(),
                                style: appScoreStyle.copyWith(
                                    color: _rainbowMode ? _getRandomColor() : Colors.grey[800],fontSize: 20,
                                )),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Text('PLAYER X',
                                style: appScoreStyle.copyWith(
                                    color: _rainbowMode ? _getRandomColor() : Colors.grey[800]
                                )),
                            Text(exScore.toString(),
                                style: appScoreStyle.copyWith(
                                    color: _rainbowMode ? _getRandomColor() : Colors.grey[800] ,fontSize: 20,
                                )),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.5,
                child: GridView.builder(
                  itemCount: widget.gridSize * widget.gridSize,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: widget.gridSize,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    int displayIndex = _flippedBoard ? (widget.gridSize * widget.gridSize - 1) - index : index;
                    return GestureDetector(
                      onTap: () => _tapped(displayIndex),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: _rainbowMode ? _getRandomColor() : Colors.grey[700]!),
                          color: _rainbowMode ? _getRandomColor().withOpacity(0.2) : null,
                        ),
                        child: Center(
                          child: Text(
                            displayExoh[displayIndex],
                            style: appGridTextStyle.copyWith(
                              color: _rainbowMode ? _getRandomColor() : Colors.grey[800],
                              fontSize: _flippedBoard ? 25 : 25,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Expanded(
              child: Container(
                child: Center(
                  child: Column(
                    children: [
                      Text('TIC TAC TOE',
                          style: appTitleStyle.copyWith(
                              color: _rainbowMode ? _getRandomColor() : Colors.grey[800]
                          )),
                      const SizedBox(height: 30),
                      Text('${widget.gridSize}X${widget.gridSize} BOARD',
                          style: appScoreStyle.copyWith(
                              color: _rainbowMode ? _getRandomColor() : Colors.grey[800]
                          )),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _tapped(int index) {
    setState(() {
      if (ohTurn && displayExoh[index] == '') {
        displayExoh[index] = 'O';
        Boxtapped += 1;
      } else if (!ohTurn && displayExoh[index] == '') {
        displayExoh[index] = 'X';
        Boxtapped += 1;
      }
      ohTurn = !ohTurn;
      _checkwinner();
      _triggerRandomEvent();
    });
  }

  void _checkwinner() {
    // Check rows
    for (int row = 0; row < widget.gridSize; row++) {
      bool rowWin = true;
      String first = displayExoh[row * widget.gridSize];
      if (first == '') continue;

      for (int col = 1; col < widget.gridSize; col++) {
        if (displayExoh[row * widget.gridSize + col] != first) {
          rowWin = false;
          break;
        }
      }
      if (rowWin) {
        _showWinner(first);
        return;
      }
    }

    // Check columns
    for (int col = 0; col < widget.gridSize; col++) {
      bool colWin = true;
      String first = displayExoh[col];
      if (first == '') continue;

      for (int row = 1; row < widget.gridSize; row++) {
        if (displayExoh[row * widget.gridSize + col] != first) {
          colWin = false;
          break;
        }
      }
      if (colWin) {
        _showWinner(first);
        return;
      }
    }

    // Check diagonal 1 (top-left to bottom-right)
    bool diag1Win = true;
    String first = displayExoh[0];
    if (first != '') {
      for (int i = 1; i < widget.gridSize; i++) {
        if (displayExoh[i * widget.gridSize + i] != first) {
          diag1Win = false;
          break;
        }
      }
      if (diag1Win) {
        _showWinner(first);
        return;
      }
    }

    // Check diagonal 2 (top-right to bottom-left)
    bool diag2Win = true;
    first = displayExoh[widget.gridSize - 1];
    if (first != '') {
      for (int i = 1; i < widget.gridSize; i++) {
        if (displayExoh[i * widget.gridSize + (widget.gridSize - 1 - i)] != first) {
          diag2Win = false;
          break;
        }
      }
      if (diag2Win) {
        _showWinner(first);
        return;
      }
    }

    // Check for draw
    if (Boxtapped == widget.gridSize * widget.gridSize) {
      _showDraw();
    }
  }

  void _showDraw() {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: Text('DRAW! HAHAHA', style: appDialogTextStyle),
          content: Text('NOBODY WINS!', style: appButtonStyle),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                _clearBoard();
                Navigator.of(context).pop();
              },
              child: Text('PLAY AGAIN', style: appButtonStyle),
            ),
          ],
        );
      },
    );
  }

  void _showWinner(String winner) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          content: Text('LL WINNER IS: $winner',
              style: appDialogTextStyle.copyWith(
                  fontSize: 20,
                  color: winner == 'O' ? Colors.white : Colors.white
              )),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                _clearBoard();
                Navigator.of(context).pop();
              },
              child: Text('PLAY AGAIN', style: appButtonStyle),
            ),
          ],
        );
      },
    );
    setState(() {
      if (winner == 'O') {
        ohScore += 1;
      } else if (winner == 'X') {
        exScore += 1;
      }
    });
  }

  void _clearBoard() {
    setState(() {
      displayExoh = List.filled(widget.gridSize * widget.gridSize, '');
      _flippedBoard = false;
      _darkMode = false;
      _rainbowMode = false;
    });
    Boxtapped = 0;
    _eventCounter = 0;
  }
}