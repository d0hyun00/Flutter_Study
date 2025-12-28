
// 비동기 처리 방식 구현

// void main(){
//
//   checkVersion();   // 2. checkVersion() 호출
//   print('end process'); // 1. checkVersion이 실행이 완료 되는 것을 기다리지 않고 먼저 실행
//
// }
//
// // checkVersion은 async로 선언한 비동기 함수
// Future checkVersion() async{  // 3. 함수 실행
//
//   // await: 키워드는 해당 값을 version 변수에 할당
//   var version = await lookupVersion();  // 4. lookupVersion() 함수가 값을 반환x
//
//   // 6. 출력
//   print(version);
// }
// // 5. 값 반환
// int lookupVersion() {
//   return 12;
// }


//
// void main(){
//
//   //.then(): 값을 반환하였기에 사용 (chtchError() 사용 가능 오류 발생 시, 예외 처리)
//
//   // 같은 의미
//   // getVersionName().then((value) => {print(value)});
//
//   getVersionName().then((value){
//     print(value);
//   });
//
//
//   print('end process');
//
// }
//
// // async를 사용한 비동기 함수, 값을 반환하는 함수
// Future<String> getVersionName() async{
//   var versionName = await lookUpVersionName();
//   return versionName;
// }
//
// String lookUpVersionName() {
//   return "Android Q";
// }

void main(){
  printOne();
  printTwo();
  printThree();
}

void printOne(){
  print("One");
}

void printThree(){
  print("Three");
}

void printTwo() async{

  // Future.delayed(): Duration()에 지정한 시간동안 기다리고 나서 진행

  // Future 1초 지연 async로 정의한 비동기 함수
  // Future.delayed(Duration(seconds: 1), () {
  //   print("Future!");
  // });

  Future.delayed(Duration(seconds: 2), () {
    print("Future!");
  });

  print("Two");
}


