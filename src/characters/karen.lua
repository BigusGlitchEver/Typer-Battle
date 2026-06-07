-- Character: Karen of Doom
return {
  name    = "Karen of Doom",
  face    = ">:((",
  tagline = "She needs to speak to your manager. Now.",

  moves = {
    light = {
      label  = "Initial Complaint",
      damage = 8,
      pool = {
        "rude", "wrong", "unacceptable", "excuse", "manager", "now",
        "appalling", "shocked", "outraged", "never", "disgusting", "appalled",
        "demand", "refund", "policy", "speak", "report", "note", "file", "flag",
      },
      popups = {
        "COMPLAINT FILED!", "REPORTED!", "OUTRAGEOUS!", "I'M SHOCKED!",
        "NOTED!", "ESCALATED!", "UNACCEPTABLE!", "MANAGER NOW!",
      },
    },

    medium = {
      label  = "Formal Grievance",
      damage = 20,
      pool = {
        "i need to speak to your manager", "this is completely unacceptable",
        "i am a loyal customer you know", "i will be leaving a bad review",
        "do you know who my husband is", "i demand a full refund immediately",
        "this is not what i ordered at all", "i have been coming here for years",
        "i want your employee id number", "let me talk to someone competent",
        "this is going on social media tonight", "i have never been treated like this",
        "i am calling corporate right now", "get me your supervisor this instant",
        "this violates your own store policy", "i specifically asked for no onions",
        "i will not be paying for this meal", "this is absolutely ridiculous honestly",
        "i want to file a formal complaint", "other locations do not treat me like this",
      },
      popups = {
        "ESCALATED!!", "MANAGER CALLED!!", "REVIEW POSTED!!", "CORPORATE NOTIFIED!!",
        "REFUND DEMANDED!!", "POLICY VIOLATION!!", "HR COMPLAINT!!",
      },
    },

    strong = {
      label       = "The Manager Summoning",
      base_damage = 20,
      max_phrases = 6,
      pool = {
        "i have been a customer here since before you were born",
        "your manager is going to hear every word of this conversation",
        "i have already drafted the email to corporate about you",
        "this level of service is absolutely beyond comprehension to me",
        "i spent forty five minutes on hold for this treatment",
        "my friend margaret had the exact same problem last tuesday",
        "i am documenting this entire interaction on my phone right now",
        "you should know that i have a very large facebook following",
        "i am going to need a written apology by end of business today",
        "this store used to have standards and now look at it",
        "i do not think you understand how serious this situation is",
        "my lawyer is literally on speed dial i want you to know that",
        "the better business bureau will be hearing about all of this",
        "i raised three children and none of them act like you do",
        "i specifically checked the website before coming here today",
        "your competitor across town would never treat me this way",
        "i want a gift card and an apology and i want them now",
        "this has ruined my entire afternoon and possibly my week",
        "i am shaking i am literally shaking right now look at me",
        "the regional manager and i went to the same pilates class",
      },
      popups = {
        "MANAGER SUMMONED!!", "CORPORATE DESTROYED!!", "REVIEW BOMB!!",
        "LAWSUIT FILED!!", "PILATES POWER!!", "FACEBOOK POST!!",
        "REGIONAL ESCALATION!!", "THE COMPLAINT HEARD ROUND THE WORLD!!",
      },
    },
  },
}
