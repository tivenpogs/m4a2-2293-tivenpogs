// M4A2 Kilig: Profile Class. Replace each placeholder body.
// Read README.md for the rules. The tests call these classes directly.

import 'dart:io';

class Profile {
  final String name;
  int _age;
  String _bio = '';
  final List<String> _interests = [];

  Profile(String name, int age)
      : name = name,
        _age = age {
    if (age < 18) {
      throw ArgumentError('Age must be 18 or older.');
    }
  }

  int get age => _age;

  set age(int value) {
    if (value >= 18) {
      _age = value;
    }
  }

  String get bio => _bio;

  set bio(String value) {
    if (value.length <= 150) {
      _bio = value;
    }
  }

  bool addInterest(String interest) {
    final trimmed = interest.trim();
    if (trimmed.isEmpty || _interests.length >= 5) {
      return false;
    }

    final normalized = trimmed.toLowerCase();
    final alreadyExists =
        _interests.any((existing) => existing.toLowerCase() == normalized);
    if (alreadyExists) {
      return false;
    }

    _interests.add(trimmed);
    return true;
  }

  List<String> get interests => List.unmodifiable(_interests);

 String describe() {
    final bioText = _bio.isEmpty ? 'No bio yet' : _bio;
    return '$name, $_age: $bioText';
  }
}

class VerifiedProfile extends Profile {
  VerifiedProfile(super.name, super.age);

  @override
  String describe() {
    return '${super.describe()} (verified)';
  }
}

void main() {
  final name = (stdin.readLineSync() ?? '').trim();
  final ageLine = (stdin.readLineSync() ?? '').trim();
  final bioLine = stdin.readLineSync() ?? '';
  final interestsLine = stdin.readLineSync() ?? '';

  final parsedAge = int.tryParse(ageLine);
  if (parsedAge == null || parsedAge < 18) {
    print('Age must be 18 or older.');
    return;
  }

  final Profile profile;
  try {
    profile = Profile(name, parsedAge);
  } on ArgumentError {
    print('Age must be 18 or older.');
    return;
  }

  profile.bio = bioLine;

  if (interestsLine.trim().isNotEmpty) {
    for (final rawInterest in interestsLine.split(',')) {
      if (!profile.addInterest(rawInterest)) {
        print('Could not add: $rawInterest');
      }
    }
  }

  print(profile.describe());
}
