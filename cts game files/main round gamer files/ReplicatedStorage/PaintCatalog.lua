-- Script path: game:GetService("ReplicatedStorage").PaintCatalog
-- Decompile time: 10.49 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GarageCatalog = require(ReplicatedStorage:WaitForChild("GarageCatalog"))
local u11 = {
    colours = {
        {name = "Black Aegis Red", free = false, shown = true, rgb = {0.847059, 0.156863, 0.356863}},
        {name = "Buff (yellowish brown)", free = true, shown = true, rgb = {0.831373, 0.737255, 0.6}},
        {name = "Floopy Paw Brown", free = true, shown = true, rgb = {0.619608, 0.592157, 0.498039}},
        {name = "Fossil", free = false, shown = true, rgb = {0.623529, 0.631373, 0.67451}},
        {name = "Grigio-Verde scuro", free = true, shown = true, rgb = {0.313726, 0.45098, 0.462745}},
        {name = "Hot Pink", free = false, shown = true, rgb = {1, 0, 0.74902}},
        {name = "Jungle Green", free = true, shown = true, rgb = {0.356863, 0.458824, 0.435294}},
        {name = "Matte White", free = true, shown = true, rgb = {1, 1, 1}},
        {name = "Olive Drab", free = true, shown = true, rgb = {0.4, 0.478431, 0.352941}},
        {name = "Pine Cone", free = true, shown = true, rgb = {0.423529, 0.345098, 0.294118}},
        {name = "Red Brown", free = true, shown = true, rgb = {0.560784, 0.282353, 0.239216}},
        {name = "Red Pink", free = false, shown = true, rgb = {0.807843, 0.494118, 0.545098}},
        {
            name = "Russian Modern Green",
            free = true,
            shown = true,
            rgb = {0.396078, 0.427451, 0.392157},
        },
        {name = "Sand Green", free = true, shown = true, rgb = {0.470588, 0.564706, 0.509804}},
        {name = "Sand Red", free = false, shown = true, rgb = {0.533333, 0.439216, 0.494118}},
        {name = "Slime Green", free = true, shown = true, rgb = {0.313726, 0.427451, 0.329412}},
        {name = "Steel Gray", free = true, shown = true, rgb = {0.447059, 0.435294, 0.439216}},
        {name = "Afrotown Blue", free = false, shown = false, rgb = {0, 0.588235, 1}},
        {name = "Black", free = false, shown = false, rgb = {0.215686, 0.215686, 0.239216}},
        {name = "Bright Red", free = false, shown = false, rgb = {1, 0, 0.015686}},
        {name = "Gun Metal", free = true, shown = false, rgb = {0.54902, 0.537255, 0.447059}},
        {name = "Lime Green", free = false, shown = false, rgb = {0, 1, 0}},
        {name = "Metallic Orange", free = false, shown = false, rgb = {0.937255, 0.466667, 0.003922}},
        {name = "New Yeller", free = false, shown = false, rgb = {0.811765, 0.701961, 0.145098}},
        {name = "Pastel Pink", free = false, shown = false, rgb = {0.972549, 0.784314, 0.862745}},
        {name = "Sand Blue", free = false, shown = false, rgb = {0.454902, 0.52549, 0.615686}},
        {name = "Soviet Green", free = false, shown = false, rgb = {0.360784, 0.403922, 0.286275}},
        {name = "Tanzanite", free = false, shown = false, rgb = {0.309804, 0.286275, 0.65098}},
        {name = "Violet", free = false, shown = false, rgb = {0.411765, 0.415686, 0.584314}},
    },
    camos = {
        ["Alpha Camo"] = "rbxassetid://12363434758",
        ["Ambush Camo"] = "rbxassetid://79444266410964",
        ["Berlin Camo"] = "rbxassetid://12363357228",
        ["British Camo"] = "rbxassetid://12358307095",
        ["British Camo 2"] = "rbxassetid://12358390985",
        ["British NATO"] = "rbxassetid://13187738518",
        ["Bunny Camo"] = "rbxassetid://82195829217759",
        ["Candy Camo"] = "rbxassetid://15716874532",
        ["Checker Camo"] = "rbxassetid://13790960469",
        ["Cheese Camo"] = "rbxassetid://12214610960",
        ["Dazzle Camo"] = "rbxassetid://17377394743",
        ["Geometric Camo"] = "rbxassetid://12344528046",
        ["German Camo"] = "rbxassetid://12344982059",
        ["Gold Camo"] = "rbxassetid://17368776908",
        ["Greek Camo"] = "rbxassetid://12390528604",
        Hi = "rbxassetid://269697644",
        ["Inconspicuous Camo"] = "rbxassetid://13187055243",
        ["JGSDF Camo"] = "rbxassetid://137323615198115",
        ["Jagged Camo"] = "rbxassetid://12344800487",
        ["Japanese Camo"] = "rbxassetid://12390438375",
        ["Lunar Republic Parade Camo"] = "rbxassetid://16846963797",
        ["M90 Splinter Camo"] = "rbxassetid://130666181916252",
        ["Multi Camo"] = "rbxassetid://12344598978",
        ["NATO Camo"] = "rbxassetid://12206979615",
        ["NATO Tricolor Camo"] = "rbxassetid://135846222526874",
        ["No Camo"] = "rbxassetid://11703889803",
        ["Pasta Camo"] = "rbxassetid://12358481221",
        ["Polka Dot Camo"] = "rbxassetid://12344911750",
        ["Potato Camo"] = "rbxassetid://13187063099",
        ["Shiny Camo"] = "rbxassetid://13258649819",
        ["Snake Camo"] = "rbxassetid://12344623645",
        ["Spooky Camo"] = "rbxassetid://14931541148",
        ["Stepped Camo"] = "rbxassetid://17377230228",
        ["Studs Camo"] = "rbxassetid://14663229942",
        ["TANMK CAMO"] = "rbxassetid://13236265038",
        ["Tanmk Rolled Texture"] = "rbxassetid://121636390519787",
        ["Three Tone Digital Camo"] = "rbxassetid://112433216083028",
        ["Tricolor Camo"] = "rbxassetid://72891951580049",
        ["Two Tone Camo"] = "rbxassetid://13216467847",
        ["USA Camo"] = "rbxassetid://936775406",
        ["Ukraine Camo"] = "rbxassetid://18996794638",
        ["Urban Camo"] = "rbxassetid://12206725677",
        ["WWII Camo"] = "rbxassetid://12358397821",
        ["Zimmerit Camo"] = "rbxassetid://119314332837224",
        sigma = "rbxassetid://119838986690368",
        ["Blood Moon Camo"] = "rbxassetid://140350560567159",
        ["Bonefield Camo"] = "rbxassetid://114942694188604",
        ["Candy Stripe Camo"] = "rbxassetid://127928667258416",
        ["Pumpkin Camo"] = "rbxassetid://83396413059588",
        ["Spectral Camo"] = "rbxassetid://119645172068680",
        ["Witch Brew Camo"] = "rbxassetid://114974634935097",
    },
    presets = {SandGreen = {0.470588, 0.564706, 0.509804}, Tan = {0.831373, 0.737255, 0.6}, White = {1, 1, 1}},
}
local u223 = {}

for i, j in u11.colours do
    u223[j.name] = j
end

function u11.colour(a1) -- Line: 105; upvalues: GarageCatalog (val), u223 (val)
    local v1 = GarageCatalog.paint(a1)

    if v1 and v1.rgb then
        return {name = v1.name, rgb = v1.rgb, free = not v1.lock}
    end

    return not (typeof(a1) ~= "string") and u223[a1] or nil
end

function u11.owns(a1, a2) -- Line: 113; upvalues: u11 (val)
    local v1 = u11.colour(a2)

    if not v1 then
        return false
    end

    if v1.free then
        return true
    end

    local inventory = false

    if typeof(a1) == "table" then
        inventory = a1.inventory
    end

    local misctbl = inventory and inventory.misctbl and inventory.misctbl.misc1
    local v2 = false

    if typeof(misctbl) == "table" then
        v2 = table.find(misctbl, a2) ~= nil
    end

    return v2
end

function u11.camoImage(a1) -- Line: 126; upvalues: GarageCatalog (val), u11 (val)
    local v1 = GarageCatalog.paint(a1)
    return not (typeof(a1) ~= "string") and u11.camos[a1] or v1 and v1.image or ""
end

function u11.camoLabel(a1) -- Line: 131
    if typeof(a1) ~= "string" then
        return ""
    end

    if a1 == "No Camo" then
        return a1
    end

    local v1 = ((a1:gsub("[Cc][Aa][Mm][Oo]", "")):gsub("%s+", " ")):match("^%s*(.-)%s*$")

    return not (v1 == "") and v1 or a1
end

return u11