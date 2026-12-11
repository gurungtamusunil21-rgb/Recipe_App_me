class NepaliRecipesData {
  static List<Map<String, dynamic>>
  get categoriesJson => <Map<String, dynamic>>[
    {
      'idCategory': 'np_newari',
      'strCategory': 'Newari Cuisine',
      'strCategoryThumb':
          'https://www.themealdb.com/images/category/miscellaneous.png',
      'strCategoryDescription': 'Traditional festive and everyday dishes of the Kathmandu Valley Newar community.',
    },
    {
      'idCategory': 'np_sherpa',
      'strCategory': 'Sherpa Cuisine',
      'strCategoryThumb': 'https://www.themealdb.com/images/category/lamb.png',
      'strCategoryDescription': 'Hearty high-altitude stews, potato dishes, and fermented soups from the Solukhumbu Himalayas.',
    },
    {
      'idCategory': 'np_gurung',
      'strCategory': 'Gurung Cuisine',
      'strCategoryThumb':
          'https://www.themealdb.com/images/category/starter.png',
      'strCategoryDescription': 'Hill-region specialties from Gandaki and Annapurna foothills including ceremonial breads and lentil patties.',
    },
    {
      'idCategory': 'np_maithili',
      'strCategory': 'Maithili Cuisine',
      'strCategoryThumb':
          'https://www.themealdb.com/images/category/vegetarian.png',
      'strCategoryDescription': 'Flavorful Terai and Mithila delicacies featuring steamed rice dumplings, fritters, and mustard-spiced curries.',
    },
    {
      'idCategory': 'np_thakali',
      'strCategory': 'Thakali Cuisine',
      'strCategoryThumb': 'https://www.themealdb.com/images/category/side.png',
      'strCategoryDescription': 'Balanced Mustang-valley meals famous for jimbu-tempered lentils, fermented greens, and buckwheat.',
    },
    {
      'idCategory': 'np_himalayan',
      'strCategory': 'Himalayan Classics',
      'strCategoryThumb': 'https://www.themealdb.com/images/category/pasta.png',
      'strCategoryDescription': 'Warming noodle soups, steamed dumplings, and butter-tea snacks enjoyed across Nepal’s mountain regions.',
    },
  ];

  static const List<Map<String, dynamic>> mealsJson = [
    // --- NEWARI CUISINE ---
    {
      'idMeal': 'np_101',
      'strMeal': 'Yomari (Steamed Sweet Rice Dumplings)',
      'strCategory': 'Newari Cuisine',
      'strArea': 'Nepali (Kathmandu Valley)',
      'strMealThumb':
          'https://www.themealdb.com/images/media/meals/wwqyvr1511641905.jpg',
      'strInstructions':
          '1. Knead rice flour with warm water until smooth and pliable.\n'
          '2. Simmer grated chaku (jaggery) with roasted sesame seeds and cardamom until thick.\n'
          '3. Shape dough into hollow fig-like cones, fill with warm chaku-sesame paste, and seal the pointed tip.\n'
          '4. Steam in a perforated steamer for 12–15 minutes until glossy and tender. Serve warm.',
      'strIngredient1': 'Rice flour',
      'strMeasure1': '2 cups',
      'strIngredient2': 'Warm water',
      'strMeasure2': '1 cup',
      'strIngredient3': 'Chaku (solid jaggery)',
      'strMeasure3': '150 g',
      'strIngredient4': 'Roasted sesame seeds',
      'strMeasure4': '3 tbsp',
      'strIngredient5': 'Green cardamom powder',
      'strMeasure5': '1/2 tsp',
      'strIngredient6': 'Ghee (for greasing)',
      'strMeasure6': '1 tsp',
    },
    {
      'idMeal': 'np_102',
      'strMeal': 'Haku Choila (Spiced Grilled Chicken)',
      'strCategory': 'Newari Cuisine',
      'strArea': 'Nepali (Kathmandu Valley)',
      'strMealThumb':
          'https://www.themealdb.com/images/media/meals/wyxwsp1486979827.jpg',
      'strInstructions':
          '1. Marinate boneless chicken strips with turmeric, ginger-garlic paste, cumin, and salt, then grill until charred.\n'
          '2. Toss warm grilled pieces with crushed Sichuan pepper (timur), red chili flakes, and chopped scallions.\n'
          '3. Heat mustard oil until smoking, add fenugreek seeds (methi) until dark, and pour sizzling oil over the meat.\n'
          '4. Mix well and serve with beaten rice (chiura) and roasted soybeans (bhatmas).',
      'strIngredient1': 'Boneless chicken thigh',
      'strMeasure1': '500 g',
      'strIngredient2': 'Mustard oil',
      'strMeasure2': '3 tbsp',
      'strIngredient3': 'Fenugreek seeds (methi)',
      'strMeasure3': '1 tsp',
      'strIngredient4': 'Ginger-garlic paste',
      'strMeasure4': '2 tbsp',
      'strIngredient5': 'Sichuan pepper (timur)',
      'strMeasure5': '1 tsp',
      'strIngredient6': 'Red chili powder',
      'strMeasure6': '1.5 tsp',
      'strIngredient7': 'Turmeric powder',
      'strMeasure7': '1/2 tsp',
      'strIngredient8': 'Spring onions, chopped',
      'strMeasure8': '1/2 cup',
    },
    {
      'idMeal': 'np_103',
      'strMeal': 'Chatamari (Newari Rice Crepe)',
      'strCategory': 'Newari Cuisine',
      'strArea': 'Nepali (Kathmandu Valley)',
      'strMealThumb':
          'https://www.themealdb.com/images/media/meals/1548772327.jpg',
      'strInstructions':
          '1. Whisk rice flour, water, and a pinch of salt into a thin, pourable batter.\n'
          '2. Ladle batter onto a lightly oiled non-stick pan and swirl into a thin round crepe.\n'
          '3. Top immediately with spiced minced meat, finely chopped onions, tomatoes, green chilies, and cilantro.\n'
          '4. Crack an egg on top if desired, cover with a lid, and cook on low heat for 4–5 minutes until crisp underneath.',
      'strIngredient1': 'Rice flour',
      'strMeasure1': '1.5 cups',
      'strIngredient2': 'Water',
      'strMeasure2': '1.75 cups',
      'strIngredient3': 'Spiced minced chicken or buff',
      'strMeasure3': '150 g',
      'strIngredient4': 'Red onion, finely diced',
      'strMeasure4': '1 medium',
      'strIngredient5': 'Tomato, finely diced',
      'strMeasure5': '1 medium',
      'strIngredient6': 'Fresh cilantro',
      'strMeasure6': '3 tbsp',
      'strIngredient7': 'Egg',
      'strMeasure7': '1 whole',
    },

    // --- SHERPA CUISINE ---
    {
      'idMeal': 'np_201',
      'strMeal': 'Shakpa (Traditional Sherpa Stew)',
      'strCategory': 'Sherpa Cuisine',
      'strArea': 'Nepali (Solukhumbu)',
      'strMealThumb':
          'https://www.themealdb.com/images/media/meals/sytuqu1511553755.jpg',
      'strInstructions':
          '1. Knead wheat flour with water into a firm dough, rest 20 minutes, roll thin, and pinch off bite-sized flat squares.\n'
          '2. Sear diced lamb or chicken with garlic, ginger, and turmeric in a heavy pot.\n'
          '3. Add cubed potatoes, radish (mula), carrots, and rich broth; simmer for 20 minutes.\n'
          '4. Drop hand-pinched dough pieces into the simmering stew, cook 8 minutes until tender, and finish with green onions.',
      'strIngredient1': 'Diced lamb or chicken',
      'strMeasure1': '400 g',
      'strIngredient2': 'Whole wheat flour',
      'strMeasure2': '1.5 cups',
      'strIngredient3': 'Potatoes, cubed',
      'strMeasure3': '2 medium',
      'strIngredient4': 'White radish (mula), sliced',
      'strMeasure4': '1 cup',
      'strIngredient5': 'Carrots, sliced',
      'strMeasure5': '1 cup',
      'strIngredient6': 'Garlic cloves, crushed',
      'strMeasure6': '4 cloves',
      'strIngredient7': 'Meat or vegetable stock',
      'strMeasure7': '5 cups',
    },
    {
      'idMeal': 'np_202',
      'strMeal': 'Rildok (Pounded Potato Soup)',
      'strCategory': 'Sherpa Cuisine',
      'strArea': 'Nepali (Solukhumbu)',
      'strMealThumb':
          'https://www.themealdb.com/images/media/meals/xxpqsy1511452222.jpg',
      'strInstructions':
          '1. Boil starchy Himalayan potatoes until completely tender, peel, and pound until elastic and smooth.\n'
          '2. Roll the sticky potato paste into small bite-sized balls.\n'
          '3. Prepare a fragrant broth by sautéing garlic, ginger, scallions, and timur in butter, then adding stock.\n'
          '4. Gently simmer the potato dumplings in the hot soup for 5 minutes and serve with chili-garlic paste.',
      'strIngredient1': 'Boiled potatoes',
      'strMeasure1': '600 g',
      'strIngredient2': 'Butter or ghee',
      'strMeasure2': '2 tbsp',
      'strIngredient3': 'Garlic, minced',
      'strMeasure3': '4 cloves',
      'strIngredient4': 'Sichuan pepper (timur)',
      'strMeasure4': '1/2 tsp',
      'strIngredient5': 'Vegetable or bone broth',
      'strMeasure5': '4 cups',
      'strIngredient6': 'Spring onions',
      'strMeasure6': '1/3 cup',
    },

    // --- GURUNG CUISINE ---
    {
      'idMeal': 'np_301',
      'strMeal': 'Sel Roti (Crispy Ring Rice Bread)',
      'strCategory': 'Gurung Cuisine',
      'strArea': 'Nepali (Gandaki Hills)',
      'strMealThumb':
          'https://www.themealdb.com/images/media/meals/wxywrq1468235067.jpg',
      'strInstructions':
          '1. Soak short-grain rice for 4 hours, drain, and grind with sugar, ghee, mashed ripe banana, and cardamom into a thick batter.\n'
          '2. Rest the batter for 1 hour.\n'
          '3. Heat oil or ghee in a wide kadhai and pour batter in a continuous circular ring motion.\n'
          '4. Fry until golden brown on both sides, drain on paper towels, and enjoy warm or with spicy potato achar.',
      'strIngredient1': 'Soaked rice (ground)',
      'strMeasure1': '2 cups',
      'strIngredient2': 'Sugar',
      'strMeasure2': '1/2 cup',
      'strIngredient3': 'Melted ghee',
      'strMeasure3': '3 tbsp',
      'strIngredient4': 'Ripe banana (mashed)',
      'strMeasure4': '1/2 small',
      'strIngredient5': 'Cardamom & clove powder',
      'strMeasure5': '1/2 tsp',
      'strIngredient6': 'Oil for deep frying',
      'strMeasure6': '2 cups',
    },
    {
      'idMeal': 'np_302',
      'strMeal': 'Batuk (Crispy Black Lentil Fritters)',
      'strCategory': 'Gurung Cuisine',
      'strArea': 'Nepali (Gandaki & Magar-Gurung Hills)',
      'strMealThumb':
          'https://www.themealdb.com/images/media/meals/qptpvt1487339892.jpg',
      'strInstructions':
          '1. Soak split black lentils (maas ko dal) overnight, rinse skins, and grind with minimal water into a fluffy paste.\n'
          '2. Mix in minced ginger, garlic, turmeric, asafoetida (hing), cumin, and salt.\n'
          '3. Wet your palm, flatten a portion of batter into a disc, and poke a hole in the center.\n'
          '4. Deep-fry over medium heat until crisp outside and airy inside.',
      'strIngredient1': 'Black lentils (maas ko dal)',
      'strMeasure1': '1.5 cups',
      'strIngredient2': 'Ginger paste',
      'strMeasure2': '1 tbsp',
      'strIngredient3': 'Garlic paste',
      'strMeasure3': '1 tsp',
      'strIngredient4': 'Turmeric powder',
      'strMeasure4': '1/2 tsp',
      'strIngredient5': 'Cumin powder',
      'strMeasure5': '1 tsp',
      'strIngredient6': 'Salt',
      'strMeasure6': '1 tsp',
    },

    // --- MAITHILI CUISINE ---
    {
      'idMeal': 'np_401',
      'strMeal': 'Bagiya (Steamed Rice Flour Lentil Dumplings)',
      'strCategory': 'Maithili Cuisine',
      'strArea': 'Nepali (Mithila / Terai)',
      'strMealThumb':
          'https://www.themealdb.com/images/media/meals/1529444830.jpg',
      'strInstructions':
          '1. Boil water with a pinch of salt and stir in rice flour to form a soft, warm dough.\n'
          '2. Cook soaked chana dal with cumin, turmeric, ginger, green chilies, and salt until dry and mashable.\n'
          '3. Shape dough into crescent pockets, stuff with spiced lentil filling, and seal the edges tightly.\n'
          '4. Steam for 15 minutes until firm and serve with coriander-tomato chutney.',
      'strIngredient1': 'Rice flour',
      'strMeasure1': '2 cups',
      'strIngredient2': 'Split chickpeas (chana dal)',
      'strMeasure2': '1 cup',
      'strIngredient3': 'Cumin seeds',
      'strMeasure3': '1 tsp',
      'strIngredient4': 'Green chilies, minced',
      'strMeasure4': '2 pieces',
      'strIngredient5': 'Turmeric powder',
      'strMeasure5': '1/2 tsp',
      'strIngredient6': 'Salt',
      'strMeasure6': '1 tsp',
    },
    {
      'idMeal': 'np_402',
      'strMeal': 'Taruwa (Crispy Spiced Vegetable Fritters)',
      'strCategory': 'Maithili Cuisine',
      'strArea': 'Nepali (Mithila / Terai)',
      'strMealThumb':
          'https://www.themealdb.com/images/media/meals/ustsqw1468250014.jpg',
      'strInstructions':
          '1. Slice potatoes, eggplant, and cauliflower florets thinly.\n'
          '2. Whisk rice flour, chickpea flour (besan), turmeric, red chili powder, ajwain, and water into a smooth coating batter.\n'
          '3. Dip vegetable slices into the batter and shallow- or deep-fry in mustard oil until golden and crunchy.\n'
          '4. Serve hot alongside steamed rice, dal, and mango pickle.',
      'strIngredient1': 'Potato & eggplant slices',
      'strMeasure1': '300 g',
      'strIngredient2': 'Rice flour',
      'strMeasure2': '1/2 cup',
      'strIngredient3': 'Chickpea flour (besan)',
      'strMeasure3': '1/2 cup',
      'strIngredient4': 'Carom seeds (ajwain)',
      'strMeasure4': '1/2 tsp',
      'strIngredient5': 'Turmeric & red chili powder',
      'strMeasure5': '1 tsp',
      'strIngredient6': 'Mustard oil for frying',
      'strMeasure6': '1 cup',
    },

    // --- THAKALI CUISINE ---
    {
      'idMeal': 'np_501',
      'strMeal': 'Thakali Dal Bhat with Jimbu & Gundruk',
      'strCategory': 'Thakali Cuisine',
      'strArea': 'Nepali (Mustang)',
      'strMealThumb':
          'https://www.themealdb.com/images/media/meals/wuxrtu1483564410.jpg',
      'strInstructions':
          '1. Pressure-cook black lentils (kalo dal) with turmeric, salt, and water until creamy.\n'
          '2. Heat ghee in a small ladle, sizzle dried Himalayan herb (jimbu) and garlic slices, and pour over the dal.\n'
          '3. Rehydrate fermented leafy greens (gundruk), sauté with onions, tomatoes, chili, and timur for a tangy side.\n'
          '4. Serve together on a brass thali with steamed rice, sautéed greens (saag), and tomato-sesame achar.',
      'strIngredient1': 'Black lentils (kalo dal)',
      'strMeasure1': '1 cup',
      'strIngredient2': 'Dried jimbu herb',
      'strMeasure2': '1 tbsp',
      'strIngredient3': 'Pure ghee',
      'strMeasure3': '2 tbsp',
      'strIngredient4': 'Fermented gundruk greens',
      'strMeasure4': '1/2 cup',
      'strIngredient5': 'Steamed rice',
      'strMeasure5': '2 cups',
      'strIngredient6': 'Tomato & roasted sesame seeds',
      'strMeasure6': '1 cup',
    },

    // --- HIMALAYAN CLASSICS ---
    {
      'idMeal': 'np_601',
      'strMeal': 'Himalayan Chicken Thukpa (Noodle Soup)',
      'strCategory': 'Himalayan Classics',
      'strArea': 'Nepali (Himalayan Region)',
      'strMealThumb':
          'https://www.themealdb.com/images/media/meals/1529446352.jpg',
      'strInstructions':
          '1. Sauté sliced onions, garlic, ginger, and diced tomatoes with cumin, turmeric, and timur.\n'
          '2. Add shredded chicken, cabbage, carrots, and chicken stock; simmer for 12 minutes.\n'
          '3. Boil wheat noodles separately, rinse briefly, and divide into deep bowls.\n'
          '4. Ladle boiling spiced soup and vegetables over the noodles; garnish with cilantro and fresh lime.',
      'strIngredient1': 'Wheat noodles',
      'strMeasure1': '250 g',
      'strIngredient2': 'Shredded chicken breast',
      'strMeasure2': '250 g',
      'strIngredient3': 'Shredded cabbage & carrots',
      'strMeasure3': '1.5 cups',
      'strIngredient4': 'Chicken broth',
      'strMeasure4': '5 cups',
      'strIngredient5': 'Ginger & garlic, minced',
      'strMeasure5': '2 tbsp',
      'strIngredient6': 'Sichuan pepper (timur) & cumin',
      'strMeasure6': '1 tsp',
      'strIngredient7': 'Fresh lime & cilantro',
      'strMeasure7': '2 tbsp',
    },
    {
      'idMeal': 'np_602',
      'strMeal': 'Steamed Himalayan Veg Momo with Sesame Achar',
      'strCategory': 'Himalayan Classics',
      'strArea': 'Nepali (Himalayan Region)',
      'strMealThumb':
          'https://www.themealdb.com/images/media/meals/1525876468.jpg',
      'strInstructions':
          '1. Knead all-purpose flour with water into a smooth dough and rest for 30 minutes.\n'
          '2. Combine finely minced cabbage, carrots, onions, garlic, ginger, cilantro, melted butter, and momo masala.\n'
          '3. Roll thin circular wrappers, place a spoonful of filling in each, and pleat closed.\n'
          '4. Steam for 10–12 minutes and serve with roasted tomato-sesame-timur achar.',
      'strIngredient1': 'All-purpose flour',
      'strMeasure1': '2 cups',
      'strIngredient2': 'Finely minced cabbage & onion',
      'strMeasure2': '2 cups',
      'strIngredient3': 'Ginger & garlic paste',
      'strMeasure3': '1.5 tbsp',
      'strIngredient4': 'Melted butter or oil',
      'strMeasure4': '2 tbsp',
      'strIngredient5': 'Cumin & coriander powder',
      'strMeasure5': '1.5 tsp',
      'strIngredient6': 'Roasted tomatoes & sesame (for achar)',
      'strMeasure6': '1 cup',
    },
  ];
}
