import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_lesson_18/colors/appcolor.dart';
import 'package:flutter_lesson_18/mock/mock_data.dart';
import 'package:flutter_lesson_18/screens/login_screen.dart';
import 'package:flutter_lesson_18/widgets/card.dart';
import 'package:flutter_lesson_18/widgets/drawer.dart';
import 'package:flutter_lesson_18/widgets/show_dialog.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  GlobalKey<ScaffoldState> globalKey = GlobalKey();

  bool isDark = true;
  bool isCheck = false;
  int select = 0;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: globalKey,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            setState(() {
              globalKey.currentState!.openDrawer();
            });
          },
          icon: Icon(
            CupertinoIcons.line_horizontal_3_decrease,
            fontWeight: FontWeight.w500,
            size: 30,
          ),
        ),
        title: Text(
          "Todo Uz",
          style: GoogleFonts.fredoka(fontWeight: FontWeight.w700, fontSize: 25),
        ),
        actions: [
          CupertinoSwitch(
            activeTrackColor: Appcolor.primary,
            thumbIcon: WidgetStatePropertyAll(
              Icon(
                AdaptiveTheme.of(context).brightness == Brightness.dark
                    ? CupertinoIcons.sun_max
                    : CupertinoIcons.moon,
                fontWeight: FontWeight.w700,
                size: 20,
              ),
            ),
            value: AdaptiveTheme.of(context).brightness == Brightness.dark,
            onChanged: (value) {
              setState(() {
                if (value == false) {
                  AdaptiveTheme.of(context).setLight();
                } else {
                  AdaptiveTheme.of(context).setDark();
                }
              });
            },
          ),
          SizedBox(width: 10),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                width: double.infinity,
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Appcolor.primary, width: 2),
                ),
                child: Row(
                  children: [
                    Column(
                      spacing: 10,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          spacing: 5,
                          children: [
                            Text(
                              "👋🏻 Salom",
                              style: GoogleFonts.fredoka(
                                fontSize: 22,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              GetStorage().read("name") ?? "user_names",
                              style: GoogleFonts.fredoka(
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          "Bugun qanday\nrejalaringiz bor,\nnimalarni bajarmoqchisiz?",
                          style: GoogleFonts.fredoka(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Appcolor.grey,
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    CircleAvatar(
                      radius: 50,
                      child: CircleAvatar(
                        radius: 40,
                        backgroundColor: Appcolor.red,
                        child: CircleAvatar(
                          radius: 30,
                          backgroundColor: Appcolor.black,
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: Appcolor.white,
                            child: CircleAvatar(
                              radius: 10,
                              backgroundColor: Appcolor.grey,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              TabBar(
                onTap: (value) {
                  setState(() {
                    select = value;
                  });
                },
                splashBorderRadius: BorderRadius.circular(20),
                dividerColor: Colors.transparent,
                controller: tabController,
                tabs: [
                  SizedBox(
                    height: 60,
                    child: Center(
                      child: Text(
                        "Tugatilmagan",
                        style: GoogleFonts.fredoka(
                          color: select == 0 ? Appcolor.primary : Appcolor.grey,
                          fontWeight: FontWeight.w500,
                          fontSize: select == 0 ? 20 : 18,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 60,
                    child: Center(
                      child: Text(
                        "Bajarilgan",
                        style: GoogleFonts.fredoka(
                          color: select == 1 ? Appcolor.primary : Appcolor.grey,
                          fontWeight: FontWeight.w500,
                          fontSize: select == 1 ? 20 : 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  child: ListView(
                    scrollDirection: Axis.vertical,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    children: List.generate(info.length, (i) {
                      if (select == 0 && info[i].isDone == false) {
                        return Dismissible(
                          key: ValueKey(info[i].title),
                          background: Container(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              color: Appcolor.red,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  CupertinoIcons.delete,
                                  fontWeight: FontWeight.w700,
                                  size: 30,
                                  color: Appcolor.white,
                                ),
                                Spacer(),
                                Icon(
                                  CupertinoIcons.delete,
                                  fontWeight: FontWeight.w700,
                                  size: 30,
                                  color: Appcolor.white,
                                ),
                              ],
                            ),
                          ),
                          onDismissed: (direction) {
                            setState(() {
                              info.removeAt(i);
                              Toastification().show(
                                alignment: Alignment.bottomCenter,
                                applyBlurEffect: true,
                                type: ToastificationType.success,
                                title: Text(
                                  "O'chirildi!",
                                  style: GoogleFonts.fredoka(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 22,
                                  ),
                                ),
                                borderRadius: BorderRadius.circular(20),
                                description: Text(
                                  "Bu kunlik vazifa o'chirib yuborildi! ${GetStorage().read("name")}",
                                  style: GoogleFonts.fredoka(
                                    fontWeight: FontWeight.w400,
                                    color: Appcolor.black.withAlpha(150),
                                    fontSize: 17,
                                  ),
                                ),
                              );
                            });
                          },
                          child: CardList(
                            title: info[i].title,
                            isDone: info[i].isDone,
                            subTitle: info[i].subTitle,
                            number: info[i].number,
                            onChanged: (value) {
                              setState(() {
                                if (info[i].isDone == true) {
                                  info[i].isDone = true;
                                } else if (info[i].isDone == false) {
                                  info[i].isDone = true;
                                }
                                Toastification().show(
                                  alignment: Alignment.bottomCenter,
                                  applyBlurEffect: true,
                                  type: ToastificationType.success,
                                  title: Text(
                                    "Bajarildi!",
                                    style: GoogleFonts.fredoka(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 22,
                                    ),
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                  description: Text(
                                    "Bu kunlik vazifa muaffaqiyatli bajarildi! ${GetStorage().read("name")}",
                                    style: GoogleFonts.fredoka(
                                      fontWeight: FontWeight.w400,
                                      color: Appcolor.black.withAlpha(150),
                                      fontSize: 16,
                                    ),
                                  ),
                                );
                              });
                            },
                          ),
                        );
                      } else if (select == 1 && info[i].isDone == true) {
                        return CardList(
                          title: info[i].title,
                          isDone: info[i].isDone,
                          subTitle: info[i].subTitle,
                          number: info[i].number,
                          onChanged: (value) {
                            setState(() {
                              if (info[i].isDone == true) {
                                info[i].isDone = true;
                              } else if (info[i].isDone == false) {
                                info[i].isDone = true;
                              }
                            });
                          },
                        );
                      } else {
                        return SizedBox();
                      }
                    }),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      drawer: Drawer(
        width: MediaQuery.sizeOf(context).width * 0.7,
        child: DrawerShow(
          onPressed: () {
            globalKey.currentState!.closeDrawer();
            showModalBottomSheet(
              context: context,
              builder: (context) => ShowDialog(
                onPressedCancel: () {
                  Navigator.pop(context);
                },
                onPressedExit: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                    (_) => false,
                  );
                  GetStorage().remove("login");
                  GetStorage().remove("name");
                  GetStorage().remove("password");
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
