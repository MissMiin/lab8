import 'package:flutter/material.dart';

class MusicPlaylistScreen extends StatefulWidget {
  const MusicPlaylistScreen({super.key});

  @override
  State<MusicPlaylistScreen> createState() => _MusicPlaylistScreenState();
}

class _MusicPlaylistScreenState extends State<MusicPlaylistScreen> {
  final List<Map<String, String>> _songs = [
    {
      'title': 'Pink Moon',
      'artist': 'Nick Drake',
      'album': 'Pink Moon',
      'cover':
          'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4',
    },
    {
      'title': 'Softcore',
      'artist': 'The Neighbourhood',
      'album': 'Hard to Imagine',
      'cover':
          'https://images.unsplash.com/photo-1499996860823-5214fcc65f8f',
    },
    {
      'title': 'Slow Dancing',
      'artist': 'Alec Benjamin',
      'album': 'Narrated for You',
      'cover':
          'https://images.unsplash.com/photo-1507874457470-272b3c8d8ee2',
    },
    {
      'title': 'Daylight',
      'artist': 'Taylor Swift',
      'album': 'Lover',
      'cover':
          'https://images.unsplash.com/photo-1515378791036-0648a3ef77b2',
    },
    {
      'title': 'Moonlight',
      'artist': 'Kali Uchis',
      'album': 'Isolation',
      'cover':
          'https://images.unsplash.com/photo-1497032205916-ac775f0649ae',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'My Playlist',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              '${_songs.length} songs • Chill vibes',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ReorderableListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _songs.length,
              buildDefaultDragHandles: false,
              onReorder: _onReorder,
              itemBuilder: (context, index) {
                final song = _songs[index];

                return Dismissible(
                  key: ValueKey(song['title']),
                  direction: DismissDirection.endToStart,
                  background: _deleteBackground(),
                  onDismissed: (_) {
                    setState(() => _songs.removeAt(index));
                  },
                  child: Container(
                    key: ValueKey('song_$index'),
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        /// 🖼 REAL album cover
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            song['cover']!,
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(width: 14),

                        /// 🎵 Song info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                song['title']!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${song['artist']} • ${song['album']}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),

                        /// ☰ Drag
                        ReorderableDragStartListener(
                          index: index,
                          child: Icon(
                            Icons.drag_handle_rounded,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFF06292),
        onPressed: () {},
        child: const Icon(Icons.play_arrow_rounded, size: 32),
      ),
    );
  }

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final item = _songs.removeAt(oldIndex);
      _songs.insert(newIndex, item);
    });
  }

  Widget _deleteBackground() {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 28),
      decoration: BoxDecoration(
        color: const Color(0xFFF06292),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Icon(Icons.delete_outline, color: Colors.white),
    );
  }
}
