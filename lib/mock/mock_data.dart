class Info {
  String number;
  String title;
  String subTitle;
  bool isDone;

  Info({
    required this.number,
    required this.title,
    required this.subTitle,
    this.isDone = false,
  });
}

List<Info> info = [
  Info(
    number: "1",
    title: "💻 Dasturlash asoslari",
    subTitle: "Har kuni kamida 1 soat kod yozish va algoritmik masalalar yechish mantiqiy fikrlashni kuchaytiradi.",
  ),
  Info(
    number: "2",
    title: "📱 Mobil ilovalar (Flutter)",
    subTitle: "Bitta kod bazasi orqali ham Android, ham iOS uchun tezkor va chiroyli ilovalar yaratish mumkin.",
  ),
  Info(
    number: "3",
    title: "🌐 Web dasturlash",
    subTitle: "Frontend va Backend texnologiyalarini o‘rganib, zamonaviy saytlar va veb-servislar ishlab chiqing.",
  ),
  Info(
    number: "4",
    title: "🤖 Sun’iy intellekt (AI)",
    subTitle: "AI vositalari dasturchilarning ishini tezlashtiradi, kod yozish va xatolarni topishda katta yordam beradi.",
  ),
  Info(
    number: "5",
    title: "🔐 Kiberxavfsizlik",
    subTitle: "Kuchli parollar va ikki bosqichli himoya (2FA) shaxsiy ma’lumotlaringizni xavfsiz saqlaydi.",
  ),
  Info(
    number: "6",
    title: "🗂️ Git va GitHub",
    subTitle: "Loyihalaringiz versiyalarini nazorat qilish va jamoa bo‘lib ishlash uchun eng muhim vosita.",
  ),
  Info(
    number: "7",
    title: "🎨 UI/UX Dizayn",
    subTitle: "Foydalanuvchiga qulay va tushunarli interfeys yaratish har bir muvaffaqiyatli ilovaning kalitidir.",
  ),
  Info(
    number: "8",
    title: "☁️ Bulutli texnologiyalar",
    subTitle: "Firebase va Cloud serverlar ilova ma’lumotlarini real vaqtda saqlash va sinxronlash imkonini beradi.",
  ),
  Info(
    number: "9",
    title: "🐞 Debugging (Xatolarni tuzatish)",
    subTitle: "Koddagi xatodan qo‘rqmang — har bir bug sizni yanada tajribali dasturchiga aylantiradi.",
  ),
  Info(
    number: "10",
    title: "🚀 Doimiy rivojlanish",
    subTitle: "IT sohasi juda tez o‘zgaradi, shuning uchun har kuni yangi texnologiyalarni o‘rganishdan to‘xtamang!",
  ),
];
