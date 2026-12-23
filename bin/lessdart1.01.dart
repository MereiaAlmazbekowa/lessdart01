void main(List<String> arguments) {
  int boxes = 4;
  int OneBoxKg = 8;
  int priceOneKg = 250;

  int totalOneKg = boxes * OneBoxKg;
  int raspberryPrice = totalOneKg * priceOneKg;

  print('Малина: $totalOneKg кг, общая стоимость: $raspberryPrice сом');

  int adult = 2;
  int child = 3;

  int adultTicketPrice = 350;
  int childTicketprice = 200;

  int totalTicketsPrice = adult * adultTicketPrice + child * childTicketprice;
  print('Общая стоимость билетов: $totalTicketsPrice сом');

  double fuel = fuelPer100Km(30, 167);
  print('Расход бензина: $fuel литровна 100 км');

  double percent = cashbackPercent(45, 3000);
  print('Процент кэшбэка: $percent %');

  double calories = smuziCalories(75, 300, 220);
  print('Калории смузи: $calories');

  printReceipt(120, 850, 240);
}

double fuelPer100Km(double liters, double km) {
  return (liters / km) * 100;
}

double cashbackPercent(double cashback, double total) {
  return (cashback / total) * 100;
}

double smuziCalories(double bananaKcal, double milkMl, double milkKcalOneLitr) {
  return (bananaKcal + milkKcalOneLitr * (milkMl / 1000));
}

void printReceipt(int carrot, int meat, int rice) {
  int total = carrot + meat + rice;

  print('========== ЧЕК ==========');
  print('1. Морковь = $carrot сом');
  print('2. Мясо = $meat сом');
  print('3. Рис = $rice сом');
  print('-------------------------');
  print('Итого: $total сом');
  print('=========================');
}
