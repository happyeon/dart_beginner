// main 함수가 없으면 실행되지 않음
void main() {

  // 세미콜론을 의도적으로 생략하는 경우(cascade operator)가 있기 때문에 autoformat되지 않음
  // 세미콜론을 사용하지 않으면 컴파일되지 않기 때문에 주의해서 사용
  print('hello world ');
  
  // 변수 1) var 2) 타입 명시
  // 변수의 타입을 구체화할 필요 없음. dart 컴파일러는 타입을 추측할 수 있음
  // 변수를 수정할 때 처음에 입력한 타입과 동일한 타입의 값을 넣어야 함
  // 관습적으로 함수나 메소드 내부에 지역 변수를 선언할 때 var 사용
  // class에서 변수나 property를 선언할 때에는 타입을 지정
  var realname = 'suy';
  String nickname = 'ddu';
  
  // dynamic : 여러가지 타입을 가질 수 있는 변수에 쓰는 키워드
  // 꼭 필요할 때만 사용하는 것을 추천
  // var 혹은 dynamic 둘 다 사용 가능
  // var ans;
  dynamic ans;
  if(ans is String){
    //ans.isEmpty
  }
  if(ans is int){
    //ans.isEven
  }

  // null safety : 개발자가 null 값을 참조할 수 없도록 하는 것
  // 변수를 nullable로 만들고 싶다면, 꼭 물음표를 넣어야 함.
  String? nico = 'nico';
  nico = null;
  nico?.isNotEmpty; // nico가 null이 아니라면 isNotEmpty 요청
  if(nico != null){
    nico.isNotEmpty;
  }

  // final : 수정 불가능한 변수, javascript의 const와 동일
  // 변수 타입을 정하고 싶으면 final과 변수명 사이에 타입 지정, 필수는 아님
  final animal = 'cat';
  // animal = 'dog'; 이렇게 변수 값 변경 불가능

  // late : final이나 var 앞에 붙여줄 수 있는 수식어
  // 초기 데이터 없이 변수 선언 가능
  late final String fish; // String은 생략 가능
  // do something, go to api, get data later
  // print(fish); 값을 넣기전에는 접근하지 않도록 알려줌
  fish = 'salmon';

  // const : compile-time constant를 만들어줌
  // javascript나 typescript의 const와 다름
  // final 처럼 수정 불가능
  // compile-time에 알고 있는 값이어야 함
  // API에서 값을 받아오거나 사용자가 화면에서 입력해야 하는 값이라면 const가 아닌 final 혹은 var을 사용해야 함
  const key = 'alks343djlf'; 

  // 자료형
  String name = 'nico';
  bool alive = true;
  int age = 12;
  double money = 69.99;
  // num : integer와 double의 부모 class, 자주 사용하지는 않음
  num x = 12;
  x = 1.1;

  // List
  var giveMeFive = true;
  var numbers = [1, 2, 3, 4, if(giveMeFive) 5]; // List<int> numbers 
  numbers.add(6);
  print(numbers);

  // $ + 변수명 : text에 변수 추가
  var a = 'suy';
  var b = 30;
  var c = 'I\'m $a, and my k-age is ${b + 2}';
  print(c);

  // for
  var oldFriends = ['nico', 'lynn'];
  var newFriends = ['mike', 'lily', for (var friend in oldFriends) "🍒 $friend"];
  for (var friend in oldFriends) {
    newFriends.add("😗 $friend");
  }
  print(newFriends);

  // Maps
  var player = {
    'name' : 'nico',
    'xp' : 19.99,
    'superpower' : false,
  };

  // Sets
  // list와 set의 차이 : set의 요소는 모두 유니크하다
  var y = {1, 2, 3, 4};

  print(sayHello('lily'));
  print(plus(3, 4));  // 파라미터 순서 중요
  print(sayHi(name: 'boo', country: 'usa', age: 3));  // 파라미터 순서 상관없음
  print(sayHey('nico', 33));
  print(capitalizeName('mico'));
  print(capitalizeName(null));

  // ??=
  String? title;
  title ??= 'drip'; // 해당 변수가 null이면 'drip'이라는 값 할당
  title = null;
  title ??= 'xoxo';
  print(title);

  print(reverseListOfNumbers([3, 5, 6]));

  // class
  var play = Player(); // new는 없어도 됨
  print(play.name);
  play.name = 'anne';
  print(play.name);
  play.sayHello();

  // constructor
  //var game1 = Game('amy', 33, 'red', 12);
  var game1 = Game(name: 'amy', xp: 33, team: Team.red, age: 12);
  game1.sayHello();
  //var game2 = Game("max", 335, 'blue', 21);
  var game2 = Game(name: 'max', xp: 335, team: Team.purple, age: 21);
  game2.sayHello();
  var bluePlayer = Game.createBluePlayer(name: 'nico', age: 31);
  var redPlayer = Game.createRedPlayer('max', 31);

  // cascade notation
  var mike = Game(name: 'mike', xp: 300, team: Team.purple, age: 31);
  var potato = mike
  ..name = 'stella'
  ..xp = 32432
  ..team = Team.blue
  ..age = 32
  ..sayHello();

  // Inheritance
  var school = School(team: Team.red, name: 'dany');
  school.sayHello();

  // mixins
  var runner = new Runner();
  runner.runQuick();
}

// function
String sayHello(String name) {
  return "Hello $name nice to meet u"; 
}
// 중괄호와 return을 지우고 => 로 대신할 수도 있음
num plus(num a, num b) => a - b;

// Named Parameters
// null safety 대응 방법 1) default value 설정 2) required 이용해서 필수 값 설정
String sayHi({
  required String name,
  int age = 99,
  required String country,    
}) {
  return "Hello $name, u are $age, and u come from $country";
}

// Optional Positional Parameters (잘 사용하지는 X)
// [] 대괄호씌우고, ?으로 not required 표시, default value 부여
String sayHey(String name, int age, [String? country = 'vietnam']) =>
  'hello $name, u r $age years old from $country';

// QQ operator
String capitalizeName(String? name) =>
  name?.toUpperCase() ?? 'ANON';

// Typedef
typedef ListOfInts = List<int>;

ListOfInts reverseListOfNumbers(ListOfInts list) {
  var reversed = list.reversed;
  return reversed.toList();
}

class Player extends Human{
  // function 내에서 변수를 사용할 때는 var 사용
  // class에서는 타입을 꼭 명시해주어야 함
  String name = 'lily'; // 값을 변경 못하게 하기 위해서는 앖에 final을 붙여주면 됨
  int xp = 1555;

  void walk(){
    print("player is walking.");
  }

  void sayHello() {
    print("hi my name is $name");
  }
}

class Game {
  String name;
  int xp;
  Team team;
  int age;

  // positional argument
  // Game(this.name, this.xp, this.team, this.age);

  // Named constructor Parameters
  Game(
    {
      required this.name,
      required this.xp,
      required this.team,
      required this.age,
    });

Game.createBluePlayer({
  required String name,
  required int age,     
}) : this.age = age,
     this.name = name,
     this.team = Team.blue,
     this.xp = 0;

Game.createRedPlayer(String name, int age)
  : this.age = age,
    this.name = name,
    this.team = Team.purple,
    this.xp = 0;

  void sayHello() {
    print("hi my name is $name");
  }
}

// enum : 개발자가 실수하지 않게 도와주는 하나의 장치
enum Team {purple, blue, red}

// Abstract Classes
abstract class Human {
  void walk();
}

// inheritance
class Student {
  final String name;
  Student(this.name);
  void sayHello() {
    print("hi my name is $name");
  }
}

class School extends Student {
  final Team team;

  School({
    required this.team,
    required String name,
  }) : super(name);

  @override
  void sayHello() {
    super.sayHello();
    print("and I play for ${team}");
  }
}

// mixins : 생성자가 없는 class
// with를 사용해서 mixin class 내부의 property와 method를 가져올 수 있음
mixin class Strong {
  final double level = 342.33;
}

mixin class QuickRunner {
  void runQuick() {
    print("ruuuuuuuun!!!");
  }
}

class Runner with Strong, QuickRunner {

}


