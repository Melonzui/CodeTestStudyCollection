/*

언어: Dart
난이도: 1
문제 링크: https://www.codewars.com/kata/64fbfe2618692c2018ebbddb/train/dart

미션:

주어진 리스트의 각 항목에 대해 항상 True(혹은 true)를 반환하는 함수를 만들어 보세요.
다만, 만약 요소 중 하나가 'flick'이라는 단어라면, 그때부터는 항상 반대의 bool 값(False -> True, True -> False)을 반환하도록 스위칭해야 합니다.

예시

['codewars', 'flick', 'code', 'wars'] ➞ [True, False, False, False]
['flick', 'chocolate', 'adventure', 'sunshine'] ➞ [False, False, False, False]
['bicycle', 'jarmony', 'flick', 'sheep', 'flick'] ➞ [True, True, False, False, True]

조건

1. "flick"은 항상 소문자로 주어집니다.
2. 리스트에는 "flick"이 여러 번 포함될 수 있습니다.
3. "flick"이라는 단어가 나오면, 해당 요소부터 bool 값을 반대로 전환하세요.
4. "flick"이 포함된 해당 요소 자체에서도 bool 값이 스위칭됩니다.

초기 코드

List<bool> flickSwitch(List<String> lst) {
  return [];
}

*/

//나의 답안

void main() {
  List<bool> flickSwitch(List<String> lst) {
    bool tf = true;
    List<bool> resultList = [];

    for (String words in lst) {
      if (words == 'flick') {
        tf = !tf;
        resultList.add(tf);
        continue;
      }
      resultList.add(tf);
    }
    print(resultList);
    return resultList;
  }

  flickSwitch(['codewars', 'flick', 'code', 'wars']);
}

/*

우수 답안

List<bool> flickSwitch(List<String> lst) {
  bool s = true;
  return lst.map((x) => s = x == 'flick' ? !s : s).toList();
}

리뷰: 우수 답안과 비슷하나 삼항 연산자 사용에 익숙해져보기

*/