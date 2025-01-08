/*

- 언어: Dart
- 난이도: 3
- 문제 링크: https://www.codewars.com/kata/59c633e7dcc4053512000073/train/dart

- 미션:

알파벳 소문자로만 이루어진 공백이 없는 문자열이 주어집니다. 이 문자열에서 자음 부분 문자열의 가장 높은 값을 반환하세요.
자음은 "aeiou"를 제외한 모든 알파벳입니다.

각 문자는 다음과 같은 값을 갖습니다:
a = 1, b = 2, c = 3, ..., z = 26

- 예시

입력: "zodiacs"
모음을 제거: "z -o- d -ia- c" → 자음 부분 문자열은 "z", "d", "c".
값:
"z" = 26
"d" = 4
"c" = 3
가장 높은 값: 26

입력: "strength"
모음을 제거: "str ength" → 자음 부분 문자열은 "str", "ngth".
값:
"str" = 19 + 20 + 18 = 57
"ngth" = 14 + 7 + 20 + 8 = 49
가장 높은 값: 57

- 조건

1. 입력 문자열을 변경하지 마세요.
2. 반환값은 자음 부분 문자열의 최대 합계 값입니다.
3. 더 많은 테스트 케이스는 주어집니다.

- 초기 코드

int solve(String s) {
  // your code here
  return 0;
}

*/
//////////////
///나의 답안///
//////////////

void main() {
  int solve(String s) {
    //print("a".codeUnitAt(0)); // a = 96
    List<String> list = s.split(RegExp(r'[aeiou]'));
    int max = 0;
    for (String substring in list) {
      if (substring != '') {
        int value = substring.split('').map((e) => e.codeUnitAt(0) - 96).reduce((a, b) => a + b);
        if (value > max) {
          max = value;
        }
      }
    }
    return max;
  }

  solve("zodiac");
}

/*

- 우수 답안

int solve(String s) {
  return (s
          .split(RegExp(r'[aeiou]+'))
          .where((str) => str.trim().length > 0)
          .map(
              (str) => str.codeUnits.map((i) => i - 96).reduce((a, e) => a + e))
          .toList()
            ..sort((l, r) => r - l))
      .first;
}

- 리뷰: 괜찮게 풀었다. 다만 a = 96, reduce 함수 응용해보자

*/