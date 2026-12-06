import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const DlsLiteApp());
}

class DlsLiteApp extends StatelessWidget {
  const DlsLiteApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DLS Lite',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF6366F1),
          secondary: const Color(0xFF22C55E),
          surface: const Color(0xFF1E293B),
          background: const Color(0xFF0F172A),
        ),
        fontFamily: 'Roboto',
      ),
      home: const MainMenuScreen(),
    );
  }
}

// ==================== GAME STATE / MODELS ====================

class GameData {
  static String teamName = 'Dream FC';
  static int coins = 500;
  static int stadiumLevel = 1;
  static int teamRating = 65;
  static List<Player> squad = [
    Player('Marcus', 'ST', 70, 500),
    Player('Lucas', 'MID', 68, 400),
    Player('Silva', 'DEF', 65, 350),
    Player('Titan', 'GK', 67, 450),
  ];
}

class Player {
  final String name;
  final String position;
  int rating;
  final int cost;

  Player(this.name, this.position, this.rating, this.cost);
}

// ==================== MAIN MENU ====================

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({Key? key}) : super(key: key);

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen> {
  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${GameData.teamName} (Rating: ${GameData.teamRating})'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  const Icon(Icons.monetization_on, color: Colors.amber, size: 20),
                  const SizedBox(width: 6),
                  Text(
                    '${GameData.coins}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F172A), Color(0xFF1E1B4B)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Club Logo badge
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Colors.indigo, Colors.blueAccent],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.indigo.withOpacity(0.5),
                        blurRadius: 15,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Icon(Icons.sports_soccer, size: 60, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'DLS LITE 2026',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                    color: Colors.white,
                  ),
                ),
                const Text(
                  'Dream League Simulation',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 40),

                // Menu Buttons
                _MenuButton(
                  icon: Icons.play_arrow_rounded,
                  label: 'PLAY MATCH',
                  color: Colors.green,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const MatchScreen()),
                    );
                    _refresh();
                  },
                ),
                const SizedBox(height: 16),
                _MenuButton(
                  icon: Icons.group,
                  label: 'MY SQUAD',
                  color: Colors.indigo,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SquadScreen()),
                    );
                    _refresh();
                  },
                ),
                const SizedBox(height: 16),
                _MenuButton(
                  icon: Icons.shopping_cart,
                  label: 'TRANSFER MARKET',
                  color: Colors.orange,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const TransferMarketScreen()),
                    );
                    _refresh();
                  },
                ),
                const SizedBox(height: 16),
                _MenuButton(
                  icon: Icons.stadium,
                  label: 'STADIUM (Lvl ${GameData.stadiumLevel})',
                  color: Colors.purple,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const StadiumScreen()),
                    );
                    _refresh();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _MenuButton({
    Key? key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 6,
        ),
        icon: Icon(icon, size: 26),
        label: Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        onPressed: onTap,
      ),
    );
  }
}

// ==================== MATCH SCREEN (GAMEPLAY SIMULATOR) ====================

class MatchScreen extends StatefulWidget {
  const MatchScreen({Key? key}) : super(key: key);

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> {
  int _homeScore = 0;
  int _awayScore = 0;
  int _minute = 0;
  bool _matchEnded = false;
  Timer? _timer;
  String _commentary = 'Kickoff! The match is underway.';
  
  // Ball position on pitch (0.0 to 1.0)
  double _ballX = 0.5;
  double _ballY = 0.5;

  final Random _rand = Random();

  @override
  void initState() {
    super.initState();
    _startMatch();
  }

  void _startMatch() {
    _timer = Timer.periodic(const Duration(milliseconds: 800), (timer) {
      if (_minute >= 90) {
        _timer?.cancel();
        setState(() {
          _matchEnded = true;
          _commentalityEnd();
        });
        return;
      }

      setState(() {
        _minute += 3;
        
        // Random ball movement
        _ballX = _rand.nextDouble();
        _ballY = _rand.nextDouble();

        // Match event calculation
        int eventRoll = _rand.nextInt(100);
        if (eventRoll < 25 * (GameData.teamRating / 70)) {
          _homeScore++;
          _commentary = 'GOAL! Brilliant strike by ${GameData.teamName}!';
        } else if (eventRoll > 80) {
          _awayScore++;
          _commentary = 'Goal scored by opponent team!';
        } else if (eventRoll > 50) {
          _commentary = 'Close chance! Great defense denies a shot.';
        } else {
          _commentary = 'Midfield battle in progress...';
        }
      });
    });
  }

  void _commentalityEnd() {
    int reward = (_homeScore > _awayScore) ? 150 : (_homeScore == _awayScore ? 75 : 30);
    reward *= GameData.stadiumLevel;
    GameData.coins += reward;
    _commentary = 'Full Time! You earned $reward coins.';
  }

  // Quick Action buttons during match
  void _triggerAction(String actionType) {
    if (_matchEnded) return;
    setState(() {
      double chance = _rand.nextDouble();
      if (actionType == 'pass') {
        _commentary = chance > 0.4 ? 'Smooth passing sequence maintained possession.' : 'Interception by opponent!';
      } else if (actionType == 'shoot') {
        if (chance > (0.5 - (GameData.teamRating - 65) * 0.01)) {
          _homeScore++;
          _commentary = 'UNBELIEVABLE LONG RANGE GOAL!';
        } else {
          _commentary = 'Shot saved brilliantly by the goalkeeper!';
        }
      } else if (actionType == 'tackle') {
        _commentary = chance > 0.3 ? 'Clean tactical tackle won the ball back.' : 'Foul conceded!';
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Live Match - ' + ( _matchEnded ? 'FULL TIME' : "$_minute'" )),
        automaticallyImplyLeading: _matchEnded,
      ),
      body: Column(
        children: [
          // Scoreboard Header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
            color: const Color(0xFF1E293B),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(GameData.teamName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const Text('Home', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '$_homeScore  -  $_awayScore',
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.amber),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: const [
                      Text('Opponent FC', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text('Away', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Virtual Football Pitch (Mini Radar View)
          Expanded(
            flex: 3,
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF15803D),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white70, width: 2),
              ),
              child: Stack(
                children: [
                  // Center circle
                  Center(
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white54, width: 2),
                      ),
                    ),
                  ),
                  // Halfway line
                  Center(
                    child: Container(
                      width: 2,
                      color: Colors.white54,
                    ),
                  ),
                  // Ball position indicator
                  Align(
                    alignment: Alignment(
                      (_ballX * 2) - 1,
                      (_ballY * 2) - 1,
                    ),
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: Colors.black, blurRadius: 4)],
                      ),
                      child: const Center(
                        child: Icon(Icons.sports_soccer, size: 14, color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Commentary Box
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.announcement, color: Colors.amber),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _commentary,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Match Controls / Action Buttons
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: _matchEnded
                ? SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      onPressed: () => Navigator.pop(context),
                      child: const Text('CONTINUE', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _MatchBtn(label: 'PASS (A)', color: Colors.blue, onTap: () => _triggerAction('pass')),
                      _MatchBtn(label: 'SHOOT (B)', color: Colors.red, onTap: () => _triggerAction('shoot')),
                      _MatchBtn(label: 'TACKLE (C)', color: Colors.orange, onTap: () => _triggerAction('tackle')),
                    ],
                  ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _MatchBtn extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _MatchBtn({Key? key, required this.label, required this.color, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: onTap,
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}

// ==================== SQUAD SCREEN ====================

class SquadScreen extends StatefulWidget {
  const SquadScreen({Key? key}) : super(key: key);

  @override
  State<SquadScreen> createState() => _SquadScreenState();
}

class _SquadScreenState extends State<SquadScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Squad')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: GameData.squad.length,
        itemBuilder: (context, index) {
          final player = GameData.squad[index];
          return Card(
            color: const Color(0xFF1E293B),
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.indigoAccent,
                child: Text(player.position, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
              title: Text(player.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Rating: ${player.rating}'),
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: player.rating >= 99 ? null : () {
                  int upgradeCost = player.rating * 15;
                  if (GameData.coins >= upgradeCost) {
                    setState(() {
                      GameData.coins -= upgradeCost;
                      player.rating += 2;
                      _recalculateTeamRating();
                    });
                    ScaffoldMessenger.format(context) // safe fallback
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${player.name} upgraded successfully!')),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Not enough coins!')),
                    );
                  }
                },
                child: Text('Upgrade (${player.rating * 15})'),
              ),
            ),
          );
        },
      ),
    );
  }

  void _recalculateTeamRating() {
    int sum = 0;
    for (var p in GameData.squad) {
      sum += p.rating;
    }
    GameData.teamRating = (sum / GameData.squad.length).round();
  }
}

// ==================== TRANSFER MARKET ====================

class TransferMarketScreen extends StatefulWidget {
  const TransferMarketScreen({Key? key}) : super(key: key);

  @override
  State<TransferMarketScreen> createState() => _TransferMarketScreenState();
}

class _TransferMarketScreenState extends State<TransferMarketScreen> {
  final List<Player> _marketPlayers = [
    Player('Mbappe', 'ST', 88, 1200),
    Player('De Bruyne', 'MID', 87, 1100),
    Player('Van Dijk', 'DEF', 86, 1000),
    Player('Alisson', 'GK', 85, 950),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transfer Market')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _marketPlayers.length,
        itemBuilder: (context, index) {
          final player = _marketPlayers[index];
          return Card(
            color: const Color(0xFF1E293B),
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.orange,
                child: Text(player.position, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
              title: Text(player.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Rating: ${player.rating} | Cost: ${player.cost} coins'),
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, foregroundColor: Colors.black),
                onPressed: () {
                  if (GameData.coins >= player.cost) {
                    setState(() {
                      GameData.coins -= player.cost;
                      GameData.squad.add(player);
                      _marketPlayers.removeAt(index);
                      _recalculateTeamRating();
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Signed ${player.name} to your club!')),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Insufficient coins! Play more matches.')),
                    );
                  }
                },
                child: const Text('Sign'),
              ),
            ),
          );
        },
      ),
    );
  }

  void _recalculateTeamRating() {
    int sum = 0;
    for (var p in GameData.squad) {
      sum += p.rating;
    }
    GameData.teamRating = (sum / GameData.squad.length).round();
  }
}

// ==================== STADIUM SCREEN ====================

class StadiumScreen extends StatefulWidget {
  const StadiumScreen({Key? key}) : super(key: key);

  @override
  State<StadiumScreen> createState() => _StadiumScreenState();
}

class _StadiumScreenState extends State<StadiumScreen> {
  @override
  Widget build(BuildContext context) {
    int upgradeCost = GameData.stadiumLevel * 600;
    return Scaffold(
      appBar: AppBar(title: const Text('Club Stadium')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.stadium, size: 90, color: Colors.purpleAccent),
            const SizedBox(height: 20),
            Text(
              'Stadium Level ${GameData.stadiumLevel}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Upgrading your stadium increases coin match bonuses!',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: GameData.stadiumLevel >= 5 ? null : () {
                  if (GameData.coins >= upgradeCost) {
                    setState(() {
                      GameData.coins -= upgradeCost;
                      GameData.stadiumLevel++;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Stadium upgraded successfully!')),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Not enough coins for stadium upgrade!')),
                    );
                  }
                },
                child: Text(
                  GameData.stadiumLevel >= 5 ? 'MAX LEVEL' : 'UPGRADE STADIUM ($upgradeCost Coins)',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
