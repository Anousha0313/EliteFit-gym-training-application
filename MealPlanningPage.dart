import 'package:flutter/material.dart';

class MealPlanningPage extends StatefulWidget {
  @override
  _MealPlanningPageState createState() => _MealPlanningPageState();
}

class _MealPlanningPageState extends State<MealPlanningPage> {

  // ── Light purple theme ──────────────────────────────────────────────
  static const Color bgPage        = Color(0xFFF8F5FF);
  static const Color surfaceCard   = Color(0xFFFFFFFF);
  static const Color surfaceSoft   = Color(0xFFF5F2FF);
  static const Color borderColor   = Color(0xFFDDD8F5);
  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color midPurple     = Color(0xFFC4B5FD);
  static const Color lightPurple   = Color(0xFFEDE9FF);
  static const Color textDark      = Color(0xFF1E1340);
  static const Color textMuted     = Color(0xFF6B5FA0);
  static const Color textLavender  = Color(0xFF8B7FC7);

  // ── State ───────────────────────────────────────────────────────────
  String selectedGoal = 'Maintain';
  String selectedDiet = 'Standard';
  final caloriesController = TextEditingController();
  List<Map<String, dynamic>>? currentMeals;
  String? currentTip;
  int totalCal = 0, totalP = 0, totalC = 0, totalF = 0;

  // ── Hardcoded meal plans ────────────────────────────────────────────
  // Structure: plans[diet][goal] = { 'meals': [...], 'tip': '...' }
  static const Map<String, Map<String, dynamic>> plans = {
    'Standard': {
      'Lose': {
        'tip': 'Aim for a 300–500 kcal deficit daily. Prioritise protein to preserve muscle while losing fat.',
        'meals': [
          {'time': 'Breakfast',           'icon': '🥣', 'name': 'Overnight Oats',            'desc': 'Rolled oats, skim milk, chia seeds, berries',                   'cal': 320, 'p': 15, 'c': 52, 'f': 6},
          {'time': 'Mid-Morning Snack',   'icon': '🍎', 'name': 'Apple & Almonds',            'desc': '1 medium apple + 15g almonds',                                 'cal': 160, 'p': 4,  'c': 22, 'f': 7},
          {'time': 'Lunch',               'icon': '🥗', 'name': 'Grilled Chicken Salad',      'desc': 'Chicken breast, mixed greens, cucumber, light vinaigrette',    'cal': 420, 'p': 42, 'c': 18, 'f': 14},
          {'time': 'Afternoon Snack',     'icon': '🥒', 'name': 'Veggie Sticks & Hummus',     'desc': 'Carrot, celery, cucumber + 2 tbsp hummus',                     'cal': 120, 'p': 5,  'c': 14, 'f': 5},
          {'time': 'Dinner',              'icon': '🐟', 'name': 'Baked Salmon & Steamed Veg', 'desc': 'Salmon fillet, broccoli, asparagus, lemon',                    'cal': 480, 'p': 44, 'c': 15, 'f': 22},
        ],
      },
      'Maintain': {
        'tip': 'Eating at maintenance keeps your metabolism healthy. Focus on food quality and consistent meal timing.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🍳', 'name': 'Eggs & Wholegrain Toast',  'desc': '2 scrambled eggs, 2 slices wholegrain bread, avocado',       'cal': 420, 'p': 22, 'c': 38, 'f': 18},
          {'time': 'Mid-Morning Snack', 'icon': '🍌', 'name': 'Banana & Peanut Butter',   'desc': '1 banana + 1 tbsp natural peanut butter',                    'cal': 200, 'p': 5,  'c': 30, 'f': 7},
          {'time': 'Lunch',             'icon': '🍗', 'name': 'Chicken Rice Bowl',        'desc': 'Grilled chicken, brown rice, roasted peppers, salsa',        'cal': 580, 'p': 40, 'c': 65, 'f': 12},
          {'time': 'Afternoon Snack',   'icon': '🧀', 'name': 'Greek Yogurt & Nuts',      'desc': 'Low-fat Greek yogurt, mixed nuts, honey drizzle',            'cal': 220, 'p': 14, 'c': 18, 'f': 9},
          {'time': 'Dinner',            'icon': '🍛', 'name': 'Beef Stir Fry & Rice',     'desc': 'Lean beef strips, mixed veg, soy sauce, jasmine rice',       'cal': 580, 'p': 38, 'c': 60, 'f': 14},
        ],
      },
      'Gain': {
        'tip': 'Aim for a 300–500 kcal surplus. Eat every 3–4 hours and prioritise post-workout nutrition.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🥞', 'name': 'Protein Pancakes',         'desc': 'Oats, banana, eggs, whey protein, maple syrup',              'cal': 620, 'p': 38, 'c': 75, 'f': 14},
          {'time': 'Mid-Morning Snack', 'icon': '🥤', 'name': 'Mass Smoothie',            'desc': 'Whole milk, oats, banana, peanut butter, protein powder',    'cal': 480, 'p': 30, 'c': 58, 'f': 14},
          {'time': 'Lunch',             'icon': '🥩', 'name': 'Steak & Sweet Potato',     'desc': 'Sirloin steak, baked sweet potato, steamed broccoli, butter','cal': 720, 'p': 52, 'c': 55, 'f': 24},
          {'time': 'Afternoon Snack',   'icon': '🍫', 'name': 'Cottage Cheese & Granola', 'desc': 'Full-fat cottage cheese, granola, banana slices',            'cal': 380, 'p': 24, 'c': 45, 'f': 10},
          {'time': 'Dinner',            'icon': '🍝', 'name': 'Pasta Bolognese',          'desc': 'Lean beef mince, wholegrain pasta, tomato sauce, parmesan',  'cal': 780, 'p': 48, 'c': 88, 'f': 18},
        ],
      },
    },
    'Vegetarian': {
      'Lose': {
        'tip': 'Plant proteins like lentils and chickpeas are filling and high in fibre — perfect for a calorie deficit.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🥣', 'name': 'Berry Smoothie Bowl',        'desc': 'Blended frozen berries, banana, almond milk, granola topping',      'cal': 310, 'p': 10, 'c': 55, 'f': 6},
          {'time': 'Mid-Morning Snack', 'icon': '🍊', 'name': 'Fruit & Cottage Cheese',     'desc': '100g low-fat cottage cheese, orange segments',                      'cal': 140, 'p': 14, 'c': 15, 'f': 2},
          {'time': 'Lunch',             'icon': '🥗', 'name': 'Lentil & Spinach Salad',     'desc': 'Green lentils, baby spinach, cherry tomatoes, feta, lemon dressing','cal': 380, 'p': 22, 'c': 42, 'f': 12},
          {'time': 'Afternoon Snack',   'icon': '🥜', 'name': 'Rice Cakes & Almond Butter', 'desc': '2 rice cakes + 1 tbsp almond butter',                              'cal': 150, 'p': 4,  'c': 20, 'f': 7},
          {'time': 'Dinner',            'icon': '🍲', 'name': 'Chickpea Curry',             'desc': 'Chickpeas, tomatoes, spinach, coconut milk, brown rice (small)',    'cal': 460, 'p': 18, 'c': 60, 'f': 14},
        ],
      },
      'Maintain': {
        'tip': 'Vary your protein sources daily — eggs, dairy, legumes, tofu — to get a complete amino acid profile.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🍳', 'name': 'Veggie Omelette',     'desc': '3 eggs, mushrooms, peppers, spinach, wholegrain toast',           'cal': 430, 'p': 26, 'c': 35, 'f': 18},
          {'time': 'Mid-Morning Snack', 'icon': '🧃', 'name': 'Nuts & Dried Fruit',  'desc': '30g mixed nuts + 20g dried apricots',                            'cal': 210, 'p': 6,  'c': 22, 'f': 12},
          {'time': 'Lunch',             'icon': '🌯', 'name': 'Halloumi Wrap',       'desc': 'Grilled halloumi, wholegrain wrap, hummus, roasted veg',          'cal': 560, 'p': 24, 'c': 55, 'f': 22},
          {'time': 'Afternoon Snack',   'icon': '🍓', 'name': 'Yogurt & Berries',    'desc': 'Full-fat Greek yogurt, strawberries, chia seeds',                'cal': 220, 'p': 13, 'c': 20, 'f': 9},
          {'time': 'Dinner',            'icon': '🍜', 'name': 'Tofu Noodle Stir Fry','desc': 'Firm tofu, soba noodles, bok choy, sesame soy sauce',             'cal': 560, 'p': 28, 'c': 62, 'f': 16},
        ],
      },
      'Gain': {
        'tip': 'Calorie-dense vegetarian foods — nuts, avocado, full-fat dairy, legumes — make hitting a surplus easier.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🥞', 'name': 'PB Oat Stack',             'desc': 'Thick oats, peanut butter, banana, whole milk, honey',               'cal': 580, 'p': 22, 'c': 78, 'f': 18},
          {'time': 'Mid-Morning Snack', 'icon': '🥤', 'name': 'Avocado Toast & Eggs',     'desc': '2 eggs, 2 slices rye bread, half avocado',                          'cal': 480, 'p': 22, 'c': 38, 'f': 26},
          {'time': 'Lunch',             'icon': '🫘', 'name': 'Bean & Cheese Bowl',       'desc': 'Black beans, brown rice, cheddar, sour cream, guacamole',           'cal': 720, 'p': 30, 'c': 85, 'f': 24},
          {'time': 'Afternoon Snack',   'icon': '🧀', 'name': 'Cheese, Crackers & Fruit', 'desc': 'Cheddar, wholegrain crackers, apple slices',                        'cal': 360, 'p': 14, 'c': 38, 'f': 16},
          {'time': 'Dinner',            'icon': '🍕', 'name': "Lentil Shepherd's Pie",    'desc': 'Red lentils, root veg, mashed potato topping, butter',              'cal': 760, 'p': 32, 'c': 92, 'f': 20},
        ],
      },
    },
    'Vegan': {
      'Lose': {
        'tip': 'Focus on whole plant foods — they are naturally satiating and nutrient-dense at lower calories.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🫐', 'name': 'Chia Pudding',        'desc': 'Oat milk, chia seeds, blueberries, flaxseed, agave',              'cal': 290, 'p': 8,  'c': 42, 'f': 10},
          {'time': 'Mid-Morning Snack', 'icon': '🍎', 'name': 'Apple & Walnut Butter','desc': '1 apple + 1 tbsp walnut butter',                                 'cal': 155, 'p': 3,  'c': 22, 'f': 7},
          {'time': 'Lunch',             'icon': '🥗', 'name': 'Quinoa Roasted Veg',  'desc': 'Quinoa, roasted courgette, beetroot, tahini lemon dressing',      'cal': 400, 'p': 16, 'c': 52, 'f': 14},
          {'time': 'Afternoon Snack',   'icon': '🥦', 'name': 'Edamame',             'desc': '100g steamed edamame pods, sea salt',                            'cal': 120, 'p': 11, 'c': 9,  'f': 5},
          {'time': 'Dinner',            'icon': '🍲', 'name': 'Red Lentil Dal',      'desc': 'Red lentils, tomatoes, spinach, coconut milk, cauliflower rice',  'cal': 420, 'p': 20, 'c': 52, 'f': 12},
        ],
      },
      'Maintain': {
        'tip': 'Nutritional yeast, tempeh, and hemp seeds are excellent vegan protein sources to include daily.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🍌', 'name': 'Tropical Smoothie Bowl', 'desc': 'Mango, pineapple, coconut yogurt, oat granola, hemp seeds',     'cal': 420, 'p': 12, 'c': 68, 'f': 12},
          {'time': 'Mid-Morning Snack', 'icon': '🥜', 'name': 'Trail Mix',              'desc': '30g cashews, almonds, pumpkin seeds, raisins',                  'cal': 200, 'p': 7,  'c': 18, 'f': 12},
          {'time': 'Lunch',             'icon': '🌮', 'name': 'Tempeh Tacos',           'desc': 'Marinated tempeh, corn tortillas, avocado, salsa, cabbage slaw','cal': 560, 'p': 28, 'c': 58, 'f': 20},
          {'time': 'Afternoon Snack',   'icon': '🍫', 'name': 'Dark Chocolate & Dates', 'desc': '2 medjool dates + 20g 85% dark chocolate',                     'cal': 210, 'p': 3,  'c': 32, 'f': 8},
          {'time': 'Dinner',            'icon': '🍝', 'name': 'Lentil Bolognese',       'desc': 'Green lentils, tomato sauce, wholegrain spaghetti, nooch',      'cal': 600, 'p': 28, 'c': 85, 'f': 8},
        ],
      },
      'Gain': {
        'tip': 'Eat calorie-dense foods like nut butters, avocado, coconut products and legumes at every meal to hit your surplus.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🥣', 'name': 'Power Porridge',        'desc': 'Oats, almond butter, banana, oat milk, chia, maple syrup',       'cal': 620, 'p': 18, 'c': 88, 'f': 20},
          {'time': 'Mid-Morning Snack', 'icon': '🥤', 'name': 'PB Banana Shake',       'desc': 'Oat milk, 2 bananas, peanut butter, plant protein',              'cal': 520, 'p': 28, 'c': 65, 'f': 16},
          {'time': 'Lunch',             'icon': '🫘', 'name': 'Massive Burrito Bowl',  'desc': 'Black beans, kidney beans, rice, corn, guac, cashew cream',      'cal': 750, 'p': 28, 'c': 98, 'f': 22},
          {'time': 'Afternoon Snack',   'icon': '🍞', 'name': 'Avocado Toast & Hummus','desc': '2 slices sourdough, avocado, hummus, sunflower seeds',            'cal': 440, 'p': 14, 'c': 48, 'f': 22},
          {'time': 'Dinner',            'icon': '🍛', 'name': 'Tofu Tikka Masala',     'desc': 'Extra firm tofu, tikka masala sauce, basmati rice, naan',        'cal': 800, 'p': 34, 'c': 100,'f': 24},
        ],
      },
    },
    'High Protein': {
      'Lose': {
        'tip': 'High protein intake (2–2.4g per kg body weight) maximises muscle preservation during a fat loss phase.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🍳', 'name': 'Egg White Omelette',    'desc': '5 egg whites, 1 whole egg, spinach, mushrooms, feta',             'cal': 300, 'p': 38, 'c': 8,  'f': 12},
          {'time': 'Mid-Morning Snack', 'icon': '🥤', 'name': 'Protein Shake',         'desc': 'Whey protein shake (water) + 1 rice cake',                       'cal': 160, 'p': 28, 'c': 14, 'f': 2},
          {'time': 'Lunch',             'icon': '🍗', 'name': 'Turkey Quinoa Bowl',    'desc': 'Ground turkey, quinoa, kale, roasted tomatoes, low-fat dressing', 'cal': 450, 'p': 50, 'c': 30, 'f': 10},
          {'time': 'Afternoon Snack',   'icon': '🧀', 'name': 'Cottage Cheese',        'desc': '150g low-fat cottage cheese, cucumber slices, black pepper',      'cal': 130, 'p': 20, 'c': 6,  'f': 2},
          {'time': 'Dinner',            'icon': '🐟', 'name': 'Tuna Steak & Broccoli', 'desc': 'Grilled tuna steak, steamed broccoli, small sweet potato',        'cal': 420, 'p': 52, 'c': 28, 'f': 8},
        ],
      },
      'Maintain': {
        'tip': 'Distribute protein evenly across all 5 meals (30–40g each) to maximise muscle protein synthesis.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🥞', 'name': 'Protein Pancakes',  'desc': 'Whey protein, oats, eggs, banana, low-sugar syrup',             'cal': 480, 'p': 42, 'c': 48, 'f': 10},
          {'time': 'Mid-Morning Snack', 'icon': '🥛', 'name': 'Yogurt Parfait',    'desc': '200g Greek yogurt (0%), granola, berries',                      'cal': 280, 'p': 28, 'c': 30, 'f': 4},
          {'time': 'Lunch',             'icon': '🥩', 'name': 'Chicken & Rice',    'desc': '180g chicken breast, brown rice, green beans, hot sauce',       'cal': 540, 'p': 52, 'c': 55, 'f': 8},
          {'time': 'Afternoon Snack',   'icon': '🥜', 'name': 'Tuna & Crackers',   'desc': '1 can tuna in water, wholegrain crackers, lemon',               'cal': 220, 'p': 32, 'c': 18, 'f': 3},
          {'time': 'Dinner',            'icon': '🍖', 'name': 'Sirloin & Veg',     'desc': 'Lean sirloin, roasted asparagus, mushrooms, small potato',      'cal': 580, 'p': 55, 'c': 35, 'f': 18},
        ],
      },
      'Gain': {
        'tip': 'At 3g protein per kg body weight during a bulk, you will support maximum muscle growth alongside the surplus.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🍳', 'name': 'Muscle Breakfast',    'desc': '4 whole eggs, 200g chicken, 2 wholegrain toast, avocado',       'cal': 720, 'p': 68, 'c': 38, 'f': 30},
          {'time': 'Mid-Morning Snack', 'icon': '🥤', 'name': 'Mass Protein Shake',  'desc': 'Whole milk, 2 scoops whey, oats, banana, peanut butter',        'cal': 600, 'p': 52, 'c': 65, 'f': 14},
          {'time': 'Lunch',             'icon': '🐄', 'name': 'Beef & Rice Bowl',    'desc': '200g lean beef mince, jasmine rice, corn, peppers, salsa',      'cal': 720, 'p': 58, 'c': 72, 'f': 18},
          {'time': 'Afternoon Snack',   'icon': '🧀', 'name': 'Cottage Cheese Bowl', 'desc': '200g full-fat cottage cheese, granola, honey',                  'cal': 380, 'p': 30, 'c': 40, 'f': 10},
          {'time': 'Dinner',            'icon': '🍗', 'name': 'Big Chicken Pasta',   'desc': '220g chicken breast, wholegrain pasta, tomato sauce, parmesan', 'cal': 780, 'p': 65, 'c': 82, 'f': 14},
        ],
      },
    },
    'Keto': {
      'Lose': {
        'tip': "Keep carbs under 20g net daily to stay in ketosis. Fat is your fuel — don't fear it.",
        'meals': [
          {'time': 'Breakfast',         'icon': '🍳', 'name': 'Bacon & Avocado Eggs',      'desc': '3 eggs, 3 rashers bacon, half avocado, butter-fried',            'cal': 480, 'p': 28, 'c': 4, 'f': 40},
          {'time': 'Mid-Morning Snack', 'icon': '🧀', 'name': 'Cheese & Olives',           'desc': '40g cheddar + 10 olives',                                        'cal': 180, 'p': 9,  'c': 1, 'f': 16},
          {'time': 'Lunch',             'icon': '🥗', 'name': 'Caesar (No Croutons)',      'desc': 'Romaine, chicken breast, parmesan, egg, caesar dressing',         'cal': 420, 'p': 38, 'c': 5, 'f': 26},
          {'time': 'Afternoon Snack',   'icon': '🥩', 'name': 'Beef Jerky & Macadamias',  'desc': '25g beef jerky + 15g macadamia nuts',                            'cal': 170, 'p': 12, 'c': 3, 'f': 12},
          {'time': 'Dinner',            'icon': '🐟', 'name': 'Salmon & Cauliflower Mash','desc': 'Pan-seared salmon, cauliflower mash with butter, asparagus',       'cal': 540, 'p': 42, 'c': 8, 'f': 36},
        ],
      },
      'Maintain': {
        'tip': 'Electrolytes (sodium, potassium, magnesium) are crucial on keto. Salt your food and eat leafy greens.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🥚', 'name': 'Keto Egg Muffins',    'desc': '4 eggs, cream cheese, spinach, sun-dried tomatoes, baked',       'cal': 380, 'p': 24, 'c': 4, 'f': 28},
          {'time': 'Mid-Morning Snack', 'icon': '🥜', 'name': 'Almond Butter Celery','desc': '4 celery sticks + 2 tbsp almond butter',                         'cal': 190, 'p': 6,  'c': 5, 'f': 16},
          {'time': 'Lunch',             'icon': '🥩', 'name': 'Bunless Beef Burger', 'desc': 'Beef patty, cheddar, lettuce bun, bacon, mayonnaise',             'cal': 560, 'p': 38, 'c': 5, 'f': 42},
          {'time': 'Afternoon Snack',   'icon': '🧀', 'name': 'Brie & Walnuts',      'desc': '40g brie + 20g walnuts',                                         'cal': 230, 'p': 10, 'c': 2, 'f': 20},
          {'time': 'Dinner',            'icon': '🍖', 'name': 'Pork Belly & Greens', 'desc': 'Slow-roasted pork belly, sautéed kale in olive oil, courgette',   'cal': 640, 'p': 36, 'c': 6, 'f': 50},
        ],
      },
      'Gain': {
        'tip': "Keto bulking works well — keep carbs under 30g and eat plenty of fatty meats, eggs, and dairy to hit your surplus.",
        'meals': [
          {'time': 'Breakfast',         'icon': '🥞', 'name': 'Keto Pancakes',        'desc': 'Almond flour, cream cheese, eggs, butter, sugar-free syrup',    'cal': 580, 'p': 24, 'c': 8, 'f': 50},
          {'time': 'Mid-Morning Snack', 'icon': '🥤', 'name': 'Cream Coffee Shake',   'desc': 'Cold brew, heavy cream, MCT oil, collagen powder',              'cal': 380, 'p': 14, 'c': 2, 'f': 34},
          {'time': 'Lunch',             'icon': '🥩', 'name': 'Ribeye & Butter Veg',  'desc': '250g ribeye, broccoli and spinach sautéed in butter, sour cream','cal': 820, 'p': 52, 'c': 6, 'f': 64},
          {'time': 'Afternoon Snack',   'icon': '🥑', 'name': 'Avocado Tuna Boats',   'desc': '1 whole avocado filled with tuna mayo',                         'cal': 380, 'p': 24, 'c': 4, 'f': 30},
          {'time': 'Dinner',            'icon': '🍗', 'name': 'Creamy Chicken Thighs','desc': 'Chicken thighs, heavy cream sauce, mushrooms, cauliflower rice', 'cal': 760, 'p': 46, 'c': 8, 'f': 58},
        ],
      },
    },
    'Mediterranean': {
      'Lose': {
        'tip': 'The Mediterranean diet is rich in anti-inflammatory omega-3s and polyphenols — ideal for sustainable fat loss.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🫒', 'name': 'Greek Yogurt & Honey',     'desc': 'Full-fat Greek yogurt, walnuts, honey, fresh figs',               'cal': 320, 'p': 16, 'c': 35, 'f': 12},
          {'time': 'Mid-Morning Snack', 'icon': '🍇', 'name': 'Grapes & Almonds',         'desc': 'Small bunch of grapes + 15g almonds',                            'cal': 140, 'p': 4,  'c': 22, 'f': 6},
          {'time': 'Lunch',             'icon': '🥗', 'name': 'Greek Salad & Grilled Fish','desc': 'Sea bass, tomatoes, cucumber, olives, feta, olive oil',           'cal': 430, 'p': 38, 'c': 14, 'f': 22},
          {'time': 'Afternoon Snack',   'icon': '🫘', 'name': 'Hummus & Pitta',           'desc': '3 tbsp hummus + half wholemeal pitta',                           'cal': 160, 'p': 6,  'c': 22, 'f': 6},
          {'time': 'Dinner',            'icon': '🍲', 'name': 'Baked Fish & Ratatouille', 'desc': 'Cod, roasted courgette, aubergine, tomatoes, herbs, olive oil',   'cal': 420, 'p': 36, 'c': 28, 'f': 14},
        ],
      },
      'Maintain': {
        'tip': 'Use extra virgin olive oil as your main fat source — it is rich in heart-healthy monounsaturated fats.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🥚', 'name': 'Shakshuka',           'desc': '2 eggs poached in spiced tomato sauce, wholegrain bread',          'cal': 400, 'p': 20, 'c': 40, 'f': 16},
          {'time': 'Mid-Morning Snack', 'icon': '🍊', 'name': 'Orange & Pistachios', 'desc': '1 orange + 20g pistachios',                                        'cal': 165, 'p': 5,  'c': 24, 'f': 7},
          {'time': 'Lunch',             'icon': '🌯', 'name': 'Falafel Wrap',        'desc': 'Homemade falafel, wholegrain wrap, tzatziki, tabbouleh',            'cal': 560, 'p': 20, 'c': 68, 'f': 20},
          {'time': 'Afternoon Snack',   'icon': '🫒', 'name': 'Tapenade & Crackers', 'desc': '2 tbsp olive tapenade + 4 wholegrain crackers',                    'cal': 180, 'p': 3,  'c': 20, 'f': 10},
          {'time': 'Dinner',            'icon': '🐟', 'name': 'Sardines & Bulgur',   'desc': 'Fresh sardines, bulgur wheat, cherry tomatoes, lemon, herbs',      'cal': 580, 'p': 36, 'c': 55, 'f': 20},
        ],
      },
      'Gain': {
        'tip': 'Mediterranean calorie-dense staples — olive oil, nuts, legumes, whole grains — make a healthy surplus straightforward.',
        'meals': [
          {'time': 'Breakfast',         'icon': '🍞', 'name': 'Avocado & Egg Toast', 'desc': 'Sourdough, 2 eggs, full avocado, olive oil drizzle, za\'atar',     'cal': 580, 'p': 22, 'c': 52, 'f': 32},
          {'time': 'Mid-Morning Snack', 'icon': '🥜', 'name': 'Mezze Snack Box',     'desc': 'Hummus, baba ganoush, pitta bread, olives, feta cubes',            'cal': 420, 'p': 14, 'c': 44, 'f': 22},
          {'time': 'Lunch',             'icon': '🥩', 'name': 'Lamb Kofta & Couscous','desc': 'Spiced lamb kofta, couscous, grilled veg, tzatziki, flatbread',   'cal': 750, 'p': 42, 'c': 72, 'f': 28},
          {'time': 'Afternoon Snack',   'icon': '🧀', 'name': 'Cheese, Dates & Nuts','desc': 'Manchego cheese, 3 medjool dates, walnuts, honey',                'cal': 380, 'p': 12, 'c': 42, 'f': 18},
          {'time': 'Dinner',            'icon': '🍖', 'name': 'Roasted Lamb & Rice', 'desc': 'Shoulder of lamb, herbed rice pilaf, roasted aubergine, mint yogurt','cal': 840, 'p': 52, 'c': 78, 'f': 30},
        ],
      },
    },
  };

  // ── Scale meals to target calories ──────────────────────────────────
  List<Map<String, dynamic>> _scaleMeals(
      List<dynamic> baseMeals, int targetCal) {
    final baseTotal =
    baseMeals.fold<int>(0, (sum, m) => sum + (m['cal'] as int));
    final ratio = targetCal / baseTotal;
    return baseMeals.map((m) {
      return {
        'time': m['time'],
        'icon': m['icon'],
        'name': m['name'],
        'desc': m['desc'],
        'cal': (m['cal'] * ratio).round(),
        'p':   (m['p']   * ratio).round(),
        'c':   (m['c']   * ratio).round(),
        'f':   (m['f']   * ratio).round(),
      };
    }).toList();
  }

  void _generatePlan() {
    final calText = caloriesController.text.trim();
    if (calText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your daily calorie target')),
      );
      return;
    }
    final targetCal = int.tryParse(calText);
    if (targetCal == null || targetCal < 800 || targetCal > 6000) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a calorie target between 800 and 6000')),
      );
      return;
    }

    final planData = plans[selectedDiet]![selectedGoal]!;
    final scaled   = _scaleMeals(planData['meals'] as List, targetCal);

    setState(() {
      currentMeals = scaled;
      currentTip   = planData['tip'] as String;
      totalCal = scaled.fold(0, (s, m) => s + (m['cal'] as int));
      totalP   = scaled.fold(0, (s, m) => s + (m['p']   as int));
      totalC   = scaled.fold(0, (s, m) => s + (m['c']   as int));
      totalF   = scaled.fold(0, (s, m) => s + (m['f']   as int));
    });
  }

  // ── Build ────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgPage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Meal Planner',
          style: TextStyle(
            color: textDark,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: textDark),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionLabel('Your Goal'),
            const SizedBox(height: 10),
            _goalRow(),
            const SizedBox(height: 22),
            _sectionLabel('Daily Calories'),
            const SizedBox(height: 10),
            _caloriesField(),
            const SizedBox(height: 22),
            _sectionLabel('Dietary Preference'),
            const SizedBox(height: 10),
            _dietChips(),
            const SizedBox(height: 26),
            _generateButton(),
            if (currentMeals != null) ...[
              const SizedBox(height: 28),
              _resultCard(),
            ],
          ],
        ),
      ),
    );
  }

  // ── Section label ────────────────────────────────────────────────────
  Widget _sectionLabel(String text) => Text(
    text.toUpperCase(),
    style: const TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w600,
      letterSpacing: 1.2,
      color: textLavender,
    ),
  );

  // ── Goal row ─────────────────────────────────────────────────────────
  Widget _goalRow() {
    final goals = [
      {'label': 'Lose Weight', 'key': 'Lose',     'icon': '📉'},
      {'label': 'Maintain',    'key': 'Maintain',  'icon': '⚖️'},
      {'label': 'Build Muscle','key': 'Gain',      'icon': '💪'},
    ];
    return Row(
      children: goals.map((g) {
        final active = selectedGoal == g['key'];
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => selectedGoal = g['key']!),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: active ? lightPurple : surfaceCard,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: active ? primaryPurple : borderColor,
                  width: 1.5,
                ),
              ),
              child: Column(
                children: [
                  Text(g['icon']!, style: const TextStyle(fontSize: 20)),
                  const SizedBox(height: 4),
                  Text(
                    g['label']!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                      color: active ? primaryPurple : textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── Calories field ───────────────────────────────────────────────────
  Widget _caloriesField() => TextField(
    controller: caloriesController,
    keyboardType: TextInputType.number,
    style: const TextStyle(color: textDark, fontSize: 15),
    decoration: InputDecoration(
      hintText: 'e.g. 2000',
      hintStyle: TextStyle(color: textMuted.withOpacity(0.6)),
      suffixText: 'kcal',
      suffixStyle: const TextStyle(
          color: textLavender, fontSize: 13, fontWeight: FontWeight.w500),
      filled: true,
      fillColor: surfaceCard,
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: borderColor, width: 1.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: borderColor, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: midPurple, width: 1.5),
      ),
    ),
  );

  // ── Diet chips ───────────────────────────────────────────────────────
  Widget _dietChips() {
    final diets = ['Standard', 'Vegetarian', 'Vegan',
      'High Protein', 'Keto', 'Mediterranean'];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: diets.map((d) {
        final active = selectedDiet == d;
        return GestureDetector(
          onTap: () => setState(() => selectedDiet = d),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: active ? lightPurple : surfaceCard,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: active ? primaryPurple : borderColor,
                width: 1.5,
              ),
            ),
            child: Text(
              d,
              style: TextStyle(
                fontSize: 13,
                fontWeight:
                active ? FontWeight.w600 : FontWeight.w400,
                color: active ? primaryPurple : textMuted,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── Generate button ──────────────────────────────────────────────────
  Widget _generateButton() => SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: _generatePlan,
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryPurple,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 0,
      ),
      child: const Text(
        'Show My Meal Plan',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    ),
  );

  // ── Result card ──────────────────────────────────────────────────────
  Widget _resultCard() => Container(
    decoration: BoxDecoration(
      color: surfaceCard,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: borderColor, width: 1.5),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Container(
          padding:
          const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: const BoxDecoration(
            color: lightPurple,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: primaryPurple,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '$selectedDiet · $selectedGoal · $totalCal kcal/day',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: textMuted,
                ),
              ),
            ],
          ),
        ),

        // Meals
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ...currentMeals!.map(_mealTile),
              const SizedBox(height: 14),
              _macroStats(),
              if (currentTip != null) ...[
                const SizedBox(height: 14),
                _tipBox(currentTip!),
              ],
            ],
          ),
        ),
      ],
    ),
  );

  // ── Single meal tile ─────────────────────────────────────────────────
  Widget _mealTile(Map<String, dynamic> meal) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: surfaceSoft,
      borderRadius: BorderRadius.circular(12),
      border: Border(
        left: BorderSide(color: midPurple, width: 3),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${meal['icon']}  ${meal['time']}',
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
            color: textLavender,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          meal['name'] as String,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: textDark,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          meal['desc'] as String,
          style: const TextStyle(fontSize: 12, color: textMuted),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          children: [
            _pill('${meal['cal']} kcal'),
            _pill('${meal['p']}g protein'),
            _pill('${meal['c']}g carbs'),
            _pill('${meal['f']}g fats'),
          ],
        ),
      ],
    ),
  );

  Widget _pill(String text) => Container(
    padding:
    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: surfaceCard,
      borderRadius: BorderRadius.circular(6),
      border: Border.all(color: borderColor),
    ),
    child: Text(
      text,
      style: const TextStyle(fontSize: 11, color: textMuted),
    ),
  );

  // ── Macro summary stats ──────────────────────────────────────────────
  Widget _macroStats() => Container(
    padding: const EdgeInsets.symmetric(vertical: 14),
    decoration: BoxDecoration(
      border: Border(
        top: BorderSide(color: borderColor),
      ),
    ),
    child: Row(
      children: [
        _statItem('$totalCal', 'Calories'),
        _statItem('${totalP}g', 'Protein'),
        _statItem('${totalC}g', 'Carbs'),
        _statItem('${totalF}g', 'Fats'),
      ],
    ),
  );

  Widget _statItem(String value, String label) => Expanded(
    child: Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: primaryPurple,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 10,
            letterSpacing: 0.8,
            color: textMuted,
          ),
        ),
      ],
    ),
  );

  // ── Tip box ──────────────────────────────────────────────────────────
  Widget _tipBox(String tip) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: surfaceSoft,
      borderRadius: BorderRadius.circular(10),
      border: Border(
        left: BorderSide(color: midPurple, width: 3),
      ),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('💡', style: TextStyle(fontSize: 14)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            tip,
            style: const TextStyle(
              fontSize: 13,
              color: textMuted,
              height: 1.5,
            ),
          ),
        ),
      ],
    ),
  );

  @override
  void dispose() {
    caloriesController.dispose();
    super.dispose();
  }
}