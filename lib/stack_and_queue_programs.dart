class StackAndQueuePrograms {
  // Stack: Valid Parentheses
  bool isValidParentheses(String s) {
    if (s.length.isOdd) return false;

    final stack = <String>[];
    const matchingBrackets = {
      ')': '(',
      '}': '{',
      ']': '[',
    };

    for (int i = 0; i < s.length; i++) {
      final char = s[i];

      if (matchingBrackets.containsValue(char)) {
        stack.add(char);
      } else if (matchingBrackets.containsKey(char)) {
        if (stack.isEmpty || stack.removeLast() != matchingBrackets[char]) {
          return false;
        }
      } else {
        return false;
      }
    }

    return stack.isEmpty;
  }
}