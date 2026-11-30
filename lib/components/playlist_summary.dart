import 'package:material_ui/material_ui.dart';

/// Number of songs and the favorites filter.
class PlaylistSummary extends StatelessWidget {
  final int count;
  final bool onlyFavourites;
  final Function() onToggleFilter;

  const PlaylistSummary({
    super.key,
    required this.count,
    required this.onlyFavourites,
    required this.onToggleFilter,
  });

  @override
  Widget build(BuildContext context) {
    print('build() PlaylistSummary');
    return Row(
      children: [
        Expanded(
          child: Text(
            '$count canciones',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ),
        IconButton(
          onPressed: () => onToggleFilter(),
          icon: Icon(onlyFavourites ? Icons.favorite : Icons.favorite_border),
          color: Colors.pink,
        ),
      ],
    );
  }
}
