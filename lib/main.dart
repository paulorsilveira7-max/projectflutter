import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const EaFc26SquadBuilderApp());
}

class EaFc26SquadBuilderApp extends StatelessWidget {
  const EaFc26SquadBuilderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EA FC 26 - Squad Builder & 16 Draft Packs',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0D14),
        primaryColor: const Color(0xFF00FF87),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00FF87),
          secondary: Color(0xFF00D2FF),
          surface: Color(0xFF131926),
        ),
      ),
      home: const SquadBuilderScreen(),
    );
  }
}

// ==================== MODELOS ====================

enum GameMode { draft, livre }

enum PlayerRole {
  goleiro,
  lateralEsquerdo,
  defensor,
  lateralDireito,
  meioCampo,
  atacante,
}

extension PlayerRoleExtension on PlayerRole {
  String get shortLabel {
    switch (this) {
      case PlayerRole.goleiro:
        return 'GOL';
      case PlayerRole.lateralEsquerdo:
        return 'LE';
      case PlayerRole.defensor:
        return 'DEF';
      case PlayerRole.lateralDireito:
        return 'LD';
      case PlayerRole.meioCampo:
        return 'MEI';
      case PlayerRole.atacante:
        return 'ATA';
    }
  }

  String get fullName {
    switch (this) {
      case PlayerRole.goleiro:
        return 'Goleiro';
      case PlayerRole.lateralEsquerdo:
        return 'Lateral Esquerdo';
      case PlayerRole.defensor:
        return 'Defensor';
      case PlayerRole.lateralDireito:
        return 'Lateral Direito';
      case PlayerRole.meioCampo:
        return 'Meio-Campo';
      case PlayerRole.atacante:
        return 'Atacante';
    }
  }

  Color get badgeColor {
    switch (this) {
      case PlayerRole.goleiro:
        return const Color(0xFFF59E0B);
      case PlayerRole.lateralEsquerdo:
        return const Color(0xFF38BDF8);
      case PlayerRole.defensor:
        return const Color(0xFF00B4D8);
      case PlayerRole.lateralDireito:
        return const Color(0xFF2DD4BF);
      case PlayerRole.meioCampo:
        return const Color(0xFF00FF87);
      case PlayerRole.atacante:
        return const Color(0xFFFF4D6D);
    }
  }
}

class FootballPlayer {
  final String id;
  final String name;
  final String club;
  final String league;
  final int overall; // 70 a 100
  final PlayerRole role;
  final Color clubPrimary;
  final Color clubSecondary;

  const FootballPlayer({
    required this.id,
    required this.name,
    required this.club,
    required this.league,
    required this.overall,
    required this.role,
    required this.clubPrimary,
    required this.clubSecondary,
  });
}

class DraftPack {
  final int number; // 1 a 16
  final List<FootballPlayer> athletes;
  bool opened;
  bool claimed;
  FootballPlayer? pickedPlayer;

  DraftPack({
    required this.number,
    required this.athletes,
    this.opened = false,
    this.claimed = false,
    this.pickedPlayer,
  });
}

class PitchSlot {
  final String id;
  final PlayerRole acceptedRole;
  final Alignment alignment;
  FootballPlayer? assignedPlayer;

  PitchSlot({
    required this.id,
    required this.acceptedRole,
    required this.alignment,
    this.assignedPlayer,
  });
}

class SquadScoreBreakdown {
  final double rawAverage;
  final int linkedPlayersCount;
  final double chemistryBonus;
  final double finalAverage;

  const SquadScoreBreakdown({
    required this.rawAverage,
    required this.linkedPlayersCount,
    required this.chemistryBonus,
    required this.finalAverage,
  });
}

class SquadVerdict {
  final SquadScoreBreakdown breakdown;
  final String title;
  final String message;
  final Color accentColor;
  final IconData icon;

  const SquadVerdict({
    required this.breakdown,
    required this.title,
    required this.message,
    required this.accentColor,
    required this.icon,
  });
}

// ==================== 8 CLUBES GLOBAIS (PREMIER LEAGUE & LA LIGA) ====================

const List<String> globalClubs = [
  'Todos os Clubes',
  'Real Madrid',
  'FC Barcelona',
  'Atlético de Madrid',
  'Real Betis',
  'Manchester City',
  'Liverpool',
  'Arsenal',
  'Chelsea',
];

final List<FootballPlayer> allPlayersDatabase = [
  // --- REAL MADRID (La Liga) ---
  const FootballPlayer(
    id: 'rm1',
    name: 'Kylian Mbappé',
    club: 'Real Madrid',
    league: 'La Liga',
    overall: 92,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFFFFFFFF),
    clubSecondary: Color(0xFFFEBE10),
  ),
  const FootballPlayer(
    id: 'rm2',
    name: 'Vinícius Jr',
    club: 'Real Madrid',
    league: 'La Liga',
    overall: 91,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFFFFFFFF),
    clubSecondary: Color(0xFFFEBE10),
  ),
  const FootballPlayer(
    id: 'rm3',
    name: 'Jude Bellingham',
    club: 'Real Madrid',
    league: 'La Liga',
    overall: 91,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFFFFFFFF),
    clubSecondary: Color(0xFFFEBE10),
  ),
  const FootballPlayer(
    id: 'rm4',
    name: 'Fede Valverde',
    club: 'Real Madrid',
    league: 'La Liga',
    overall: 89,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFFFFFFFF),
    clubSecondary: Color(0xFFFEBE10),
  ),
  const FootballPlayer(
    id: 'rm5',
    name: 'Antonio Rüdiger',
    club: 'Real Madrid',
    league: 'La Liga',
    overall: 88,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFFFFFFFF),
    clubSecondary: Color(0xFFFEBE10),
  ),
  const FootballPlayer(
    id: 'rm6',
    name: 'Éder Militão',
    club: 'Real Madrid',
    league: 'La Liga',
    overall: 86,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFFFFFFFF),
    clubSecondary: Color(0xFFFEBE10),
  ),
  const FootballPlayer(
    id: 'rm7',
    name: 'Ferland Mendy',
    club: 'Real Madrid',
    league: 'La Liga',
    overall: 83,
    role: PlayerRole.lateralEsquerdo,
    clubPrimary: Color(0xFFFFFFFF),
    clubSecondary: Color(0xFFFEBE10),
  ),
  const FootballPlayer(
    id: 'rm8',
    name: 'Dani Carvajal',
    club: 'Real Madrid',
    league: 'La Liga',
    overall: 87,
    role: PlayerRole.lateralDireito,
    clubPrimary: Color(0xFFFFFFFF),
    clubSecondary: Color(0xFFFEBE10),
  ),
  const FootballPlayer(
    id: 'rm9',
    name: 'Thibaut Courtois',
    club: 'Real Madrid',
    league: 'La Liga',
    overall: 90,
    role: PlayerRole.goleiro,
    clubPrimary: Color(0xFFFFFFFF),
    clubSecondary: Color(0xFFFEBE10),
  ),

  // --- FC BARCELONA (La Liga) ---
  const FootballPlayer(
    id: 'fcb1',
    name: 'Lamine Yamal',
    club: 'FC Barcelona',
    league: 'La Liga',
    overall: 90,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFFA50044),
    clubSecondary: Color(0xFF004D98),
  ),
  const FootballPlayer(
    id: 'fcb2',
    name: 'Raphinha',
    club: 'FC Barcelona',
    league: 'La Liga',
    overall: 89,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFFA50044),
    clubSecondary: Color(0xFF004D98),
  ),
  const FootballPlayer(
    id: 'fcb3',
    name: 'Pedri',
    club: 'FC Barcelona',
    league: 'La Liga',
    overall: 90,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFFA50044),
    clubSecondary: Color(0xFF004D98),
  ),
  const FootballPlayer(
    id: 'fcb4',
    name: 'Frenkie de Jong',
    club: 'FC Barcelona',
    league: 'La Liga',
    overall: 87,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFFA50044),
    clubSecondary: Color(0xFF004D98),
  ),
  const FootballPlayer(
    id: 'fcb5',
    name: 'Pau Cubarsí',
    club: 'FC Barcelona',
    league: 'La Liga',
    overall: 84,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFFA50044),
    clubSecondary: Color(0xFF004D98),
  ),
  const FootballPlayer(
    id: 'fcb6',
    name: 'Ronald Araújo',
    club: 'FC Barcelona',
    league: 'La Liga',
    overall: 86,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFFA50044),
    clubSecondary: Color(0xFF004D98),
  ),
  const FootballPlayer(
    id: 'fcb7',
    name: 'Alejandro Balde',
    club: 'FC Barcelona',
    league: 'La Liga',
    overall: 84,
    role: PlayerRole.lateralEsquerdo,
    clubPrimary: Color(0xFFA50044),
    clubSecondary: Color(0xFF004D98),
  ),
  const FootballPlayer(
    id: 'fcb8',
    name: 'Jules Koundé',
    club: 'FC Barcelona',
    league: 'La Liga',
    overall: 87,
    role: PlayerRole.lateralDireito,
    clubPrimary: Color(0xFFA50044),
    clubSecondary: Color(0xFF004D98),
  ),
  const FootballPlayer(
    id: 'fcb9',
    name: 'Marc-André ter Stegen',
    club: 'FC Barcelona',
    league: 'La Liga',
    overall: 88,
    role: PlayerRole.goleiro,
    clubPrimary: Color(0xFFA50044),
    clubSecondary: Color(0xFF004D98),
  ),

  // --- ATLÉTICO DE MADRID (La Liga) ---
  const FootballPlayer(
    id: 'atm1',
    name: 'Julián Álvarez',
    club: 'Atlético de Madrid',
    league: 'La Liga',
    overall: 87,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFFCB3524),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'atm2',
    name: 'Antoine Griezmann',
    club: 'Atlético de Madrid',
    league: 'La Liga',
    overall: 87,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFFCB3524),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'atm3',
    name: 'Rodrigo De Paul',
    club: 'Atlético de Madrid',
    league: 'La Liga',
    overall: 84,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFFCB3524),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'atm4',
    name: 'Koke',
    club: 'Atlético de Madrid',
    league: 'La Liga',
    overall: 82,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFFCB3524),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'atm5',
    name: 'José María Giménez',
    club: 'Atlético de Madrid',
    league: 'La Liga',
    overall: 84,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFFCB3524),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'atm6',
    name: 'Robin Le Normand',
    club: 'Atlético de Madrid',
    league: 'La Liga',
    overall: 82,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFFCB3524),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'atm7',
    name: 'Reinildo',
    club: 'Atlético de Madrid',
    league: 'La Liga',
    overall: 79,
    role: PlayerRole.lateralEsquerdo,
    clubPrimary: Color(0xFFCB3524),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'atm8',
    name: 'Nahuel Molina',
    club: 'Atlético de Madrid',
    league: 'La Liga',
    overall: 81,
    role: PlayerRole.lateralDireito,
    clubPrimary: Color(0xFFCB3524),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'atm9',
    name: 'Jan Oblak',
    club: 'Atlético de Madrid',
    league: 'La Liga',
    overall: 88,
    role: PlayerRole.goleiro,
    clubPrimary: Color(0xFFCB3524),
    clubSecondary: Color(0xFFFFFFFF),
  ),

  // --- REAL BETIS (La Liga) ---
  const FootballPlayer(
    id: 'bet1',
    name: 'Isco',
    club: 'Real Betis',
    league: 'La Liga',
    overall: 80,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFF0BB363),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'bet2',
    name: 'Giovani Lo Celso',
    club: 'Real Betis',
    league: 'La Liga',
    overall: 79,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFF0BB363),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'bet3',
    name: 'Vitor Roque',
    club: 'Real Betis',
    league: 'La Liga',
    overall: 77,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFF0BB363),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'bet4',
    name: 'Ez Abde',
    club: 'Real Betis',
    league: 'La Liga',
    overall: 76,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFF0BB363),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'bet5',
    name: 'Marc Bartra',
    club: 'Real Betis',
    league: 'La Liga',
    overall: 76,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFF0BB363),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'bet6',
    name: 'Diego Llorente',
    club: 'Real Betis',
    league: 'La Liga',
    overall: 77,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFF0BB363),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'bet7',
    name: 'Romain Perraud',
    club: 'Real Betis',
    league: 'La Liga',
    overall: 75,
    role: PlayerRole.lateralEsquerdo,
    clubPrimary: Color(0xFF0BB363),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'bet8',
    name: 'Héctor Bellerín',
    club: 'Real Betis',
    league: 'La Liga',
    overall: 76,
    role: PlayerRole.lateralDireito,
    clubPrimary: Color(0xFF0BB363),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'bet9',
    name: 'Rui Silva',
    club: 'Real Betis',
    league: 'La Liga',
    overall: 78,
    role: PlayerRole.goleiro,
    clubPrimary: Color(0xFF0BB363),
    clubSecondary: Color(0xFFFFFFFF),
  ),

  // --- MANCHESTER CITY (Premier League) ---
  const FootballPlayer(
    id: 'mci1',
    name: 'Erling Haaland',
    club: 'Manchester City',
    league: 'Premier League',
    overall: 91,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFF6CABDD),
    clubSecondary: Color(0xFF1C2C5B),
  ),
  const FootballPlayer(
    id: 'mci2',
    name: 'Rodri',
    club: 'Manchester City',
    league: 'Premier League',
    overall: 91,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFF6CABDD),
    clubSecondary: Color(0xFF1C2C5B),
  ),
  const FootballPlayer(
    id: 'mci3',
    name: 'Phil Foden',
    club: 'Manchester City',
    league: 'Premier League',
    overall: 88,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFF6CABDD),
    clubSecondary: Color(0xFF1C2C5B),
  ),
  const FootballPlayer(
    id: 'mci4',
    name: 'Mateo Kovačić',
    club: 'Manchester City',
    league: 'Premier League',
    overall: 84,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFF6CABDD),
    clubSecondary: Color(0xFF1C2C5B),
  ),
  const FootballPlayer(
    id: 'mci5',
    name: 'Rúben Dias',
    club: 'Manchester City',
    league: 'Premier League',
    overall: 88,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFF6CABDD),
    clubSecondary: Color(0xFF1C2C5B),
  ),
  const FootballPlayer(
    id: 'mci6',
    name: 'John Stones',
    club: 'Manchester City',
    league: 'Premier League',
    overall: 86,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFF6CABDD),
    clubSecondary: Color(0xFF1C2C5B),
  ),
  const FootballPlayer(
    id: 'mci7',
    name: 'Joško Gvardiol',
    club: 'Manchester City',
    league: 'Premier League',
    overall: 85,
    role: PlayerRole.lateralEsquerdo,
    clubPrimary: Color(0xFF6CABDD),
    clubSecondary: Color(0xFF1C2C5B),
  ),
  const FootballPlayer(
    id: 'mci8',
    name: 'Rico Lewis',
    club: 'Manchester City',
    league: 'Premier League',
    overall: 80,
    role: PlayerRole.lateralDireito,
    clubPrimary: Color(0xFF6CABDD),
    clubSecondary: Color(0xFF1C2C5B),
  ),
  const FootballPlayer(
    id: 'mci9',
    name: 'Ederson',
    club: 'Manchester City',
    league: 'Premier League',
    overall: 88,
    role: PlayerRole.goleiro,
    clubPrimary: Color(0xFF6CABDD),
    clubSecondary: Color(0xFF1C2C5B),
  ),

  // --- LIVERPOOL (Premier League) ---
  const FootballPlayer(
    id: 'liv1',
    name: 'Mohamed Salah',
    club: 'Liverpool',
    league: 'Premier League',
    overall: 91,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFFC8102E),
    clubSecondary: Color(0xFF00B2A9),
  ),
  const FootballPlayer(
    id: 'liv2',
    name: 'Virgil van Dijk',
    club: 'Liverpool',
    league: 'Premier League',
    overall: 90,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFFC8102E),
    clubSecondary: Color(0xFF00B2A9),
  ),
  const FootballPlayer(
    id: 'liv3',
    name: 'Florian Wirtz',
    club: 'Liverpool',
    league: 'Premier League',
    overall: 89,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFFC8102E),
    clubSecondary: Color(0xFF00B2A9),
  ),
  const FootballPlayer(
    id: 'liv4',
    name: 'Alexander Isak',
    club: 'Liverpool',
    league: 'Premier League',
    overall: 88,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFFC8102E),
    clubSecondary: Color(0xFF00B2A9),
  ),
  const FootballPlayer(
    id: 'liv5',
    name: 'Alexis Mac Allister',
    club: 'Liverpool',
    league: 'Premier League',
    overall: 87,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFFC8102E),
    clubSecondary: Color(0xFF00B2A9),
  ),
  const FootballPlayer(
    id: 'liv6',
    name: 'Ibrahima Konaté',
    club: 'Liverpool',
    league: 'Premier League',
    overall: 85,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFFC8102E),
    clubSecondary: Color(0xFF00B2A9),
  ),
  const FootballPlayer(
    id: 'liv7',
    name: 'Andy Robertson',
    club: 'Liverpool',
    league: 'Premier League',
    overall: 84,
    role: PlayerRole.lateralEsquerdo,
    clubPrimary: Color(0xFFC8102E),
    clubSecondary: Color(0xFF00B2A9),
  ),
  const FootballPlayer(
    id: 'liv8',
    name: 'Conor Bradley',
    club: 'Liverpool',
    league: 'Premier League',
    overall: 79,
    role: PlayerRole.lateralDireito,
    clubPrimary: Color(0xFFC8102E),
    clubSecondary: Color(0xFF00B2A9),
  ),
  const FootballPlayer(
    id: 'liv9',
    name: 'Alisson Becker',
    club: 'Liverpool',
    league: 'Premier League',
    overall: 89,
    role: PlayerRole.goleiro,
    clubPrimary: Color(0xFFC8102E),
    clubSecondary: Color(0xFF00B2A9),
  ),

  // --- ARSENAL (Premier League) ---
  const FootballPlayer(
    id: 'ars1',
    name: 'Bukayo Saka',
    club: 'Arsenal',
    league: 'Premier League',
    overall: 88,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFFEF0107),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'ars2',
    name: 'Gabriel Magalhães',
    club: 'Arsenal',
    league: 'Premier League',
    overall: 89,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFFEF0107),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'ars3',
    name: 'William Saliba',
    club: 'Arsenal',
    league: 'Premier League',
    overall: 88,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFFEF0107),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'ars4',
    name: 'Declan Rice',
    club: 'Arsenal',
    league: 'Premier League',
    overall: 87,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFFEF0107),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'ars5',
    name: 'Martin Ødegaard',
    club: 'Arsenal',
    league: 'Premier League',
    overall: 88,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFFEF0107),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'ars6',
    name: 'Gabriel Martinelli',
    club: 'Arsenal',
    league: 'Premier League',
    overall: 84,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFFEF0107),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'ars7',
    name: 'Riccardo Calafiori',
    club: 'Arsenal',
    league: 'Premier League',
    overall: 82,
    role: PlayerRole.lateralEsquerdo,
    clubPrimary: Color(0xFFEF0107),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'ars8',
    name: 'Ben White',
    club: 'Arsenal',
    league: 'Premier League',
    overall: 85,
    role: PlayerRole.lateralDireito,
    clubPrimary: Color(0xFFEF0107),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'ars9',
    name: 'David Raya',
    club: 'Arsenal',
    league: 'Premier League',
    overall: 85,
    role: PlayerRole.goleiro,
    clubPrimary: Color(0xFFEF0107),
    clubSecondary: Color(0xFFFFFFFF),
  ),

  // --- CHELSEA (Premier League) ---
  const FootballPlayer(
    id: 'che1',
    name: 'Cole Palmer',
    club: 'Chelsea',
    league: 'Premier League',
    overall: 87,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFF034694),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'che2',
    name: 'Moisés Caicedo',
    club: 'Chelsea',
    league: 'Premier League',
    overall: 86,
    role: PlayerRole.meioCampo,
    clubPrimary: Color(0xFF034694),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'che3',
    name: 'Levi Colwill',
    club: 'Chelsea',
    league: 'Premier League',
    overall: 79,
    role: PlayerRole.defensor,
    clubPrimary: Color(0xFF034694),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'che4',
    name: 'Nicolas Jackson',
    club: 'Chelsea',
    league: 'Premier League',
    overall: 78,
    role: PlayerRole.atacante,
    clubPrimary: Color(0xFF034694),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'che5',
    name: 'Marc Cucurella',
    club: 'Chelsea',
    league: 'Premier League',
    overall: 79,
    role: PlayerRole.lateralEsquerdo,
    clubPrimary: Color(0xFF034694),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'che6',
    name: 'Malo Gusto',
    club: 'Chelsea',
    league: 'Premier League',
    overall: 80,
    role: PlayerRole.lateralDireito,
    clubPrimary: Color(0xFF034694),
    clubSecondary: Color(0xFFFFFFFF),
  ),
  const FootballPlayer(
    id: 'che7',
    name: 'Robert Sánchez',
    club: 'Chelsea',
    league: 'Premier League',
    overall: 77,
    role: PlayerRole.goleiro,
    clubPrimary: Color(0xFF034694),
    clubSecondary: Color(0xFFFFFFFF),
  ),
];

// ==================== TELA PRINCIPAL ====================

class SquadBuilderScreen extends StatefulWidget {
  const SquadBuilderScreen({super.key});

  @override
  State<SquadBuilderScreen> createState() => _SquadBuilderScreenState();
}

class _SquadBuilderScreenState extends State<SquadBuilderScreen>
    with TickerProviderStateMixin {
  static const int totalIndividualPacks = 16;
  static const int athletesPerPack = 4;
  static const int maxStarters = 11;
  static const int maxBench = 5;

  final Random _random = Random();

  GameMode _mode = GameMode.draft;
  String _selectedClub = 'Todos os Clubes';
  PlayerRole? _selectedRoleFilter;
  String _searchQuery = '';

  late List<PitchSlot> _pitchSlots;

  // 16 Pacotinhos Individuais (sem rodadas)
  List<DraftPack> _individualPacks = [];
  int? _selectedPackIndex;
  bool _isOpeningAnimation = false;
  int _revealedCount = 0;
  Timer? _revealTimer;

  late AnimationController _packBurstController;
  late Animation<double> _packBurstScale;

  final List<FootballPlayer> _draftedStarters = [];
  final List<FootballPlayer> _draftedBench = [];

  SquadVerdict? _finalVerdict;

  @override
  void initState() {
    super.initState();
    _packBurstController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    );
    _packBurstScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 1.14)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 45,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.14, end: 0.94)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 25,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 0.94, end: 1.02)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 30,
      ),
    ]).animate(_packBurstController);

    _initPitchSlots();
    _generateSixteenIndividualPacks();
  }

  @override
  void dispose() {
    _revealTimer?.cancel();
    _packBurstController.dispose();
    super.dispose();
  }

  void _initPitchSlots() {
    _pitchSlots = [
      // ATACANTES (3)
      PitchSlot(
        id: 'lw',
        acceptedRole: PlayerRole.atacante,
        alignment: const Alignment(-0.68, -0.74),
      ),
      PitchSlot(
        id: 'st',
        acceptedRole: PlayerRole.atacante,
        alignment: const Alignment(0.0, -0.82),
      ),
      PitchSlot(
        id: 'rw',
        acceptedRole: PlayerRole.atacante,
        alignment: const Alignment(0.68, -0.74),
      ),

      // MEIO-CAMPISTAS (3)
      PitchSlot(
        id: 'lcm',
        acceptedRole: PlayerRole.meioCampo,
        alignment: const Alignment(-0.56, -0.24),
      ),
      PitchSlot(
        id: 'cam',
        acceptedRole: PlayerRole.meioCampo,
        alignment: const Alignment(0.0, -0.34),
      ),
      PitchSlot(
        id: 'rcm',
        acceptedRole: PlayerRole.meioCampo,
        alignment: const Alignment(0.56, -0.24),
      ),

      // LATERAL ESQUERDO, ZAGUEIROS E LATERAL DIREITO (4)
      PitchSlot(
        id: 'lb',
        acceptedRole: PlayerRole.lateralEsquerdo,
        alignment: const Alignment(-0.80, 0.24),
      ),
      PitchSlot(
        id: 'lcb',
        acceptedRole: PlayerRole.defensor,
        alignment: const Alignment(-0.28, 0.34),
      ),
      PitchSlot(
        id: 'rcb',
        acceptedRole: PlayerRole.defensor,
        alignment: const Alignment(0.28, 0.34),
      ),
      PitchSlot(
        id: 'rb',
        acceptedRole: PlayerRole.lateralDireito,
        alignment: const Alignment(0.80, 0.24),
      ),

      // GOLEIRO (1)
      PitchSlot(
        id: 'gk',
        acceptedRole: PlayerRole.goleiro,
        alignment: const Alignment(0.0, 0.80),
      ),
    ];
  }

  Set<String> get _alreadyChosenPlayerIds => <String>{
        ..._pitchSlots
            .where((s) => s.assignedPlayer != null)
            .map((s) => s.assignedPlayer!.id),
        ..._draftedStarters.map((p) => p.id),
        ..._draftedBench.map((p) => p.id),
        ..._individualPacks
            .where((pack) => pack.pickedPlayer != null)
            .map((pack) => pack.pickedPlayer!.id),
      };

  List<PlayerRole> get _missingRolesInPitch {
    final missing = <PlayerRole>[];
    for (final slot in _pitchSlots) {
      if (slot.assignedPlayer == null && !missing.contains(slot.acceptedRole)) {
        missing.add(slot.acceptedRole);
      }
    }
    return missing;
  }

  bool _hasFreeRoleSlotOnPitch(PlayerRole role) {
    return _pitchSlots
        .any((slot) => slot.acceptedRole == role && slot.assignedPlayer == null);
  }

  void _generateSixteenIndividualPacks() {
    _revealTimer?.cancel();
    final excludedIds = _alreadyChosenPlayerIds;

    final availablePool = allPlayersDatabase
        .where((p) => !excludedIds.contains(p.id))
        .toList()
      ..shuffle(_random);

    final usedInPacksIds = <String>{};
    final List<DraftPack> packs = [];
    final rolesCycle = PlayerRole.values;

    for (int i = 0; i < totalIndividualPacks; i++) {
      final packAthletes = <FootballPlayer>[];
      final targetRole = rolesCycle[i % rolesCycle.length];

      // 1) Tenta incluir ao menos 1 atleta da função em destaque ainda não usado nos pacotes
      final featuredIdx = availablePool.indexWhere(
        (p) => p.role == targetRole && !usedInPacksIds.contains(p.id),
      );
      if (featuredIdx != -1) {
        final chosen = availablePool.removeAt(featuredIdx);
        packAthletes.add(chosen);
        usedInPacksIds.add(chosen.id);
      }

      // 2) Preenche o restante do pacote sem repetir atletas já sorteados
      while (packAthletes.length < athletesPerPack) {
        final nextIdx = availablePool.indexWhere(
          (p) => !usedInPacksIds.contains(p.id),
        );
        if (nextIdx == -1) break;
        final chosen = availablePool.removeAt(nextIdx);
        packAthletes.add(chosen);
        usedInPacksIds.add(chosen.id);
      }

      packs.add(DraftPack(number: i + 1, athletes: packAthletes));
    }

    _individualPacks = packs;
    _selectedPackIndex = null;
    _isOpeningAnimation = false;
    _revealedCount = 0;
  }

  // Ao abrir um pacote, filtra atletas já escolhidos e prioriza opções para as posições faltantes
  List<FootballPlayer> _buildCuratedPackOptions(DraftPack pack) {
    final chosenIds = _alreadyChosenPlayerIds;
    final missingRoles = _missingRolesInPitch;

    final freshCandidates =
        pack.athletes.where((a) => !chosenIds.contains(a.id)).toList();

    final neededForMissingRoles = freshCandidates
        .where((a) => missingRoles.contains(a.role))
        .toList();
    final otherFresh = freshCandidates
        .where((a) => !missingRoles.contains(a.role))
        .toList();

    final curated = <FootballPlayer>[...neededForMissingRoles, ...otherFresh];

    // Se faltarem opções para posições em aberto no campo, busca na base atletas ainda não escolhidos
    if (curated.length < athletesPerPack && missingRoles.isNotEmpty) {
      final extraNeeded = allPlayersDatabase
          .where((p) =>
              !chosenIds.contains(p.id) &&
              !curated.any((c) => c.id == p.id) &&
              missingRoles.contains(p.role))
          .toList()
        ..shuffle(_random);

      for (final extra in extraNeeded) {
        if (curated.length >= athletesPerPack) break;
        curated.add(extra);
      }
    }

    return curated;
  }

  void _onPackTap(int index) {
    if (_finalVerdict != null) return;
    final pack = _individualPacks[index];
    if (pack.claimed) return;

    final curatedOptions = _buildCuratedPackOptions(pack);
    pack.athletes
      ..clear()
      ..addAll(curatedOptions);

    if (pack.opened) {
      setState(() {
        _selectedPackIndex = index;
        _revealedCount = pack.athletes.length;
      });
      return;
    }

    _revealTimer?.cancel();
    setState(() {
      _selectedPackIndex = index;
      _isOpeningAnimation = true;
      _revealedCount = 0;
      pack.opened = true;
    });

    _packBurstController.forward(from: 0.0);

    int currentReveal = 0;
    _revealTimer = Timer.periodic(const Duration(milliseconds: 150), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      currentReveal++;
      setState(() {
        _revealedCount = currentReveal;
        if (_revealedCount >= pack.athletes.length) {
          _isOpeningAnimation = false;
          timer.cancel();
        }
      });
    });
  }

  bool _placeInRolePitchSlot(FootballPlayer player) {
    for (final slot in _pitchSlots) {
      if (slot.acceptedRole == player.role && slot.assignedPlayer == null) {
        slot.assignedPlayer = player;
        return true;
      }
    }
    return false;
  }

  void _pickAthleteFromPack(DraftPack pack, FootballPlayer athlete) {
    if (_finalVerdict != null || pack.claimed || _isOpeningAnimation) return;

    final alreadyChosen = _alreadyChosenPlayerIds.contains(athlete.id);

    setState(() {
      pack.claimed = true;
      pack.pickedPlayer = athlete;
      _selectedPackIndex = null;
      _revealedCount = 0;

      // Se o jogador já estiver escolhido ou todas as funções/titulares estiverem preenchidas, manda para reserva
      final allRolesFull = !_hasFreeRoleSlotOnPitch(athlete.role);
      final startersFull = _draftedStarters.length >= maxStarters;

      if (alreadyChosen || allRolesFull || startersFull) {
        if (!_draftedBench.any((p) => p.id == athlete.id)) {
          if (_draftedBench.length < maxBench) {
            _draftedBench.add(athlete);
            _showFeedbackSnack(
              alreadyChosen
                  ? '${athlete.name} já estava escolhido — enviado para os Reservas!'
                  : 'Vaga/titulares preenchidos: ${athlete.name} (${athlete.role.shortLabel}) foi para os Reservas!',
            );
          } else {
            _showFeedbackSnack(
              'Titulares e 5 reservas já completos! Nenhuma nova vaga disponível.',
              isError: true,
            );
          }
        }
        return;
      }

      final placedOnPitch = _placeInRolePitchSlot(athlete);
      if (placedOnPitch && !_draftedStarters.any((p) => p.id == athlete.id)) {
        _draftedStarters.add(athlete);
        _showFeedbackSnack(
          '${athlete.name} (OVR ${athlete.overall} • ${athlete.role.fullName}) escalado na função!',
        );
      }
    });
  }

  List<FootballPlayer> get _activePitchPlayers => _pitchSlots
      .where((s) => s.assignedPlayer != null)
      .map((s) => s.assignedPlayer!)
      .toList();

  SquadScoreBreakdown get _scoreBreakdown {
    final active = _activePitchPlayers;
    if (active.isEmpty) {
      return const SquadScoreBreakdown(
        rawAverage: 0.0,
        linkedPlayersCount: 0,
        chemistryBonus: 0.0,
        finalAverage: 0.0,
      );
    }

    final clubCounts = <String, int>{};
    for (final p in active) {
      clubCounts[p.club] = (clubCounts[p.club] ?? 0) + 1;
    }

    int linkedCount = 0;
    for (final p in active) {
      if ((clubCounts[p.club] ?? 0) >= 2) {
        linkedCount++;
      }
    }

    final rawAvg =
        active.fold<int>(0, (acc, p) => acc + p.overall) / active.length;
    final bonus = linkedCount * 0.5;
    final finalAvg = (rawAvg + bonus).clamp(0.0, 100.0);

    return SquadScoreBreakdown(
      rawAverage: rawAvg,
      linkedPlayersCount: linkedCount,
      chemistryBonus: bonus,
      finalAverage: finalAvg,
    );
  }

  List<FootballPlayer> get _filteredFreePlayers {
    final chosenIds = _alreadyChosenPlayerIds;
    return allPlayersDatabase.where((player) {
      final notAlreadyPicked = !chosenIds.contains(player.id);
      final matchesClub =
          _selectedClub == 'Todos os Clubes' || player.club == _selectedClub;
      final matchesRole =
          _selectedRoleFilter == null || player.role == _selectedRoleFilter;
      final matchesSearch = _searchQuery.isEmpty ||
          player.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          player.club.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          player.role.fullName
              .toLowerCase()
              .contains(_searchQuery.toLowerCase());
      return notAlreadyPicked && matchesClub && matchesRole && matchesSearch;
    }).toList()
      ..sort((a, b) => b.overall.compareTo(a.overall));
  }

  SquadVerdict _calculateVerdict(SquadScoreBreakdown breakdown) {
    final avg = breakdown.finalAverage;
    if (avg >= 90) {
      return SquadVerdict(
        breakdown: breakdown,
        title: 'NÍVEL GALÁCTICO',
        message: 'O seu time É GALÁCTICO!!!',
        accentColor: const Color(0xFFFFD700),
        icon: Icons.auto_awesome,
      );
    } else if (avg >= 80) {
      return SquadVerdict(
        breakdown: breakdown,
        title: 'VAGA EUROPEIA DE ELITE',
        message: 'A CHAMPIONS TE ESPERA rs!',
        accentColor: const Color(0xFF00D2FF),
        icon: Icons.emoji_events,
      );
    } else {
      return SquadVerdict(
        breakdown: breakdown,
        title: 'CLASSIFICAÇÃO CONTINENTAL',
        message: 'Seu time é classificado para a europa league.',
        accentColor: const Color(0xFF00FF87),
        icon: Icons.military_tech,
      );
    }
  }

  void _finalizeSquad() {
    if (_activePitchPlayers.isEmpty) {
      _showFeedbackSnack(
        'Escale jogadores no campo antes de finalizar o time!',
        isError: true,
      );
      return;
    }

    final breakdown = _scoreBreakdown;
    setState(() {
      _finalVerdict = _calculateVerdict(breakdown);
    });
  }

  void _resetGame() {
    setState(() {
      _finalVerdict = null;
      _selectedClub = 'Todos os Clubes';
      _selectedRoleFilter = null;
      _searchQuery = '';
      _draftedStarters.clear();
      _draftedBench.clear();
      for (var slot in _pitchSlots) {
        slot.assignedPlayer = null;
      }
      _generateSixteenIndividualPacks();
    });
    _showFeedbackSnack('Jogo resetado! 16 novos pacotinhos prontos.');
  }

  void _showFeedbackSnack(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor:
            isError ? const Color(0xFFE63946) : const Color(0xFF1E293B),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isFinished = _finalVerdict != null;
    final breakdown = _scoreBreakdown;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildTopHeader(isFinished, breakdown),
            Expanded(
              child: Row(
                children: [
                  // ESQUERDA: 16 PACOTINHOS INDIVIDUAIS OU MODO LIVRE
                  SizedBox(
                    width: 355,
                    child: _mode == GameMode.draft
                        ? _buildLeftSixteenPacksPanel(isFinished)
                        : _buildLeftFreeListPanel(isFinished),
                  ),

                  // CENTRO: CAMPO DE FUTEBOL + VEREDICTO FINAL
                  Expanded(
                    child: _buildCenterPitchArea(isFinished),
                  ),

                  // DIREITA: 11 TITULARES + 5 RESERVAS
                  SizedBox(
                    width: 325,
                    child: _buildRightSquadPanel(isFinished),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== CABEÇALHO ====================

  Widget _buildTopHeader(bool isFinished, SquadScoreBreakdown breakdown) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFF111622),
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFF00FF87).withValues(alpha: 0.25),
            width: 1.5,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF00FF87), Color(0xFF00D2FF)],
              ),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              'FC 26',
              style: TextStyle(
                color: Color(0xFF0A0D14),
                fontWeight: FontWeight.w900,
                fontSize: 17,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(width: 12),
          SegmentedButton<GameMode>(
            segments: const [
              ButtonSegment<GameMode>(
                value: GameMode.draft,
                label: Text('16 PACOTES DRAFT'),
                icon: Icon(Icons.inventory_2_rounded, size: 16),
              ),
              ButtonSegment<GameMode>(
                value: GameMode.livre,
                label: Text('MODO LIVRE'),
                icon: Icon(Icons.people_alt_rounded, size: 16),
              ),
            ],
            selected: {_mode},
            onSelectionChanged: isFinished
                ? null
                : (selection) {
                    setState(() => _mode = selection.first);
                  },
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF172236),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: const Color(0xFF00D2FF).withValues(alpha: 0.45),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ENTROSAMENTO (CLUBE)',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF00D2FF),
                  ),
                ),
                Text(
                  '+${breakdown.chemistryBonus.toStringAsFixed(1)} (${breakdown.linkedPlayersCount} ligados)',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          if (!isFinished)
            ElevatedButton.icon(
              onPressed: _finalizeSquad,
              icon: const Icon(Icons.flag_rounded, size: 18),
              label: const Text(
                'FINALIZAR TIME',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.7,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00FF87),
                foregroundColor: const Color(0xFF0A0D14),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            )
          else
            ElevatedButton.icon(
              onPressed: _resetGame,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text(
                'MONTAR OUTRO TIME',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.7,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFD700),
                foregroundColor: const Color(0xFF0A0D14),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ==================== ESQUERDA: 16 PACOTINHOS INDIVIDUAIS ====================

  Widget _buildLeftSixteenPacksPanel(bool isFinished) {
    final activePack = (_selectedPackIndex != null &&
            _selectedPackIndex! < _individualPacks.length)
        ? _individualPacks[_selectedPackIndex!]
        : null;

    final claimedCount = _individualPacks.where((p) => p.claimed).length;
    final missingLabels =
        _missingRolesInPitch.map((r) => r.shortLabel).toSet().join(', ');

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF111622),
        border: Border(
          right: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        ),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '16 PACOTES INDIVIDUAIS',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF00FF87),
                      letterSpacing: 0.7,
                    ),
                  ),
                  Text(
                    'Resgatados: $claimedCount/$totalIndividualPacks • Faltam: ${missingLabels.isEmpty ? "Nenhuma" : missingLabels}',
                    style: const TextStyle(fontSize: 10.5, color: Colors.white60),
                  ),
                ],
              ),
              if (!isFinished)
                IconButton(
                  tooltip: 'Reembaralhar 16 Pacotes',
                  onPressed: () {
                    setState(() {
                      _draftedStarters.clear();
                      _draftedBench.clear();
                      for (var s in _pitchSlots) {
                        s.assignedPlayer = null;
                      }
                      _generateSixteenIndividualPacks();
                    });
                  },
                  icon: const Icon(Icons.shuffle_rounded,
                      size: 18, color: Color(0xFF00D2FF)),
                ),
            ],
          ),
          const SizedBox(height: 8),

          SizedBox(
            height: 214,
            child: GridView.builder(
              itemCount: _individualPacks.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 6,
                mainAxisSpacing: 6,
                childAspectRatio: 1.05,
              ),
              itemBuilder: (context, index) {
                final pack = _individualPacks[index];
                final isSelected = _selectedPackIndex == index;

                Widget card = GestureDetector(
                  onTap: isFinished ? null : () => _onPackTap(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: pack.claimed
                            ? [const Color(0xFF131822), const Color(0xFF0C1018)]
                            : isSelected
                                ? [
                                    const Color(0xFF21463C),
                                    const Color(0xFF13263F)
                                  ]
                                : pack.opened
                                    ? [
                                        const Color(0xFF26334D),
                                        const Color(0xFF161E31)
                                      ]
                                    : [
                                        const Color(0xFF1D2940),
                                        const Color(0xFF121826)
                                      ],
                      ),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: pack.claimed
                            ? Colors.white10
                            : isSelected
                                ? const Color(0xFF00FF87)
                                : pack.opened
                                    ? const Color(0xFFFFD700)
                                    : const Color(0xFF00D2FF)
                                        .withValues(alpha: 0.4),
                        width: isSelected ? 2.0 : 1.2,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          pack.claimed
                              ? Icons.check_circle_rounded
                              : (pack.opened
                                  ? Icons.auto_awesome
                                  : Icons.card_giftcard_rounded),
                          size: 16,
                          color: pack.claimed
                              ? Colors.white30
                              : isSelected
                                  ? const Color(0xFF00FF87)
                                  : const Color(0xFF00D2FF),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '#${pack.number}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            color: pack.claimed ? Colors.white30 : Colors.white,
                          ),
                        ),
                        Text(
                          pack.claimed
                              ? (pack.pickedPlayer?.role.shortLabel ?? 'OK')
                              : (pack.opened ? 'VER' : 'ABRIR'),
                          style: TextStyle(
                            fontSize: 8.5,
                            fontWeight: FontWeight.w800,
                            color: pack.claimed
                                ? Colors.white24
                                : const Color(0xFF00FF87),
                          ),
                        ),
                      ],
                    ),
                  ),
                );

                if (isSelected && _isOpeningAnimation) {
                  card = ScaleTransition(
                    scale: _packBurstScale,
                    child: card,
                  );
                }

                return card;
              },
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: activePack != null && !activePack.claimed
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'PACOTE #${activePack.number} — ESCOLHA 1 ATLETA',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.6,
                              color: Color(0xFFFFD700),
                            ),
                          ),
                          if (_isOpeningAnimation)
                            const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xFF00FF87),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: activePack.athletes.isEmpty
                            ? const Center(
                                child: Text(
                                  'Todos os atletas disponíveis deste pacote já foram escolhidos.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.white60),
                                ),
                              )
                            : ListView.builder(
                                itemCount: activePack.athletes.length,
                                itemBuilder: (context, idx) {
                                  final isRevealed = idx < _revealedCount;
                                  final athlete = activePack.athletes[idx];
                                  final isNeededRole =
                                      _hasFreeRoleSlotOnPitch(athlete.role);

                                  return AnimatedOpacity(
                                    duration: const Duration(milliseconds: 240),
                                    opacity: isRevealed ? 1.0 : 0.15,
                                    child: AnimatedSlide(
                                      duration:
                                          const Duration(milliseconds: 260),
                                      curve: Curves.easeOutBack,
                                      offset: isRevealed
                                          ? Offset.zero
                                          : const Offset(0.08, 0),
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 7),
                                        child: isRevealed
                                            ? _buildDraftCandidateTile(
                                                player: athlete,
                                                isNeededRole: isNeededRole,
                                                onTap: () => _pickAthleteFromPack(
                                                  activePack,
                                                  athlete,
                                                ),
                                              )
                                            : _buildMysteryCardPlaceholder(
                                                idx + 1),
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),
                    ],
                  )
                : Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF151C2B),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: const Text(
                      'Clique em qualquer um dos 16 pacotinhos acima para abrir com animação e ver opções para as posições faltantes.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: Colors.white60),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildMysteryCardPlaceholder(int cardNumber) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFF172033),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF00D2FF).withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.lock_open_rounded,
              size: 16, color: Color(0xFF00D2FF)),
          const SizedBox(width: 8),
          Text(
            'Revelando carta $cardNumber de 4...',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDraftCandidateTile({
    required FootballPlayer player,
    required bool isNeededRole,
    required VoidCallback onTap,
  }) {
    final isElite = player.overall >= 90;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isElite
                ? [const Color(0xFF282314), const Color(0xFF181D2C)]
                : [const Color(0xFF1B2336), const Color(0xFF141A29)],
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isNeededRole
                ? const Color(0xFF00FF87).withValues(alpha: 0.65)
                : isElite
                    ? const Color(0xFFFFD700).withValues(alpha: 0.65)
                    : Colors.white12,
          ),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 44,
              child: Column(
                children: [
                  Text(
                    '${player.overall}',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                      height: 1.0,
                      color:
                          isElite ? const Color(0xFFFFD700) : Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    player.role.shortLabel,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      color: player.role.badgeColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    player.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '${player.club} • ${player.role.fullName}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 10.5, color: Colors.white60),
                  ),
                ],
              ),
            ),
            Icon(
              isNeededRole ? Icons.add_circle : Icons.bookmark_add_rounded,
              color: isNeededRole
                  ? const Color(0xFF00FF87)
                  : const Color(0xFF00D2FF),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  // ==================== ESQUERDA (MODO LIVRE) ====================

  Widget _buildLeftFreeListPanel(bool isFinished) {
    final filtered = _filteredFreePlayers;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF111622),
        border: Border(
          right: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  enabled: !isFinished,
                  onChanged: (val) => setState(() => _searchQuery = val),
                  style: const TextStyle(fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Buscar jogador, clube ou função...',
                    hintStyle: const TextStyle(color: Colors.white38),
                    prefixIcon: const Icon(Icons.search,
                        size: 18, color: Colors.white54),
                    filled: true,
                    fillColor: const Color(0xFF1A2234),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A2234),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedClub,
                      isExpanded: true,
                      dropdownColor: const Color(0xFF1A2234),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      items: globalClubs
                          .map(
                            (club) => DropdownMenuItem(
                              value: club,
                              child: Text(club),
                            ),
                          )
                          .toList(),
                      onChanged: isFinished
                          ? null
                          : (val) {
                              if (val != null) {
                                setState(() => _selectedClub = val);
                              }
                            },
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _buildRoleChip(null, 'Todos', isFinished),
                    const SizedBox(width: 5),
                    _buildRoleChip(PlayerRole.goleiro, 'GOL', isFinished),
                    const SizedBox(width: 5),
                    _buildRoleChip(
                        PlayerRole.lateralEsquerdo, 'LE', isFinished),
                    const SizedBox(width: 5),
                    _buildRoleChip(
                        PlayerRole.lateralDireito, 'LD', isFinished),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    _buildRoleChip(PlayerRole.defensor, 'DEF', isFinished),
                    const SizedBox(width: 5),
                    _buildRoleChip(PlayerRole.meioCampo, 'MEI', isFinished),
                    const SizedBox(width: 5),
                    _buildRoleChip(PlayerRole.atacante, 'ATA', isFinished),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final player = filtered[index];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: isFinished
                      ? _buildCompactPlayerTile(player)
                      : Draggable<FootballPlayer>(
                          data: player,
                          feedback: Material(
                            color: Colors.transparent,
                            child: _buildDraggingCard(player),
                          ),
                          childWhenDragging: Opacity(
                            opacity: 0.3,
                            child: _buildCompactPlayerTile(player),
                          ),
                          child: _buildCompactPlayerTile(player),
                        ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleChip(PlayerRole? role, String text, bool isFinished) {
    final isSelected = _selectedRoleFilter == role;
    final activeColor = role?.badgeColor ?? const Color(0xFF00FF87);

    return Expanded(
      child: GestureDetector(
        onTap: isFinished
            ? null
            : () => setState(() => _selectedRoleFilter = role),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: isSelected
                ? activeColor.withValues(alpha: 0.22)
                : const Color(0xFF1A2234),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? activeColor : Colors.transparent,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: isSelected ? activeColor : Colors.white60,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCompactPlayerTile(FootballPlayer player, {String? badgeText}) {
    final isElite = player.overall >= 90;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isElite
              ? [const Color(0xFF282314), const Color(0xFF181D2C)]
              : [const Color(0xFF1B2336), const Color(0xFF141A29)],
        ),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(
          color: isElite
              ? const Color(0xFFFFD700).withValues(alpha: 0.5)
              : Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 42,
            child: Column(
              children: [
                Text(
                  '${player.overall}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    height: 1.0,
                    color: isElite ? const Color(0xFFFFD700) : Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  player.role.shortLabel,
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w900,
                    color: player.role.badgeColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  player.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                    color: Colors.white,
                  ),
                ),
                Text(
                  '${player.club} • ${player.role.fullName}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 10.5, color: Colors.white60),
                ),
              ],
            ),
          ),
          if (badgeText != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                badgeText,
                style: const TextStyle(
                  fontSize: 8.5,
                  fontWeight: FontWeight.w800,
                  color: Colors.white70,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDraggingCard(FootballPlayer player) {
    return Container(
      width: 136,
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF00FF87), Color(0xFF00B4D8)],
        ),
        borderRadius: BorderRadius.circular(13),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00FF87).withValues(alpha: 0.5),
            blurRadius: 14,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'OVR ${player.overall} • ${player.role.shortLabel}',
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 11,
              color: Colors.black,
            ),
          ),
          Text(
            player.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 12,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // ==================== CENTRO: CAMPO DE FUTEBOL ====================

  Widget _buildCenterPitchArea(bool isFinished) {
    final clubCounts = <String, int>{};
    for (final p in _activePitchPlayers) {
      clubCounts[p.club] = (clubCounts[p.club] ?? 0) + 1;
    }

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.center,
          radius: 1.1,
          colors: [
            Color(0xFF14213D),
            Color(0xFF0A0D14),
          ],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          AspectRatio(
            aspectRatio: 1.25,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: const Color(0xFF00FF87).withValues(alpha: 0.45),
                  width: 2.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00FF87).withValues(alpha: 0.12),
                    blurRadius: 30,
                    spreadRadius: 4,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: CustomPaint(
                        painter: FootballPitchPainter(),
                      ),
                    ),
                    ..._pitchSlots.map((slot) {
                      final hasClubLink = slot.assignedPlayer != null &&
                          (clubCounts[slot.assignedPlayer!.club] ?? 0) >= 2;
                      return Align(
                        alignment: slot.alignment,
                        child: _buildPitchSlotWidget(
                          slot,
                          isFinished,
                          hasClubLink: hasClubLink,
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
          if (isFinished && _finalVerdict != null)
            _buildFinalVerdictOverlay(_finalVerdict!),
        ],
      ),
    );
  }

  Widget _buildPitchSlotWidget(
    PitchSlot slot,
    bool isFinished, {
    required bool hasClubLink,
  }) {
    return DragTarget<FootballPlayer>(
      onWillAcceptWithDetails: (_) => !isFinished,
      onAcceptWithDetails: (details) {
        if (isFinished) return;
        final droppedPlayer = details.data;

        if (droppedPlayer.role != slot.acceptedRole) {
          _showFeedbackSnack(
            '${droppedPlayer.name} é ${droppedPlayer.role.fullName}, mas esta vaga exige ${slot.acceptedRole.fullName}!',
            isError: true,
          );
          return;
        }

        setState(() {
          slot.assignedPlayer = droppedPlayer;
          if (_mode == GameMode.draft &&
              !_draftedStarters.any((p) => p.id == droppedPlayer.id) &&
              _draftedStarters.length < maxStarters) {
            _draftedBench.removeWhere((p) => p.id == droppedPlayer.id);
            _draftedStarters.add(droppedPlayer);
          }
        });
      },
      builder: (context, candidateData, _) {
        final isHovering = !isFinished && candidateData.isNotEmpty;
        final hoveringPlayer = isHovering ? candidateData.first : null;
        final isCompatible =
            hoveringPlayer != null && hoveringPlayer.role == slot.acceptedRole;

        final assigned = slot.assignedPlayer;

        if (assigned != null) {
          return _buildEscalatedPlayerCard(
            slot,
            assigned,
            isFinished,
            hasClubLink: hasClubLink,
          );
        }

        Color borderColor = slot.acceptedRole.badgeColor.withValues(alpha: 0.75);
        if (isHovering) {
          borderColor =
              isCompatible ? const Color(0xFF00FF87) : const Color(0xFFFF4D6D);
        }

        return AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: isHovering ? 108 : 98,
          height: isHovering ? 96 : 86,
          decoration: BoxDecoration(
            color: isHovering
                ? borderColor.withValues(alpha: 0.25)
                : const Color(0xFF0A0D14).withValues(alpha: 0.74),
            borderRadius: BorderRadius.circular(13),
            border: Border.all(
              color: borderColor,
              width: isHovering ? 2.6 : 1.6,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isHovering
                    ? (isCompatible ? Icons.check_circle : Icons.block)
                    : Icons.add_circle_outline,
                color: borderColor,
                size: 18,
              ),
              const SizedBox(height: 3),
              Text(
                slot.acceptedRole.shortLabel,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  color: slot.acceptedRole.badgeColor,
                ),
              ),
              Text(
                slot.acceptedRole.fullName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 8.5, color: Colors.white70),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEscalatedPlayerCard(
    PitchSlot slot,
    FootballPlayer player,
    bool isFinished, {
    required bool hasClubLink,
  }) {
    final isElite = player.overall >= 90;

    return GestureDetector(
      onTap: isFinished
          ? null
          : () {
              setState(() => slot.assignedPlayer = null);
            },
      child: Tooltip(
        message: isFinished
            ? '${player.name} • OVR ${player.overall} • ${player.role.fullName}'
            : 'Clique para remover ${player.name} do campo',
        child: Container(
          width: 112,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isElite
                  ? [const Color(0xFFFFD700), const Color(0xFFB8860B)]
                  : [const Color(0xFF1E293B), const Color(0xFF0F172A)],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: hasClubLink
                  ? const Color(0xFF00D2FF)
                  : (isElite ? Colors.white : player.role.badgeColor),
              width: hasClubLink ? 2.2 : 1.7,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.55),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${player.overall}',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: isElite ? Colors.black : const Color(0xFF00FF87),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                    decoration: BoxDecoration(
                      color: isElite
                          ? Colors.black.withValues(alpha: 0.85)
                          : player.role.badgeColor.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      player.role.shortLabel,
                      style: TextStyle(
                        fontSize: 8.5,
                        fontWeight: FontWeight.w900,
                        color: isElite ? Colors.amber : player.role.badgeColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                player.name.split(' ').last.toUpperCase(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  color: isElite ? Colors.black : Colors.white,
                ),
              ),
              Text(
                hasClubLink ? '${player.club} (+0.5)' : player.club,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 8,
                  fontWeight: FontWeight.w700,
                  color: hasClubLink
                      ? (isElite ? Colors.black : const Color(0xFF00D2FF))
                      : (isElite ? Colors.black87 : Colors.white60),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== DIREITA: 11 TITULARES + 5 RESERVAS ====================

  Widget _buildRightSquadPanel(bool isFinished) {
    final startersList =
        _mode == GameMode.draft ? _draftedStarters : _activePitchPlayers;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF111622),
        border: Border(
          left: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        ),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'TITULARES',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.8,
                  color: Color(0xFF00FF87),
                ),
              ),
              Text(
                '${startersList.length} / $maxStarters',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            flex: 3,
            child: startersList.isEmpty
                ? const Center(
                    child: Text(
                      'Nenhum titular escalado ainda.',
                      style: TextStyle(fontSize: 11.5, color: Colors.white38),
                    ),
                  )
                : ListView.builder(
                    itemCount: startersList.length,
                    itemBuilder: (context, idx) {
                      final p = startersList[idx];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: isFinished
                            ? _buildCompactPlayerTile(p, badgeText: 'TITULAR')
                            : Draggable<FootballPlayer>(
                                data: p,
                                feedback: Material(
                                  color: Colors.transparent,
                                  child: _buildDraggingCard(p),
                                ),
                                child: _buildCompactPlayerTile(
                                  p,
                                  badgeText: 'TITULAR',
                                ),
                              ),
                      );
                    },
                  ),
          ),
          const Divider(color: Colors.white12, height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'RESERVAS',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.8,
                  color: Color(0xFF00D2FF),
                ),
              ),
              Text(
                '${_draftedBench.length} / $maxBench',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            flex: 2,
            child: _draftedBench.isEmpty
                ? const Center(
                    child: Text(
                      'Sem reservas no banco.',
                      style: TextStyle(fontSize: 11.5, color: Colors.white38),
                    ),
                  )
                : ListView.builder(
                    itemCount: _draftedBench.length,
                    itemBuilder: (context, idx) {
                      final p = _draftedBench[idx];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: isFinished
                            ? _buildCompactPlayerTile(p, badgeText: 'RESERVA')
                            : Draggable<FootballPlayer>(
                                data: p,
                                feedback: Material(
                                  color: Colors.transparent,
                                  child: _buildDraggingCard(p),
                                ),
                                child: _buildCompactPlayerTile(
                                  p,
                                  badgeText: 'RESERVA',
                                ),
                              ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // ==================== VEREDICTO FINAL ====================

  Widget _buildFinalVerdictOverlay(SquadVerdict verdict) {
    final b = verdict.breakdown;

    return Container(
      constraints: const BoxConstraints(maxWidth: 460),
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: const Color(0xFF0E1320).withValues(alpha: 0.97),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: verdict.accentColor, width: 2.5),
        boxShadow: [
          BoxShadow(
            color: verdict.accentColor.withValues(alpha: 0.28),
            blurRadius: 36,
            spreadRadius: 4,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(verdict.icon, size: 46, color: verdict.accentColor),
          const SizedBox(height: 8),
          Text(
            verdict.title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
              color: verdict.accentColor,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'MÉDIA FINAL DO TIME',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Colors.white60,
            ),
          ),
          Text(
            b.finalAverage.toStringAsFixed(1),
            style: TextStyle(
              fontSize: 52,
              fontWeight: FontWeight.w900,
              color: verdict.accentColor,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Base: ${b.rawAverage.toStringAsFixed(1)}  •  Entrosamento de Clube: +${b.chemistryBonus.toStringAsFixed(1)}',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            verdict.message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _resetGame,
              icon: const Icon(Icons.replay_rounded),
              label: const Text(
                'MONTAR OUTRO TIME',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
                  letterSpacing: 0.8,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: verdict.accentColor,
                foregroundColor: const Color(0xFF0A0D14),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== PINTURA DO GRAMADO ====================

class FootballPitchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final darkGrass = Paint()..color = const Color(0xFF0E2A1E);
    final lightGrass = Paint()..color = const Color(0xFF123526);

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), darkGrass);

    const int stripes = 8;
    final stripeHeight = size.height / stripes;
    for (int i = 0; i < stripes; i++) {
      if (i.isEven) {
        canvas.drawRect(
          Rect.fromLTWH(0, i * stripeHeight, size.width, stripeHeight),
          lightGrass,
        );
      }
    }

    final linePaint = Paint()
      ..color = const Color(0xFF00FF87).withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      linePaint,
    );

    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.height * 0.13,
      linePaint,
    );

    final topBoxWidth = size.width * 0.48;
    final topBoxHeight = size.height * 0.16;
    canvas.drawRect(
      Rect.fromLTWH(
        (size.width - topBoxWidth) / 2,
        0,
        topBoxWidth,
        topBoxHeight,
      ),
      linePaint,
    );

    canvas.drawRect(
      Rect.fromLTWH(
        (size.width - topBoxWidth) / 2,
        size.height - topBoxHeight,
        topBoxWidth,
        topBoxHeight,
      ),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}