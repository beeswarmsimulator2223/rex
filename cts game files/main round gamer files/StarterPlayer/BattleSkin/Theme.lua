-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.BattleSkin.Theme
-- Decompile time: 2.33 ms

local v1 = {
    attribute = "garage_redesign",
    panel = Color3.fromRGB(10, 10, 10),
    base = Color3.fromRGB(15, 15, 15),
    tile = Color3.fromRGB(25, 25, 25),
    raised = Color3.fromRGB(40, 40, 40),
    raisedHover = Color3.fromRGB(52, 52, 52),
    raisedPress = Color3.fromRGB(30, 30, 30),
    line = Color3.fromRGB(35, 35, 35),
    accent = Color3.fromRGB(189, 203, 255),
    second = Color3.fromRGB(125, 135, 168),
    go = Color3.fromRGB(74, 80, 100),
    text = Color3.fromRGB(255, 255, 255),
    text2 = Color3.fromRGB(200, 200, 200),
    hint = Color3.fromRGB(128, 128, 128),
    off = Color3.fromRGB(35, 35, 35),
    danger = Color3.fromRGB(168, 110, 110),
    black = Color3.fromRGB(0, 0, 0),
    ink = Color3.fromRGB(10, 10, 10),
    glass = 0.12,
    margin = 8,
    bottomRest = UDim2.new(0, 0, 1, 0),
    opacityKey = "GarageUIOpacity",
    scaleKey = "GarageUIScale",
    opacity = 0.5,
    minOpacity = 0.2,
    minScale = 0.5,
    maxScale = 1.5,
    referenceHeight = 1080,
    edgeMin = 0.1,
    edgeMax = 0.35,
    edgeHover = 0.18,
    lipShare = 0.05,
    lipMax = 3,
    lipAlpha = 0.3,
    bevelBoost = 0.08,
    shadeAlpha = 0.55,
    bevel = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.45, 0.7),
        (NumberSequenceKeypoint.new(1, 1)),
    }),
    recess = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.55, 0.7),
        (NumberSequenceKeypoint.new(1, 0)),
    }),
    sheen = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0.45, 0.45, 0.45)),
    sheenSoft = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0.72, 0.72, 0.72)),
    sheenAngle = 72,
    shadowTransparency = 0.5,
    shadowBlur = UDim.new(0, 20),
    family = "rbxasset://fonts/families/GothamSSm.json",
}
v1.bold = Font.new(v1.family, Enum.FontWeight.Bold)
v1.medium = Font.new(v1.family, Enum.FontWeight.Medium)
v1.italic = Font.new(v1.family, Enum.FontWeight.Bold, Enum.FontStyle.Italic)
v1.dots = "rbxassetid://78091330615237"

return v1