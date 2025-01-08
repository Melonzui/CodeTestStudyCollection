/*

- 언어: Dart
- 난이도: 3
- 문제 링크: https://www.codewars.com/kata/56a5d994ac971f1ac500003e/train/dart

- 미션:

문자열의 배열(strarr)과 정수 k가 주어집니다. 
배열에서 k개의 연속된 문자열을 이어붙였을 때 가장 긴 문자열을 반환하는 함수 longestConsec(strarr, k)를 작성하세요.

- 예시

입력:

strarr = ["tree", "foling", "trashy", "blue", "abcdef", "uvwxyz"], k = 2

과정:

strarr의 문자열을 2개씩 연속적으로 이어붙이면 다음과 같은 결과가 나옵니다:

"tree" + "foling" = "treefoling" (길이 10)
"foling" + "trashy" = "folingtrashy" (길이 12)
"trashy" + "blue" = "trashyblue" (길이 10)
"blue" + "abcdef" = "blueabcdef" (길이 10)
"abcdef" + "uvwxyz" = "abcdefuvwxyz" (길이 12)

두 문자열 "folingtrashy"와 "abcdefuvwxyz"의 길이가 가장 깁니다.
하지만 가장 먼저 등장한 문자열은 "folingtrashy"이므로 함수는 "folingtrashy"를 반환해야 합니다.

출력:

longest_consec(strarr, 2) → "folingtrashy"

- 조건

n이 문자열 배열의 길이라고 할 때 만약 n = 0 (배열이 비어 있음), k > n (k가 배열보다 큼), 또는 k <= 0인 경우, 빈 문자열 ""을 반환합니다.

- 초기 코드

String longestConsec(List<String> strarr, int k) {
  return ""; // your code here
}

*/

///////////
//나의답안///
///////////

void main() {
  String longestConsec(List<String> strarr, int k) {
    List<String> dd = [];
    if (strarr.length < k) return "";
    for (int i = 0; i < strarr.length + 1 - k; i++) {
      String x = '';
      for (int j = 0; j < k; j++) {
        x += strarr[i + j];
      }
      dd.add(x);
    }
    String longestString = dd.reduce((current, next) => current.length >= next.length ? current : next);
    return longestString;
  }

  longestConsec([], 3);
}

/*

- 우수 답안

String longestConsec(strarr, k) {
  String current = '';
  for (int i = 0; i < strarr.length - k + 1; ++i) {
    String temp = '';
    for (int j = 0; j < k; ++j) {
      temp += strarr[i+j];
    }
    if (temp.length > current.length) {
      current = temp;
    }
  }
  return current;
}

String longestConsec(strarr, k) {
  if (k <= 0) return '';
  String maxstr = '';
  for (int i = 0; i <= strarr.length - k; i++) {
    String s = strarr.sublist(i, i + k).join('');
    maxstr = s.length > maxstr.length ? s : maxstr;
  }
  return maxstr;
}

리뷰: 나쁘지 않지만 for문 내에서 가능한 건 일괄 처리해보자자

*/