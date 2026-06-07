-- Character: Cookie Monster Jr.
-- Self-contained data only. Pools are lowercase (they get typed); popups are
-- display-only. light -> LIGHT attack, medium -> BLOCK pool + BOMB popups,
-- strong -> STRONG attack (see src/characters/CharacterData.lua for the wiring).
return {
  name    = "Cookie Monster Jr.",
  face    = "(^o^)",
  tagline = "Emotionally complex. Mostly about cookies.",

  moves = {
    light = {
      label  = "Snack Attack",
      damage = 8,
      pool = {
        "nom", "bite", "lick", "grab", "munch", "bop", "yum", "yoink",
        "chomp", "bonk", "boop", "nip", "poke", "swat", "bap", "smush",
        "flick", "zap", "thwap", "slurp",
      },
      popups = {
        "NOM!", "RUDE!", "BOP!", "HEY!", "BOOPED!", "GOT EM!",
        "THWAP!", "SNACKED ON!", "YOINK!", "ZAP!",
      },
    },

    medium = {
      label  = "Cookie Tantrum",
      damage = 20,
      pool = {
        "give me the cookie", "that was mine actually", "i want a snack",
        "this is not okay", "i saw that first", "hand it over now",
        "do not touch my food", "i am very upset right now",
        "that cookie had a name", "you owe me a biscuit",
        "i was saving that", "excuse me that is mine",
        "i will remember this", "unacceptable snack behavior",
        "this means war crumbs", "i demand cookie restitution",
        "my snack my rules", "you broke the cookie treaty",
        "the jar is empty and so am i", "i am filing a complaint",
      },
      popups = {
        "TANTRUM!!", "COOKIE CRIME!", "UNACCEPTABLE!", "SNACK VIOLATED!",
        "YOU MONSTER!", "THE AUDACITY!", "CRIMINAL!", "BISCUIT BETRAYAL!",
      },
    },

    strong = {
      label       = "The Great Hunger",
      base_damage = 20,
      max_phrases = 6,
      pool = {
        "the cookies were not enough", "i will consume everything you love",
        "give me the whole jar right now", "this is a culinary emergency",
        "no crumb shall survive this encounter", "i eat galaxies for breakfast",
        "you cannot stop the hunger it grows", "my tummy demands cosmic justice",
        "i am the cookie apocalypse itself", "resistance is delicious and futile",
        "the snack has become the snacker tonight", "i have transcended normal hunger",
        "you have angered the dessert gods themselves", "prepare for maximum munching capacity",
        "the biscuit prophecy is real and hungry", "i was born to eat and fight crime",
        "my diet starts tomorrow not today", "every meal is a battle cry to me",
        "the crumbs will remember this dark day", "unlimited cookie power fully activated",
        "i am inevitable and also very hungry", "you shall be thoroughly and completely consumed",
        "this aggression will not stand man", "the pantry weeps at my terrible approach",
      },
      popups = {
        "CONSUMED!!", "CRUMBS!!", "THE PROPHECY!!", "MAXIMUM NOM!!",
        "SNACK RECKONING!!", "DESSERT JUSTICE!!", "UNLIMITED POWER!!", "BY THE COOKIE GODS!!",
      },
    },
  },
}
