import 'dart:collection';

class StringProgram {
  //Traversal
  int countChar(String text, String target) {
    if (target.length != 1) {
      throw ArgumentError("Must be Single Character");
    }

    int count = 0;

    for (int i = 0; i < text.length; i++) {
      if (text[i] == target) {
        count++;
      }
    }
    return count;
  }

  //two pointers
  bool isPalindrome(String oldText) {
    var text = oldText.toLowerCase();
    int left = 0;
    int right = text.length - 1;

    while (left < right) {
      if (text[left] != text[right]) {
        return false;
      }
      left++;
      right--;
    }

    return true;
  }

  //two pointers
  String reverseString(String text) {
    List<String> chars = text.split('');

    int left = 0;
    int right = chars.length - 1;
    while (left < right) {
      var temp = chars[left];
      chars[left] = chars[right];
      chars[right] = temp;
      left++;
      right--;
    }

    return chars.join('');
  }

  //Hashing
  String? firstNonRepeatingChar(String text) {
    // var frequencyMap = HashMap<String, int>(); //require import 'dart:collection';
    var frequencyMap = <String, int>{};

    for (int i = 0; i < text.length; i++) {
      frequencyMap[text[i]] = (frequencyMap[text[i]] ?? 0) + 1;
    }

    for (int i = 0; i < text.length; i++) {
      if (frequencyMap[text[i]] == 1) {
        return text[i];
      }
    }

    return null;
  }
}
