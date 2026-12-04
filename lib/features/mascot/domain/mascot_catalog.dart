/// Itens do mascote Ortho. Desbloqueados por dedicação (nível ou medalha),
/// nunca por compra. O mascote nunca sofre, adoece ou morre.
enum MascotSlot { outfit, accessory, scene }

class MascotItem {
  const MascotItem(this.id, this.name, this.slot, {this.minLevel = 1, this.achievementId});
  final String id;
  final String name;
  final MascotSlot slot;
  final int minLevel;
  final String? achievementId;

  String get unlockHint => achievementId != null
      ? 'Desbloqueie com uma medalha'
      : (minLevel <= 1 ? 'Disponível' : 'Alcance o nível $minLevel');

  bool unlockedBy({required int level, required Set<String> achievements}) =>
      level >= minLevel && (achievementId == null || achievements.contains(achievementId));
}

const mascotCatalog = <MascotItem>[
  MascotItem('outfit_none', 'Clássico', MascotSlot.outfit),
  MascotItem('outfit_scarf', 'Cachecol esmeralda', MascotSlot.outfit, minLevel: 3),
  MascotItem('outfit_cape', 'Capa de herói', MascotSlot.outfit, minLevel: 10),
  MascotItem('outfit_coat', 'Jaleco de cientista', MascotSlot.outfit, minLevel: 20),
  MascotItem('acc_none', 'Sem acessório', MascotSlot.accessory),
  MascotItem('acc_cap', 'Boné', MascotSlot.accessory, minLevel: 2),
  MascotItem('acc_glasses', 'Óculos', MascotSlot.accessory, minLevel: 5),
  MascotItem('acc_flame', 'Chama da sequência', MascotSlot.accessory, achievementId: 'sorriso_em_chamas'),
  MascotItem('acc_crown', 'Coroa dourada', MascotSlot.accessory, achievementId: 'disciplina_ouro'),
  MascotItem('acc_star', 'Estrela noturna', MascotSlot.accessory, achievementId: 'guardiao_noturno'),
  MascotItem('acc_diamond', 'Diamante', MascotSlot.accessory, achievementId: 'sorriso_diamante'),
  MascotItem('scene_meadow', 'Campo verde', MascotSlot.scene),
  MascotItem('scene_sky', 'Céu ao entardecer', MascotSlot.scene, minLevel: 4),
  MascotItem('scene_night', 'Noite estrelada', MascotSlot.scene, minLevel: 8),
  MascotItem('scene_space', 'Espaço', MascotSlot.scene, minLevel: 15),
];

MascotItem mascotItem(String id) => mascotCatalog.firstWhere((i) => i.id == id, orElse: () => mascotCatalog.first);

/// Expressões — todas positivas ou neutras.
enum MascotMood { happy, cheering, proud, calm, sleepy }

/// Mensagens educativas e de incentivo (sem culpa quando há esquecimentos).
const mascotMessages = <String>[
  'Cada registro conta a sua história de cuidado. Siga no seu ritmo!',
  'Esqueceu algo ontem? Tudo bem — hoje é um novo começo.',
  'Dúvidas sobre o tratamento? Anote para levar à próxima consulta.',
  'Orientações do seu ortodontista sempre vêm em primeiro lugar.',
  'Pequenos hábitos diários fazem grande diferença na rotina.',
  'Sentiu desconforto? Registre no diário para compartilhar com seu ortodontista.',
];
