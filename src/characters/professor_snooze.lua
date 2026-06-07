-- Character: Professor Snooze
return {
  name    = "Professor Snooze",
  face    = "(-_-)",
  tagline = "Tenured. Tired. Technically dangerous.",

  moves = {
    light = {
      label  = "Dismissal",
      damage = 8,
      pool = {
        "ugh", "no", "wrong", "fail", "sit", "shh", "next", "out",
        "leave", "boring", "nope", "stop", "bad", "hmm", "tsk",
        "dull", "weak", "meh", "fine", "sure",
      },
      popups = {
        "DISMISSED!", "FAILING GRADE!", "SEE ME AFTER CLASS!", "INCORRECT!",
        "THAT'S A D MINUS!", "BORING!", "REMEDIAL!", "NEXT!",
      },
    },

    medium = {
      label  = "Passive Aggressive Citation",
      damage = 20,
      pool = {
        "this was covered in week one", "did you even do the reading",
        "i have a phd you know", "that is factually incorrect sit down",
        "my thesis disproves your existence", "per my previous lecture",
        "as i said four times already", "the syllabus clearly states otherwise",
        "you would know this if you attended", "i am disappointed but not surprised",
        "this will be on the exam by the way", "office hours are for emergencies only",
        "that argument lacks any citations", "i napped through better attacks than that",
        "your effort is noted and insufficient", "technically speaking you are wrong",
        "i have published thirteen papers on why not", "the peer review rejects your move",
        "according to my research you lose", "i am going back to sleep after this",
      },
      popups = {
        "CITED!", "PEER REVIEWED!", "INCORRECT!", "D MINUS!", "DISPROVEN!",
        "FOOTNOTED!", "OFFICE HOURS!", "THE SYLLABUS SAYS NO!",
      },
    },

    strong = {
      label       = "The Unsolicited Lecture",
      base_damage = 20,
      max_phrases = 6,
      pool = {
        "let me explain why you are fundamentally wrong",
        "this reminds me of a paper i wrote in nineteen ninety four",
        "if you had simply attended my lecture you would know this",
        "the scholarly consensus is that you are losing badly",
        "i once gave this same talk for three hours with no breaks",
        "your technique has zero peer reviewed support whatsoever",
        "per my email which you clearly did not read last tuesday",
        "i am going to need you to cite your sources immediately",
        "this is exactly what i warned about in chapter seven",
        "the data strongly suggests you should stop fighting now",
        "i have been in this field longer than you have been alive",
        "that move was debunked at the nineteen eighty nine symposium",
        "my graduate students fight better than this honestly",
        "i will be writing this up as a case study in failure",
        "statistically speaking your odds are not good right now",
        "i have a grant to study exactly why you are losing",
        "this outcome was predicted in my two thousand and six paper",
        "your methodology is flawed and your form is also bad",
        "i would fail you but you are already failing yourself",
        "in conclusion and this will be on the exam you lose",
      },
      popups = {
        "LECTURED TO DEATH!", "PEER PRESSURE!!", "CITED AND DESTROYED!!",
        "PUBLISHED!!", "OFFICE HOURS CANCELLED!!", "TENURE STRIKE!!",
        "THE DISSERTATION!!", "ACADEMIC OBLITERATION!!",
      },
    },
  },
}
