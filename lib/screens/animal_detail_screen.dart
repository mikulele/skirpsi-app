import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:audioplayers/audioplayers.dart';
import '../models/animal_model.dart';
import 'ar_screen.dart';

class AnimalDetailScreen extends StatefulWidget {
  final Animal animal;

  const AnimalDetailScreen({super.key, required this.animal});

  @override
  State<AnimalDetailScreen> createState() => _AnimalDetailScreenState();
}

class _AnimalDetailScreenState extends State<AnimalDetailScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _playSound() async {
    try {
      if (_isPlaying) {
        await _audioPlayer.stop();
        setState(() => _isPlaying = false);
      } else {
        // Note: Anda perlu menambahkan file suara di assets/sounds/
        // await _audioPlayer.play(AssetSource('sounds/${widget.animal.sound}.mp3'));
        setState(() => _isPlaying = true);
        // Simulasi suara - dalam implementasi nyata, gunakan file audio
        await Future.delayed(const Duration(seconds: 2));
        setState(() => _isPlaying = false);
      }
    } catch (e) {
      // Handle error
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              widget.animal.color.withOpacity(0.3),
              widget.animal.color.withOpacity(0.1),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header dengan tombol kembali
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black87),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Text(
                        widget.animal.name,
                        style: GoogleFonts.poppins(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48), // Spacer untuk balance
                  ],
                ),
              ),

              // Emoji besar
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: widget.animal.color.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    widget.animal.emoji,
                    style: const TextStyle(fontSize: 100),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Informasi hewan
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Kategori
                      _InfoCard(
                        icon: Icons.category,
                        title: 'Kategori',
                        value: widget.animal.category,
                        color: widget.animal.color,
                      ),
                      const SizedBox(height: 16),

                      // Deskripsi
                      _InfoCard(
                        icon: Icons.info,
                        title: 'Tentang',
                        value: widget.animal.description,
                        color: widget.animal.color,
                        isDescription: true,
                      ),
                      const SizedBox(height: 16),

                      // Habitat
                      _InfoCard(
                        icon: Icons.location_on,
                        title: 'Habitat',
                        value: widget.animal.habitat,
                        color: widget.animal.color,
                      ),
                      const SizedBox(height: 16),

                      // Makanan
                      _InfoCard(
                        icon: Icons.restaurant,
                        title: 'Makanan',
                        value: widget.animal.food,
                        color: widget.animal.color,
                      ),
                    ],
                  ),
                ),
              ),

              // Tombol AR dan Suara
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    // Tombol Suara
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _playSound,
                        icon: Icon(_isPlaying ? Icons.stop : Icons.volume_up),
                        label: Text(_isPlaying ? 'Stop' : 'Dengar Suara'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Tombol AR
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ARScreen(animal: widget.animal),
                            ),
                          );
                        },
                        icon: const Icon(Icons.camera_alt),
                        label: const Text('Lihat AR'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: widget.animal.color,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;
  final bool isDescription;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
    this.isDescription = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: isDescription ? 14 : 15,
              color: Colors.grey[700],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
