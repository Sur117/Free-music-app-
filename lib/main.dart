
import 'package:flutter/material.dart';

void main() {
  runApp(const FreeMusicApp());
}

class FreeMusicApp extends StatelessWidget {
  const FreeMusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Free Music',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF100D18),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurpleAccent,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const MusicHome(),
    );
  }
}

class MusicHome extends StatefulWidget {
  const MusicHome({super.key});

  @override
  State<MusicHome> createState() => _MusicHomeState();
}

class _MusicHomeState extends State<MusicHome> {
  String language = 'All';
  String search = '';
  final Set<String> favorites = {};

  final languages = [
    'All', 'Hindi', 'English', 'Bhojpuri',
    'Punjabi', 'Tamil', 'Telugu',
    'Bengali', 'Marathi', 'Spanish', 'Arabic'
  ];

  final songs = [
    ['Dil Ki Dhun', 'Independent Artist', 'Hindi'],
    ['Acoustic Sunrise', 'New Artist', 'English'],
    ['Nayi Subah', 'Independent Artist', 'Bhojpuri'],
    ['Ocean Lights', 'New Artist', 'Tamil'],
    ['Moner Gaan', 'New Artist', 'Bengali'],
    ['Love Melody', 'New Artist', 'Punjabi'],
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = songs.where((song) {
      final matchesLanguage =
          language == 'All' || song[2] == language;
      final matchesSearch = song.join(' ')
          .toLowerCase().contains(search.toLowerCase());
      return matchesLanguage && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.graphic_eq, color: Colors.purpleAccent),
            SizedBox(width: 10),
            Text('Free Music',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.all(15),
            child: Icon(Icons.headphones),
          )
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF7040B0),
                    Color(0xFF211638)
                  ],
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('MUSIC FOR EVERYONE'),
                  SizedBox(height: 12),
                  Text(
                    'Discover Your\\nFavourite Music',
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('Every language. No ads.'),
                ],
              ),
            ),
            const SizedBox(height: 25),

            TextField(
              onChanged: (value) {
                setState(() => search = value);
              },
              decoration: InputDecoration(
                hintText: 'Search songs or singers...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xFF282132),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 22),
            const Text(
              'Browse Languages',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: languages.map((item) {
                return ChoiceChip(
                  label: Text(item),
                  selected: language == item,
                  onSelected: (_) {
                    setState(() => language = item);
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 25),
            const Text(
              'Popular Songs',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            ...filtered.map((song) {
              final isFavorite = favorites.contains(song[0]);

              return Card(
                color: const Color(0xFF211C2B),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFF67439B),
                    child: Icon(Icons.music_note),
                  ),
                  title: Text(song[0]),
                  subtitle: Text('${song[1]} • ${song[2]}'),
                  trailing: IconButton(
                    icon: Icon(
                      isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: isFavorite
                          ? Colors.pinkAccent
                          : Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        if (isFavorite) {
                          favorites.remove(song[0]);
                        } else {
                          favorites.add(song[0]);
                        }
                      });
                    },
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${song[0]} - Music stream will be connected soon.',
                        ),
                      ),
                    );
                  },
                ),
              );
            }),

            if (filtered.isEmpty)
              const Center(child: Text('No songs found')),

            const SizedBox(height: 20),
            const Center(
              child: Text(
                'Free Music • Made for Everyone',
                style: TextStyle(color: Colors.white54),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
