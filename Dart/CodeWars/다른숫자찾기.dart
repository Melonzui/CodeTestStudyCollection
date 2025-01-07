/*

언어: Dart
난이도: 2
문제 링크: https://www.codewars.com/kata/57f609022f4d534f05000024/train/dart

미션:

당신에게 홀수 길이의 정수 배열이 주어집니다. 이 배열의 모든 값은 동일하지만, 단 하나의 값만 다른 숫자입니다.
그러한 배열을 입력으로 받아, 그 단 하나의 다른 숫자를 반환하는 메서드를 완성하세요.
입력 배열은 항상 유효합니다(길이가 3 이상인 홀수 배열)

예시

[1, 1, 2] ==> 2
[17, 17, 3, 17, 17, 17, 17] ==> 3

초기 코드

int stray(List<int> numbers) {
  return 0; // your code here
}

*/

//나의 답안

void main() {
  int stray(List<int> numbers) {
    int result = 0;
    for (int i in numbers) {
      if ((numbers.indexOf(i)) == numbers.lastIndexOf(i)) {
        result = i;
      }
    }
    return result;
  }

  stray([2, 2, 2, 0, 2]);
}

/*

우수 답안

int stray(numbers) {
  numbers.sort();
  int ans = (numbers[0] == numbers[1]) ? numbers.last : numbers.first;
  
  return ans;
}

int stray(List<int> numbers) {
  return numbers.reduce((a,b) => a ^ b);
}

int findUnique(List<int> numbers) {
  return numbers.firstWhere((num) => numbers.indexOf(num) == numbers.lastIndexOf(num));
}

리뷰: 접근 방식은 나쁘지 않아보이지만 배열을 바꿔버리는 아이디어도 생각해보자

*/