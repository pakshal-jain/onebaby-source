import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/theme/colors.dart';
import '../../core/theme/designer_tokens.dart';

import '../auth/baby_provider.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';

const _kStages = [
  _AgeStage(
    label: '0–4 months',
    title: 'Milk only',
    whatToFeed: [
      'Breast milk on demand',
      'Formula on demand',
      'Feed 8 to 12 times in 24 hours',
    ],
    avoid: [
      'Water',
      'Juice',
      'Solids',
      'Honey',
    ],
    tip:
    'Newborns have tiny tummies. Frequent feeds help them grow and stay satisfied.',
    tipIcon: Icons.lightbulb_rounded,
  ),

  _AgeStage(
    label: '4–6 months',
    title: 'Watch for solid readiness',
    whatToFeed: [
      'Breast milk or formula remains the main food',
      'You may start introducing single-ingredient foods',
      'Offer small amounts, 1 to 2 times a day',
    ],
    avoid: [
      'Cereals before signs of readiness',
      'Honey',
      'Cow milk as a drink',
    ],
    tip:
    'Look for these signs: sits with little or no support, good head control, shows interest in food, opens mouth for food, and can move food to the back of the mouth.',
    tipIcon: Icons.star_rounded,
  ),

  _AgeStage(
    label: '6–8 months',
    title: 'Start first foods',
    whatToFeed: [
      'Mashed fruits and vegetables',
      'Iron-rich foods like dal or cereals',
      'Continue breast milk or formula',
    ],
    avoid: [
      'Honey',
      'Salt',
      'Sugar',
      'Whole nuts',
    ],
    tip:
    'Introduce one food at a time and wait 3 days before trying another.',
    tipIcon: Icons.restaurant_menu_rounded,
  ),

  _AgeStage(
    label: '8–12 months',
    title: 'Finger foods',
    whatToFeed: [
      'Soft finger foods',
      'Eggs, yogurt, paneer',
      'Family foods without spice',
    ],
    avoid: [
      'Popcorn',
      'Whole grapes',
      'Hard foods',
    ],
    tip:
    'Encourage self-feeding to improve motor skills.',
    tipIcon: Icons.favorite_rounded,
  ),
];
class _AgeStage {
  final String label;
  final String title;
  final List<String> whatToFeed;
  final List<String> avoid;
  final String tip;
  final IconData tipIcon;

  const _AgeStage({
    required this.label,
    required this.title,
    required this.whatToFeed,
    required this.avoid,
    required this.tip,
    required this.tipIcon,
  });
}
final _selectedStageProvider = StateProvider.autoDispose<int>((ref) => 0);

const Color kBg = Color(0xFFFAF4ED);
const Color kGreen = Color(0xFF4C9A52);
const Color kGreenDark = Color(0xFF3D8443);
const Color kGreenPale = Color(0xFFEAF4E9);
const Color kGreenBorder = Color(0xFFCFE6CD);
const Color kRed = Color(0xFFE0584F);
const Color kRedPale = Color(0xFFFBE2E0);
const Color kOrange = Color(0xFFE89A4D);
const Color kPurple = Color(0xFF7B6FF0);
const Color kPurplePale = Color(0xFFEAE8FB);
const Color kYellowPale = Color(0xFFFAF0D8);
const Color kYellow = Color(0xFFF2C94C);
Color get kCard => td(Colors.white, const Color(0xFF2A211B));
Color get kBorder => td(const Color(0xFFEFE8DC), const Color(0xFF3E332A));
Color get kMuted => td(const Color(0xFF9B9B9B), const Color(0xFFB4A79A));

class DietChartScreen extends ConsumerWidget {
  const DietChartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final baby = ref.watch(babyProvider);
    final double? ageMonths =
        baby?.ageInDays != null ? baby!.ageInDays! / 30.44 : null;
    bool isNow(double from, double to) =>
        ageMonths != null && ageMonths >= from && ageMonths < to;

    final l10n = AppLocalizations.of(context);

    return CustomAppBar(
      title: l10n.dietChartAppBarTitle,
      subtitle: l10n.dietChartAppBarSubtitle,
      imageAsset: "assets/images/designer/final1_9-dietchart__dietchartpagebaby.png",

      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              const SizedBox(height: 12),

              MealPlannerCard(ageMonths: ageMonths?.round()),

              const SizedBox(height: 12),

              DietStageCard(
                label: l10n.dietChartStage0To4Label,
                title: l10n.dietChartStage0To4Title,
                isCurrent: isNow(0, 4),
                whatToFeed: [
                  l10n.dietChartStage0To4Feed1,
                  l10n.dietChartStage0To4Feed2,
                  l10n.dietChartStage0To4Feed3,
                  l10n.dietChartStage0To4Feed4,
                  l10n.dietChartStage0To4Feed5,
                ],
                avoid: [
                  l10n.dietChartAvoidWater,
                  l10n.dietChartAvoidJuice,
                  l10n.dietChartAvoidSolids,
                  l10n.dietChartAvoidHoney,
                ],
                tip: l10n.dietChartStage0To4Tip,
              ),

              const SizedBox(height: 12),

              DietStageCard(
                label: l10n.dietChartStage4To6Label,
                title: l10n.dietChartStage4To6Title,
                isCurrent: isNow(4, 6),
                whatToFeed: [
                  l10n.dietChartStage4To6Feed1,
                  l10n.dietChartStage4To6Feed2,
                  l10n.dietChartStage4To6Feed3,
                  l10n.dietChartStage4To6Feed4,
                  l10n.dietChartStage4To6Feed5,
                ],
                avoid: [
                  l10n.dietChartStage4To6AvoidCereals,
                  l10n.dietChartAvoidHoney,
                  l10n.dietChartStage4To6AvoidCowMilk,
                ],
                tip: l10n.dietChartStage4To6Tip,
                labelColor: kOrange,
              ),

              const SizedBox(height: 12),

              DietStageCard(
                label: l10n.dietChartStage6To8Label,
                title: l10n.dietChartStage6To8Title,
                isCurrent: isNow(6, 8),
                whatToFeed: [
                  l10n.dietChartStage6To8Feed1,
                  l10n.dietChartStage6To8Feed2,
                  l10n.dietChartStage6To8Feed3,
                  l10n.dietChartStage6To8Feed4,
                  l10n.dietChartStage6To8Feed5,
                ],
                avoid: [
                  l10n.dietChartAvoidHoney,
                  l10n.dietChartAvoidSalt,
                  l10n.dietChartAvoidSugar,
                  l10n.dietChartAvoidWholeNuts,
                ],
                tip: l10n.dietChartStage6To8Tip,
                labelColor: kPurple,
              ),

              const SizedBox(height: 12),

              DietStageCard(
                label: l10n.dietChartStage8To12Label,
                title: l10n.dietChartStage8To12Title,
                isCurrent: isNow(8, 12),
                whatToFeed: [
                  l10n.dietChartStage8To12Feed1,
                  l10n.dietChartStage8To12Feed2,
                  l10n.dietChartStage8To12Feed3,
                  l10n.dietChartStage8To12Feed4,
                  l10n.dietChartStage8To12Feed5,
                ],
                avoid: [
                  l10n.dietChartAvoidPopcorn,
                  l10n.dietChartAvoidWholeGrapes,
                  l10n.dietChartAvoidHardFoods,
                ],
                tip: l10n.dietChartStage8To12Tip,
                labelColor: kGreen,
              ),

              const SizedBox(height: 12),

              DietStageCard(
                label: l10n.dietChartStage12PlusLabel,
                title: l10n.dietChartStage12PlusTitle,
                isCurrent: isNow(12, 999),
                whatToFeed: [
                  l10n.dietChartStage12PlusFeed1,
                  l10n.dietChartStage12PlusFeed2,
                  l10n.dietChartStage12PlusFeed3,
                  l10n.dietChartStage12PlusFeed4,
                  l10n.dietChartStage12PlusFeed5,
                ],
                avoid: [
                  l10n.dietChartAvoidWholeNuts,
                  l10n.dietChartAvoidWholeGrapes,
                  l10n.dietChartAvoidHardFoods,
                ],
                tip: l10n.dietChartStage12PlusTip,
                labelColor: kOrange,
              ),

              const SizedBox(height: 12),

              const _NoteCard(),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );  }
}

class _StatusBar extends StatelessWidget {
  const _StatusBar({super.key});
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(28, 18, 28, 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("16:48", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 19)),
          Row(
            children: [
              Text("100%", style: TextStyle(fontWeight: FontWeight.w800)),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: w * 0.06,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: w * 0.11,
                  height: w * 0.11,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFFE9E2D5),
                      width: 1.5,
                    ),
                    color: td(Colors.white, const Color(0xFF2A211B)),
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    size: w * 0.045,
                  ),
                ),

                SizedBox(height: w * 0.03),

                Text(
                  "Baby Diet\nChart",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: w * 0.095,
                    fontWeight: FontWeight.w900,
                    height: 1.05,
                    letterSpacing: -1,
                  ),
                ),

                SizedBox(height: w * 0.02),

                Text(
                  "Healthy meals for every stage\nof your baby's growth.",
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: w * 0.038,
                    color: kMuted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: w * 0.02),

          Expanded(
            flex: 4,
            child: AspectRatio(
              aspectRatio: 0.8,
              child: Image.asset(
                "assets/images/designer/final1_9-dietchart__dietchartpagebaby.png",
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.child_care, size: 48, color: Color(0xFF8C6C36)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class MealPlannerCard extends StatefulWidget {
  const MealPlannerCard({super.key, this.ageMonths});

  final int? ageMonths;

  @override
  State<MealPlannerCard> createState() => _MealPlannerCardState();
}

class _MealPlannerCardState extends State<MealPlannerCard> {
  List<Map<String, dynamic>>? _meals;

  List<Map<String, dynamic>> _infantMeals(AppLocalizations l10n) => [
    {"time": "07:00 AM", "meal": l10n.dietChartMealBreakfast, "emoji": "☀️", "food": l10n.dietChartFoodBananaPuree, "qty": l10n.dietChartQty2Tbsp, "age": l10n.dietChartAge4PlusMonths},
    {"time": "10:00 AM", "meal": l10n.dietChartMealSnack, "emoji": "🍏", "food": l10n.dietChartFoodApplePuree, "qty": l10n.dietChartQty2Tbsp, "age": l10n.dietChartAge4PlusMonths},
    {"time": "01:00 PM", "meal": l10n.dietChartMealLunch, "emoji": "☀️", "food": l10n.dietChartFoodRiceCereal, "qty": l10n.dietChartQty3Tbsp, "age": l10n.dietChartAge6PlusMonths},
    {"time": "04:00 PM", "meal": l10n.dietChartMealSnack, "emoji": "🍏", "food": l10n.dietChartFoodPearPuree, "qty": l10n.dietChartQty2Tbsp, "age": l10n.dietChartAge4PlusMonths},
    {"time": "07:00 PM", "meal": l10n.dietChartMealDinner, "emoji": "🌙", "food": l10n.dietChartFoodMashedVegetables, "qty": l10n.dietChartQty3Tbsp, "age": l10n.dietChartAge6PlusMonths},
  ];

  List<Map<String, dynamic>> _toddlerMeals(AppLocalizations l10n) => [
    {"time": "07:30 AM", "meal": l10n.dietChartMealBreakfast, "emoji": "☀️", "food": l10n.dietChartFoodOatmeal, "qty": l10n.dietChartQty1SmallBowl, "age": l10n.dietChartAge1To2Years},
    {"time": "10:00 AM", "meal": l10n.dietChartMealSnack, "emoji": "🍎", "food": l10n.dietChartFoodSoftFruit, "qty": l10n.dietChartQtyHalfCup, "age": l10n.dietChartAge1To2Years},
    {"time": "12:30 PM", "meal": l10n.dietChartMealLunch, "emoji": "🍽️", "food": l10n.dietChartFoodRotiDal, "qty": l10n.dietChartQty1Roti, "age": l10n.dietChartAge1To2Years},
    {"time": "03:30 PM", "meal": l10n.dietChartMealSnack, "emoji": "🥣", "food": l10n.dietChartFoodCurdRice, "qty": l10n.dietChartQty1SmallBowl, "age": l10n.dietChartAge1To2Years},
    {"time": "06:00 PM", "meal": l10n.dietChartMealEveningMilk, "emoji": "🥛", "food": l10n.dietChartFoodMilk, "qty": l10n.dietChartQty1Glass, "age": l10n.dietChartAge1To2Years},
    {"time": "07:30 PM", "meal": l10n.dietChartMealDinner, "emoji": "🌙", "food": l10n.dietChartFoodVegKhichdi, "qty": l10n.dietChartQty1SmallBowl, "age": l10n.dietChartAge1To2Years},
  ];

  List<Map<String, dynamic>> _defaultMeals(AppLocalizations l10n) =>
      (widget.ageMonths != null && widget.ageMonths! >= 12)
          ? _toddlerMeals(l10n)
          : _infantMeals(l10n);

  List<Map<String, dynamic>> meals(AppLocalizations l10n) =>
      _meals ??= _defaultMeals(l10n);

  Future<void> _openMealDialog({Map<String, dynamic>? existing, int? index}) async {
    final l10n = AppLocalizations.of(context);
    final timeCtrl = TextEditingController(text: existing?['time'] ?? '');
    final mealCtrl = TextEditingController(text: existing?['meal'] ?? '');
    final foodCtrl = TextEditingController(text: existing?['food'] ?? '');
    final qtyCtrl = TextEditingController(text: existing?['qty'] ?? '');
    final ageCtrl = TextEditingController(text: existing?['age'] ?? '');

    try {
      final saved = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(existing == null ? l10n.dietChartAddMealTitle : l10n.dietChartEditMealTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: timeCtrl, decoration: InputDecoration(labelText: l10n.dietChartTimeFieldLabel)),
                TextField(controller: mealCtrl, decoration: InputDecoration(labelText: l10n.dietChartMealFieldLabel)),
                TextField(controller: foodCtrl, decoration: InputDecoration(labelText: l10n.dietChartFoodFieldLabel)),
                TextField(controller: qtyCtrl, decoration: InputDecoration(labelText: l10n.dietChartQuantityFieldLabel)),
                TextField(controller: ageCtrl, decoration: InputDecoration(labelText: l10n.dietChartAgeFieldLabel)),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.trackerCancelButton)),
            TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.trackerSaveButton)),
          ],
        ),
      );
      if (saved != true) return;
      setState(() {
        final entry = {
          'time': timeCtrl.text.trim().isEmpty ? '—' : timeCtrl.text.trim(),
          'meal': mealCtrl.text.trim().isEmpty ? l10n.dietChartDefaultMealName : mealCtrl.text.trim(),
          'emoji': '🍽️',
          'food': foodCtrl.text.trim(),
          'qty': qtyCtrl.text.trim(),
          'age': ageCtrl.text.trim(),
        };
        if (existing != null && index != null) {
          meals(l10n)[index] = entry;
        } else {
          meals(l10n).add(entry);
        }
      });
      await _persistMeals();
    } finally {
      timeCtrl.dispose();
      mealCtrl.dispose();
      foodCtrl.dispose();
      qtyCtrl.dispose();
      ageCtrl.dispose();
    }
  }

  static const _kMealsKey = 'obaby:diet_meals';

  Future<void> _persistMeals() async {
    final prefs = await SharedPreferences.getInstance();
    final l10n = AppLocalizations.of(context);
    await prefs.setString(_kMealsKey, jsonEncode(meals(l10n)));
  }

  Future<void> _loadMeals() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kMealsKey);
    if (raw == null) return;
    try {
      final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        setState(() {
          meals(l10n)
            ..clear()
            ..addAll(list);
        });
      }
    } catch (_) {}
  }

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  void _deleteMeal(int index) {
    final l10n = AppLocalizations.of(context);
    final removed = meals(l10n)[index];
    setState(() => meals(l10n).removeAt(index));
    _persistMeals();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.dietChartMealRemovedMessage(removed['meal'], removed['food'])),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: l10n.dietChartUndoButton,
          onPressed: () {
            setState(() => meals(l10n).insert(index, removed));
            _persistMeals();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final l10n = AppLocalizations.of(context);

     return Container(
       margin: EdgeInsets.symmetric(horizontal: w * 0.05),
       padding: EdgeInsets.all(w * 0.05),
       decoration: BoxDecoration(
         color: kCard,
         borderRadius: BorderRadius.circular(26),
         border: Border.all(color: kBorder),
       ),
       child: Column(
         children: [
           Row(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Container(
                 width: w * 0.1,
                 height: w * 0.1,
                 decoration: BoxDecoration(
                   color: kGreenPale,
                   borderRadius: BorderRadius.circular(w * 0.03),
                 ),
                 child: Icon(
                   Icons.assignment_outlined,
                   color: kGreenDark,
                   size: w * 0.055,
                 ),
               ),

               SizedBox(width: w * 0.03),

               Expanded(
                 child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     Text(
                       l10n.dietChartMealPlannerTitle,
                       style: TextStyle(
                         fontSize: w * 0.045,
                         fontWeight: FontWeight.w800,
                       ),
                     ),
                     SizedBox(height: w * 0.005),
                     Text(
                       l10n.dietChartMealPlannerSubtitle,
                       maxLines: 2,
                       overflow: TextOverflow.ellipsis,
                       style: TextStyle(
                         fontSize: w * 0.031,
                         height: 1.35,
                         color: kMuted,
                         fontWeight: FontWeight.w600,
                       ),
                     ),
                   ],
                 ),
               ),

               SizedBox(width: w * 0.02),

               GestureDetector(
                 onTap: () => _openMealDialog(),
                 child: Container(
                   padding: EdgeInsets.symmetric(
                     horizontal: w * 0.035,
                     vertical: w * 0.025,
                   ),
                   decoration: BoxDecoration(
                     color: kGreen,
                     borderRadius: BorderRadius.circular(14),
                   ),
                   child: Row(
                     mainAxisSize: MainAxisSize.min,
                     children: [
                       Icon(Icons.add, color: Colors.white, size: w * 0.042),
                       SizedBox(width: w * 0.012),
                       Text(
                         l10n.dietChartAddMealButton,
                         style: TextStyle(
                           color: Colors.white,
                           fontWeight: FontWeight.w700,
                           fontSize: w * 0.033,
                         ),
                       ),
                     ],
                   ),
                 ),
               ),
             ],
           ),

           SizedBox(height: w * 0.045),

           Container(
             decoration: BoxDecoration(
               color: kCard,
               borderRadius: BorderRadius.circular(18),
               border: Border.all(color: kBorder),
             ),
             child: Column(
               children: [
                 ...meals(l10n).asMap().entries.map(
                       (entry) {
                     final i = entry.key;
                     final m = entry.value;
                     final isLast = i == meals(l10n).length - 1;
                     return Container(
                       padding: EdgeInsets.symmetric(
                         horizontal: w * 0.03,
                         vertical: w * 0.03,
                       ),
                       decoration: BoxDecoration(
                         border: isLast
                             ? null
                             : Border(
                                 bottom: BorderSide(color: kBorder.withOpacity(0.7)),
                               ),
                       ),
                       child: Row(
                         children: [
                           Container(
                             width: w * 0.1,
                             height: w * 0.1,
                             decoration: const BoxDecoration(
                               color: kGreenPale,
                               shape: BoxShape.circle,
                             ),
                             alignment: Alignment.center,
                             child: Text(
                               m["emoji"],
                               style: TextStyle(fontSize: w * 0.045),
                             ),
                           ),

                           SizedBox(width: w * 0.03),

                           Expanded(
                             flex: 5,
                             child: Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Text(
                                   m["time"],
                                   maxLines: 1,
                                   overflow: TextOverflow.ellipsis,
                                   style: TextStyle(
                                     fontWeight: FontWeight.w800,
                                     fontSize: w * 0.036,
                                   ),
                                 ),
                                 SizedBox(height: w * 0.004),
                                 Text(
                                   m["meal"],
                                   maxLines: 1,
                                   overflow: TextOverflow.ellipsis,
                                   style: TextStyle(
                                     fontSize: w * 0.031,
                                     color: kMuted,
                                     fontWeight: FontWeight.w600,
                                   ),
                                 ),
                               ],
                             ),
                           ),

                           Container(
                             width: 1,
                             height: w * 0.085,
                             color: kBorder,
                           ),

                           SizedBox(width: w * 0.03),

                           Expanded(
                             flex: 6,
                             child: Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Text(
                                   m["food"],
                                   maxLines: 1,
                                   overflow: TextOverflow.ellipsis,
                                   style: TextStyle(
                                     fontWeight: FontWeight.w800,
                                     fontSize: w * 0.036,
                                   ),
                                 ),
                                 if ((m["qty"] as String?)?.isNotEmpty == true) ...[
                                   SizedBox(height: w * 0.004),
                                   Text(
                                     m["qty"],
                                     maxLines: 1,
                                     overflow: TextOverflow.ellipsis,
                                     style: TextStyle(
                                       fontSize: w * 0.031,
                                       color: kMuted,
                                       fontWeight: FontWeight.w600,
                                     ),
                                   ),
                                 ],
                                 if ((m["age"] as String?)?.isNotEmpty == true) ...[
                                   SizedBox(height: w * 0.006),
                                   Container(
                                     padding: EdgeInsets.symmetric(
                                       horizontal: w * 0.018,
                                       vertical: w * 0.006,
                                     ),
                                     decoration: BoxDecoration(
                                       color: kGreenPale,
                                       borderRadius: BorderRadius.circular(999),
                                     ),
                                     child: Text(
                                       m["age"],
                                       maxLines: 1,
                                       overflow: TextOverflow.ellipsis,
                                       style: TextStyle(
                                         fontSize: w * 0.027,
                                         color: kGreenDark,
                                         fontWeight: FontWeight.w700,
                                       ),
                                     ),
                                   ),
                                 ],
                               ],
                             ),
                           ),

                           GestureDetector(
                             onTap: () => _openMealDialog(existing: m, index: i),
                             child: Padding(
                               padding: EdgeInsets.symmetric(horizontal: w * 0.012),
                               child: Icon(
                                 Icons.edit_outlined,
                                 color: kGreenDark,
                                 size: w * 0.05,
                               ),
                             ),
                           ),
                           GestureDetector(
                             onTap: () => _deleteMeal(i),
                             child: Padding(
                               padding: EdgeInsets.only(left: w * 0.012),
                               child: Icon(
                                 Icons.delete_outline,
                                 color: kRed,
                                 size: w * 0.05,
                               ),
                             ),
                           ),
                         ],
                       ),
                     );
                   },
                 ),

                 GestureDetector(
                   onTap: () => _openMealDialog(),
                   child: Container(
                     width: double.infinity,
                     padding: EdgeInsets.symmetric(vertical: w * 0.035),
                     decoration: BoxDecoration(
                       border: Border(
                         top: BorderSide(color: kBorder.withOpacity(0.7)),
                       ),
                     ),
                     child: Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         Text(
                           l10n.dietChartViewFullPlanner,
                           style: TextStyle(
                             color: kGreenDark,
                             fontWeight: FontWeight.w800,
                             fontSize: w * 0.036,
                           ),
                         ),
                         SizedBox(width: w * 0.015),
                         Icon(
                           Icons.chevron_right_rounded,
                           color: kGreenDark,
                           size: w * 0.05,
                         ),
                       ],
                     ),
                   ),
                 ),
               ],
             ),
           ),
         ],
       ),
     );
   }
}

class DietStageCard extends StatelessWidget {
  final String label;
  final String title;
  final bool isCurrent;
  final List<String> whatToFeed;
  final List<String> avoid;
  final String tip;
  final Color? labelColor;

  const DietStageCard({
    super.key,
    required this.label,
    required this.title,
    required this.isCurrent,
    required this.whatToFeed,
    required this.avoid,
    required this.tip,
    this.labelColor = kGreen,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: w * 0.05),
      padding: EdgeInsets.all(w * 0.055),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: kBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: w * 0.035,
                  vertical: w * 0.015,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: kGreenBorder,
                    width: 1.6,
                  ),
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    color: labelColor,
                    fontWeight: FontWeight.w800,
                    fontSize: w * 0.032,
                  ),
                ),
              ),

              if (isCurrent)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: w * 0.035,
                    vertical: w * 0.015,
                  ),
                  decoration: BoxDecoration(
                    color: kGreen,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    AppLocalizations.of(context).dietChartNowBadge,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: w * 0.032,
                    ),
                  ),
                ),
            ],
          ),

          SizedBox(height: w * 0.045),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: w * 0.065,
                        fontWeight: FontWeight.w900,
                        height: 1.1,
                      ),
                    ),

                    SizedBox(height: w * 0.035),

                    Text(
                      AppLocalizations.of(context).dietChartWhatToFeedLabel,
                      style: TextStyle(
                        fontSize: w * 0.036,
                        fontWeight: FontWeight.w800,
                        color: kGreenDark,
                      ),
                    ),

                    SizedBox(height: w * 0.02),

                    ...whatToFeed.map(
                          (text) => Padding(
                        padding: EdgeInsets.only(
                          bottom: w * 0.025,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(
                                top: w * 0.004,
                              ),
                              child: Icon(
                                Icons.check_circle,
                                size: w * 0.042,
                                color: kGreen,
                              ),
                            ),
                            SizedBox(width: w * 0.022),
                            Expanded(
                              child: Text(
                                text,
                                style: TextStyle(
                                  fontSize: w * 0.036,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: w * 0.03),

              Container(
                width: w * 0.20,
                height: w * 0.20,
                decoration: const BoxDecoration(
                  color: kGreenPale,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.restaurant,
                  size: w * 0.09,
                  color: kGreenDark,
                ),
              ),
            ],
          ),

          Divider(
            height: 32,
            thickness: 1,
            color: kBorder,
          ),

          Text(
            AppLocalizations.of(context).dietChartAvoidLabel,
            style: TextStyle(
              color: kRed,
              fontWeight: FontWeight.w900,
              fontSize: w * 0.038,
            ),
          ),

          SizedBox(height: w * 0.025),

          Wrap(
            spacing: 9,
            runSpacing: 9,
            children: avoid.map((item) {
              return Container(
                padding: EdgeInsets.symmetric(
                  horizontal: w * 0.03,
                  vertical: w * 0.02,
                ),
                decoration: BoxDecoration(
                  color: kRedPale,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.cancel,
                      size: w * 0.042,
                      color: kRed,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item,
                      style: TextStyle(
                        color: kRed,
                        fontWeight: FontWeight.w800,
                        fontSize: w * 0.032,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),

          SizedBox(height: w * 0.04),

          Container(
            padding: EdgeInsets.all(w * 0.035),
            decoration: BoxDecoration(
              color: kYellowPale,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: w * 0.08,
                  height: w * 0.08,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF7E2A0),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.lightbulb,
                    size: w * 0.045,
                    color: const Color(0xFFA9791E),
                  ),
                ),

                SizedBox(width: w * 0.03),

                Expanded(
                  child: Text(
                    tip,
                    style: TextStyle(
                      fontSize: w * 0.034,
                      fontWeight: FontWeight.w700,
                      height: 1.45,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NoteCard extends StatelessWidget {
  const _NoteCard({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: w * 0.05,
      ),
      padding: EdgeInsets.all(
        w * 0.045,
      ),
      decoration: BoxDecoration(
        color: kPurplePale,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: w * 0.10,
            height: w * 0.10,
            decoration: const BoxDecoration(
              color: kPurple,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.verified_user_rounded,
              color: Colors.white,
              size: w * 0.05,
            ),
          ),

          SizedBox(width: w * 0.035),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context).dietChartUniqueBabyTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: w * 0.04,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                SizedBox(height: w * 0.01),

                Text(
                  AppLocalizations.of(context).dietChartUniqueBabyBody,
                  style: TextStyle(
                    fontSize: w * 0.033,
                    color: const Color(0xFF5B5B6B),
                    fontWeight: FontWeight.w700,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

