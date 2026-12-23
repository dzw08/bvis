import 'dart:collection';

extension ToBinary on int {
  String toBinary() {
    Queue<String> result = Queue<String>();
    int quotient = this;
    int remainder = 0;
    if (quotient == 0) {
      return "0";
    }
    while (quotient != 0) {
      remainder = quotient % 2;
      result.addFirst(remainder.toString());
      quotient ~/= 2;
    }

    return result.toList().join();
  }
}
