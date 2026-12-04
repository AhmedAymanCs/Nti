class Session2Tasks {
  static void firstTaskSession2() {
    List<int> nums = [1, 2, 3, 4];
    List<String> names = ['Ali', 'Omar', 'Sara'];
    print("First ${nums[0]}  Last :${nums[nums.length - 1]}");

    names.add('Mona');
    names.remove('Omar');
    print('Names : $names');
  }

  static void secondTaskSession2() {
    List<int> nums = [1, 2, 3, 3];

    Set<int> set = nums.toSet();

    print(set);

    Map<String, dynamic> data = {
      'name': 'Ahmed',
      'age': 26,
      'university': 'O6U',
    };

    print(data);

    data['city'] = 'cairo';
    print(data);
  }

  static void thirdTaskSession2() {
    Map<String, int> products = {
      'Laptop': 15000,
      'Phone': 8000,
      'HeadPhones': 1200,
      'Keyboard': 600,
    };
    int maxPrice = 0;
    for (int i in products.values) {
      if (i > maxPrice) {
        maxPrice = i;
      }
    }

    print(maxPrice);
  }

  static void fourthTaskSession2() {
    printInfo("Ahmed", 26);
    print(catchEven([1, 2, 3, 4]));
  }

  static void printInfo(String name, int age) {
    print('Name : $name \n Age: $age');
  }

  static List<int> catchEven(List<int> nums) {
    List<int> evenNums = [];
    for (int i in nums) {
      if (i % 2 == 0) {
        evenNums.add(i);
      }
    }
    return evenNums;
  }

  static void lastTaskSession2() {
    List<String> names = ['Ali', 'Omar', 'Ahmed', 'Sara', 'Anwar'];
    List<String> filteredNames = names
        .where((item) => item.startsWith('A'))
        .toList();
    print(filteredNames);

    List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
    List<int> greaterThanFive = numbers.where((number) => number > 5).toList();
    print(greaterThanFive);

    List<Map<String, dynamic>> students = [
      {'name': 'Ali', 'score': 45},
      {'name': 'Omar', 'score': 55},
      {'name': 'Sara', 'score': 70},
      {'name': 'Ahmed', 'score': 90},
    ];

    List<Map<String, dynamic>> passedsStudents = students
        .where((student) => student['score'] >= 50)
        .toList();

    print(passedsStudents);
  }
}
