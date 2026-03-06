import 'dart:ui';

final class FloorModel {
  const FloorModel({
    required this.id,
    required this.name,
    required this.collectionLabel,
    required this.colour,
  });

  final String id;
  final String name;
  final String collectionLabel;
  final Color colour;

  FloorModel copyWith({
    String? id,
    String? name,
    String? collectionLabel,
    Color? colour,
  }) {
    return FloorModel(
      id: id ?? this.id,
      name: name ?? this.name,
      collectionLabel: collectionLabel ?? this.collectionLabel,
      colour: colour ?? this.colour,
    );
  }
}

class OrientalBuilding {
  // Private constructor - prevents instantiation
  const OrientalBuilding._();

  /// Returns the canonical four-floor building used by this prototype.
  /// Floors are ordered bottom → top  (index 0 = lowest physical floor).
  static List<FloorModel> get floors => _rawFloors.toList();

  static const List<FloorModel> _rawFloors = [
    FloorModel(
      id: '0001',
      name: 'Floor 1',
      collectionLabel: 'China Collection',
      colour: Color(0xFFAD1A3A),
    ),

    FloorModel(
      id: '0002',
      name: 'Floor 2',
      collectionLabel: 'Himalayas, South Asia & Southeast Asia',
      colour: Color(0xFFBEC020),
    ),

    FloorModel(
      id: '0003',
      name: 'Floor 3',
      collectionLabel: 'Japan & Korea',
      colour: Color(0xFF5B9EA0),
    ),

    FloorModel(
      id: '0004',
      name: 'Floor 4',
      collectionLabel: 'Silk Roads, Ancient Egypt and Surprise Exhibitions',
      colour: Color(0xFF1B3A6B),
    ),
  ];
}
