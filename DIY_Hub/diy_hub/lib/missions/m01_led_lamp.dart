// lib/missions/m01_led_lamp.dart
// Mission 1: Emergency LED lamp from a power bank (Electronics, Beginner).
// Safe 5V project: no soldering, no mains electricity.

import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/lab_names.dart';
import '../models/lesson_model.dart';
import '../models/skill_model.dart';

final SkillModel mission01LedLamp = SkillModel(
  id: 'm01_led_lamp',
  title: 'Emergency LED Lamp from a Power Bank',
  category: LabNames.electronics,
  description:
      'Make a bright lamp for load-shedding nights with a power bank and a small USB light.',
  icon: Icons.lightbulb,
  accentColor: AppColors.categoryElectronics,
  difficultyRank: DifficultyRank.novice,
  estimatedMinutes: 30,
  stepCount: 4,
  xpReward: 150,
  minHeroTier: HeroTier.kids,
  materialsList: const [
    'Power bank with a USB port (fully charged)',
    'Small USB LED light or USB LED strip (usually a few hundred rupees, price is an estimate)',
    'Clear plastic bottle or paper cup (for the lamp shade)',
    'Cardboard and tape (for the stand)',
    'Scissors (ask an adult to help if you are under 13)',
  ],
  safetyNote:
      'A power bank is safe to touch, but handle it with care. Never open it, cut it, or use one that is swollen or cracked. '
      'Do not use wires from the wall socket (220V). Keep the lamp away from water. '
      'Do not cover the power bank. If anything gets hot or smells strange, unplug it and tell an adult. '
      'Under 13? Ask an adult to help with the scissors.',
  pakistanNote:
      'During load shedding, a power bank and a USB light can give you light for many hours, without a generator or a UPS.',
  videoId: '5xQNUnST1SM',
  lessons: const [
    LessonModel(
      id: 'm01_led_lamp_l1',
      title: 'Get your things',
      order: 1,
      steps: [
        'Find a power bank and check that it is fully charged. Most power banks have small lights that show how full they are.',
        'Get a small USB LED light. It needs a normal USB plug (the flat rectangle one). Small desk lights and light strips both work.',
        'Put everything on a table: the power bank, the USB light, a bottle or cup, cardboard, tape and scissors.',
        'Ask an adult to look at your power bank. Do not use it if it is swollen, cracked or very hot.',
      ],
    ),
    LessonModel(
      id: 'm01_led_lamp_l2',
      title: 'Test the light',
      order: 2,
      steps: [
        'Plug the USB light into the USB port of the power bank.',
        'If your power bank has a button, press it once. The light should turn on.',
        'The light does not turn on? Try another USB port, or charge the power bank for a while and try again.',
        'Turn the light off by pulling out the plug. Hold the plug, not the wire.',
      ],
    ),
    LessonModel(
      id: 'm01_led_lamp_l3',
      title: 'Make the lamp',
      order: 3,
      steps: [
        'Cut a piece of cardboard about the size of your hand. This is the stand of your lamp.',
        'Tape the USB light to the cardboard so it points up or to the side.',
        'Put a clear plastic bottle or a paper cup over the light. This is the shade. It makes the light softer and wider.',
        'Keep the power bank free. Never cover it with cloth or paper, because it needs air.',
      ],
    ),
    LessonModel(
      id: 'm01_led_lamp_l4',
      title: 'Use it safely',
      order: 4,
      steps: [
        'Plug in the light and turn it on. Put the lamp on a flat, dry place, away from water.',
        'Check it after 10 minutes. It can feel a little warm. If it feels hot or smells strange, unplug it and tell an adult.',
        'Charge your power bank before the next load-shedding time, so your lamp is always ready.',
        'A 2-watt USB light can run for roughly 12 to 15 hours on a 10,000 mAh power bank (this is an estimate). Brighter lights use more power.',
      ],
    ),
  ],
);
