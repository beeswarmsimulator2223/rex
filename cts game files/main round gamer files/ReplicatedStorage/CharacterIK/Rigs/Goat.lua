-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Rigs.Goat
-- Decompile time: 1.70 ms

local new = Vector3.new
return {
    Name = "Goat",
    Root = "Torso_Control",
    KneeOut = -5,
    ArmDown = 68,
    LegLength = 2.5231,
    AnkleHeight = 0.274,
    HeadLever = 2.3,
    HeadTop = 0.95,
    GaitStyle = "Feminine",
    Face = "GoatFace",
    Body = {
        pelvis = "spine",
        spine1 = "spine.001",
        spine2 = "spine.002",
        chest = "spine.003",
        upperChest = "spine.004",
        neck = "spine.005",
        head = "spine.006",
    },
    Legs = {
        L = {thigh = "thigh.L", shin = "shin.L", foot = "foot.L", toe = "toe.L"},
        R = {thigh = "thigh.R", shin = "shin.R", foot = "foot.R", toe = "toe.R"},
    },
    Arms = {
        L = {shoulder = "shoulder.L", upper = "upper_arm.L", fore = "forearm.L", hand = "hand.L"},
        R = {shoulder = "shoulder.R", upper = "upper_arm.R", fore = "forearm.R", hand = "hand.R"},
    },
    SoleNormal = {
        L = Vector3.new(0.1582999974489212, 0.9872999787330627, 0.01140000019222498),
        R = Vector3.new(-0.1582999974489212, 0.9872999787330627, 0.01140000019222498),
    },
    Foot = {heel = 0.275, toe = 0.507, width = 0.498},
    Eyes = {
        L = "Eye.L",
        R = "Eye.R",
        Out = 0.0357,
        In = 0.00714,
        UpDown = 0.01785,
    },
    FaceKeys = {
        Blink = {"LeftBlink", "RightBlink"},
        Stare = {EyebrowShape = 0.8},
        Anger = {EyebrowShape = 1, BrowAngry = 1},
        Fear = {IrisSmall = 1},
    },
}