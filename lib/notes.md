## 📝 My Notes

### Static Type vs Runtime Type
- 🔍 **للبحث:** الفرق بين الـ Static Type والـ Runtime Type في Dart

### String Interpolation
- الرمز `$` هو رمز الـ **String Interpolation**، بيُستخدم لإدخال قيمة متغير جوه الـ String
```dart
String name = 'Ahmed';
print('Hello $name');            // Hello Ahmed
print('Length: ${name.length}'); // للتعبيرات استخدم {}
```

### List vs Set
| النوع | مبني على |
|-------|----------|
| `List` | Array |
| `Set` | Linked List |

> ⚠️ **ملحوظة:** الـ `Set` في Dart مبني فعليًا على **Hash Table** (الـ default هو `LinkedHashSet`)، فالأفضل تراجع النقطة دي مع المدرب.

### Removing Duplicates
- `list.toSet()` بتحول الـ List إلى Set، وبالتالي بتمسح العناصر المكررة
```dart
List<int> numbers = [1, 2, 2, 3, 3, 3];
Set<int> unique = numbers.toSet();
print(unique); // {1, 2, 3}

// ولو عاوزها ترجع List تاني
List<int> uniqueList = numbers.toSet().toList();
```

### Map
- لإضافة قيمة جديدة بمفتاح جديد في الـ Map:
```dart
Map<String, String> data = {};
data['city'] = 'Cairo';
print(data); // {city: Cairo}
```
- ولو المفتاح موجود قبل كده، القيمة القديمة بتتبدل بالجديدة.





