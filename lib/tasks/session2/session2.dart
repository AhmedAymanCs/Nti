class Session2Tasks {
  // Task 1: Lists (access, add, remove)
  void listBasicsTask() {
    List<int> nums = [1, 2, 3, 4];
    List<String> names = ['Ali', 'Omar', 'Sara'];
    print("First ${nums[0]}  Last :${nums[nums.length - 1]}");

    names.add('Mona');
    names.remove('Omar');
    print('Names : $names');
  }

  // Task 2: Set (remove duplicates) & Map (add new key)
  void setAndMapTask() {
    List<int> nums = [1, 2, 3, 3];

    Set<int> set = nums.toSet();

    print(set);

    Map<String, dynamic> data = {
      'name': 'Ahmed',
      'age': 26,
      'university': 'O6U',
    };

    print(data);

    data['city'] = 'Cairo';
    print(data);
  }

  // Task 3: Find the highest price in a Map
  void maxProductPriceTask() {
    Map<String, int> products = {
      'Laptop': 15000,
      'Phone': 8000,
      'Headphones': 1200,
      'Keyboard': 600,
    };
    int maxPrice = 0;
    for (int price in products.values) {
      if (price > maxPrice) {
        maxPrice = price;
      }
    }

    print(maxPrice);
  }

  // Task 4: Functions (print info & filter even numbers)
  void functionsTask() {
    printInfo("Ahmed", 26);
    print(getEvenNumbers([1, 2, 3, 4]));
  }

  void printInfo(String name, int age) {
    print('Name : $name \n Age: $age');
  }

  List<int> getEvenNumbers(List<int> nums) {
    List<int> evenNums = [];
    for (int num in nums) {
      if (num % 2 == 0) {
        evenNums.add(num);
      }
    }
    return evenNums;
  }

  // Task 5: Filtering with where()
  void filterWithWhereTask() {
    List<String> names = ['Ali', 'Omar', 'Ahmed', 'Sara', 'Anwar'];
    List<String> namesStartingWithA = names
        .where((name) => name.startsWith('A'))
        .toList();
    print(namesStartingWithA);

    List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
    List<int> greaterThanFive = numbers.where((number) => number > 5).toList();
    print(greaterThanFive);

    List<Map<String, dynamic>> students = [
      {'name': 'Ali', 'score': 45},
      {'name': 'Omar', 'score': 55},
      {'name': 'Sara', 'score': 70},
      {'name': 'Ahmed', 'score': 90},
    ];

    List<Map<String, dynamic>> passedStudents = students
        .where((student) => student['score'] >= 50)
        .toList();

    print(passedStudents);
  }

  // Task 6: Nullable return type
  int? getProductPrice(String productName) {
    // return productName == 'Phone' ? 8000 : null;
    if (productName == 'Phone') {
      return 8000;
    } else {
      return null;
    }
  }
}
