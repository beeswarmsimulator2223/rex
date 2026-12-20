-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageConcept.Theme
-- Decompile time: 1.16 ms

local v1 = {
    attribute = "garage_concept_ui",
    accent = Color3.fromRGB(189, 203, 255),
    ink = Color3.fromRGB(13, 12, 25),
    bar = Color3.fromRGB(10, 10, 10),
    tile = Color3.fromRGB(22, 22, 22),
    tileHover = Color3.fromRGB(30, 31, 36),
    tileActive = Color3.fromRGB(27, 29, 36),
    panel = Color3.fromRGB(12, 12, 12),
    panelDeep = Color3.fromRGB(15, 15, 15),
    well = Color3.fromRGB(21, 21, 21),
    line = Color3.fromRGB(38, 38, 38),
    lineStrong = Color3.fromRGB(58, 58, 58),
    lineHeavy = Color3.fromRGB(75, 75, 75),
    text = Color3.fromRGB(255, 255, 255),
    textDim = Color3.fromRGB(200, 200, 200),
    textMute = Color3.fromRGB(154, 154, 154),
    yen = Color3.fromRGB(255, 197, 103),
    quid = Color3.fromRGB(169, 156, 255),
    token = Color3.fromRGB(255, 213, 0),
    good = Color3.fromRGB(170, 255, 147),
    bad = Color3.fromRGB(236, 64, 64),
    due = Color3.fromRGB(236, 107, 107),
    dim = Color3.fromRGB(4, 5, 8),
    rarity = {
        Common = {bar = Color3.fromRGB(200, 200, 200), text = Color3.fromRGB(200, 200, 200)},
        Uncommon = {bar = Color3.fromRGB(36, 167, 117), text = Color3.fromRGB(47, 191, 136)},
        Rare = {bar = Color3.fromRGB(32, 131, 197), text = Color3.fromRGB(58, 154, 224)},
        Epic = {bar = Color3.fromRGB(122, 105, 209), text = Color3.fromRGB(147, 132, 234)},
        Legendary = {bar = Color3.fromRGB(255, 213, 0), text = Color3.fromRGB(255, 213, 0)},
        Mythical = {bar = Color3.fromRGB(234, 46, 46), text = Color3.fromRGB(242, 90, 90)},
    },
    gotham = "rbxasset://fonts/families/GothamSSm.json",
    mono = "rbxasset://fonts/families/Inconsolata.json",
}
v1.bold = Font.new(v1.gotham, Enum.FontWeight.Bold)
v1.heavy = Font.new(v1.gotham, Enum.FontWeight.Heavy)
v1.medium = Font.new(v1.gotham, Enum.FontWeight.Medium)
v1.italic = Font.new(v1.gotham, Enum.FontWeight.Bold, Enum.FontStyle.Italic)
v1.number = Font.new(v1.mono, Enum.FontWeight.Bold)
v1.icons = {
    settings = "rbxassetid://3605022185",
    changelog = "rbxassetid://4370346095",
    dealership = "rbxassetid://106718194411479",
    garage = "rbxassetid://112056186290977",
    rewards = "rbxassetid://75712319828480",
    codes = "rbxassetid://139387567836739",
    shop = "rbxassetid://92212261945410",
    inventory = "rbxassetid://99257099536398",
    customise = "rbxassetid://122198031896049",
    crew = "rbxassetid://4335480896",
    back = "rbxassetid://4370337241",
}
v1.design = Vector2.new(1600, 900)

return v1