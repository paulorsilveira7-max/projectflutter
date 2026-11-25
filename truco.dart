import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const TrucoApp());
}

class TrucoApp extends StatelessWidget {
  const TrucoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contador de Truco',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF10B981),
          secondary: Color(0xFFF59E0B),
        ),
      ),
      home: const TrucoCounterPage(),
    );
  }
}

class TrucoCounterPage extends StatefulWidget {
  const TrucoCounterPage({super.key});

  @override
  State<TrucoCounterPage> createState() => _TrucoCounterPageState();
}

class _TrucoCounterPageState extends State<TrucoCounterPage> {
  String _team1Name = 'NÓS';
  String _team2Name = 'ELES';

  int _team1Score = 0;
  int _team2Score = 0;

  int _team1Wins = 0;
  int _team2Wins = 0;

  final int _maxScore = 12;

  void _addPoints(int team, int points) {
    HapticFeedback.mediumImpact();

    setState(() {
      if (team == 1) {
        _team1Score = (_team1Score + points).clamp(0, _maxScore);
      } else {
        _team2Score = (_team2Score + points).clamp(0, _maxScore);
      }
    });

    if (_team1Score == _maxScore) {
      _handleWin(1);
    } else if (_team2Score == _maxScore) {
      _handleWin(2);
    }
  }

  void _handleWin(int winningTeam) {
    HapticFeedback.heavyImpact();
    final winnerName = winningTeam == 1 ? _team1Name : _team2Name;

    setState(() {
      if (winningTeam == 1) {
        _team1Wins++;
      } else {
        _team2Wins++;
      }
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Column(
          children: [
            Icon(Icons.emoji_events_rounded, color: Color(0xFFF59E0B), size: 64),
            SizedBox(height: 12),
            Text(
              'FIM DE QUEDA!',
              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5),
            ),
          ],
        ),
        content: Text(
          'A dupla "$winnerName" venceu a partida!',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18, color: Colors.white70),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF10B981),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
              _resetCurrentRound();
            },
            icon: const Icon(Icons.refresh_rounded),
            label: const Text(
              'NOVA PARTIDA',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  void _resetCurrentRound() {
    HapticFeedback.selectionClick();
    setState(() {
      _team1Score = 0;
      _team2Score = 0;
    });
  }

  void _resetAll() {
    HapticFeedback.heavyImpact();
    setState(() {
      _team1Score = 0;
      _team2Score = 0;
      _team1Wins = 0;
      _team2Wins = 0;
    });
  }

  void _editTeamName(int team) {
    final controller = TextEditingController(
      text: team == 1 ? _team1Name : _team2Name,
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Editar nome da dupla'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.characters,
          maxLength: 12,
          decoration: InputDecoration(
            hintText: 'Nome da dupla',
            filled: true,
            fillColor: const Color(0xFF0F172A),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF10B981),
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final newName = controller.text.trim().toUpperCase();
              if (newName.isNotEmpty) {
                setState(() {
                  if (team == 1) {
                    _team1Name = newName;
                  } else {
                    _team2Name = newName;
                  }
                });
              }
              Navigator.pop(context);
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isMaoDeOnze = _team1Score == 11 || _team2Score == 11;
    final bool isMaoDeFerro = _team1Score == 11 && _team2Score == 11;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.style_rounded, color: Color(0xFF10B981)),
            SizedBox(width: 8),
            Text(
              'MARCADOR DE TRUCO',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
                fontSize: 18,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Zerar partida atual',
            icon: const Icon(Icons.restart_alt_rounded),
            onPressed: _resetCurrentRound,
          ),
          IconButton(
            tooltip: 'Zerar tudo (incluindo vitórias)',
            icon: const Icon(Icons.delete_sweep_rounded, color: Colors.redAccent),
            onPressed: _resetAll,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Banner dinâmico de Mão de 11 / Mão de Ferro
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: isMaoDeOnze ? 42 : 0,
              width: double.infinity,
              margin: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: isMaoDeOnze ? 8 : 0,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isMaoDeFerro
                      ? [Colors.red.shade800, Colors.orange.shade800]
                      : [const Color(0xFFF59E0B), const Color(0xFFD97706)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  isMaoDeFerro
                      ? '🔥 MÃO DE FERRO! (NO ESCURO) 🔥'
                      : '⚠️ ATENÇÃO: MÃO DE 11! ⚠️',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),

            // Área Principal dos dois times
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildTeamCard(
                        teamIndex: 1,
                        name: _team1Name,
                        score: _team1Score,
                        wins: _team1Wins,
                        accentColor: const Color(0xFF10B981), // Verde Esmeralda
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildTeamCard(
                        teamIndex: 2,
                        name: _team2Name,
                        score: _team2Score,
                        wins: _team2Wins,
                        accentColor: const Color(0xFF3B82F6), // Azul Royal
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamCard({
    required int teamIndex,
    required String name,
    required int score,
    required int wins,
    required Color accentColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: score == 11 ? const Color(0xFFF59E0B) : accentColor.withOpacity(0.3),
          width: score == 11 ? 2.5 : 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: accentColor.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Cabeçalho do Card (Nome + Vitórias)
          Padding(
            padding: const EdgeInsets.only(top: 16, left: 12, right: 12),
            child: Column(
              children: [
                InkWell(
                  onTap: () => _editTeamName(teamIndex),
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            name,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: accentColor,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(Icons.edit_rounded, size: 14, color: accentColor.withOpacity(0.7)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                // Contador de quedas ganhas
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.emoji_events_rounded, size: 16, color: Color(0xFFF59E0B)),
                      const SizedBox(width: 6),
                      Text(
                        '$wins',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Pontuação Grande com Animação
          GestureDetector(
            onTap: () => _addPoints(teamIndex, 1),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return ScaleTransition(scale: animation, child: child);
              },
              child: Text(
                '$score',
                key: ValueKey<int>(score),
                style: TextStyle(
                  fontSize: 88,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: accentColor.withOpacity(0.5),
                      blurRadius: 24,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Controles de Pontuação
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                // Linha +1 e -1
                Row(
                  children: [
                    Expanded(
                      child: _ScoreButton(
                        label: '-1',
                        color: Colors.redAccent.withOpacity(0.2),
                        textColor: Colors.redAccent,
                        onTap: () => _addPoints(teamIndex, -1),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child: _ScoreButton(
                        label: '+1',
                        color: accentColor,
                        textColor: Colors.white,
                        isPrimary: true,
                        onTap: () => _addPoints(teamIndex, 1),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Botões de Truco (+3, +6)
                Row(
                  children: [
                    Expanded(
                      child: _ScoreButton(
                        label: '+3\nTRUCO',
                        color: const Color(0xFF334155),
                        textColor: const Color(0xFFF59E0B),
                        fontSize: 13,
                        onTap: () => _addPoints(teamIndex, 3),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _ScoreButton(
                        label: '+6\nSEIS',
                        color: const Color(0xFF334155),
                        textColor: const Color(0xFFF59E0B),
                        fontSize: 13,
                        onTap: () => _addPoints(teamIndex, 6),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Botões de Truco (+9, +12)
                Row(
                  children: [
                    Expanded(
                      child: _ScoreButton(
                        label: '+9\nNOVE',
                        color: const Color(0xFF334155),
                        textColor: Colors.orangeAccent,
                        fontSize: 13,
                        onTap: () => _addPoints(teamIndex, 9),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _ScoreButton(
                        label: '+12\nDOZE',
                        color: const Color(0xFF334155),
                        textColor: Colors.redAccent,
                        fontSize: 13,
                        onTap: () => _addPoints(teamIndex, 12),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreButton extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;
  final bool isPrimary;
  final double fontSize;

  const _ScoreButton({
    required this.label,
    required this.color,
    required this.textColor,
    required this.onTap,
    this.isPrimary = false,
    this.fontSize = 18,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: isPrimary ? 52 : 48,
          alignment: Alignment.center,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.w800,
              fontSize: fontSize,
              height: 1.1,
            ),
          ),
        ),
      ),
    );
  }
}