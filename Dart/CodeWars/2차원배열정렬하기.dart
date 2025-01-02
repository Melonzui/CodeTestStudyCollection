/*

언어: Dart
난이도: 1
문제 링크: https://www.codewars.com/kata/57ee99a16c8df7b02d00045f/train/dart

미션:

2차원 정수 배열이 주어졌을 때, 배열을 평탄화(flatten)한 후, 모든 정수를 오름차순으로 정렬하여 반환하세요.

예시

입력: [[3, 2, 1], [4, 6, 5], [], [9, 7, 8]]
출력: [1, 2, 3, 4, 5, 6, 7, 8]

초기 코드

List<int> flattenAndSort(List<List<int>> nums) {
  return [];
}

*/

//나의 답안

void main() {
  List<int> flattenAndSort(List<List<int>> nums) {
    List<int> a = [];
    for (List<int> num in nums) {
      for (int num2 in num) {
        a.add(num2);
      }
    }
    a.sort();
    print(a);
    return a;
  }

  flattenAndSort([
    [90, 81, 72],
    [63, 54, 35],
    [],
    [46],
    [27, 18, 0]
  ]);
}

/*

우수 답안

List<int> flattenAndSort(List<List<int>> nums) {
    return nums.expand((e) => e).toList()..sort();
}
리뷰: expand 메소드

//nums.add(5)..sort()에 대해//

nums.add(5)를 하는 경우 add는 해당 리스트 객체를 반환하지 않기 때문에 '메소드 체이닝'이 불가하다.
sort()의 경우 리스트를 받아야하기 때문이다. add(5)의 경우 nums에 5를 추가할 뿐 반환값은 void이다.
다만 .. 연산자를 이용하면 앞의의 객체를 참조한다.
*/