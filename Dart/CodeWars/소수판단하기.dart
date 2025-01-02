/*

언어: Dart
난이도: 1
문제 링크: https://www.codewars.com/kata/544aed4c4a30184e960010f4/train/dart

미션:

divisors라는 이름의 함수를 작성하세요.
이 함수는 n > 1인 정수 n을 입력받아 다음을 반환해야 합니다:

정수 n의 모든 약수(1과 자신을 제외한 약수)를 오름차순으로 배열에 담아 반환합니다.
만약 n이 소수라면, 배열 대신 "(정수) is prime" 문자열을 반환합니다.

예시

divisors(12) --> [2, 3, 4, 6]
divisors(25) --> [5]
divisors(13) --> "13 is prime"

조건

1. 함수는 반드시 n > 1인 값을 입력으로 받습니다.
2. 소수일 경우, 언어별로 다른 반환 값을 요구하는 경우가 있습니다:
C#: null
COBOL: 빈 테이블
Haskell: Either String a
Rust: Result<Vec<u32>, String>
3. 정수를 나누어 약수를 찾을 때, 1과 자신은 포함하지 마세요.

초기 코드

Object divisors(int number) {
  return [];
}

*/

//나의 답안

void main() {
  Object divisors(int number) {
    List<int> result = [];
    for (int i = 2; i < number; i++) {
      if (number % i == 0) {
        result.add(i);
      }
    }
    if (result.isEmpty) {
      return "$number is prime";
    }
    print(result);
    return result;
  }

  divisors(23);
}

/*

우수 답안

Object divisors(int number) {
  List<int> divisors = [];

  for (var i = 2; i < number; i++) {
    if (number % i == 0) divisors.add(i);
  }

  return divisors.isEmpty ? '$number is prime' : divisors;
}

리뷰: 우수 답안과 비슷하나 삼항 연산자 사용에 익숙해져보기

*/