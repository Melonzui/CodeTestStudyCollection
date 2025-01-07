/*

언어: Dart
난이도: 1
문제 링크: https://www.codewars.com/kata/542c0f198e077084c0000c2e/train/dart

미션:

양의 정수 𝑛의 약수의 개수를 세어보세요.
랜덤 테스트는 𝑛 = 500,000까지 진행되지만, 고정된 테스트는 더 높은 값까지 진행됩니다.

예시

4 → 3 // 약수는 1, 2, 4로 총 3개입니다.
5 → 2 // 약수는 1, 5로 총 2개입니다.
12 → 6 // 약수는 1, 2, 3, 4, 6, 12로 총 6개입니다.
30 → 8 // 약수는 1, 2, 3, 5, 6, 10, 15, 30로 총 8개입니다.

조건

결과로는 약수의 개수(숫자)만 반환해야 합니다. 약수는 참고를 위해 괄호 안에 표시되어 있습니다.

초기 코드

int divisors(n) {

}

*/

//나의 답안

void main() {
  int divisors(n) {
    var count = 0;
    for (int i = 1; i <= n; i++) {
      if (n % i == 0) {
        count++;
      }
    }
    return count;
  }

  print(divisors(100));
}

/*

우수 답안

int divisors(n) {
  var counter = 1;
  for (var i = 1; i < n; i++) if (n % i == 0) counter++;
  return counter;
}

밑의 방법도 있지만 수의 단위가 커지는 경우엔 for문은 리스트를 만들지 않기 때문에 더 효율적이다.
int divisors(int n) => List.generate(n, (i) => i + 1).where((i) => n % i == 0).length;

리뷰:

*/