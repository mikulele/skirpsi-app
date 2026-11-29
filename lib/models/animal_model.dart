import 'package:flutter/material.dart';

class Animal {
  final String name;
  final String emoji;
  final String category;
  final String description;
  final String sound;
  final String habitat;
  final String food;
  final Color color;
  final String modelPath; // Path untuk model 3D AR

  Animal({
    required this.name,
    required this.emoji,
    required this.category,
    required this.description,
    required this.sound,
    required this.habitat,
    required this.food,
    required this.color,
    required this.modelPath,
  });
}

class AnimalData {
  static List<Animal> getAnimals() {
    return [
      Animal(
        name: 'Singa',
        emoji: '🦁',
        category: 'Karnivora',
        description: 'Singa adalah raja hutan yang sangat kuat dan berani. Mereka hidup berkelompok yang disebut pride.',
        sound: 'roar',
        habitat: 'Savana Afrika',
        food: 'Daging (zebra, rusa, dll)',
        color: Colors.orange,
        modelPath: 'assets/models/lion.glb',
      ),
      Animal(
        name: 'Gajah',
        emoji: '🐘',
        category: 'Herbivora',
        description: 'Gajah adalah hewan terbesar di darat. Mereka memiliki belalai yang sangat kuat dan telinga yang besar.',
        sound: 'trumpet',
        habitat: 'Hutan dan Savana',
        food: 'Rumput, daun, buah',
        color: Colors.grey,
        modelPath: 'assets/models/african_elephant.glb',
      ),
      Animal(
        name: 'Harimau',
        emoji: '🐯',
        category: 'Karnivora',
        description: 'Harimau adalah kucing besar dengan garis-garis hitam di tubuhnya. Mereka adalah pemburu yang hebat.',
        sound: 'roar',
        habitat: 'Hutan Asia',
        food: 'Daging (rusa, babi hutan)',
        color: Colors.orange.shade700,
        modelPath: 'assets/models/tiger.glb',
      ),
      Animal(
        name: 'Panda',
        emoji: '🐼',
        category: 'Herbivora',
        description: 'Panda adalah hewan lucu yang suka makan bambu. Mereka berasal dari China dan sangat langka.',
        sound: 'squeak',
        habitat: 'Hutan Bambu China',
        food: 'Bambu',
        color: Colors.black,
        modelPath: 'assets/models/panda.glb',
      ),
      Animal(
        name: 'Zebra',
        emoji: '🦓',
        category: 'Herbivora',
        description: 'Zebra adalah hewan dengan garis-garis hitam putih yang unik. Setiap zebra memiliki pola garis yang berbeda.',
        sound: 'neigh',
        habitat: 'Savana Afrika',
        food: 'Rumput',
        color: Colors.black,
        modelPath: 'assets/models/zebra.glb',
      ),
      Animal(
        name: 'Jerapah',
        emoji: '🦒',
        category: 'Herbivora',
        description: 'Jerapah adalah hewan tertinggi di dunia. Leher mereka sangat panjang untuk mencapai daun di pohon tinggi.',
        sound: 'hum',
        habitat: 'Savana Afrika',
        food: 'Daun pohon akasia',
        color: Colors.orange.shade300,
        modelPath: 'assets/models/giraffe.glb',
      ),
      Animal(
        name: 'Kuda',
        emoji: '🐴',
        category: 'Herbivora',
        description: 'Kuda adalah hewan yang bisa ditunggangi. Mereka sangat cepat berlari dan setia kepada pemiliknya.',
        sound: 'neigh',
        habitat: 'Padang rumput',
        food: 'Rumput, jerami',
        color: Colors.brown,
        modelPath: 'assets/models/horse.glb',
      ),
      Animal(
        name: 'Kucing',
        emoji: '🐱',
        category: 'Karnivora',
        description: 'Kucing adalah hewan peliharaan yang lucu dan menggemaskan. Mereka suka bermain dan tidur.',
        sound: 'meow',
        habitat: 'Rumah manusia',
        food: 'Ikan, daging, makanan kucing',
        color: Colors.orange.shade400,
        modelPath: 'assets/models/cat.glb',
      ),
      Animal(
        name: 'Anjing',
        emoji: '🐶',
        category: 'Karnivora',
        description: 'Anjing adalah sahabat terbaik manusia. Mereka sangat setia, pintar, dan suka bermain.',
        sound: 'bark',
        habitat: 'Rumah manusia',
        food: 'Daging, makanan anjing',
        color: Colors.brown.shade400,
        modelPath: 'assets/models/dog.glb',
      ),
      Animal(
        name: 'Kelinci',
        emoji: '🐰',
        category: 'Herbivora',
        description: 'Kelinci adalah hewan kecil yang lucu dengan telinga panjang. Mereka suka melompat dan makan wortel.',
        sound: 'squeak',
        habitat: 'Hutan, padang rumput',
        food: 'Wortel, sayuran, rumput',
        color: Colors.white,
        modelPath: 'assets/models/rabbit.glb',
      ),
      Animal(
        name: 'Burung',
        emoji: '🐦',
        category: 'Omnivora',
        description: 'Burung adalah hewan yang bisa terbang. Mereka memiliki sayap dan paruh yang kuat.',
        sound: 'chirp',
        habitat: 'Pohon, langit',
        food: 'Biji-bijian, serangga',
        color: Colors.blue,
        modelPath: 'assets/models/bird.glb',
      ),
      Animal(
        name: 'Ikan',
        emoji: '🐟',
        category: 'Omnivora',
        description: 'Ikan adalah hewan yang hidup di air. Mereka bernapas dengan insang dan berenang dengan sirip.',
        sound: 'bubble',
        habitat: 'Laut, sungai, danau',
        food: 'Plankton, alga, ikan kecil',
        color: Colors.blue.shade300,
        modelPath: 'assets/models/fish.glb',
      ),
    ];
  }
}
