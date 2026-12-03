
class Mood {
  final String moodId;
  final String moodName;

  const Mood({
    required this.moodId,
    required this.moodName,
  });

  static const happy = Mood(
    moodId: '1',
    moodName: 'Happy',
  );

  static const sad = Mood(
    moodId: '2',
    moodName: 'Sad',
  );

  static const calm = Mood(
    moodId: '3',
    moodName: 'Calm',
  );

  static const excited = Mood(
    moodId: '4',
    moodName: 'Excited',
  );

  static const List<Mood> predefinedMoods = [
    happy,
    sad,
    calm,
    excited,
  ];
}
