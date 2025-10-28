class Pryjom {
  String day;
  int shift;
  int visitors;

  Pryjom(this.day, this.shift, this.visitors);

  // Геттери і сеттери
  String get getDay => day;
  set setDay(String d) => day = d;

  int get getShift => shift;
  set setShift(int s) => shift = s;

  int get getVisitors => visitors;
  set setVisitors(int v) => visitors = v;

  @override
  String toString() => "День: $day, Зміна: $shift, Відвідувачів: $visitors";
}

class Doctor {
  String surname;
  String speciality;
  Map<String, Pryjom> pryjomy = {};

  Doctor(this.surname, this.speciality);

  // Додаємо прийом
  void addPryjom(String id, Pryjom p) {
    pryjomy[id] = p;
  }

  // Загальна кількість відвідувачів
  int totalVisitors() {
    int sum = 0;
    pryjomy.forEach((key, p) => sum += p.visitors);
    return sum;
  }

  // Прийом з мінімальною кількістю відвідувачів
  Pryjom? minVisitorsPryjom() {
    if (pryjomy.isEmpty) return null;
    return pryjomy.values.reduce((a, b) => a.visitors < b.visitors ? a : b);
  }

  // Довжина прізвища
  int surnameLength() => surname.length;

  @override
  String toString() =>
      "Лікар: $surname, Фах: $speciality, Кількість прийомів: ${pryjomy.length}";
}

void main() {
  // Створюємо лікаря
  Doctor doctor = Doctor("Петренко", "Терапевт");

  // Додаємо прийоми
  doctor.addPryjom("p1", Pryjom("Понеділок", 1, 10));
  doctor.addPryjom("p2", Pryjom("Середа", 2, 5));
  doctor.addPryjom("p3", Pryjom("П’ятниця", 1, 8));

  // Викликаємо методи
  print(doctor);
  print("Загальна кількість відвідувачів: ${doctor.totalVisitors()}");
  print(
    "Прийом з мінімальною кількістю відвідувачів: ${doctor.minVisitorsPryjom()}",
  );
  print("Довжина прізвища: ${doctor.surnameLength()}");
}
