-- Character: Gerald
return {
  name    = "Gerald",
  face    = "(o_o)",
  tagline = "Just a guy. Really sorry about all this.",

  moves = {
    light = {
      label  = "Apology",
      damage = 8,
      pool = {
        "sorry", "oops", "my bad", "whoops", "pardon", "yikes", "oof",
        "oh no", "gosh", "dang", "shucks", "shoot", "hmm", "welp",
        "err", "um", "ah", "oh", "ow", "jeez",
      },
      popups = {
        "SORRY!", "MY BAD!", "DIDN'T MEAN TO!", "OOPS!", "PARDON!",
        "THAT WAS AN ACCIDENT!", "GERALD STRIKES!",
      },
    },

    medium = {
      label  = "Lengthy Apology",
      damage = 20,
      pool = {
        "i am really sorry about that", "that was not my intention at all",
        "i hope that did not hurt too much", "please do not be mad at me",
        "i genuinely did not mean to do that", "i feel terrible about this honestly",
        "you seem like a really nice person", "i am not usually like this i swear",
        "my therapist says i need to set limits", "that was probably too much sorry",
        "i want you to know i respect you", "can we please just talk this out",
        "i brought snacks if that helps at all", "i am going through a lot right now",
        "i really did not plan any of this", "sorry again that was a lot wow",
        "i am not even sure why i am here", "this is very out of character for me",
        "i apologize for the inconvenience caused", "we should grab coffee after this",
      },
      popups = {
        "ACCIDENTALLY HIT YOU!", "SO SORRY!", "GERALD REGRETS THIS!",
        "UNINTENTIONAL DAMAGE!", "PLEASE FORGIVE!", "GERALD APOLOGIZES!!",
      },
    },

    strong = {
      label       = "The Full Gerald",
      base_damage = 20,
      max_phrases = 6,
      pool = {
        "i just want you to know i am really very deeply sorry",
        "this whole thing has been a huge misunderstanding from the start",
        "i woke up this morning with absolutely no plans to fight anyone",
        "my mom would be so disappointed if she could see me right now",
        "i have been trying to be more assertive and clearly overshot it",
        "i really think we could resolve this without all the violence",
        "i looked up conflict resolution techniques online just last week",
        "you seem like the kind of person who also did not want to be here",
        "i have a dentist appointment at three and this is stressing me out",
        "whatever i did i am prepared to make a sincere full apology for it",
        "i brought a card actually it is in my pocket i made it myself",
        "my horoscope said today was a good day to be brave and here we are",
        "i am a libra which means i am deeply uncomfortable with conflict",
        "i really thought the sign said pilates not fight club i am so sorry",
        "there has been some kind of terrible clerical error i think honestly",
        "i practiced a speech but i am blanking on it now sorry about that too",
        "my therapist is going to have so much material from today honestly",
        "i voted for diplomacy but apparently this is what we are doing now",
        "i would like to formally request a time out if that is on the table",
        "in conclusion i am gerald i am sorry and i would like to go home now",
      },
      popups = {
        "FULL GERALD ACTIVATED!!", "MAXIMUM APOLOGY!!", "THE SINCEREST REGRETS!!",
        "GERALD GOES OFF!!", "ACCIDENTAL DEVASTATION!!", "SO SORRY FOR YOUR LOSS!!",
        "THE CARD WAS HANDMADE!!", "LIBRA RAGE!!",
      },
    },
  },
}
