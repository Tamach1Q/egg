import 'package:flutter/material.dart';

const en = [
  'Nausicaä of the Valley of the Wind',
  'Castle in the Sky',
  'My Neighbor Totoro',
  'Grave of the Fireflies',
  "Kiki's Delivery Service",
  'Only Yesterday',
  'Porco Rosso',
  'Pom Poko',
  'Whisper of the Heart',
  'Princess Mononoke',
  'My Neighbors the Yamadas',
  'Spirited Away',
  'The Cat Returns',
  "Howl's Moving Castle",
  'Tales from Earthsea',
  'Ponyo',
  'Arrietty',
  'From Up on Poppy Hill',
  'The Wind Rises',
  'The Tale of the Princess Kaguya',
  'When Marnie Was There',
  'The Red Turtle',
  'Earwig and the Witch',
  'The Boy and the Heron'
];

const ja = [
  '風の谷のナウシカ',
  '天空の城ラピュタ',
  'となりのトトロ',
  '火垂るの墓',
  '魔女の宅急便',
  'おもひでぽろぽろ',
  '紅の豚',
  '平成狸合戦ぽんぽこ',
  '耳をすませば',
  'もののけ姫',
  'ホーホケキョとなりの山田くん',
  '千と千尋の神隠し',
  '猫の恩返し',
  'ハウルの動く城',
  'ゲド戦記',
  '崖の上のポニョ',
  '借りぐらしのアリエッティ',
  'コクリコ坂から',
  '風立ちぬ',
  'かぐや姫の物語',
  '思い出のマーニー',
  'レッドタートル ある島の物語',
  'アーヤと魔女',
  '君たちはどう生きるか'
];


  String egg(int level) {
  if (level >= 4) return '🦅';
  if (level >= 3) return '🐔';
  if (level >= 2) return '🐥';
  if (level >= 1) return '🐣';
  return '🥚';
}


void main() {
  final step = ValueNotifier(0);

  runApp(MaterialApp(home: ValueListenableBuilder(
    valueListenable: step, 
    builder: (context, count, _) {
      final i = (count ~/ 2) % en.length;
      final level = (count ~/ 2) ~/ en.length;
      return Scaffold(
        appBar: AppBar(title: Text('🐚ジブリタイトル  ${level + 1}巡目')),
        backgroundColor: count.isEven ? Colors.white : Colors.yellow[100],
        body: InkWell(
          onTap: () => step.value++,
          child: Center(
            child: Text(count.isEven ? 'Q: ${en[i]}' : 'A: ${ja[i]}', style: TextStyle(fontSize: 64)),
          ),      
          ),
      );
    },
    )));
}