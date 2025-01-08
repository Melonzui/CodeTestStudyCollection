/*

언어: Dart
난이도: 2
문제 링크: https://www.codewars.com/kata/554b4ac871d6813a03000035/train/dart

미션:

이 과제에서는 공백으로 구분된 숫자들로 이루어진 문자열이 주어집니다. 
문자열에서 가장 큰 숫자와 가장 작은 숫자를 반환해야 합니다.

예시

highAndLow("1 2 3 4 5") // "5 1" 반환
highAndLow("1 2 -3 4 5") // "5 -3" 반환
highAndLow("1 9 3 4 -5") // "9 -5" 반환

조건

1. 모든 숫자는 유효한 Int32이며, 따로 검증할 필요가 없습니다.
2. 입력 문자열에는 항상 적어도 하나의 숫자가 포함되어 있습니다.
3. 출력 문자열은 가장 큰 숫자와 가장 작은 숫자를 공백으로 구분하여 반환해야 하며, 가장 큰 숫자가 먼저 나와야 합니다.

초기 코드

String highAndLow(String numbers) {
  return '';
}


*/

//나의 답안

void main() {
  String highAndLow(String numbers) {
    List<int> numList = numbers.split(' ').map(int.parse).toList()..sort();
    return '${numList[numList.length - 1]} ${numList[0]}';
  }

  print(highAndLow("1 9 3 4 -5"));
}

/*

우수 답안

String highAndLow(String numbers) {
  List res = numbers.split(' ').map(int.parse).toList()..sort();
  return '${res.last} ${res.first}';
}

리뷰: map을 적절히 잘 사용. last, first를 숙지하자

*/