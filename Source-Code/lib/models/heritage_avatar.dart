import 'package:flutter/foundation.dart';

/// Represents one of Mindora's 10 classical heritage learner avatars.
@immutable
class HeritageAvatar {
  const HeritageAvatar({
    required this.id,
    required this.name,
    required this.title,
    required this.iconName,
    required this.accentHex,
  });

  factory HeritageAvatar.fromJson(Map<String, dynamic> json) {
    return HeritageAvatar(
      id: json['id'] as String? ?? 'scribe',
      name: json['name'] as String? ?? 'Classical Scribe',
      title: json['title'] as String? ?? 'Keeper of Scrolls',
      iconName: json['iconName'] as String? ?? 'history_edu',
      accentHex: (json['accentHex'] as num?)?.toInt() ?? 0xFFB85A3A,
    );
  }

  final String id;
  final String name;
  final String title;
  final String iconName;
  final int accentHex;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'title': title,
      'iconName': iconName,
      'accentHex': accentHex,
    };
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HeritageAvatar &&
            other.id == id &&
            other.name == name &&
            other.title == title &&
            other.iconName == iconName &&
            other.accentHex == accentHex);
  }

  @override
  int get hashCode => Object.hash(id, name, title, iconName, accentHex);
}

/// Curated catalog of 10 heritage avatars for learner profiles.
abstract final class HeritageAvatars {
  static const List<HeritageAvatar> all = <HeritageAvatar>[
    HeritageAvatar(
      id: 'scribe',
      name: 'Classical Scribe',
      title: 'Keeper of Scrolls',
      iconName: 'history_edu',
      accentHex: 0xFFB85A3A,
    ),
    HeritageAvatar(
      id: 'architect',
      name: 'Arch Builder',
      title: 'Master of Stone',
      iconName: 'account_balance',
      accentHex: 0xFF263648,
    ),
    HeritageAvatar(
      id: 'astronomer',
      name: 'Star Navigator',
      title: 'Celestial Cartographer',
      iconName: 'auto_awesome',
      accentHex: 0xFFC29738,
    ),
    HeritageAvatar(
      id: 'philosopher',
      name: 'Stoic Scholar',
      title: 'Seeker of Wisdom',
      iconName: 'menu_book',
      accentHex: 0xFF2F6F4E,
    ),
    HeritageAvatar(
      id: 'cartographer',
      name: 'Silk Road Mapper',
      title: 'Compass Bearer',
      iconName: 'explore',
      accentHex: 0xFF2B5876,
    ),
    HeritageAvatar(
      id: 'artisan',
      name: 'Terracotta Potter',
      title: 'Kiln Virtuoso',
      iconName: 'palette',
      accentHex: 0xFFAD4E2E,
    ),
    HeritageAvatar(
      id: 'chronicler',
      name: 'Temple Chronicler',
      title: 'Archive Guardian',
      iconName: 'museum',
      accentHex: 0xFF5D473A,
    ),
    HeritageAvatar(
      id: 'botanist',
      name: 'Gardens Keeper',
      title: 'Herbalist of Antiquity',
      iconName: 'eco',
      accentHex: 0xFF3A7D5C,
    ),
    HeritageAvatar(
      id: 'musician',
      name: 'Lyre Virtuoso',
      title: 'Echo of Amphitheater',
      iconName: 'music_note',
      accentHex: 0xFF7B4B6A,
    ),
    HeritageAvatar(
      id: 'alchemist',
      name: 'Golden Crucible',
      title: 'Obsidian Sage',
      iconName: 'science',
      accentHex: 0xFFB4761A,
    ),
  ];

  static HeritageAvatar byId(String id) {
    return all.firstWhere(
      (avatar) => avatar.id == id,
      orElse: () => all.first,
    );
  }
}
