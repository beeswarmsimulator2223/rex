-- Script path: game:GetService("StarterGui").spawn.newspawn
-- Decompile time: 464.45 ms

local Text, u925, v1, v2, v3, v4, v5
local v6 = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local TextService = game:GetService("TextService")
local TextChatService = game:GetService("TextChatService")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = v6.LocalPlayer
local u3953 = LocalPlayer:WaitForChild("PlayerGui")

if not game:IsLoaded() then
    game.Loaded:Wait()
end

shared.spawnroomcam = true
RunService:UnbindFromRenderStep("orbitCam")

local Parent = script.Parent
local top = Parent:WaitForChild("top")
local bottom = Parent:WaitForChild("bottom")
local sel = Parent:WaitForChild("sel")
local dock = Parent:WaitForChild("dock")
local side = Parent:WaitForChild("side")
local mapcard = side:WaitForChild("mapcard")
local viewnotif = Parent:WaitForChild("viewnotif")
local vote = Parent:WaitForChild("vote")
sel.Visible = false
dock.Visible = false
local left = top:WaitForChild("left")
local right = top:WaitForChild("right")
local v7 = top:WaitForChild("mid")
local info = right:WaitForChild("info")
local name = v7:WaitForChild("song"):WaitForChild("name")
local v8 = left:WaitForChild("mute")
local txt = v8:WaitForChild("txt")
local v9 = v7:WaitForChild("GameStart")
local status = v9:WaitForChild("status")
local info_2 = v9:WaitForChild("info")
local u4104 = v7:WaitForChild("timer")
local u4074 = right:FindFirstChild("ResponsiveScale")
local status_2 = u4104:WaitForChild("status")
local spectate = mapcard:WaitForChild("spectate")
local v10 = left:WaitForChild("vk")
local v11 = side:WaitForChild("return")
local minimap = mapcard:WaitForChild("minimap")
local img = minimap:WaitForChild("img")
local mappreview = mapcard:WaitForChild("mappreview")
local slottext = mappreview:WaitForChild("slottext")
local detail = mappreview:WaitForChild("detail")
local ImageLabel = mappreview:WaitForChild("ImageLabel")
local main = vote:WaitForChild("main")
local v12 = main:WaitForChild("topbar")
local title = v12:WaitForChild("title")
local bar = (v12:WaitForChild("time")):WaitForChild("bar")
local u4187 = ((main:WaitForChild("contents")):WaitForChild("options")):WaitForChild("list")
local template = u4187:WaitForChild("template")
local u4211 = {}
u4211.sel = dock:WaitForChild("camo")
local GameGui = u3953:WaitForChild("GameGui")
local vkf = GameGui:WaitForChild("vkf")
local MapBG = GameGui:WaitForChild("MapBG")
local Notification = require(ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (u3953:WaitForChild("Notifications")):WaitForChild("Notifications")
local SliderModule = require(ReplicatedStorage:WaitForChild("SliderModule"))
local v13 = require(ReplicatedStorage:WaitForChild("crewtbl"))
local SpawnOrbit = require(ReplicatedStorage:WaitForChild("SpawnOrbit"))
local GarageCatalog = require(ReplicatedStorage:WaitForChild("GarageCatalog"))
local Map = workspace:FindFirstChild("Map")
local spawnroom = shared.spawnroom

if not spawnroom then
    spawnroom = workspace:WaitForChild("spawn_room")
end

local tankpreview = spawnroom:WaitForChild("tankpreview")
local previewcam = spawnroom:WaitForChild("previewcam")
shared.spawnroom = spawnroom
local u4285 = spawnroom:WaitForChild("projector"):WaitForChild("SurfaceGui"):WaitForChild("map")
local SlotVP = ReplicatedStorage:WaitForChild("SlotVP")
local SpawnClick = ReplicatedStorage:WaitForChild("SpawnClick")
local ColorC = ReplicatedStorage:WaitForChild("ColorC")
local CamoC = ReplicatedStorage:FindFirstChild("CamoC")
local RequestModels = ReplicatedStorage:WaitForChild("RequestModels")
local Intermission = ReplicatedStorage:WaitForChild("Intermission")
local PreMatchTimer = ReplicatedStorage:WaitForChild("PreMatchTimer")
respawnprompt = ReplicatedStorage:WaitForChild("respawn_prompt")
css = ReplicatedStorage:WaitForChild("css")
other = u3953:WaitForChild("Other")
local v14 = ReplicatedStorage:WaitForChild("Shared")
local v15 = v14:WaitForChild("RemoteEvent")
local RemoteFunction = v14:WaitForChild("RemoteFunction")
local u4325 = Color3.fromRGB(35, 35, 35)
local u4340 = Color3.fromRGB(200, 200, 200)
local u4345 = Color3.fromRGB(255, 97, 100)
local u4350 = {
    {"spawn", "prompt"},
    {"spawn", "picker"},
    {"spawn", "invite"},
    {"GameGui", "newsettings"},
    {"Other", "modifiers"},
}
local u4355 = TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local u4360 = TweenInfo.new(1, Enum.EasingStyle.Linear)
local u4365 = {
    on = false,
    gen = 0,
    delay = 3,
    linger = 1.25,
    poll = 0.1,
}
u4365.move = TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
u4365.size = UDim2.new(0.25, 0, 0.215, 0)
u4365.pos = UDim2.new(0.873, 0, 0.93, 0)
u4365.home = main.Size
u4365.homepos = main.Position
local u4370 = {
    gap = 7,
    side = 5,
    sidegap = 10,
    sidemin = 110,
    sidewant = 150,
    refh = 900,
    k = 1,
    settle = 0.25,
    pan = 0,
    selpos = sel.Position,
    selsize = sel.Size,
    sidepos = side.Position,
    sidesize = side.Size,
    dockpos = dock.Position,
    docksize = dock.Size,
}
u4370.fade = {cover = 0.2, reveal = 0.3, frames = 2, wait = 2}
u4370.room = {w = 1, h = 1, x = 0}
u4370.mini = {
    grow = 1.15,
    pulse = 1.8,
    spread = 0.6,
    fade = 0.6,
    reach = 0.2,
    reachmin = 32,
    drag = 10,
}
u4370.back = Parent:WaitForChild("roomback")
u4370.big = {}

function u4370.inroom() -- Line: 179; upvalues: Parent (val)
    return Parent:GetAttribute("loadoutroom") == true
end

function u4370.seltop() -- Line: 184; upvalues: sel (val)
    local SliderContainer
    local Y = sel.AbsolutePosition.Y

    for k, v in pairs(sel:GetChildren()) do
        SliderContainer = v:FindFirstChild("SliderContainer")

        if SliderContainer then
            Y = math.min(Y, SliderContainer.AbsolutePosition.Y)
        end
    end

    return Y
end

local u4375 = {objective = true}
local u4380 = {"BasePart", "Model", "Folder", "Bone", "DataModelMesh", "Decal", "SurfaceAppearance"}
HARDPOINTS = {
    Missile = true,
    Rocket = true,
    Gun = true,
    Bomb = true,
    Pylon = true,
}
local u4385 = {
    Brightness = 1.79,
    ClockTime = 12.3,
    EnvironmentDiffuseScale = 0.76,
    EnvironmentSpecularScale = 0.006,
    ExposureCompensation = 0,
    GeographicLatitude = 55.701,
    GlobalShadows = true,
    ShadowSoftness = 0.15,
}
u4385.Ambient = Color3.fromRGB(182, 182, 182)
u4385.ColorShift_Bottom = Color3.fromRGB(0, 0, 0)
u4385.ColorShift_Top = Color3.fromRGB(255, 236, 178)
u4385.OutdoorAmbient = Color3.fromRGB(61, 58, 89)
local u4390 = table.clone(u4385)
local u499 = {Density = 0, Offset = 0, Glare = 0, Haze = 0}
local u4395 = u4385
local u4400 = {
    Blur = true,
    DepthOfField = true,
    BlightCC = true,
    BlightBlur = true,
    ThermalBlur = true,
}
local u4405 = {"Density", "Offset", "Glare", "Haze", "Color", "Decay"}
local u4410 = {"Enabled"}
local spawn_atmo = ReplicatedStorage:FindFirstChild("spawn_atmo")

function roomatmoval(a1) -- Line: 247; upvalues: u4395 (ref), u4390 (val), u499 (val), spawn_atmo (val)
    if u4395 == u4390 then
        local v1 = u499[a1]

        if v1 ~= nil then
            return v1
        end

        return if a1 == "Color" then
            Color3.new(0, 0, 0) or 0
        else
            not (a1 ~= "Decay") and Color3.new(0, 0, 0) or 0
    end

    if spawn_atmo and spawn_atmo:IsA("Atmosphere") then
        local success, err = pcall(function() -- Line: 257; upvalues: spawn_atmo (upval), a1 (val)
            return spawn_atmo[a1]
        end)

        if success and err ~= nil then
            return err
        end
    end

    return if a1 == "Color" then
        Color3.new(0, 0, 0) or 0
    else
        not (a1 ~= "Decay") and Color3.new(0, 0, 0) or 0
end

local u4415 = {}
u4415.SandGreen = Color3.new(0.470588, 0.564706, 0.509804)
u4415.Tan = Color3.new(0.831373, 0.737255, 0.6)
u4415.White = Color3.new(1, 1, 1)
local u4420 = {["No Camo"] = true}
local u4425 = {
    ["Blood Moon Camo"] = "rbxassetid://140350560567159",
    ["Bonefield Camo"] = "rbxassetid://114942694188604",
    ["Candy Stripe Camo"] = "rbxassetid://127928667258416",
    ["Pumpkin Camo"] = "rbxassetid://83396413059588",
    ["Spectral Camo"] = "rbxassetid://119645172068680",
    ["Witch Brew Camo"] = "rbxassetid://114974634935097",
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
}

Color3.fromRGB(15, 15, 15)

local u4430 = {map = "MAP VOTING", mode = "MODE VOTING", modifier = "MODIFIER VOTING"}
local u600 = {
    map = {
        ["Advance to Yew Kay"] = "rbxassetid://12175632522",
        Afghantis = "rbxassetid://13179474556",
        ["Arctic Sea"] = "rbxassetid://12175630587",
        ["Fields of Ae"] = "rbxassetid://13065797927",
        Karelia = "rbxassetid://12313806429",
        ["Red Desert"] = "rbxassetid://12175627526",
        ["The Square"] = "rbxassetid://12175625422",
        ["The Square (Full)"] = "rbxassetid://12175625422",
        ["Broken Arrow"] = "rbxassetid://12314665640",
        ["3Fort"] = "rbxassetid://12314666991",
        ["[BASEPLATE]"] = "rbxassetid://12314691309",
        ["Production Line"] = "rbxassetid://12824968885",
        ["The Moon"] = "rbxassetid://13976089288",
        ["Nuclear Winter"] = "rbxassetid://13976088923",
        Sinai = "rbxassetid://15234638432",
        ["Middle East"] = "rbxassetid://15159395384",
        ["Advance to Middle East"] = "rbxassetid://15159395384",
        ["Arctic Base"] = "rbxassetid://16287247078",
        ["Operation Mirage"] = "rbxassetid://78078051348644",
        ["Point Alpha"] = "rbxassetid://87303280338003",
        ["Point Beta"] = "rbxassetid://87303280338003",
        Garage = "rbxassetid://76840115557256",
        ["Business District"] = "rbxassetid://76840115557256",
        ["Red Desert Central"] = "rbxassetid://71873363993085",
        Jungle = "rbxassetid://140265747657819",
        ["Hexagone Est"] = "rbxassetid://73479593567902",
        TEST_MAP = "rbxassetid://12314691309",
        TEST_MAP1 = "rbxassetid://12314691309",
    },
    mode = {
        Battle = "rbxassetid://109582762456142",
        ["Capture The Flag"] = "rbxassetid://109737878192169",
        Domination = "rbxassetid://81300807682061",
        ["Kill Confirmed"] = "rbxassetid://83629524352143",
        ["King Of The Hill"] = "rbxassetid://133831373844238",
        MVP = "rbxassetid://110924479839131",
        Skirmish = "rbxassetid://71620332226738",
        ["Team Deathmatch"] = "rbxassetid://77185535696606",
    },
    modifier = {None = "rbxassetid://81755262847089", LARP = "rbxassetid://124726570134013"},
}
shared.mapimgs = u600.map
local u644 = {}
local v16 = ReplicatedStorage:FindFirstChild("challenge_maps")
local v17 = false
local v18 = nil

if v16 then
    local v19, v20 = pcall(require, v16)
    v17 = v19
    v18 = v20
end

if v17 and typeof(v18) == "table" then
    for k, v in pairs(v18) do
        if typeof(v) == "table" then
            for k2, i in pairs(v) do
                if typeof(i) == "table" and typeof(i.map_base_name) == "string" then
                    if typeof(i.img) == "string" then
                        u600.map[i.map_base_name] = i.img
                    end

                    if typeof(i.map_name_dis) == "string" then
                        u644[i.map_base_name] = i.map_name_dis
                    end
                end
            end
        end
    end
end

local u3320 = {"slot1", "slot2", "slot3", "slot4", "slot5"}
local u731 = {}

for k3, j in pairs(v13) do
    u731[j] = true
end

local u3322 = 1
local u3324 = nil
local u3269 = {}
local u753 = {}
local u754 = {}
local u845 = nil
local Position = nil
local u854 = nil
local u759 = 0
local u760 = nil
local u761 = nil
local u762 = false
local u3327 = 6
local u764 = 24
local u3330 = false
local u766 = nil
local u3332 = nil
local ImageTransparency = img.ImageTransparency
local u3335 = 0
local u3337 = true
local u3339 = false
local u3342 = false
local u3345 = false
timeractive = false
promptbusy = false
local u777 = false
local u778 = {}
local u3347 = nil
local u3349 = nil
local u781 = nil
local u782 = {}
local u783 = {}
local u784 = {}
local u785 = {}
local u3352 = nil
local u3355 = {}

if not spawnroom:GetAttribute("lowered") then
    spawnroom:PivotTo((spawnroom:GetPivot()) + Vector3.new(0, -20500, 0))
    spawnroom:SetAttribute("lowered", true)
end

local v21 = spawnroom:FindFirstChild("tankpreviewarea")

if v21 then
    u845 = v21.Position.Y
        + (math.abs(v21.CFrame.UpVector.Y)) * v21.Size.Y * 0.5
        + (math.abs(v21.CFrame.RightVector.Y)) * v21.Size.X * 0.5
        + (math.abs(v21.CFrame.LookVector.Y)) * v21.Size.Z * 0.5
    Position = v21.Position
    u854 = (math.max(v21.Size.Y, v21.Size.Z)) * 0.5
end

local v22 = nil

for k4, k5 in pairs(tankpreview:GetChildren()) do
    if k5:IsA("Model") and k5:FindFirstChild("HullNode") then
        v22 = k5
        break
    end
end

if not v22 then
    v21 = spawnroom:FindFirstChild("tankpreviewarea")
    v1 = v21 and v21.Position or tankpreview:GetPivot().Position
    u925 = (CFrame.new(v1.X, v1.Y + 1.943, v1.Z))
        * CFrame.Angles(0, -0.5890486225480862, 0)
else
    u925 = (CFrame.new(v22:GetPivot().Position)) * CFrame.Angles(0, -0.5890486225480862, 0)
end

function camfov(a1) -- Line: 501
    local Attribute = a1:GetAttribute("fov")
    return not (typeof(Attribute) ~= "number") and Attribute > 0 and Attribute or 70
end

function camtarget() -- Line: 507; upvalues: u925 (ref), tankpreview (val)
    return u925 and u925.Position or tankpreview:GetPivot().Position
end

function camcframe(a1, a2) -- Line: 511
    local CFrame_2 = a1.CFrame
    local LookVector = CFrame_2.LookVector

    if a2 and (LookVector:Dot((a2 - CFrame_2.Position).Unit)) < 0 then
        LookVector = -LookVector
    end

    return CFrame.lookAt(CFrame_2.Position, CFrame_2.Position + LookVector)
end

function freeroom() -- Line: 522; upvalues: u4370 (val), Parent (val), dock (val), minimap (val)
    local room = u4370.room
    local AbsoluteSize = Parent.AbsoluteSize
    local pylons = Parent:FindFirstChild("pylons")
    room.w = 1
    room.h = 1
    room.x = 0

    if dock.Visible
        and pylons
        and pylons.Visible
        and 0 < AbsoluteSize.X
        and 0 < AbsoluteSize.Y then
        local v1 = Parent:GetAttribute("barh") or 0
        local v2 = dock.AbsolutePosition.X - Parent.AbsolutePosition.X
            + dock.AbsoluteSize.X * 0.5
            + u4370.gap
        local v3 = AbsoluteSize.X - (Parent:GetAttribute("safer") or 0) - u4370.side

        if minimap.Visible then
            v3 = math.min(v3, minimap.AbsolutePosition.X - Parent.AbsolutePosition.X - u4370.gap)
        end

        if v3 - v2 < AbsoluteSize.X * 0.3 then
            return
        end

        room.w = (v3 - v2) / AbsoluteSize.X
        room.h = (math.max(AbsoluteSize.Y - (v1 + u4370.gap) * 2, AbsoluteSize.Y * 0.3))
            / AbsoluteSize.Y
        room.x = (v2 + v3) / AbsoluteSize.X - 1
    end
end

function wantdolly(a1, a2, a3) -- Line: 546; upvalues: u761 (ref), u4370 (val), u764 (ref)
    local v1

    if not u761 then
        return 6
    end

    local v2 = math.tan((math.rad(a2 * 0.5))) * 0.88
    local v3 = v2 * u4370.room.h
    local v4 = v2 * (0 < a3.Y and a3.X / a3.Y or 1) * u4370.room.w
    local v5 = nil

    for k, v in pairs(u761) do
        v2 = a1:PointToObjectSpace(v)
        v1 = -v2.Z
            - math.max(math.abs(v2.Y) / v3, (math.abs(v2.X)) / v4)

        if not v5 or v1 < v5 then
            v5 = v1
        end
    end

    return (math.clamp(v5 or 0, -u764, 10))
end

function ownchassis() -- Line: 564; upvalues: LocalPlayer (val)
    local Vehicles = workspace:FindFirstChild("Vehicles")
    return Vehicles and Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) or nil
end

function owncam() -- Line: 570; upvalues: Parent (val)
    return Parent.Enabled and not _G.spectating and not ownchassis()
end

if shared.spawnroomlight == nil then
    shared.spawnroomlight = false
end

function shadowpref(a1) -- Line: 578
    if shared.GlobalShadows then
        return shared.GlobalShadows.Value
    end

    return a1
end

function setlight(a1, a2) -- Line: 586
    if a1 == "GlobalShadows" then
        a2 = shadowpref(a2)
    end

    game.Lighting[a1] = a2
end

function fxkeys(a1) -- Line: 594; upvalues: u4400 (val), u4405 (val), u4410 (val)
    if u4400[a1.Name] then
        return nil
    end

    if a1:IsA("Atmosphere") then
        return u4405
    end

    if not a1:IsA("ColorCorrectionEffect")
        and not a1:IsA("BloomEffect")
        and not a1:IsA("SunRaysEffect") then
        return nil
    end

    return u4410
end

function roomval(a1, a2) -- Line: 606
    if a2 == "Enabled" then
        return false
    end

    if a1:IsA("Atmosphere") then
        return roomatmoval(a2)
    end

    return 0
end

local u1025 = {}

function watchfx(a1) -- Line: 615; upvalues: u1025 (val)
    if u1025[a1] then
        return
    end

    local u5 = fxkeys(a1)

    if not u5 then
        return
    end

    u1025[a1] = (a1.Changed:Connect(function(a1_2) -- Line: 622; upvalues: u5 (val), a1 (val)
        if not shared.spawnroomlight or not table.find(u5, a1_2) then
            return
        end

        local v1 = roomval(a1, a1_2)

        if a1[a1_2] == v1 then
            return
        end

        a1:SetAttribute(a1_2, a1[a1_2])

        a1[a1_2] = v1
    end))
end

function unwatchall() -- Line: 636; upvalues: u1025 (val)
    for k, v in pairs(u1025) do
        v:Disconnect()

        u1025[k] = nil
    end
end

function dimfx(a1) -- Line: 643
    local v1
    local v2 = fxkeys(a1)

    if not v2 then
        return
    end

    watchfx(a1)

    local v3 = a1

    for k, v in pairs(v2) do
        if v3:GetAttribute(v) == nil then
            v1 = v3[v]
            v3:SetAttribute(v, v1)
        end

        v3[v] = (roomval(v3, v))
    end
end

function undimfx(a1) -- Line: 659
    local Attribute
    local v1 = fxkeys(a1)

    if not v1 then
        return
    end

    for k, v in pairs(v1) do
        Attribute = a1:GetAttribute(v)

        if Attribute ~= nil then
            a1[v] = Attribute
        end
    end
end

function dimall() -- Line: 673
    for k, v in pairs(game.Lighting:GetChildren()) do
        dimfx(v)
    end
end

function restashall() -- Line: 679
    local v1, v2

    for k, v in pairs(game.Lighting:GetChildren()) do
        v2 = fxkeys(v)

        if v2 then
            for k2, i in pairs(v2) do
                v1 = v[i]
                v:SetAttribute(i, v1)
            end
        end
    end
end

function queuedim() -- Line: 691; upvalues: u777 (ref)
    if u777 then
        return
    end

    u777 = true
    task.defer(function() -- Line: 696; upvalues: u777 (upval)
        u777 = false

        if shared.spawnroomlight then
            dimall()
        end
    end)
end

function mirrored() -- Line: 705; upvalues: u4385 (val)
    for k in pairs(u4385) do
        if game.Lighting:GetAttribute(k) == nil then
            return false
        end
    end

    return true
end

function setroomlight(a1, a2) -- Line: 715; upvalues: u4385 (val), u4395 (ref)
    local Attribute, spawnroomlight
    local v1 = a2 or u4385

    if a1 and not mirrored() then
        return
    end

    if a1 ~= shared.spawnroomlight then
        spawnroomlight = shared.spawnroomlight
        shared.spawnroomlight = a1
        u4395 = v1

        if a1 then
            if not spawnroomlight then
                restashall()
            end

            for k6, k7 in pairs(v1) do
                setlight(k6, k7)
            end

            dimall()

            return
        end

        for k4 in pairs(u4385) do
            Attribute = game.Lighting:GetAttribute(k4)

            if Attribute ~= nil then
                setlight(k4, Attribute)
            end
        end

        unwatchall()

        for k5, j in pairs(game.Lighting:GetChildren()) do
            undimfx(j)
        end

        return
    end

    if a1 and v1 ~= u4395 then
        spawnroomlight = shared.spawnroomlight
        shared.spawnroomlight = a1
        u4395 = v1

        if a1 then
            if not spawnroomlight then
                restashall()
            end

            for k3, i in pairs(v1) do
                setlight(k3, i)
            end

            dimall()

            return
        end

        for k in pairs(u4385) do
            Attribute = game.Lighting:GetAttribute(k)

            if Attribute ~= nil then
                setlight(k, Attribute)
            end
        end

        unwatchall()

        for k2, v in pairs(game.Lighting:GetChildren()) do
            undimfx(v)
        end
    end
end

function comma(a1) -- Line: 753
    local v1, v2
    local v3 = tostring(a1)

    repeat
        v1, v2 = v3:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

function short(a1) -- Line: 765
    local v1, v2
    local v3 = math.floor((tonumber(a1)) or 0)

    if (math.abs(v3)) < 10000 then
        return comma(v3)
    end

    for k, v in pairs({{1000000000000, "T"}, {1000000000, "B"}, {1000000, "M"}, {1000, "K"}}) do
        v1 = math.abs(v3)

        if v[1] * 0.9995 <= v1 then
            v1 = v3 / v[1]
            v2 = string.format(if not (100 <= (math.abs(v1))) then if not (10 <= (math.abs(v1))) then "%.2f" else "%.1f" else "%.0f", v1)

            if v2:find("%.") then
                v2 = (v2:gsub("0+$", "")):gsub("%.$", "")
            end

            return v2 .. v[2]
        end
    end

    return comma(v3)
end

function unscale(a1, a2) -- Line: 786
    return UDim2.new(a1.X.Scale / a2, a1.X.Offset / a2, a1.Y.Scale / a2, a1.Y.Offset / a2)
end

function compact(a1, a2) -- Line: 790
    local compact_2 = a1:FindFirstChild("compact")

    if not compact_2 then
        compact_2 = Instance.new("UIScale")
        compact_2.Name = "compact"
        compact_2.Parent = a1
    end

    if compact_2.Scale ~= a2 then
        compact_2.Scale = a2
    end
end

function chatrect() -- Line: 804; upvalues: TextChatService (val), StarterGui (val)
    local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")

    if ChatWindowConfiguration and ChatWindowConfiguration.Enabled then
        local AbsolutePosition, AbsoluteSize
        local success, err = pcall(StarterGui.GetCore, StarterGui, "ChatActive")

        if success and err == false then
            return nil
        end

        local v1 = nil
        local v2 = nil
        local v3 = nil
        local v4 = nil
        local _pairs = pairs
        local v5 = {}
        local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
        v5[1] = ChatWindowConfiguration
        v5[2] = ChatInputBarConfiguration
        v5[3] = TextChatService:FindFirstChildOfClass("ChannelTabsConfiguration")

        for k, v in _pairs(v5) do
            AbsolutePosition = v.AbsolutePosition
            AbsoluteSize = v.AbsoluteSize

            if v.Enabled and 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y then
                v1 = math.min(v1 or AbsolutePosition.X, AbsolutePosition.X)
                v2 = math.min(v2 or AbsolutePosition.Y, AbsolutePosition.Y)
                v3 = math.max(v3 or AbsolutePosition.X + AbsoluteSize.X, AbsolutePosition.X + AbsoluteSize.X)
                v4 = math.max(v4 or AbsolutePosition.Y + AbsoluteSize.Y, AbsolutePosition.Y + AbsoluteSize.Y)
            end
        end

        return v1, v2, v3, v4
    end

    return nil
end

function placeside() -- Line: 830; upvalues: Parent (val), top (val), u4370 (val), side (val), mapcard (val)
    local AbsoluteSize = Parent.AbsoluteSize

    if AbsoluteSize.Y <= 0 then
        return
    end

    local Attribute = Parent:GetAttribute("barh") or top.AbsoluteSize.Y
    local v1 = Attribute + u4370.sidegap
    local UIListLayout = side:FindFirstChildOfClass("UIListLayout")
    local Offset = UIListLayout and UIListLayout.Padding.Offset or 0
    local v2 = 0
    local v3 = 0

    for k, v in pairs(side:GetChildren()) do
        if v:IsA("GuiObject") and v.Visible then
            v3 = v3 + 1

            if v == mapcard then
                for k2, i in pairs(mapcard:GetChildren()) do
                    if i:IsA("GuiObject") and i.Visible then
                        v2 = v2 + i.Size.Y.Scale
                    end
                end
            else
                v2 = v2 + v.Size.Y.Scale
            end
        end
    end

    local v4 = u4370.seltop() - Parent.AbsolutePosition.Y - u4370.gap - v1
        - Offset * math.max(v3 - 1, 0)
    v3 = math.max(u4370.sidesize.X.Scale * AbsoluteSize.Y, u4370.sidewant)

    if v2 > 0 then
        v3 = math.min(v3, v4 / v2)
    end

    side.Position = UDim2.new(u4370.sidepos.X.Scale, u4370.sidepos.X.Offset - (Parent:GetAttribute("safer") or 0), 0, v1)
    side.Size = UDim2.fromOffset(math.max(math.floor(v3), u4370.sidemin), (math.max(math.floor(v4), 1)))
end

function placedock() -- Line: 869; upvalues: Parent (val), u4370 (val), top (val), dock (val)
    local v1, v2, v3, v4
    local AbsoluteSize = Parent.AbsoluteSize

    if AbsoluteSize.Y <= 0 then
        return
    end

    local v5 = (math.floor(u4370.dockpos.X.Scale * AbsoluteSize.X))
        + (Parent:GetAttribute("safel") or 0)
    local Attribute = Parent:GetAttribute("barh") or top.AbsoluteSize.Y
    local v6 = Attribute + u4370.gap
    local Y_2 = u4370.inroom() and u4370.back.AbsolutePosition.Y
        or u4370.seltop()
    local v7 = Y_2 - Parent.AbsolutePosition.Y - u4370.gap
    v1, _, v2, v3 = chatrect()

    if v1 and Parent.AbsolutePosition.X + v5 < v2 then
        local v8 = math.ceil(v3 - Parent.AbsolutePosition.Y + 16)

        if v6 < v8 then
            v4 = v7 - v8

            if AbsoluteSize.Y * 0.3 <= v4 then
                v6 = v8
            end
        end
    end

    v3 = math.floor((math.clamp(v7 - v6, 1, u4370.docksize.Y.Scale * AbsoluteSize.Y)))
    v4 = UDim2.fromOffset(v5, v6)
    local v9 = UDim2.fromOffset(v3 * 2, v3)

    if dock.Position ~= v4 then
        dock.Position = v4
    end

    if dock.Size ~= v9 then
        dock.Size = v9
    end
end

function fitpanels() -- Line: 894; upvalues: Parent (val), u4370 (val), sel (val), main (val), u4365 (val)
    local ViewportSize = workspace.CurrentCamera.ViewportSize
    local v1 = Parent:GetAttribute("safel") or 0
    local v2 = Parent:GetAttribute("safer") or 0
    local v3 = -(u4370.side + v2)
    local v4 = -u4370.gap
    local v5 = 0 < ViewportSize.Y and math.min(1, ViewportSize.Y / u4370.refh)
        or 1
    u4370.k = v5
    sel.Position = u4370.selpos + UDim2.fromOffset(math.round((v1 - v2) * 0.5), 0)
    sel.Size = u4370.selsize - UDim2.fromOffset(v1 + v2, 0)

    placeside()
    placedock()

    if sel.Visible then
        v4 = -math.ceil(Parent.AbsolutePosition.Y + Parent.AbsoluteSize.Y - u4370.seltop() + u4370.gap)
    end

    compact(main, v5)

    u4365.homepos = UDim2.new(u4365.homepos.X, UDim.new(1, v4))
    u4365.pos = UDim2.new(1 - u4365.size.X.Scale * 0.5, v3, 1, v4)
    main.Size = unscale(u4365.on and u4365.size or u4365.home, v5)
    local pos = u4365.on and u4365.pos or u4365.homepos
    main.Position = pos
end

function strip(a1) -- Line: 924
    for k, v in pairs(a1:GetDescendants()) do
        if not v:IsA("BasePart")
            and not v:IsA("Model")
            and not v:IsA("Folder")
            and not v:IsA("Bone") then
            if not v:IsA("DataModelMesh") or not v.Parent or not v.Parent:IsA("BasePart") then
                v:Destroy()
            end
        end
    end

    for k2, i in pairs(a1:GetDescendants()) do
        if i:IsA("Folder") then
            if not i:FindFirstChildWhichIsA("BasePart", true) then
                i:Destroy()
            end
        elseif i:IsA("Model") and not i:FindFirstChildWhichIsA("BasePart", true) then
            i:Destroy()
        end
    end
end

function whiten(a1) -- Line: 944
    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Color = Color3.new(1, 1, 1)
            v.Material = Enum.Material.SmoothPlastic
            v.MaterialVariant = ""
            v.Reflectance = 0
            v.CastShadow = false

            if v:IsA("MeshPart") then
                v.TextureID = ""
            end
        elseif v:IsA("DataModelMesh") then
            v.TextureId = ""
        end
    end
end

function paintable(a1) -- Line: 962
    local Attribute = a1:GetAttribute("Color")

    if typeof(Attribute) == "boolean" then
        return Attribute
    end

    return a1:IsA("MeshPart") and a1.BrickColor.Name == "Sand green"
end

function paint(a1, a2, a3, a4, a5) -- Line: 972
    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and paintable(v) then
            v.Color = Color3.new(a2, a3, a4)
            v.MaterialVariant = a5

            v:SetAttribute("Color", true)
        end
    end
end

function selcolour(a1) -- Line: 982; upvalues: u3324 (ref), u3320 (val)
    local v1 = u3324 and u3324[("slot%*"):format((tostring(u3324.currentAslot)))]
    local v2 = v1 and v1[u3320[a1]]

    return v2 and v2.selectedcolor
end

function setselcolour(a1, a2) -- Line: 989; upvalues: u3324 (ref), u3320 (val)
    local v1 = u3324 and u3324[("slot%*"):format((tostring(u3324.currentAslot)))]

    if not v1 then
        return
    end

    local v2 = u3320[a1]
    local v3 = v1[v2] or {}
    v1[v2] = v3
    v1[v2].selectedcolor = a2
end

function paintcolour(a1, a2) -- Line: 1000; upvalues: u4415 (val)
    local v1 = u4415[selcolour(a2)]

    if v1 then
        return v1.R, v1.G, v1.B
    end

    if a1.colour then
        return a1.colour[1], a1.colour[2], a1.colour[3]
    end

    return nil
end

function showtracks(a1) -- Line: 1014
    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("MeshPart") then
            if v.Name == "Left Track" or v.Name == "Right Track" then
                v.Transparency = 0
            end
        end
    end
end

function darktracks(a1) -- Line: 1022; upvalues: u4325 (val)
    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("MeshPart") then
            if v.Name == "Left Track" or v.Name == "Right Track" then
                v.Color = u4325
            end
        end
    end
end

function slim(a1) -- Line: 1030; upvalues: u4380 (val)
    local v1

    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("BasePart") then
            v.CanCollide = false
            v.CanQuery = false
            v.CanTouch = false
            v.Massless = true
        elseif not v:IsA("Attachment") then
            v1 = false

            for k2, i in pairs(u4380) do
                if v:IsA(i) then
                    v1 = true
                    break
                end
            end

            if not v1 then
                v:Destroy()
            end
        elseif not HARDPOINTS[v.Name] then
            v1 = false

            for k3, j in pairs(u4380) do
                if v:IsA(j) then
                    v1 = true
                    break
                end
            end

            if not v1 then
                v:Destroy()
            end
        elseif not v.Parent then
            v1 = false

            for k4, k5 in pairs(u4380) do
                if v:IsA(k5) then
                    v1 = true
                    break
                end
            end

            if not v1 then
                v:Destroy()
            end
        elseif not v.Parent:IsA("BasePart") then
            v1 = false

            for k6, n in pairs(u4380) do
                if v:IsA(n) then
                    v1 = true
                    break
                end
            end

            if not v1 then
                v:Destroy()
            end
        end
    end
end

function anchorall(a1) -- Line: 1059
    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Anchored = true
        end
    end
end

function crewcount(a1) -- Line: 1067; upvalues: u731 (val)
    local v1 = 0

    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and u731[v.Name] then
            v1 = v1 + 1
        end
    end

    return v1
end

function calcammo(a1, a2) -- Line: 1079
    local v1 = 0
    local v2 = a2

    if v2 > 130 then
        v2 = 130 + (v2 - 130) * 0.3
    end

    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("MeshPart") and v.Name:find("Ammunition") then
            v1 = v1 + math.floor(v:GetMass() * 100 / ((v2 * 1.15 * 0.00357) ^ 2.3 * 5.8))
        end
    end

    return v1
end

function tiermodel(a1, a2) -- Line: 1094; upvalues: ReplicatedStorage (val)
    local v1 = ReplicatedStorage:FindFirstChild(a1)
    return v1 and not (typeof(a2) ~= "string") and v1:FindFirstChild(a2) or nil
end

function tierof(a1, a2) -- Line: 1100
    local v1 = tiermodel("Hulls", a1.hullstr)
    local v2 = v1 and tonumber((v1:GetAttribute("Tier")))

    if not v2 then
        return nil
    end

    if not a2
        and not v1:GetAttribute("support")
        and not v1:GetAttribute("supporttype")
        and v1:GetAttribute("Dealer") ~= "Support" then
        local v3, v4
        local v5 = tiermodel("Turrets", a1.turretstr)
        local v6 = tiermodel("Guns", a1.gunstr)
        local v7 = v5 and tonumber((v5:GetAttribute("Tier"))) or 1
        local v8 = v6 and tonumber((v6:GetAttribute("Tier"))) or v7

        if v1:GetAttribute("TD") == true then
            if v5 and v5:GetAttribute("Weapon") then
                return v2
            end

            return (math.max(math.floor((5 * v2 + 4 * v8) / 9 + 0.99), (math.max(v2, v8)) - 1))
        end

        if not v5 or not v5:GetAttribute("Weapon") then
            v3 = math.floor((2 * v2 + 3 * v7 + 4 * v8) / 9 + 0.99)
            v4 = math.max(v2, v7, v8)
        else
            v3 = math.floor((2 * v2 + 7 * v7) / 9 + 0.99)
            v4 = math.max(v2, v7)
        end

        return (math.max(v3, v4 - 1))
    end

    return v2
end

function needmodels(a1, a2) -- Line: 1126; upvalues: ReplicatedStorage (val)
    local Hulls = ReplicatedStorage:FindFirstChild("Hulls")

    if Hulls and Hulls:FindFirstChild(a1.hullstr) then
        if a2 then
            return false
        end

        local v1 = ReplicatedStorage:FindFirstChild("Turrets")
        local Guns = ReplicatedStorage:FindFirstChild("Guns")

        if v1 and v1:FindFirstChild(a1.turretstr) then
            if Guns and Guns:FindFirstChild(a1.gunstr) then
                return false
            end

            return true
        end

        return true
    end

    return true
end

function assemble(a1, a2) -- Line: 1140; upvalues: RequestModels (val), ReplicatedStorage (val)
    if needmodels(a1, a2) then
        pcall(function() -- Line: 1142; upvalues: RequestModels (upval)
            RequestModels:InvokeServer()
        end)
    end

    local Hulls = ReplicatedStorage:FindFirstChild("Hulls")
    local v1 = Hulls and Hulls:FindFirstChild(a1.hullstr)

    if not v1 then
        return nil
    end

    local v2 = v1:Clone()
    local Model = Instance.new("Model")
    v2.Parent = Model

    v2:SetAttribute("lomodule", "hull")

    if a2 then
        return Model, v2
    end

    local v3 = ReplicatedStorage:FindFirstChild("Turrets")
    local Guns = ReplicatedStorage:FindFirstChild("Guns")
    local v4 = v3 and v3:WaitForChild(a1.turretstr, 10)
    v3 = Guns and Guns:WaitForChild(a1.gunstr, 10)

    if v4 and v3 then
        local v5 = v4:Clone()
        local v6 = v3:Clone()

        v5:PivotTo(((v2:GetPivot()):ToWorldSpace((CFrame.new(v2.Config.HzPos.Value)))))
        v5.Mantlet:PivotTo(((v5:GetPivot()):ToWorldSpace((CFrame.new(v5.Config.VtPos.Value)))))
        v6:PivotTo(((v5:GetPivot()):ToWorldSpace((CFrame.new(v5.Config.VtPos.Value - v5.Config.GunPos.Value)))))

        v5.Parent = Model
        v6.Parent = Model

        v5:SetAttribute("lomodule", "turret")
        v6:SetAttribute("lomodule", "gun")

        return Model, v2, v5, v6
    end

    Model:Destroy()

    return nil
end

function fitcam(a1, a2, a3) -- Line: 1186
    local v1, v2
    local BoundingBox, BoundingBox_2 = a2:GetBoundingBox()
    local Camera = a1:FindFirstChildOfClass("Camera")

    if not Camera then
        Camera = Instance.new("Camera")
        Camera.Parent = a1
    end

    Camera.FieldOfView = 1
    a1.CurrentCamera = Camera
    local v3 = 1
    local AbsoluteSize = a1.AbsoluteSize

    if 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y then
        v3 = AbsoluteSize.X / AbsoluteSize.Y
    end

    local v4 = v3 * 0.00872686779075879
    v3 = CFrame.lookAt(BoundingBox.Position + Vector3.new(1, 0, 0), BoundingBox.Position)
    local v5 = BoundingBox_2 * 0.5
    local v6 = 0

    for i = 0, 7 do
        v2 = v3:PointToObjectSpace(BoundingBox * (Vector3.new(not (i % 2 ~= 0) and -v5.X or v5.X, not (math.floor(i / 2) % 2 ~= 0) and -v5.Y or v5.Y, not (math.floor(i / 4) % 2 ~= 0) and -v5.Z or v5.Z)))
        v1 = (math.max(math.abs(v2.Y) / 0.00872686779075879, (math.abs(v2.X)) / v4))
            + v2.Z

        if v6 < v1 then
            v6 = v1
        end
    end

    v6 = v6 * (a3 or 1.05)
    Camera.CFrame = CFrame.lookAt(BoundingBox.Position + Vector3.new(v6, 0, 0), BoundingBox.Position)
end

function slotview(a1) -- Line: 1230
    local v1, viewport

    for k, v in pairs({"opened", "collapsed", "cell"}) do
        v1 = a1:FindFirstChild(v)
        viewport = v1 and v1:FindFirstChild("viewport")

        if viewport then
            return viewport
        end
    end

    return nil
end

function refitslot(a1) -- Line: 1241
    local v1 = slotview(a1)
    local Model = v1 and v1:FindFirstChildOfClass("Model")

    if Model then
        fitcam(v1, Model)
    end
end

function fillviewport(a1, a2, a3) -- Line: 1250
    for k, v in pairs(a1:GetChildren()) do
        if v:IsA("Model") then
            v:Destroy()
        end
    end

    local v1, v2 = assemble(a2, a3)

    if not v1 then
        return nil
    end

    showtracks(v1)
    strip(v1)
    whiten(v1)

    local HullNode = v2:FindFirstChild("HullNode") or v2.PrimaryPart
    v1.PrimaryPart = HullNode

    v1:PivotTo((CFrame.new()))

    v1.Parent = a1
    fitcam(a1, v1)

    return v1
end

function loadoutkey(a1) -- Line: 1274; upvalues: u3269 (val)
    if typeof(a1.hullstr) ~= "string" then
        return nil
    end

    if table.find(u3269, a1.hullstr) then
        return a1.hullstr
    end

    local hullstr_3 = istd(a1) and a1.hullstr or a1.turretstr

    if typeof(hullstr_3) == "string" and hullstr_3 ~= "" then
        return (("%*|%*"):format(a1.hullstr, hullstr_3))
    end

    return a1.hullstr
end

function istd(a1) -- Line: 1285; upvalues: ReplicatedStorage (val)
    local Hulls = ReplicatedStorage:FindFirstChild("Hulls")
    local v1 = Hulls

    if v1 then
        v1 = false

        if typeof(a1.hullstr) == "string" then
            v1 = Hulls:FindFirstChild(a1.hullstr)
        end
    end

    return (v1 and v1:GetAttribute("TD")) == true
end

function setlabels(a1, a2, a3, a4, a5) -- Line: 1292
    local crew, gun, tier
    local v1 = not a3 and not istd(a2) and a2.turretstr ~= "No turret"
    local v2 = not a3 and a2.gunstr ~= "No gun"
    local v3 = ""
    local v4 = ""

    if v1 then
        v3 = a2.turretstr or ""
        v4 = v2 and a2.gunstr or ""
    elseif v2 then
        v3 = a2.gunstr or ""
    end

    local _pairs = pairs
    local v5 = {a1:FindFirstChild("opened"), (a1:FindFirstChild("collapsed"))}
    local v6, v7, v8 = a2, a5, a4

    for k, v in _pairs(v5) do
        if v then
            v2 = v:FindFirstChild("hull")
            v1 = v:FindFirstChild("turret")
            gun = v:FindFirstChild("gun")
            tier = v:FindFirstChild("tier")
            crew = v:FindFirstChild("crew")

            if v2 then
                v2.Text = v6.hullstr or ""
            end

            if v1 then
                v1.Text = v3
                v1.Visible = v3 ~= ""
            end

            if gun then
                gun.Text = v4
                gun.Visible = v4 ~= ""
            end

            if tier then
                tier.Text = v7 and ("Tier %*"):format(v7) or ""
            end

            if crew then
                crew.Text = v8 and v8 > 0 and tostring(v8) or ""
            end
        end
    end
end

function camoimg(a1) -- Line: 1331; upvalues: GarageCatalog (val), u4425 (val)
    local v1 = GarageCatalog.paint(a1)
    return u4425[a1] or v1 and v1.image or ""
end

function camoname(a1) -- Line: 1337; upvalues: u4420 (val)
    if u4420[a1] then
        return a1
    end

    local v1 = ((a1:gsub("[Cc][Aa][Mm][Oo]", "")):gsub("%s+", " ")):match("^%s*(.-)%s*$")

    return not (v1 == "") and v1 or a1
end

function camoswatch(a1) -- Line: 1345
    local opened = a1:FindFirstChild("opened")
    local colors = opened and opened:FindFirstChild("colors")

    return colors and colors:FindFirstChild("camo") or nil
end

function camobox() -- Line: 1352; upvalues: u4211 (val)
    return u4211.sel
end

function hidecamos() -- Line: 1356; upvalues: u4211 (val)
    for k, v in pairs(u4211) do
        v.Visible = false
    end
end

function fitcamolist(a1) -- Line: 1362; upvalues: u3355 (val)
    local list = a1.list
    local UIListLayout = list.UIListLayout
    local CellSize = u3355[a1] or UIListLayout.CellSize
    local UIPadding = list:FindFirstChildOfClass("UIPadding")
    local Y = list.AbsoluteSize.Y
    local v1 = 0

    if UIPadding then
        v1 = UIPadding.PaddingTop.Offset + UIPadding.PaddingBottom.Offset
            + (UIPadding.PaddingTop.Scale + UIPadding.PaddingBottom.Scale) * Y
    end

    local v2 = UDim2.new(CellSize.X.Scale, CellSize.X.Offset, 0, (math.floor(CellSize.Y.Scale * Y + CellSize.Y.Offset)))

    if UIListLayout.CellSize ~= v2 then
        UIListLayout.CellSize = v2
    end

    list.CanvasSize = UDim2.new(0, 0, 0, (math.ceil(UIListLayout.AbsoluteContentSize.Y + v1)))
end

function ownedcamos() -- Line: 1388; upvalues: GarageCatalog (val), u3324 (ref)
    local v1 = {}

    for k, v in pairs(GarageCatalog.paints(u3324, true)) do
        if not v.locked then
            table.insert(v1, v.name)
        end
    end

    return v1
end

function markcamo() -- Line: 1400; upvalues: u3324 (ref), u3320 (val), u3322 (ref), u3352 (ref), u784 (ref)
    local v1 = u3324 and u3324[u3320[u3322]]
    local camo = v1 and v1.camo
    u3352 = nil

    for k, v in pairs(u784) do
        v1 = k == camo
        v.selected.Enabled = v1

        if v1 then
            u3352 = v
        end
    end
end

function clearcamos() -- Line: 1417; upvalues: u785 (ref), u784 (ref), u3352 (ref), u4211 (val)
    for k, v in pairs(u785) do
        v:Disconnect()
    end

    u785 = {}
    u784 = {}
    u3352 = nil

    for k2, i in pairs(u4211) do
        for k3, j in pairs(i.list:GetChildren()) do
            if j:IsA("ImageButton") and j.Name ~= "template" then
                j:Destroy()
            end
        end
    end
end

function showcamos() -- Line: 1435; upvalues: u784 (ref), u785 (ref)
    local v1
    clearcamos()

    local v2 = camobox()
    local list = v2.list
    local template = list.template

    for k, v in pairs(ownedcamos()) do
        v1 = template:Clone()
        v1.Name = v
        v1.LayoutOrder = k
        v1.Image = camoimg(v)
        v1.name.Text = camoname(v)
        v1.selected.Enabled = false
        v1.Visible = true
        v1.Parent = list
        u784[v] = v1

        table.insert(
            u785,
            (v1.MouseButton1Click:Connect(function() -- Line: 1456; upvalues: v (val)
                pickcamo(v)
            end))
        )
    end

    markcamo()
    fitcamolist(v2)
end

function refreshcamo() -- Line: 1465
    if not camobox().Visible then
        return
    end

    showcamos()
end

function togglecamo() -- Line: 1471
    local v1 = camobox()
    v1.Visible = not v1.Visible

    if v1.Visible then
        showcamos()
    end
end

function setswatch(a1, a2) -- Line: 1481
    local v1 = a1 and camoswatch(a1)
    local img = v1 and v1:FindFirstChild("img")

    if img then
        img.Image = camoimg(a2)
    end
end

function pickcamo(a1)
    -- Line: 1490
    -- upvalues: CamoC (ref), ReplicatedStorage (val), u3322 (ref), u3320 (val), u3324 (ref), sel (val)
    CamoC = CamoC or ReplicatedStorage:FindFirstChild("CamoC")

    if not CamoC then
        return
    end

    local v1 = u3322
    local v2 = u3320[v1]
    local v3 = u3324 and u3324[v2]

    if v3 and v3.camo ~= a1 then
        local v4 = CamoC:InvokeServer(v1, a1)

        if not v4 then
            return
        end

        v3.camo = v4
        v3 = u3324[("slot%*"):format((tostring(u3324.currentAslot)))]
        local v5 = v3 and v3[v2]

        if v5 then
            v5.camo = v4
        end

        setswatch(sel:FindFirstChild(v2), v4)

        if u3322 ~= v1 then
            return
        end

        markcamo()
        repaintpreview()
    end
end

function setupcolors(a1, a2, a3, a4) -- Line: 1522; upvalues: u754 (val), ColorC (val), u3322 (ref)
    local v1, v2
    local opened = a1:FindFirstChild("opened")
    local colors = opened

    if colors then
        colors = opened:FindFirstChild("colors")
    end

    if not colors then
        return
    end

    local u127 = camoswatch(a1)
    local img = u127 and u127:FindFirstChild("img")

    if img then
        img.Image = camoimg(a3.camo)
    end

    local Orig = colors:FindFirstChild("Orig")

    if Orig and a3.colour then
        Orig.BackgroundColor3 = Color3.new(a3.colour[1], a3.colour[2], a3.colour[3])
    end

    if u754[a2] then
        for k, v in pairs(u754[a2]) do
            v:Disconnect()
        end
    end

    u754[a2] = {}
    local v3 = a4

    for k2, i in pairs(colors:GetChildren()) do
        if i:IsA("TextButton") and i ~= u127 then
            v2 = i:FindFirstChildOfClass("UIStroke")

            if v2 then
                if not v3 then
                    v1 = not v3 and i.Name == "Orig"
                else
                    v1 = true

                    if i.Name ~= v3 then
                        v1 = not v3 and i.Name == "Orig"
                    end
                end

                v2.Enabled = v1
            end

            table.insert(
                u754[a2],
                (i.MouseButton1Click:Connect(function()
                    -- Line: 1558
                    -- upvalues: ColorC (upval), a2 (val), i (val), colors (val), u127 (val), u3322 (upval)
                    local UIStroke, v1
                    local v2 = ColorC:InvokeServer(a2, i.Name)

                    for k, v in pairs(colors:GetChildren()) do
                        if v:IsA("TextButton") and v ~= u127 then
                            UIStroke = v:FindFirstChildOfClass("UIStroke")

                            if UIStroke then
                                if not v2 then
                                    v1 = not v2 and v.Name == "Orig"
                                else
                                    v1 = true

                                    if v.Name ~= v2 then
                                        v1 = not v2 and v.Name == "Orig"
                                    end
                                end

                                UIStroke.Enabled = v1
                            end
                        end
                    end

                    if not v2 then
                        return
                    end

                    setselcolour(a2, v2)

                    if a2 == u3322 then
                        repaintpreview()
                    end
                end))
            )
        end
    end
end

function setupslider(a1, a2, a3, a4) -- Line: 1582; upvalues: ReplicatedStorage (val), SliderModule (val), u4370 (val)
    local SliderContainer = a1:FindFirstChild("SliderContainer")

    if not SliderContainer then
        return
    end

    local v1 = math.clamp(tonumber(a3.ammocount) or 0, 0, a4)
    shared[("totalammo%*"):format(a2)] = a4
    local Hulls = ReplicatedStorage:FindFirstChild("Hulls")
    local v2 = Hulls and Hulls:FindFirstChild(a3.hullstr)

    if a4 == 0 and v2 and v2:GetAttribute("support") then
        SliderContainer:SetAttribute("noslider", true)

        SliderContainer.Visible = false

        return
    end

    SliderContainer:SetAttribute("noslider", false)
    SliderContainer:SetAttribute("detents", a4)

    local Slider = SliderContainer:FindFirstChild("Slider")

    if Slider then
        Slider.Text = v1
    end

    SliderContainer.Visible = a4 > 0
    SliderModule.Initialize(SliderContainer, a4, v1)
    task.delay(u4370.settle, refill, SliderContainer)
end

function refill(a1) -- Line: 1614
    local Slider = a1:FindFirstChild("Slider")
    local Attribute = a1:GetAttribute("detents")
    local v1 = Slider and tonumber(Slider.Text)
    local X = a1.AbsoluteSize.X
    local Y = a1.AbsoluteSize.Y

    if v1 and Attribute and Attribute > 0 and X > 0 then
        local v2 = UDim2.new(0, math.clamp(X / Attribute * v1, math.min(Y, X), X), 1, 0)

        if Slider.Size ~= v2 then
            Slider.Size = v2
        end
    end
end

function watchslot(a1) -- Line: 1629
    local SliderContainer = a1:FindFirstChild("SliderContainer")

    if not SliderContainer then
        return
    end

    ;(SliderContainer:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
        -- Line: 1634
        -- upvalues: SliderContainer (val)
        refill(SliderContainer)
    end)
end

function refreshslot(a1)
    -- Line: 1639
    -- upvalues: u3320 (val), sel (val), u3324 (ref), u3269 (val), u753 (val), ReplicatedStorage (val)
    local v1 = u3320[a1]
    local v2 = sel:FindFirstChild(v1)
    local v3 = u3324 and u3324[v1]

    if v2 and v3 then
        v1 = table.find(u3269, v3.hullstr) ~= nil
        local v4 = ("%*|%*|%*"):format(v3.hullstr, v3.turretstr, v3.gunstr)

        if u753[a1] ~= v4 then
            local v5 = slotview(v2)
            local v6 = v5 and fillviewport(v5, v3, v1)

            if not v6 then
                return
            end

            u753[a1] = v4
            v2:SetAttribute("crew", (crewcount(v6)))

            if not v1 then
                v5 = ReplicatedStorage:FindFirstChild("Guns")
                local v7 = v5 and v5:FindFirstChild(v3.gunstr)
                local Value = v7 and v7.Config.GunCaliber.Value or 0

                v2:SetAttribute("ammo", (calcammo(v6, Value)))
            else
                v2:SetAttribute("ammo", 0)
            end
        end

        setlabels(v2, v3, v1, v2:GetAttribute("crew") or 0, tierof(v3, v1))
        setupslider(v2, a1, v3, v2:GetAttribute("ammo") or 0)
        setupcolors(v2, a1, v3, selcolour(a1))
    end
end

function worldhalfy(a1, a2) -- Line: 1676
    return (math.abs(a1.UpVector.Y)) * a2.Y * 0.5
        + (math.abs(a1.RightVector.Y)) * a2.X * 0.5
        + (math.abs(a1.LookVector.Y)) * a2.Z * 0.5
end

function groundmodel(a1, a2) -- Line: 1682
    local v1

    if not a2 then
        return
    end

    local v2 = (1 / 0)

    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v.Transparency < 1 then
            v1 = v.CFrame.Position.Y - worldhalfy(v.CFrame, v.Size)

            if v1 < v2 then
                v2 = v1
            end
        end
    end

    if v2 == (1 / 0) then
        return
    end

    a1:PivotTo((a1:GetPivot()) + (Vector3.new(0, a2 - v2, 0)))
end

function viewcorners(a1) -- Line: 1700
    local LookVector, RightVector, Size, UpVector, X, Y, Z, v1, v2, v3, v4, v5
    local Pivot = a1:GetPivot()
    local v6 = nil
    local v7 = nil

    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v.Transparency < 1 then
            Size = v.Size
            v1 = math.min(Size.X, Size.Y, Size.Z)

            if not (v1 < math.max(Size.X, Size.Y, Size.Z) * 0.04) then
                v1 = Pivot:ToObjectSpace(v.CFrame)
                RightVector = v1.RightVector
                UpVector = v1.UpVector
                LookVector = v1.LookVector
                v2 = Vector3.new((math.abs(RightVector.X)) * Size.X + (math.abs(UpVector.X)) * Size.Y + (math.abs(LookVector.X)) * Size.Z, (math.abs(RightVector.Y)) * Size.X + (math.abs(UpVector.Y)) * Size.Y + (math.abs(LookVector.Y)) * Size.Z, (math.abs(RightVector.Z)) * Size.X + (math.abs(UpVector.Z)) * Size.Y + (math.abs(LookVector.Z)) * Size.Z)
                    * 0.5
                v3 = v1.Position - v2
                v4 = v1.Position + v2
                v6 = v6 and v6:Min(v3) or v3
                v7 = v7 and v7:Max(v4) or v4
            end
        end
    end

    if not v6 then
        return nil
    end

    local v8 = {}

    for i = 0, 7 do
        v5 = i + 1
        X = not (i % 2 ~= 0) and v6.X or v7.X
        Y = not (math.floor(i / 2) % 2 ~= 0) and v6.Y or v7.Y
        Z = not (math.floor(i / 4) % 2 ~= 0) and v6.Z or v7.Z
        v8[v5] = Pivot * Vector3.new(X, Y, Z)
    end

    return v8
end

function overplate(a1) -- Line: 1741; upvalues: Position (ref), u854 (ref)
    if Position and u854 then
        local v1 = Vector2.new(Position.X, Position.Z)
        local v2 = u854 * 1.12

        for k, v in pairs(a1) do
            if v2 < (Vector2.new(v.X, v.Z) - v1).Magnitude then
                return true
            end
        end

        return false
    end

    return false
end

function loadpreview()
    -- Line: 1756
    -- upvalues: u3322 (ref), u3320 (val), u3324 (ref), u760 (ref), u762 (ref), tankpreview (val), u759 (ref)
    -- upvalues: u3269 (val), u925 (ref), u845 (ref), u761 (ref)
    local u29, u36

    if not roomview() then
        return
    end

    local u2 = u3322
    local v1 = u3320[u2]
    local u7 = u3324

    if u7 then
        u7 = u3324[v1]
    end

    if not u7 then
        return
    end

    v1 = ("%*|%*|%*"):format(u7.hullstr, u7.turretstr, u7.gunstr)

    if v1 ~= u760 then
        u760 = v1
        u759 = u759 + 1
        u29 = u759
        u36 = table.find(u3269, u7.hullstr) ~= nil

        task.spawn(function()
            -- Line: 1778
            -- upvalues: u7 (val), u36 (val), u29 (val), u759 (upval), u760 (upval), u2 (val), u925 (upval)
            -- upvalues: u845 (upval), tankpreview (upval), u762 (upval), u761 (upval)
            local v1, v2 = assemble(u7, u36)

            if not v1 then
                if u29 == u759 then
                    u760 = nil
                end

                return
            end

            if u29 ~= u759 then
                v1:Destroy()
                return
            end

            showtracks(v1)
            slim(v1)

            local v3, v4, v5 = paintcolour(u7, u2)

            if v3 then
                paint(v1, v3, v4, v5, u7.camo)
            end

            darktracks(v1)
            anchorall(v1)

            local HullNode = v2:FindFirstChild("HullNode") or v2.PrimaryPart
            v1.PrimaryPart = HullNode

            v1:PivotTo(u925)
            groundmodel(v1, u845)

            v1.Name = "loaded"
            v5 = viewcorners(v1)
            v4 = false

            if v5 ~= nil then
                v4 = overplate(v5)
            end

            for k, v in pairs(tankpreview:GetChildren()) do
                v:Destroy()
            end

            u762 = v4

            if not v4 then
                u761 = v5
                v1.Parent = tankpreview
            else
                u761 = nil
                v1:Destroy()
            end

            refreshviewnotif()
        end)

        return
    end

    if not u762 and not tankpreview:FindFirstChild("loaded") then
        u760 = v1
        u759 = u759 + 1
        u29 = u759
        u36 = table.find(u3269, u7.hullstr) ~= nil

        task.spawn(function()
            -- Line: 1778
            -- upvalues: u7 (val), u36 (val), u29 (val), u759 (upval), u760 (upval), u2 (val), u925 (upval)
            -- upvalues: u845 (upval), tankpreview (upval), u762 (upval), u761 (upval)
            local v1, v2 = assemble(u7, u36)

            if not v1 then
                if u29 == u759 then
                    u760 = nil
                end

                return
            end

            if u29 ~= u759 then
                v1:Destroy()
                return
            end

            showtracks(v1)
            slim(v1)

            local v3, v4, v5 = paintcolour(u7, u2)

            if v3 then
                paint(v1, v3, v4, v5, u7.camo)
            end

            darktracks(v1)
            anchorall(v1)

            local HullNode = v2:FindFirstChild("HullNode") or v2.PrimaryPart
            v1.PrimaryPart = HullNode

            v1:PivotTo(u925)
            groundmodel(v1, u845)

            v1.Name = "loaded"
            v5 = viewcorners(v1)
            v4 = false

            if v5 ~= nil then
                v4 = overplate(v5)
            end

            for k, v in pairs(tankpreview:GetChildren()) do
                v:Destroy()
            end

            u762 = v4

            if not v4 then
                u761 = v5
                v1.Parent = tankpreview
            else
                u761 = nil
                v1:Destroy()
            end

            refreshviewnotif()
        end)

        return
    end

    repaintpreview()
end

function repaintpreview() -- Line: 1832; upvalues: tankpreview (val), u3324 (ref), u3320 (val), u3322 (ref)
    local loaded = tankpreview:FindFirstChild("loaded")
    local v1 = u3324 and u3324[u3320[u3322]]

    if loaded and v1 then
        local v2, v3, v4 = paintcolour(v1, u3322)

        if not v2 then
            return
        end

        paint(loaded, v2, v3, v4, v1.camo)
        darktracks(loaded)
    end
end

function roomview() -- Line: 1846; upvalues: u4370 (val)
    return u4370.inroom() or tonumber(shared.SpawnView) == 2
end

function clearpreview() -- Line: 1850; upvalues: u759 (ref), u760 (ref), u761 (ref), u762 (ref), tankpreview (val)
    u759 = u759 + 1
    u760 = nil
    u761 = nil
    u762 = false

    for k, v in pairs(tankpreview:GetChildren()) do
        v:Destroy()
    end

    refreshviewnotif()
end

function u4370.keepmark() -- Line: 1864; upvalues: dock (val)
    return dock:GetAttribute("loadout") == true
end

function u4370.mark() -- Line: 1868; upvalues: u3320 (val)
    for k in pairs(u3320) do
        markslot(k)
    end
end

function markslot(a1)
    -- Line: 1875
    -- upvalues: sel (val), u3320 (val), u3324 (ref), u4370 (val), u3322 (ref), u3269 (val), Parent (val)
    local v1
    local v2 = sel:FindFirstChild(u3320[a1])

    if not v2 then
        return
    end

    local v3 = u3324 and u3324[u3320[a1]]
    local selected = v2:FindFirstChild("selected")
    local loadout = v2:FindFirstChild("loadout")

    if selected then
        v1 = true

        if a1 ~= u4370.hover then
            v1 = false

            if a1 == u3322 then
                v1 = u4370.keepmark()
            end
        end

        selected.Enabled = v1
    end

    if loadout then
        v1 = false

        if v3 ~= nil then
            v1 = true

            if table.find(u3269, v3.hullstr) == nil then
                v1 = false

                if a1 == u3322 then
                    v1 = Parent:GetAttribute("hasloadout") == true
                end
            end
        end

        loadout.Visible = v1
    end
end

function applyselection(a1) -- Line: 1891; upvalues: u3322 (ref), u3324 (ref), u3320 (val), Parent (val), u3269 (val)
    u3322 = a1
    local v1 = u3324 and u3324[u3320[a1]]

    Parent:SetAttribute("airhull", v1 and table.find(u3269, v1.hullstr) and v1.hullstr or nil)
    Parent:SetAttribute("lovehicle", v1 and loadoutkey(v1) or nil)

    for k in pairs(u3320) do
        markslot(k)
    end

    markcamo()
    loadpreview()
    pickdefaultspawn()
end

local u1448 = {"MapBGDetail", "LineContainer", "LineBG", "mapexpand"}

function dockmap(a1)
    -- Line: 1910
    -- upvalues: u3332 (ref), u766 (ref), MapBG (val), u1448 (val), GameGui (val), img (val), ImageTransparency (val)
    -- upvalues: u4285 (val)
    local v1

    if a1 == u3332 then
        return
    end

    if a1 and not u3332 then
        shared.mapdocked = true
        u766 = MapBG.Parent

        for k, v in pairs(u1448) do
            v1 = GameGui:FindFirstChild(v)

            if v1 then
                v1:SetAttribute("vis_before", v1.Visible)

                v1.Visible = false
            end
        end
    end

    u3332 = a1
    img.ImageTransparency = if a1 ~= "mini" then ImageTransparency else 1

    if a1 then
        MapBG.AnchorPoint = Vector2.new(0.5, 0.5)
        MapBG.Position = UDim2.new(0.5, 0, 0.5, 0)
        MapBG.Size = UDim2.new(1, 0, 1, 0)
        MapBG.Visible = true
        MapBG.Parent = not (a1 ~= "mini") and img or u4285

        return
    end

    shared.mapdocked = false
    MapBG.Parent = u766 or GameGui

    for k2, i in pairs(u1448) do
        v1 = GameGui:FindFirstChild(i)

        if v1 and v1:GetAttribute("vis_before") ~= nil then
            v1.Visible = v1:GetAttribute("vis_before")
            v1:SetAttribute("vis_before", nil)
        end
    end

    if shared.restoremap then
        shared.restoremap()
    end
end

function refreshdock() -- Line: 1955; upvalues: Parent (val), minimap (val)
    dockmap(if not Parent.Enabled then nil else if not minimap.Visible then "proj" else "mini")
end

for k6, n in pairs(u1448) do
    local u3362 = GameGui:FindFirstChild(n)

    if u3362 then
        (u3362:GetPropertyChangedSignal("Visible")):Connect(function()
            -- Line: 1965
            -- upvalues: u3332 (ref), u3362 (val)
            if u3332 and u3362.Visible then
                u3362.Visible = false
            end
        end)
    end
end

function canshow() -- Line: 1973; upvalues: Intermission (val), PreMatchTimer (val)
    if _G.spectating then
        return false
    end

    if not Intermission.Value and not PreMatchTimer.Value then
        if workspace:GetAttribute("game_over") then
            return false
        end

        return true
    end

    return false
end

function refreshviewnotif() -- Line: 1981; upvalues: viewnotif (val), u762 (ref), Parent (val)
    viewnotif.Visible = u762
        and roomview() and not _G.spectating and Parent:GetAttribute("customise") ~= true
end

function refreshsel()
    -- Line: 1985
    -- upvalues: Parent (val), u4370 (val), sel (val), minimap (val), mappreview (val), dock (val), bottom (val)
    -- upvalues: side (val), mapcard (val), spectate (val)
    local v1 = canshow()
    local v2 = Parent:GetAttribute("customise") == true
    local v3 = u4370.inroom()
    sel.Visible = v1 and not v2 and not v3
    minimap.Visible = v1 and not v2 and not v3 and mapfolder() ~= nil
    mappreview.Visible = not v2 and not v3 and not minimap.Visible
    dock.Visible = v1 and not v2
    bottom.Visible = sel.Visible
    side.Visible = not v2 and not v3
    u4370.back.Visible = dock.Visible and v3
    local Visible = minimap.Visible or mappreview.Visible or spectate.Visible
    mapcard.Visible = Visible

    placeside()
    placedock()
    refreshdock()
    refreshviewnotif()
end

function mapfolder() -- Line: 2006; upvalues: Map (val)
    return Map and Map:FindFirstChildWhichIsA("Folder")
end

function mapdisplay(a1) -- Line: 2010; upvalues: u644 (val)
    return a1 and (u644[a1.Name] or a1.Name)
end

function modedisplay() -- Line: 2014
    local Attribute = workspace:GetAttribute("challenge_mode")

    if typeof(Attribute) == "string" and Attribute ~= "" then
        return (Attribute:sub(1, 1):upper()) .. Attribute:sub(2)
    end

    return workspace:GetAttribute("gamemode")
end

function mapmode() -- Line: 2024
    local v1 = mapdisplay(mapfolder())
    local v2 = modedisplay()

    if v1 and v2 then
        return (("%*, %*"):format(v1, v2))
    end

    return v1 or v2 or ""
end

function refreshmapcard()
    -- Line: 2035
    -- upvalues: Intermission (val), PreMatchTimer (val), u600 (val), minimap (val), slottext (val), detail (val)
    -- upvalues: status (val), ImageLabel (val)
    local v1 = mapfolder()
    local Name = v1 and v1.Name or ""
    local Value = Intermission.Value or PreMatchTimer.Value
    local v2 = mapdisplay(v1) or ""
    local v3 = tostring((modedisplay()) or ""):upper()
    local Attribute = u600.map[Name] or v1 and v1:GetAttribute("MapImage") or ""
    local v4 = minimap:FindFirstChild("slottext")
    v1 = minimap:FindFirstChild("detail")
    slottext.Text = v2
    detail.Text = not Value and v3 or status.Text:upper()
    ImageLabel.Image = Attribute

    if v4 then
        v4.Text = v2
    end

    if v1 then
        v1.Text = v3
    end
end

function refreshtop()
    -- Line: 2053
    -- upvalues: Intermission (val), PreMatchTimer (val), info_2 (val), status (val), u4104 (val)
    local Value = Intermission.Value or PreMatchTimer.Value
    local v1 = not Value
    info_2.Text = mapmode()

    refreshmapcard()

    status.Visible = not v1
    info_2.Visible = v1 and info_2.Text ~= ""
    u4104.Visible = false
end

function setbar(a1, a2) -- Line: 2065
    local v1 = math.clamp(a2, 0, 1)
    a1.Size = UDim2.new(v1, 0, 1, 0)
    a1.Position = UDim2.new(v1, 0, 0.5, 0)
end

function fillbar(a1, a2, a3) -- Line: 2072; upvalues: TweenService (val)
    local v1 = math.clamp(a2, 0, 1)
    TweenService:Create(
        a1,
        a3,
        {Size = UDim2.new(v1, 0, 1, 0), Position = UDim2.new(v1, 0, 0.5, 0)}
    ):Play()
end

function refreshpicked() -- Line: 2081; upvalues: u782 (ref), TweenService (val), u4355 (val), u781 (ref)
    local img

    for k, v in pairs(u782) do
        img = v.img
        TweenService:Create(
            img,
            u4355,
            {
                ImageTransparency = if u781 == nil then 0.1 else if k ~= u781 then 0.45 else 0.1,
            }
        ):Play()
    end
end

function clearvote() -- Line: 2089; upvalues: u783 (ref), u782 (ref), u781 (ref), u4187 (val), template (val)
    for k, v in pairs(u783) do
        v:Disconnect()
    end

    u783 = {}
    u782 = {}
    u781 = nil

    for k2, i in pairs(u4187:GetChildren()) do
        if i:IsA("TextButton") and i ~= template then
            i:Destroy()
        end
    end
end

function dockvote(a1) -- Line: 2105; upvalues: u4365 (val), TweenService (val), main (val), u4370 (val)
    if u4365.on == a1 then
        return
    end

    u4365.on = a1
    local move = u4365.move
    local v1 = {Size = unscale(a1 and u4365.size or u4365.home, u4370.k)}
    local pos = a1 and u4365.pos or u4365.homepos
    v1.Position = pos

    TweenService:Create(main, move, v1):Play()
end

function overvote() -- Line: 2116; upvalues: main (val)
    local UserInputService = game:GetService("UserInputService")
    local LastInputType = UserInputService:GetLastInputType()

    if LastInputType ~= Enum.UserInputType.MouseMovement
        and LastInputType ~= Enum.UserInputType.MouseButton1
        and LastInputType ~= Enum.UserInputType.MouseButton2
        and LastInputType ~= Enum.UserInputType.MouseWheel then
        return false
    end

    local v1 = (UserInputService:GetMouseLocation()) - game:GetService("GuiService"):GetGuiInset()
    local AbsolutePosition = main.AbsolutePosition
    local AbsoluteSize = main.AbsoluteSize
    local v2 = false

    if AbsolutePosition.X <= v1.X then
        v2 = false

        if v1.X <= AbsolutePosition.X + AbsoluteSize.X then
            v2 = false

            if AbsolutePosition.Y <= v1.Y then
                v2 = v1.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    return v2
end

function queuedock() -- Line: 2131; upvalues: u4365 (val), vote (val), u781 (ref)
    local v1 = u4365
    v1.gen = v1.gen + 1
    local gen = u4365.gen

    task.spawn(function() -- Line: 2136; upvalues: u4365 (upval), gen (val), vote (upval), u781 (upval)
        local v1 = os.clock() + u4365.delay

        while os.clock() < v1 do
            task.wait(u4365.poll)

            if gen == u4365.gen and vote.Visible and u781 then
                if overvote() then
                    v1 = math.max(v1, (os.clock()) + u4365.linger)
                end

                continue
            end

            return
        end

        dockvote(true)
    end)
end

function hidevote() -- Line: 2153; upvalues: u3347 (ref), u3349 (ref), u4365 (val), vote (val)
    u3347 = nil
    u3349 = nil
    u4365.gen = u4365.gen + 1
    vote.Visible = false

    dockvote(false)
    clearvote()
end

function showvote(a1, a2, a3)
    -- Line: 2164
    -- upvalues: u4365 (val), u3347 (ref), u3349 (ref), title (val), u4430 (val), u600 (val), template (val)
    -- upvalues: u4187 (val), u782 (ref), u783 (ref), u781 (ref), RemoteFunction (val), bar (val), vote (val)
    local v1
    clearvote()

    local v2 = u4365
    v2.gen = v2.gen + 1

    dockvote(false)

    u3347 = a1
    u3349 = not (typeof(a3) ~= "number") and a3 > 0 and a3 or nil
    local v3 = u4430[a1] or ("%* VOTING"):format((tostring(a1):upper()))
    title.Text = v3
    v2 = u600[a1] or {}

    for k, v in pairs(a2) do
        v1 = template:Clone()
        v1.Name = v
        v1.LayoutOrder = k
        v1.img.Image = v2[v] or ""
        v1.img.ImageTransparency = 0.1
        v1.detail.name.Text = v

        setbar(v1.votes.bar, 0)

        v1.Visible = true
        v1.Parent = u4187
        u782[v] = v1

        table.insert(
            u783,
            (v1.MouseButton1Click:Connect(function()
                -- Line: 2194
                -- upvalues: u4365 (upval), u781 (upval), RemoteFunction (upval), a1 (val), v (val), u3347 (upval)
                local v1 = u4365
                v1.gen = v1.gen + 1
                u781 = RemoteFunction:InvokeServer("vote", a1, v) and v or nil

                refreshpicked()

                if u781 and u3347 == a1 then
                    queuedock()
                end
            end))
        )
    end

    setbar(bar, 1)

    vote.Visible = true
end

function refreshvotes(a1) -- Line: 2212; upvalues: u782 (ref), u4355 (val)
    local v1 = {}
    local v2 = 0

    for k, v in pairs(a1) do
        v1[v] = (v1[v] or 0) + 1
        v2 = v2 + 1
    end

    for k2, i in pairs(u782) do
        fillbar(i.votes.bar, v2 > 0 and (v1[k2] or 0) / v2 or 0, u4355)
    end
end

function fitcurr(a1) -- Line: 2226; upvalues: u778 (val), u4074 (val), TextService (val)
    local TextLabel = a1 and a1:FindFirstChild("TextLabel")

    if TextLabel and TextLabel:IsA("TextLabel") then
        local v1 = u778[a1]

        if not v1 then
            u778[a1] = {ratio = 1, base = a1.Size}
        end

        local v2 = math.max(u4074 and u4074.Scale or 1, 0.001)
        local v3 = TextLabel.AbsoluteSize.Y / v2
        local UIPadding = TextLabel:FindFirstChildOfClass("UIPadding")
        local v4 = 0
        local v5 = 0
        local v6 = 0

        if UIPadding then
            v6 = UIPadding.PaddingLeft.Scale + UIPadding.PaddingRight.Scale
            v4 = UIPadding.PaddingLeft.Offset + UIPadding.PaddingRight.Offset
            v5 = UIPadding.PaddingTop.Offset + UIPadding.PaddingBottom.Offset
                + (UIPadding.PaddingTop.Scale + UIPadding.PaddingBottom.Scale) * v3
        end

        local v7 = v3 - v5
        v5 = a1.AbsoluteSize.X / v2

        if not (v7 <= 0) and not (v5 <= 0) and not (v6 >= 1) then
            if v1.text == TextLabel.Text
                and v1.h
                and (math.abs(v1.h - v7)) < 0.5 then
                return
            end

            v1.text = TextLabel.Text
            v1.h = v7
            v3 = Instance.new("GetTextBoundsParams")
            v3.Text = TextLabel.Text
            v3.Font = TextLabel.FontFace
            v3.Size = math.clamp(math.floor(v7), 1, 100)
            v3.Width = (1 / 0)
            local success, err = pcall(TextService.GetTextBoundsAsync, TextService, v3)

            if success and err then
                local v8 = math.max((err.X + v4 + 3) / (1 - v6) / (v5 / v1.ratio), 1)

                if (math.abs(v8 - v1.ratio)) < 0.01 then
                    return
                end

                v1.ratio = v8
                a1.Size = UDim2.new(v1.base.X.Scale * v8, v1.base.X.Offset * v8, v1.base.Y.Scale, v1.base.Y.Offset)
            end
        end
    end
end

function topbtn(a1) -- Line: 2280; upvalues: top (val), bottom (val), right (val)
    return top:FindFirstChild(a1, true)
        or bottom:FindFirstChild(a1, true) or right:WaitForChild(a1)
end

function livespawn(a1) -- Line: 2284
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if typeof(a1) == "Instance" then
            v1 = a1:IsA("BasePart") and a1.Parent ~= nil
        end
    end

    return v1
end

function ownspawn(a1) -- Line: 2288; upvalues: LocalPlayer (val)
    local Team = LocalPlayer.Team
    local v1 = livespawn(a1)

    if v1 then
        v1 = false

        if Team ~= nil then
            v1 = a1.Name == ("%*Spawn"):format((Team.Name:gsub(" ", "")))
        end
    end

    return v1
end

function friendlyspawn(a1) -- Line: 2294; upvalues: u3320 (val), u3322 (ref)
    if not ownspawn(a1) then
        return false
    end

    local v1 = true

    if a1:GetAttribute("spawntype") == "air" then
        v1 = u3320[u3322] == "slot5"
    end

    return v1
end

function pickdefaultspawn() -- Line: 2300
    if friendlyspawn(shared.selspawn) then
        return
    end

    local Spawns = workspace:FindFirstChild("Spawns")

    if not Spawns then
        return
    end

    for k, v in pairs(Spawns:GetChildren()) do
        if friendlyspawn(v) then
            if shared.selectspawn then
                shared.selectspawn(v)
                return
            end

            shared.selspawn = v

            return
        end
    end
end

function spawnbtn(a1) -- Line: 2320; upvalues: u4370 (val), MapBG (val)
    local v1
    local mini = u4370.mini
    local btn = mini.btn
    local Parent = btn and btn.Parent and btn:FindFirstChild("part")

    if Parent and Parent.Value == a1 and btn:IsDescendantOf(MapBG) then
        return btn
    end

    mini.btn = nil

    if not livespawn(a1) then
        return nil
    end

    for k, v in pairs(MapBG:GetDescendants()) do
        v1 = false

        if v.Name == "Spawn" then
            v1 = v:IsA("GuiButton") and v:FindFirstChild("part")
        end

        if v1 and v1.Value == v2 then
            mini.btn = v
            return v
        end
    end

    return nil
end

function nearestspawn(a1) -- Line: 2344; upvalues: img (val), u4370 (val), MapBG (val)
    local Magnitude, Visible
    local Value = nil
    local v1 = math.max(img.AbsoluteSize.X * u4370.mini.reach, u4370.mini.reachmin)

    for k, v in pairs(MapBG:GetDescendants()) do
        Visible = false

        if v.Name == "Spawn" then
            Visible = v:IsA("GuiButton") and v.Visible and v:FindFirstChild("part")
        end

        if Visible and ownspawn(Visible.Value) then
            Magnitude = (v.AbsolutePosition + v.AbsoluteSize * 0.5 - v2).Magnitude

            if Magnitude <= v1 then
                Value = Visible.Value
                v1 = Magnitude
            end
        end
    end

    return Value
end

function markspawn() -- Line: 2362; upvalues: u4370 (val), img (val), u3332 (ref), minimap (val)
    local mini = u4370.mini
    local mark = img:FindFirstChild("mark")

    if not mark then
        return
    end

    local Visible = false

    if u3332 == "mini" then
        Visible = minimap.Visible
    end

    if Visible and not ownspawn(shared.selspawn) then
        pickdefaultspawn()
    end

    local v1 = Visible and spawnbtn(shared.selspawn) or nil
    local v2 = v1 and v1.AbsolutePosition + v1.AbsoluteSize * 0.5 - img.AbsolutePosition
        or nil
    local AbsoluteSize = img.AbsoluteSize
    local Visible_2 = false

    if v2 ~= nil then
        Visible_2 = v1.Visible

        if Visible_2 then
            Visible_2 = false

            if 0 <= v2.X then
                Visible_2 = false

                if 0 <= v2.Y then
                    Visible_2 = false

                    if v2.X <= AbsoluteSize.X then
                        Visible_2 = v2.Y <= AbsoluteSize.Y
                    end
                end
            end
        end
    end

    if mark.Visible ~= Visible_2 then
        mark.Visible = Visible_2
    end

    if not Visible_2 then
        return
    end

    local v3 = math.round(v1.AbsoluteSize.X * mini.grow)
    local v4 = os.clock() % mini.pulse / mini.pulse
    local v5 = 1 - (1 - v4) ^ 3
    local core = mark:FindFirstChild("core")
    local pulse = mark:FindFirstChild("pulse")
    local ring = mark:FindFirstChild("ring")
    local selected = v1:FindFirstChild("selected")
    mark.Position = UDim2.fromOffset(math.round(v2.X), (math.round(v2.Y)))
    mark.Size = UDim2.fromOffset(v3, v3)

    if core then
        core.BackgroundColor3 = v1.BackgroundColor3
    end

    if ring then
        ring.Visible = selected ~= nil

        if selected then
            ring.Image = selected.Image
            ring.ImageColor3 = selected.ImageColor3
            ring.Size = UDim2.fromOffset(selected.AbsoluteSize.X, selected.AbsoluteSize.Y)
        end
    end

    if pulse then
        pulse.Size = UDim2.fromScale(1 + v5 * mini.spread, 1 + v5 * mini.spread)
        pulse.BackgroundTransparency = mini.fade + (1 - mini.fade) * v4
    end
end

function u4370.leaveroom(a1)
    -- Line: 2417
    -- upvalues: u4370 (val), Parent (val), dock (val), sel (val), u3320 (val), u3322 (ref)
    if not u4370.inroom() then
        return
    end

    local GuiService = game:GetService("GuiService")
    local v1 = GuiService.SelectedObject == u4370.back

    Parent:SetAttribute("loadoutroom", nil)

    if a1 ~= true then
        dock:SetAttribute("loadout", nil)
    end

    u4370.regrace()
    refreshsel()

    if v1 then
        local v2 = sel.Visible and sel:FindFirstChild(u3320[u3322]) or nil
        GuiService.SelectedObject = v2
    end
end

function u4370.roomscene(a1) -- Line: 2438
    if tonumber(shared.SpawnView) == 2 then
        task.spawn(a1)
        return
    end

    coverscene(a1)
end

function u4370.backout() -- Line: 2446; upvalues: u4370 (val)
    if u4370.inroom() then
        u4370.roomscene(u4370.leaveroom)
    end
end

function u4370.openroom()
    -- Line: 2453
    -- upvalues: u3322 (ref), u3324 (ref), u3320 (val), u3337 (ref), u4370 (val), dock (val), Parent (val)
    -- upvalues: RunService (val), u762 (ref), tankpreview (val)
    local u0 = u3322
    local v1 = u3324 and u3324[u3320[u0]]

    if v1 and u3337 then
        local u14 = ("%*|%*|%*"):format(v1.hullstr, v1.turretstr, v1.gunstr)

        if u4370.big[u14] then
            dock:SetAttribute("loadout", true)
            return
        end

        local function enter()
            -- Line: 2466
            -- upvalues: u3322 (upval), u0 (val), Parent (upval), dock (upval), RunService (upval), u4370 (upval)
            -- upvalues: u762 (upval), tankpreview (upval), u14 (val)
            if u3322 == u0
                and owncam()
                and canshow()
                and Parent:GetAttribute("customise") ~= true then
                local v1
                local GuiService = game:GetService("GuiService")
                local v2 = GuiService.SelectedObject ~= nil

                hidecamos()
                Parent:SetAttribute("loadoutroom", true)
                dock:SetAttribute("loadout", true)
                refreshsel()

                local v3 = os.clock()

                repeat
                    RunService.RenderStepped:Wait()

                    if not u4370.inroom() or u762 or tankpreview:FindFirstChild("loaded") then
                        break
                    end

                    v1 = os.clock() - v3
                until u4370.fade.wait < v1

                if not u4370.inroom() then
                    return
                end

                if not u762 and tankpreview:FindFirstChild("loaded") then
                    if v2 then
                        GuiService.SelectedObject = u4370.back
                    end

                    return
                end

                u4370.big[u14] = u762 or nil
                u4370.leaveroom(true)
            end
        end

        u4370.roomscene(function() -- Line: 2493; upvalues: enter (val), u4370 (upval)
            local success, err = pcall(enter)

            if not success then
                warn((("[newspawn] loadout room failed: %*"):format(err)))
                u4370.leaveroom()
            end
        end)
    end
end

u4370.back.MouseButton1Click:Connect(u4370.backout)

;(game:GetService("UserInputService")).InputBegan:Connect(function(a1) -- Line: 2506; upvalues: u4370 (val)
    if a1.KeyCode == Enum.KeyCode.ButtonB and not u4370.picking then
        u4370.backout()
    end
end)

function cancelscene() -- Line: 2512
    scenegen = (scenegen or 0) + 1
    scenebusy = false
end

function coverscene(a1) -- Line: 2517; upvalues: u4370 (val), RunService (val)
    if scenebusy then
        return
    end

    if shared.closetransition
        and shared.opentransition
        and not workspace:GetAttribute("loadingmap") then
        scenegen = (scenegen or 0) + 1
        scenebusy = true
        local _scenegen = scenegen

        task.spawn(function() -- Line: 2530; upvalues: u4370 (upval), _scenegen (val), a1 (val), RunService (upval)
            pcall(shared.closetransition, u4370.fade.cover)

            if _scenegen ~= scenegen then
                return
            end

            local success_2, err = pcall(a1)
            scenebusy = false

            if not success_2 then
                warn((("[newspawn] restore failed: %*"):format(err)))
            end

            local frames = u4370.fade.frames

            for i = 1, frames do
                RunService.RenderStepped:Wait()
            end

            if _scenegen ~= scenegen then
                return
            end

            shared.opentransition(u4370.fade.reveal)
        end)

        return
    end

    a1()
end

function respawnlimit() -- Line: 2551
    if workspace:GetAttribute("challenge") == "Challenge3" then
        return 3
    end

    return 5
end

function outofrespawns() -- Line: 2555; upvalues: LocalPlayer (val)
    local v1 = respawnlimit()
    local v2 = LocalPlayer:GetAttribute("respawns") or 0
    local v3 = LocalPlayer:GetAttribute("rt") or 0
    local v4 = false

    if v1 <= v2 then
        v4 = v3 <= 0
    end

    return v4, v2, v3, v1
end

function confirmspend(a1) -- Line: 2563
    if promptbusy then
        return false
    end

    local prompt = other:FindFirstChild("prompt")
    local prompt_2 = prompt and prompt:FindFirstChild("prompt")
    local Buttons = prompt_2 and prompt_2:FindFirstChild("Buttons")
    local Prompt = prompt_2 and prompt_2:FindFirstChild("Prompt")
    local Yes = Buttons and Buttons:FindFirstChild("Yes")
    local No = Buttons and Buttons:FindFirstChild("No")

    if Prompt and Yes and No then
        promptbusy = true
        local u45 = nil
        local u46 = nil
        local u47 = nil

        local function close(a1) -- Line: 2580; upvalues: u46 (ref), u47 (ref), prompt (val), u45 (ref)
            if u46 then
                u46:Disconnect()

                u46 = nil
            end

            if u47 then
                u47:Disconnect()

                u47 = nil
            end

            prompt.Visible = false
            u45 = a1
        end

        Prompt.Text = a1
        prompt_2.Visible = true
        prompt.Visible = true
        u46 = Yes.MouseButton1Click:Connect(function()
            -- Line: 2592
            -- upvalues: u46 (ref), u47 (ref), prompt (val), u45 (ref)
            if u46 then
                u46:Disconnect()

                u46 = nil
            end

            if u47 then
                u47:Disconnect()

                u47 = nil
            end

            prompt.Visible = false
            u45 = true
        end)
        u47 = No.MouseButton1Click:Connect(function()
            -- Line: 2593
            -- upvalues: u46 (ref), u47 (ref), prompt (val), u45 (ref)
            if u46 then
                u46:Disconnect()

                u46 = nil
            end

            if u47 then
                u47:Disconnect()

                u47 = nil
            end

            prompt.Visible = false
            u45 = false
        end)

        repeat
            task.wait()
        until u45 ~= nil or not prompt.Parent

        if u45 ~= nil then
            promptbusy = false
            return u45 == true
        end

        if u46 then
            u46:Disconnect()

            u46 = nil
        end

        if u47 then
            u47:Disconnect()

            u47 = nil
        end

        prompt.Visible = false
        u45 = false
        promptbusy = false

        return true
    end

    return true
end

function unmuffle() -- Line: 2608; upvalues: TweenService (val)
    local SoundService = game:GetService("SoundService")
    local Sounds = SoundService:FindFirstChild("Sounds")
    local Interior = SoundService:FindFirstChild("Interior")
    local v1 = TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)

    if Sounds and Sounds:FindFirstChild("eqgroup") and Sounds:FindFirstChild("EqualizerSoundEffect") then
        TweenService:Create(
            Sounds.EqualizerSoundEffect,
            v1,
            {HighGain = 0}
        ):Play()

        TweenService:Create(
            Sounds.EqualizerSoundEffect,
            v1,
            {MidGain = 0}
        ):Play()
    end

    if Interior and Interior:IsA("SoundGroup") then
        TweenService:Create(
            Interior,
            v1,
            {Volume = 0.3}
        ):Play()
    end
end

function dospawn()
    -- Line: 2624
    -- upvalues: u3337 (ref), u3953 (val), Intermission (val), PreMatchTimer (val), Notification (val)
    -- upvalues: Notifications (val), u3320 (val), u3322 (ref), ReplicatedStorage (val), u3339 (ref), Parent (val)
    -- upvalues: SpawnClick (val)
    if not u3337 or shared.RTB ~= false or u3953:FindFirstChild("LoadingGui") then
        return
    end

    if not Intermission.Value and not PreMatchTimer.Value then
        if not workspace:GetAttribute("game_over")
            and workspace:GetAttribute("game_ready")
            and workspace:GetAttribute("challenge") then
            local SpawnGui, _scenegen
            local v1, v2, v3, v4 = outofrespawns()

            if v1 then
                Notification.New(
                    Notifications,
                    "Out of respawns!",
                    true,
                    {TextColor3 = Color3.fromRGB(255, 82, 47)}
                )

                respawnprompt:FireServer()

                return
            end

            if not ownspawn(shared.selspawn) then
                pickdefaultspawn()
            end

            if not ownspawn(shared.selspawn) then
                Notification.New(
                    Notifications,
                    "Pick a spawn point first!",
                    false,
                    {TextColor3 = Color3.fromRGB(255, 190, 70)}
                )
                return
            end

            v1 = u3320[u3322]

            if shared.selspawn:GetAttribute("spawntype") == "air" and v1 ~= "slot5" then
                Notification.New(
                    Notifications,
                    "That spawn point is air only!",
                    false,
                    {TextColor3 = Color3.fromRGB(255, 82, 47)}
                )
                return
            end

            u3337 = false

            if not css:InvokeServer() then
                u3337 = true
                return
            end

            if v4 < v2
                and v3 > 0
                and not confirmspend((("Use 1 respawn token to spawn? You currently have %*"):format(v3))) then
                u3337 = true
                return
            end

            if v1 == "slot5" and workspace:GetAttribute("heli_spawn") then
                if not Intermission.Value
                    and not PreMatchTimer.Value
                    and not workspace:GetAttribute("game_over")
                    and workspace:GetAttribute("game_ready") then
                    unmuffle()

                    task.spawn(function() -- Line: 2699; upvalues: ReplicatedStorage (upval)
                        local Click = ReplicatedStorage:FindFirstChild("Click")

                        if not Click then
                            return
                        end

                        local v1 = Click:Clone()
                        v1.Parent = workspace.Projectiles

                        v1:Play()
                        task.wait(v1.TimeLength)
                        v1:Destroy()
                    end)

                    cancelscene()

                    _scenegen = scenegen

                    if shared.closetransition then
                        shared.closetransition()
                    end

                    if _scenegen ~= scenegen then
                        u3337 = true
                        return
                    end

                    u3339 = true
                    Parent.Enabled = false

                    refreshdock()

                    SpawnGui = u3953:FindFirstChild("SpawnGui")

                    if SpawnGui then
                        SpawnGui.Enabled = false
                    end

                    SpawnClick:FireServer(v1, shared.selspawn)

                    if shared.refreshMapGraphics then
                        task.defer(shared.refreshMapGraphics)
                    end

                    task.delay(
                        5,
                        function() -- Line: 2737; upvalues: u3337 (upval)
                            u3337 = true
                        end
                    )

                    return
                end

                u3337 = true

                return
            end

            local v5, v6 = (ReplicatedStorage:WaitForChild("canspawn")):InvokeServer(v1)

            if v6 == 1 then
                Notification.New(
                    Notifications,
                    "Map is too small to spawn this!",
                    false,
                    {TextColor3 = Color3.fromRGB(255, 82, 47)}
                )
            elseif v6 == 2 then
                Notification.New(
                    Notifications,
                    "Cannot spawn this in challenges!",
                    false,
                    {TextColor3 = Color3.fromRGB(255, 82, 47)}
                )
            end

            if not v5 then
                u3337 = true
                return
            end

            if not Intermission.Value
                and not PreMatchTimer.Value
                and not workspace:GetAttribute("game_over")
                and workspace:GetAttribute("game_ready") then
                unmuffle()

                task.spawn(function() -- Line: 2699; upvalues: ReplicatedStorage (upval)
                    local Click = ReplicatedStorage:FindFirstChild("Click")

                    if not Click then
                        return
                    end

                    local v1 = Click:Clone()
                    v1.Parent = workspace.Projectiles

                    v1:Play()
                    task.wait(v1.TimeLength)
                    v1:Destroy()
                end)

                cancelscene()

                _scenegen = scenegen

                if shared.closetransition then
                    shared.closetransition()
                end

                if _scenegen ~= scenegen then
                    u3337 = true
                    return
                end

                u3339 = true
                Parent.Enabled = false

                refreshdock()

                SpawnGui = u3953:FindFirstChild("SpawnGui")

                if SpawnGui then
                    SpawnGui.Enabled = false
                end

                SpawnClick:FireServer(v1, shared.selspawn)

                if shared.refreshMapGraphics then
                    task.defer(shared.refreshMapGraphics)
                end

                task.delay(
                    5,
                    function() -- Line: 2737; upvalues: u3337 (upval)
                        u3337 = true
                    end
                )

                return
            end

            u3337 = true

            return
        end

        Notification.New(
            Notifications,
            "Wait for the challenge to start!",
            false,
            {TextColor3 = Color3.fromRGB(255, 190, 70)}
        )

        return
    end

    Notification.New(
        Notifications,
        "Wait for the round to start!",
        false,
        {TextColor3 = Color3.fromRGB(255, 190, 70)}
    )
end

v1 = GameGui:WaitForChild("GameStart")
local TextLabel = v1:WaitForChild("TextLabel")
local TextLabel_2 = GameGui:WaitForChild("Timer"):WaitForChild("TextLabel")

;(TextLabel:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 2748; upvalues: status (val), TextLabel (val)
    status.Text = TextLabel.Text
    refreshmapcard()
end)

;(TextLabel_2:GetPropertyChangedSignal("Text")):Connect(function()
    -- Line: 2754
    -- upvalues: status_2 (val), TextLabel_2 (val)
    status_2.Text = TextLabel_2.Text
    timeractive = true

    refreshtop()
end)

v1.Visible = false
status.Text = TextLabel.Text
status_2.Text = TextLabel_2.Text
local Music = GameGui:WaitForChild("Music")
local MapName = Music:WaitForChild("MapName")

local function v23() -- Line: 2770; upvalues: MapName (val), name (val)
    local v1 = MapName.Text:match("^%s*(.-)%s*$")
    name.Text = not (v1 == "") and v1 or "..."
end

local function v24() -- Line: 2776; upvalues: u3953 (val), Music (val), Parent (val)
    local gameplay = u3953:FindFirstChild("gameplay")
    Music.Visible = not Parent.Enabled and not (gameplay and gameplay.Enabled)
end

_G.refreshmusicvis = v24

local function v25(a1) -- Line: 2784; upvalues: txt (val), TweenService (val), u4345 (val), u4340 (val)
    txt.Text = "♫"
    txt.TextTransparency = 0
    local v1 = TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

    TweenService:Create(
        txt,
        v1,
        {TextColor3 = a1 and u4345 or u4340}
    ):Play()
end

;(MapName:GetPropertyChangedSignal("Text")):Connect(v23)
;(Parent:GetPropertyChangedSignal("Enabled")):Connect(v24)

v8.MouseButton1Click:Connect(function() -- Line: 2796
    if _G.togglemusicmute then
        _G.togglemusicmute()
    end
end)

_G.onmusicmutestate = v25
v23()
v24()
v25(shared.musicmuted == true)

;(Parent:GetPropertyChangedSignal("Enabled")):Connect(function() -- Line: 2810
    if _G.refreshgameguivis then
        _G.refreshgameguivis()
    end
end)

task.defer(function() -- Line: 2818
    if _G.refreshgameguivis then
        _G.refreshgameguivis()
    end

    if _G.refreshpointsbar then
        _G.refreshpointsbar()
    end
end)

for k7, m in pairs(u3320) do
    local u3198 = sel:FindFirstChild(m)
    v3 = u3198 and slotview(u3198)

    if v3 then
        (v3:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 2832; upvalues: u3198 (val)
            refitslot(u3198)
        end)
    end
end

SlotVP.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 2839
    -- upvalues: u3324 (ref), u3335 (ref), u3322 (ref), u3320 (val)
    if not a3 then
        return
    end

    u3324 = a3
    u3335 = u3335 + 1
    local u5 = u3335

    task.spawn(function() -- Line: 2847; upvalues: u3322 (upval), u3320 (upval), u5 (val), u3335 (upval)
        local v1 = {u3322}

        for k in pairs(u3320) do
            if k ~= u3322 then
                table.insert(v1, k)
            end
        end

        for k2, v in pairs(v1) do
            if u5 ~= u3335 then
                return
            end

            refreshslot(v)
            task.wait()
        end

        if u5 ~= u3335 then
            return
        end

        applyselection(u3322)
        refreshcamo()
    end)
end)

task.spawn(function() -- Line: 2871; upvalues: ReplicatedStorage (val), u3269 (val), SlotVP (val)
    local success, err = pcall(function() -- Line: 2872; upvalues: ReplicatedStorage (upval)
        return ReplicatedStorage:WaitForChild("requesthelis"):InvokeServer()
    end)

    if success and typeof(err) == "table" then
        for k, v in pairs(err) do
            table.insert(u3269, v)
        end
    end

    SlotVP:FireServer("init")
end)

;(ReplicatedStorage:WaitForChild("Loaded")).OnClientEvent:Connect(function(a1)
    -- Line: 2886
    -- upvalues: info (val), LocalPlayer (val), right (val)
    if not a1 then
        return
    end

    shared.plrdata = a1
    local name = info:FindFirstChild("name")
    local icon = info:FindFirstChild("icon")
    local level = info:FindFirstChild("level")
    local levelbar = info:FindFirstChild("levelbar")

    if name then
        name.Text = LocalPlayer.DisplayName
    end

    if icon then
        icon.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=420&h=420"):format(LocalPlayer.UserId)
    end

    local xp = a1.xp
    local v1 = 1000
    local v2 = 1

    while v1 <= xp do
        xp = xp - v1
        v1 = v1 + 500
        v2 = v2 + 1
    end

    if level then
        level.Text = ("Level %*"):format(v2)
    end

    if levelbar then
        local GuiObject = levelbar:FindFirstChildWhichIsA("GuiObject")

        if GuiObject then
            GuiObject.Size = UDim2.new(xp / v1, 0, 1, 0)
        end
    end

    local inventory = a1.inventory and a1.inventory.currency

    if inventory then
        local v3 = right:FindFirstChild("yen", true)
        local v4 = right:FindFirstChild("quid")
        v1 = v3 and v3:FindFirstChild("TextLabel")
        v3 = v4 and v4:FindFirstChild("TextLabel")

        if v1 then
            v1.Text = ("💴 %*"):format((short(inventory.maincurr)))
        end

        if v3 then
            v3.Text = ("💷 %*"):format((short(inventory.secondarycurr)))
        end
    end

    refreshtokens()
end)

function refreshtokens() -- Line: 2935; upvalues: right (val), LocalPlayer (val)
    local tokens = right:FindFirstChild("tokens")
    local TextLabel = tokens and tokens:FindFirstChild("TextLabel")
    local v1 = tonumber((LocalPlayer:GetAttribute("rt"))) or 0

    if TextLabel then
        TextLabel.Text = ("💶 %*"):format(if v1 ~= (1 / 0) then short(v1) else "∞")
    end
end

;(LocalPlayer:GetAttributeChangedSignal("rt")):Connect(refreshtokens)

v1 = right:FindFirstChild("moretokens")

if v1 and v1:IsA("GuiButton") then
    v1.MouseButton1Click:Connect(function() -- Line: 2950
        respawnprompt:FireServer()
    end)
end

refreshtokens()
hidevote()

v15.OnClientEvent:Connect(function(a1, a2, a3, a4, ...)
    -- Line: 2960
    -- upvalues: u4430 (val), u3347 (ref), u3349 (ref), bar (val), u4360 (val)
    if a1 == "vote" then
        if u4430[a2] and typeof(a3) == "table" then
            showvote(a2, a3, a4)
            return
        end

        return
    end

    if a1 == "stopvoting" then
        if not u3347 then
            return
        end

        if a2 ~= nil and a2 ~= true and a2 ~= u3347 then
            return
        end

        hidevote()

        return
    end

    if a1 == "updatevotes" then
        local v1 = ...

        if a2 == u3347 and typeof(v1) == "table" then
            refreshvotes(v1)
            return
        end

        return
    end

    if a1 == "updatetime"
        and u3347
        and u3349
        and typeof(a2) == "string"
        and a2:match("^Vote For") then
        fillbar(bar, (tonumber(a3) or 0) / u3349, u4360)
    end
end)

function restorespawn() -- Line: 2982; upvalues: u3337 (ref), u3339 (ref), Parent (val)
    u3337 = true
    coverscene(function() -- Line: 2985; upvalues: u3339 (upval), Parent (upval)
        u3339 = false
        Parent.Enabled = true

        hidecamos()
        refreshsel()
    end)
end

SpawnClick.OnClientEvent:Connect(function(a1) -- Line: 2993; upvalues: u3339 (ref), Parent (val)
    if a1 ~= "enable" then
        if a1 == "disable" then
            restorespawn()
        end

        return
    end

    cancelscene()

    u3339 = true
    Parent.Enabled = false

    refreshdock()
end)

task.spawn(function() -- Line: 3005; upvalues: u3339 (ref), u3953 (val), Notification (val), Notifications (val)
    local SpawnGui
    local v1 = nil

    while task.wait(1) do
        if not u3339 or ownchassis() or _G.spectating then
            v1 = nil
        elseif not v1 then
            v1 = os.clock()
        elseif 10 <= os.clock() - v1 then
            v1 = nil
            SpawnGui = u3953:FindFirstChild("SpawnGui")

            if SpawnGui then
                SpawnGui.Enabled = true
            end

            Notification.New(
                Notifications,
                "Spawn failed. Try again!",
                false,
                {TextColor3 = Color3.fromRGB(255, 82, 47)}
            )

            restorespawn()
        end
    end
end)

local u1850 = os.clock()

function v15(a1) -- Line: 3029; upvalues: Parent (val)
    local Parent_2

    while a1 do
        if a1 == Parent then
            break
        end

        if not a1.Visible then
            return false
        end

        Parent_2 = a1.Parent
    end

    local Enabled = false

    if a1 == Parent then
        Enabled = Parent.Enabled
    end

    return Enabled
end

local function covered() -- Line: 3039; upvalues: u4350 (val), u3953 (val)
    local v1, v2

    for k, v in pairs(u4350) do
        v1 = u3953

        for k2, i in pairs(v) do
            v1 = v1 and v1:FindFirstChild(i)
        end

        v2 = v1 and v1:FindFirstAncestorWhichIsA("LayerCollector")

        if v1 and v1.Visible and v2 and v2.Enabled then
            return true
        end
    end

    return false
end

;(Parent:GetPropertyChangedSignal("Enabled")):Connect(function() -- Line: 3055; upvalues: Parent (val), u1850 (ref)
    if Parent.Enabled then
        u1850 = os.clock()
    end
end)

function u4370.regrace() -- Line: 3061; upvalues: u1850 (ref)
    u1850 = os.clock()
end

function u4370.guarded() -- Line: 3066; upvalues: u1850 (ref)
    return os.clock() - u1850 < 0.5
end

v23 = _G

function v23.quickdeploy() -- Line: 3070; upvalues: u1850 (ref), covered (val), sel (val), Parent (val)
    if not (os.clock() - u1850 < 0.5) and not covered() then
        local Enabled
        local Parent_2 = sel

        while Parent_2 do
            if Parent_2 == Parent then
                break
            end

            if Parent_2.Visible then
                Parent_2 = Parent_2.Parent
                continue
            else
                Enabled = false
            end

            if not Enabled then
                return
            end

            dospawn()

            return
        end

        Enabled = false

        if Parent_2 == Parent then
            Enabled = Parent.Enabled
        end

        if not Enabled then
            return
        end

        dospawn()
    end
end

task.spawn(require(ReplicatedStorage:WaitForChild("keycaps")).start)

v10.MouseButton1Click:Connect(function() -- Line: 3080; upvalues: vkf (val)
    vkf.Visible = not vkf.Visible
end)

local u1896 = GameGui:WaitForChild("newsettings")
local dailyquest = GameGui:WaitForChild("dailyquest")
local leaderboard = GameGui:WaitForChild("leaderboard")
local ct = topbtn("ct")

;(topbtn("settings")).MouseButton1Click:Connect(function() -- Line: 3090; upvalues: u1896 (val)
    u1896.Visible = not u1896.Visible

    if shared.zoomed then
        shared.zoomed.Value = false

        if shared.storeZoom then
            shared.zoom = shared.storeZoom
        end

        if shared.baseFov then
            shared.fov = shared.baseFov
        end
    end

    _G.settingsshowing = u1896.Visible
end)

;(topbtn("dq")).MouseButton1Click:Connect(function() -- Line: 3108; upvalues: leaderboard (val), dailyquest (val)
    if leaderboard.Visible then
        return
    end

    dailyquest.Visible = not dailyquest.Visible
end)

ct.MouseButton1Click:Connect(function() -- Line: 3114; upvalues: ReplicatedStorage (val)
    ReplicatedStorage:WaitForChild("ChangeTeam"):FireServer()
end)

function v24() -- Line: 3118; upvalues: ct (val), LocalPlayer (val)
    ct.Visible = LocalPlayer:GetAttribute("zonky") == true
end

;(LocalPlayer:GetAttributeChangedSignal("zonky")):Connect(v24)
v24()

ReplicatedStorage:WaitForChild("ChangeTeam").OnClientEvent:Connect(function() -- Line: 3127
    task.defer(pickdefaultspawn)
end)

local u1950 = nil

local function v26(a1) -- Line: 3134
    local UserInputType = a1.UserInputType
    local v1 = true

    if UserInputType ~= Enum.UserInputType.MouseButton1 then
        v1 = UserInputType == Enum.UserInputType.Touch
    end

    return v1
end

MapBG.InputBegan:Connect(function(a1) -- Line: 3140; upvalues: u3332 (ref), u1950 (ref)
    if u3332 == "mini" then
        local UserInputType = a1.UserInputType
        local v1 = true

        if UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = UserInputType == Enum.UserInputType.Touch
        end

        if v1 then
            u1950 = Vector2.new(a1.Position.X, a1.Position.Y)
        end
    end
end)

MapBG.InputEnded:Connect(function(a1) -- Line: 3146; upvalues: u1950 (ref), u3332 (ref), minimap (val), u4370 (val)
    local v1 = u1950
    local UserInputType = a1.UserInputType
    local v2 = true

    if UserInputType ~= Enum.UserInputType.MouseButton1 then
        v2 = UserInputType == Enum.UserInputType.Touch
    end

    if not v2 then
        return
    end

    u1950 = nil

    if v1 and u3332 == "mini" and minimap.Visible then
        v2 = Vector2.new(a1.Position.X, a1.Position.Y)

        if u4370.mini.drag < (v2 - v1).Magnitude then
            return
        end

        v1 = nearestspawn(v2)

        if v1 and v1 ~= shared.selspawn and shared.selectspawn then
            shared.selectspawn(v1)
        end
    end
end)

spectate.MouseButton1Click:Connect(function() -- Line: 3167
    if _G.togglespectate then
        _G.togglespectate()
    end
end)

v1 = _G

function v1.onspectatestate(a1, a2) -- Line: 3173; upvalues: spectate (val)
    spectate.Visible = a1 or a2
    local spawntext = spectate:FindFirstChild("spawntext")

    if spawntext then
        spawntext.Text = if not a2 then "Spectate" else "Stop Spectating"
    end

    refreshsel()
end

local TextLabel_3 = v11:FindFirstChild("TextLabel")
local fill = v11:WaitForChild("fill")

if not TextLabel_3 then
    Text = ""
else
    Text = TextLabel_3.Text

    if not Text then
        Text = ""
    end
end

fill.Size = UDim2.new(0, 0, 1, 0)

function v24(a1) -- Line: 3193; upvalues: TextLabel_3 (val)
    if TextLabel_3 and TextLabel_3:IsA("TextLabel") then
        TextLabel_3.Text = a1
    end
end

function v25() -- Line: 3199; upvalues: u3342 (ref), fill (val), u3345 (ref), Text (val), TextLabel_3 (val)
    u3342 = false
    fill.Size = UDim2.new(0, 0, 1, 0)

    if not u3345 and TextLabel_3 and TextLabel_3:IsA("TextLabel") then
        TextLabel_3.Text = Text
    end
end

local function dortb()
    -- Line: 3208
    -- upvalues: u3345 (ref), TextLabel_3 (val), ReplicatedStorage (val), TeleportService (val)
    if u3345 then
        return
    end

    u3345 = true

    if TextLabel_3 and TextLabel_3:IsA("TextLabel") then
        TextLabel_3.Text = "Saving..."
    end

    local RTB = ReplicatedStorage:WaitForChild("RTB")
    RTB.OnClientEvent:Once(function() -- Line: 3217; upvalues: TextLabel_3 (upval), TeleportService (upval)
        shared.RTB = true

        if TextLabel_3 and TextLabel_3:IsA("TextLabel") then
            TextLabel_3.Text = "Teleporting..."
        end

        TeleportService:Teleport(if game.PlaceId ~= 9888471444 then 6608498361 else 9888455725)
    end)

    RTB:FireServer()
end

local function warningframe() -- Line: 3228
    local warning = other:FindFirstChild("warning")
    local frame = warning and warning:FindFirstChild("frame")
    local Buttons = frame and frame:FindFirstChild("Buttons")

    if Buttons and Buttons:FindFirstChild("Yes") and Buttons:FindFirstChild("No") then
        return warning, Buttons.Yes, Buttons.No
    end

    return nil
end

v11.MouseButton1Down:Connect(function()
    -- Line: 3240
    -- upvalues: u3345 (ref), u3342 (ref), TextLabel_3 (val), fill (val), warningframe (val), dortb (val), Text (val)
    local v1

    if u3345 then
        return
    end

    u3342 = true
    local v2 = os.clock()

    while u3342 do
        if not (os.clock() - v2 < 1) then
            break
        end

        v1 = ("Hold... %*"):format((math.ceil(1 - ((os.clock()) - v2))))

        if TextLabel_3 and TextLabel_3:IsA("TextLabel") then
            TextLabel_3.Text = v1
        end

        fill.Size = UDim2.new((os.clock() - v2) / 1, 0, 1, 0)
        task.wait()
    end

    if not u3342 then
        return
    end

    u3342 = false
    local u43, v3, v4 = warningframe()

    if not u43 then
        dortb()
        return
    end

    if TextLabel_3 and TextLabel_3:IsA("TextLabel") then
        TextLabel_3.Text = Text
    end

    fill.Size = UDim2.new(0, 0, 1, 0)
    u43.Visible = true
    local u65 = nil
    local u66 = nil
    u65 = (v3.MouseButton1Click:Connect(function()
        -- Line: 3279
        -- upvalues: u65 (ref), u66 (ref), u43 (val), dortb (upval)
        if u65 then
            u65:Disconnect()

            u65 = nil
        end

        if u66 then
            u66:Disconnect()

            u66 = nil
        end

        u43.Visible = false
        dortb()
    end))
    u66 = (v4.MouseButton1Click:Connect(function() -- Line: 3272; upvalues: u65 (ref), u66 (ref), u43 (val)
        if u65 then
            u65:Disconnect()

            u65 = nil
        end

        if u66 then
            u66:Disconnect()

            u66 = nil
        end

        u43.Visible = false
    end))
end)

v11.MouseButton1Up:Connect(v25)
v11.MouseLeave:Connect(v25)

for k8, i5 in pairs({"yen", "quid", "tokens"}) do
    local u3018 = right:FindFirstChild(i5, true)
    v2 = u3018 and u3018:FindFirstChild("TextLabel")

    if v2 and v2:IsA("TextLabel") then
        (v2:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 3296; upvalues: u3018 (val)
            fitcurr(u3018)
        end)

        ;(v2:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 3300; upvalues: u3018 (val)
            fitcurr(u3018)
        end)

        task.spawn(fitcurr, u3018)
    end
end

for k9, i6 in pairs(u3320) do
    v2 = sel:FindFirstChild(i6)

    if v2 then
        function v3() -- Line: 3312; upvalues: u3322 (ref), k9 (val)
            if u3322 ~= k9 then
                applyselection(k9)
            end
        end

        v2.MouseButton1Click:Connect(function()
            -- Line: 3319
            -- upvalues: u3324 (ref), i6 (val), u3322 (ref), k9 (val), u4370 (val)
            if u3324 and not u3324[i6] then
                return
            end

            if u3322 ~= k9 then
                applyselection(k9)
            end

            if u4370.guarded() then
                return
            end

            dospawn()
        end)

        for k10, i7 in pairs({v2.MouseEnter, v2.SelectionGained}) do
            i7:Connect(function() -- Line: 3330; upvalues: u4370 (val), k9 (val)
                u4370.hover = k9
                u4370.mark()
            end)
        end

        for k11, i8 in pairs({v2.MouseLeave, v2.SelectionLost}) do
            i8:Connect(function() -- Line: 3337; upvalues: u4370 (val), k9 (val)
                if u4370.hover == k9 then
                    u4370.hover = nil
                end

                u4370.mark()
            end)
        end

        ;(v2:WaitForChild("customise")).MouseButton1Click:Connect(function()
            -- Line: 3344
            -- upvalues: u3322 (ref), k9 (val)
            local customiseroom = shared.customiseroom

            if u3322 ~= k9 then
                applyselection(k9)
            end

            if type(customiseroom) == "table" and customiseroom.available() then
                customiseroom.open()
            end
        end)

        ;(v2:WaitForChild("loadout")).MouseButton1Click:Connect(function()
            -- Line: 3354
            -- upvalues: u3322 (ref), k9 (val), dock (val), u4370 (val)
            local v1 = false

            if u3322 == k9 then
                v1 = dock:GetAttribute("loadout") == true
            end

            if u3322 ~= k9 then
                applyselection(k9)
            end

            if v1 then
                dock:SetAttribute("loadout", nil)
                return
            end

            u4370.openroom()
        end)

        watchslot(v2)
    end
end

game.Lighting.Changed:Connect(function(a1) -- Line: 3370; upvalues: u4395 (ref)
    if not shared.spawnroomlight then
        return
    end

    local v1 = u4395[a1]

    if v1 == nil then
        return
    end

    if a1 == "GlobalShadows" then
        v1 = shadowpref(v1)
    end

    if game.Lighting[a1] ~= v1 then
        setlight(a1, u4395[a1])
        queuedim()
    end
end)

game.Lighting.ChildAdded:Connect(function() -- Line: 3387
    if not shared.spawnroomlight then
        return
    end

    queuedim()
end)

v1 = camcframe(previewcam, camtarget())
v26 = RaycastParams.new()
v26.FilterType = Enum.RaycastFilterType.Include
v26.FilterDescendantsInstances = {spawnroom}
v23 = workspace:Raycast(previewcam.Position, -v1.LookVector * 500, v26)

if v23 then
    u764 = (math.max((v23.Position - previewcam.Position).Magnitude - 3, 0))
end

local function onvehicle(a1) -- Line: 3408; upvalues: LocalPlayer (val)
    if a1.Name == ("Chassis%*"):format(LocalPlayer.Name) then
        setroomlight(false)
    end
end

local function watch(a1) -- Line: 3414; upvalues: LocalPlayer (val), onvehicle (val)
    for k, v in pairs(a1:GetChildren()) do
        if v.Name == ("Chassis%*"):format(LocalPlayer.Name) then
            setroomlight(false)
        end
    end

    a1.ChildAdded:Connect(onvehicle)
end

v23 = workspace:FindFirstChild("Vehicles")

if not v23 then
    local u2121 = nil
    u2121 = (workspace.ChildAdded:Connect(function(a1) -- Line: 3429; upvalues: u2121 (ref), watch (val)
        if a1.Name == "Vehicles" then
            u2121:Disconnect()
            watch(a1)
        end
    end))
else
    watch(v23)
end

function syncroom(a1) -- Line: 3438; upvalues: u3330 (ref), spawnroom (val)
    local v1 = roomview()

    if v1 ~= u3330 then
        u3330 = v1

        if not v1 then
            clearpreview()
        else
            loadpreview()
        end
    end

    local _workspace = a1 and workspace or nil

    if spawnroom.Parent ~= _workspace then
        spawnroom.Parent = _workspace
    end
end

roomspin = {
    on = false,
    yaw = 0,
    pitch = 0,
    rate = 0.006108652381980153,
    stickrate = 2.0943951023931953,
    low = -0.13962634015954636,
    high = 0.8726646259971648,
    dead = 0.15,
    stick = Vector2.zero,
}
v1 = game:GetService("UserInputService")

v1.InputBegan:Connect(function(a1, a2) -- Line: 3466
    if not a2 and roomspin.on then
        local UserInputType = a1.UserInputType

        if UserInputType == Enum.UserInputType.MouseButton1
            or UserInputType == Enum.UserInputType.MouseButton2
            or UserInputType == Enum.UserInputType.Touch then
            roomspin.drag = a1
            roomspin.last = Vector2.new(a1.Position.X, a1.Position.Y)
        end
    end
end)

v1.InputChanged:Connect(function(a1) -- Line: 3477
    local v1

    if a1.KeyCode == Enum.KeyCode.Thumbstick2 then
        v1 = Vector2.new(a1.Position.X, a1.Position.Y)
        local _roomspin = roomspin
        _roomspin.stick = roomspin.dead < v1.Magnitude and v1 or Vector2.zero

        return
    end

    local drag = roomspin.drag

    if drag and roomspin.last then
        local v2

        if drag.UserInputType == Enum.UserInputType.Touch and a1 ~= drag then
            return
        end

        if not v2 and a1.UserInputType ~= Enum.UserInputType.MouseMovement then
            return
        end

        v2 = Vector2.new(a1.Position.X, a1.Position.Y)
        v1 = v2 - roomspin.last
        roomspin.last = v2
        roomspin.yaw = (roomspin.yaw - v1.X * roomspin.rate) % 6.283185307179586
        local _roomspin_2 = roomspin
        _roomspin_2.pitch = math.clamp(roomspin.pitch + v1.Y * roomspin.rate, roomspin.low, roomspin.high)
    end
end)

v1.InputEnded:Connect(function(a1) -- Line: 3501
    local drag = roomspin.drag

    if drag then
        if a1 == drag or a1.UserInputType == drag.UserInputType then
            roomspin.drag = nil
            roomspin.last = nil
        end
    end
end)

function spunroom(a1, a2, a3) -- Line: 3512
    local stick = roomspin.stick

    if 0 < stick.Magnitude then
        roomspin.yaw = (roomspin.yaw - stick.X * roomspin.stickrate * a3)
            % 6.283185307179586
        local _roomspin = roomspin
        _roomspin.pitch = math.clamp(roomspin.pitch - stick.Y * roomspin.stickrate * a3, roomspin.low, roomspin.high)
    end

    if roomspin.yaw == 0 and roomspin.pitch == 0 then
        return a1
    end

    local v1 = CFrame.Angles(0, roomspin.yaw, 0)
    local v2 = v1:VectorToWorldSpace(a1.Position - a2):Cross((Vector3.new(0, 1, 0)))

    if v2.Magnitude < 0.001 then
        return a1
    end

    local v3 = (CFrame.fromAxisAngle(v2.Unit, roomspin.pitch)) * v1

    return CFrame.new(a2) * v3 * (CFrame.new(-a2) * a1)
end

roomfocus = {
    k = 0,
    pick = 1,
    fill = 0.5,
    off = 35,
    below = -5,
    empty = 8,
    mapk = 0,
    maplow = false,
    ease = 5,
    near = 2.5,
    floor = 0.6,
    hops = 6,
    turns = {
        {0, 0},
        {0, -20},
        {0, 20},
        {30, 0},
        {-30, 0},
        {30, -20},
        {-30, -20},
        {0, -40},
        {60, 0},
        {-60, 0},
        {60, -25},
        {-60, -25},
        {0, 40},
        {90, 0},
        {-90, 0},
        {120, 0},
        {-120, 0},
        {180, 0},
    },
}
roomfocus.params = RaycastParams.new()
roomfocus.params.FilterType = Enum.RaycastFilterType.Include

function focusclear(a1, a2, a3) -- Line: 3546; upvalues: tankpreview (val)
    local _roomfocus = roomfocus

    if tankpreview and tankpreview.Parent then
        local _pairs, v1, v2, v3
        _roomfocus.params.FilterDescendantsInstances = {tankpreview}
        local v4 = a1
        local hops = _roomfocus.hops
        local v5, v6 = a2, a3

        for i = 1, hops do
            v2 = v5 - v4

            if v2.Magnitude < 0.05 then
                return true
            end

            v3 = workspace:Raycast(v4, v2, _roomfocus.params)

            if not v3 then
                return true
            end

            v1 = false
            _pairs = pairs

            for k, v in _pairs(
                v6 or {}
            ) do
                if v3.Instance:IsDescendantOf(v) then
                    v1 = true
                    break
                end
            end

            if not v1 and v3.Instance.Transparency < 0.9 then
                return false
            end

            v4 = v3.Position + v2.Unit * 0.05
        end

        return true
    end

    return true
end

function focusroom(a1, a2, a3, a4) -- Line: 3583; upvalues: tankpreview (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    local loadoutpresets = shared.loadoutpresets
    local v15 = nil
    local v16 = nil
    local u647 = nil
    local v17 = nil

    if type(loadoutpresets) == "table" and type((rawget(loadoutpresets, "focuspoint"))) == "function" then
        local err, success
        success, err, v4, v5, v6 = pcall(loadoutpresets.focuspoint)

        if success and typeof(err) == "Vector3" then
            v15 = err
            v16 = tonumber(v4)
            u647 = v5
            v17 = v6
        end
    end

    local _roomfocus = roomfocus
    local v18 = 1 - math.exp(-_roomfocus.ease * a4)
    _roomfocus.k = _roomfocus.k + ((if not v15 then 0 else 1) - _roomfocus.k) * v18
    _roomfocus.mapk = _roomfocus.k

    if not v15 then
        _roomfocus.pick = 1
        _roomfocus.key = nil
        _roomfocus.lockkey = nil

        if _roomfocus.k < 0.001 then
            _roomfocus.cf = nil
            _roomfocus.at = nil
        end

        return _roomfocus.cf and a1:Lerp(_roomfocus.cf, _roomfocus.k) or a1
    end

    if _roomfocus.lockkey == v17 then
        v1, v2, v13 = a1, a2, a3
    else
        local err_2, lockcorners_3, success_2
        _roomfocus.lockkey = v17
        _roomfocus.lockp = v15
        _roomfocus.locksize = v16 or _roomfocus.empty
        _roomfocus.lockcorners = nil
        local _pairs = pairs
        v7 = u647
        v4 = not (type(v7) ~= "table") and u647 or {}
        v1, v2, v13 = a1, a2, a3

        for k2, v in _pairs(v4) do
            v8 = false
            v9 = nil
            v10 = nil

            if v.Parent then
                success_2, err_2, v14 = pcall(v.GetBoundingBox, v)
                v8 = success_2
                v9 = err_2
                v10 = v14
            end

            if v8 and v9 then
                lockcorners_3 = _roomfocus.lockcorners or {v15}
                _roomfocus.lockcorners = lockcorners_3

                for k3, i in pairs({-0.5, 0.5}) do
                    for k4, j in pairs({-0.5, 0.5}) do
                        for k5, k6 in pairs({-0.5, 0.5}) do
                            table.insert(_roomfocus.lockcorners, (v9 * (CFrame.new(v10.X * i, v10.Y * j, v10.Z * k6))).Position)
                        end
                    end
                end
            end
        end
    end

    local lockp = _roomfocus.lockp
    local locksize = _roomfocus.locksize

    if not _roomfocus.at then
        v3 = lockp
    else
        v5 = lockp
        v3 = _roomfocus.at:Lerp(v5, v18) or lockp
    end

    _roomfocus.at = v3

    if _roomfocus.key ~= v17 or _roomfocus.yaw0 == nil then
        _roomfocus.key = v17
        local yaw = roomspin.yaw
        local pitch = roomspin.pitch
        _roomfocus.yaw0 = yaw
        _roomfocus.pitch0 = pitch
    end

    v17 = (roomspin.yaw - _roomfocus.yaw0 + 3.141592653589793) % 6.283185307179586
        - 3.141592653589793
    v3 = roomspin.pitch - _roomfocus.pitch0
    v4 = true

    if not (0.001 < (math.abs(v17))) then
        v4 = 0.001 < (math.abs(v3))
    end

    v5 = v1.Position - lockp

    if v5.Magnitude < 0.001 then
        return v1
    end

    local Unit = v5.Unit
    v6 = nil

    if tankpreview and tankpreview.Parent then
        local Pivot = tankpreview:GetPivot()
        v8 = Vector3.new(Pivot.LookVector.X, 0, Pivot.LookVector.Z)
        v9 = Vector3.new(Pivot.RightVector.X, 0, Pivot.RightVector.Z)

        if 0.001 < v8.Magnitude and 0.001 < v9.Magnitude then
            local Unit_2 = v8.Unit
            local Unit_3 = v9.Unit
            v6 = Unit_2
            local success_3, err_3 = pcall(tankpreview.GetBoundingBox, tankpreview)
            v7 = success_3 and err_3 and (lockp - err_3.Position):Dot(Unit_3) or 0
            v12 = math.abs(v7)
            v11 = if not (math.max((locksize or 0) * 0.5, 0.5) < v12) then
                if not (0 <= ((Vector3.new(Unit.X, 0, Unit.Z)):Dot(Unit_3))) then -1 else 1
            else
                if not (v7 > 0) then -1 else 1
            v10 = math.rad(_roomfocus.off)
            local Unit_4 = (Unit_2 * math.cos(v10) + Unit_3 * v11 * math.sin(v10)).Unit
            Unit = (CFrame.fromAxisAngle((Unit_4:Cross((Vector3.new(0, 1, 0)))).Unit, (math.rad(_roomfocus.below)))):VectorToWorldSpace(Unit_4)
        end
    end

    if v4 then
        v9 = Unit
        v7 = (CFrame.Angles(0, v17, 0)):VectorToWorldSpace(v9)
        v8 = v7:Cross((Vector3.new(0, 1, 0)))
        Unit = 0.001 < v8.Magnitude
            and (CFrame.fromAxisAngle(v8.Unit, v3)):VectorToWorldSpace(v7)
            or v7
    end

    local u537 = math.tan((math.rad(v2 * 0.5)))
    local u573 = u537 * (0 < v13.Y and v13.X / v13.Y or 1)
    local u600 = math.max(math.max((locksize or 0) * 0.5, 0.5) / (u537 * _roomfocus.fill), _roomfocus.near)
    local u606 = camtarget().Y - 1.943 + _roomfocus.floor
    local lockcorners_2 = _roomfocus.lockcorners

    local function span(a1) -- Line: 3710; upvalues: lockcorners_2 (val), u573 (val), u537 (val)
        local v1, v2, v3, v4
        local v5 = (1 / 0)
        local v6 = (-1 / 0)
        local v7 = (1 / 0)
        local v8 = (-1 / 0)

        for k, v in pairs(lockcorners_2) do
            v1 = a1:PointToObjectSpace(v)
            v2 = -v1.Z

            if v2 < 0.05 then
                return nil
            end

            v3 = v1.X / (v2 * u573)
            v4 = v1.Y / (v2 * u537)
            v5 = math.min(v5, v3)
            v6 = math.max(v6, v3)
            v7 = math.min(v7, v4)
            v8 = math.max(v8, v4)
        end

        return (math.max((v6 - v5) * 0.5, (v8 - v7) * 0.5))
    end

    local function aim(a1)
        -- Line: 3728
        -- upvalues: _roomfocus (val), Unit (ref), u600 (val), lockcorners_2 (val), span (val), lockp (ref), u606 (val)
        -- upvalues: u647 (ref)
        local v1 = _roomfocus.turns[a1]
        local v2 = (CFrame.Angles(0, math.rad(v1[1]), 0)):VectorToWorldSpace(Unit)
        local v3 = v2:Cross((Vector3.new(0, 1, 0)))
        local v4 = 0.001 < v3.Magnitude
            and (CFrame.fromAxisAngle(v3.Unit, (math.rad(v1[2])))):VectorToWorldSpace(v2)
            or v2
        v3 = u600

        if lockcorners_2 then
            for i = 1, 2 do
                v2 = span(CFrame.lookAt(lockp + v4 * v3, lockp))

                if not v2 or not (v2 > 0.001) then
                    break
                end

                v3 = math.max(v3 * v2 / _roomfocus.fill, _roomfocus.near)
            end
        end

        v1 = lockp + v4 * v3

        if v1.Y < u606 then
            v1 = Vector3.new(v1.X, u606, v1.Z)
            local Magnitude = (v1 - lockp).Magnitude
        end

        v3 = CFrame.lookAt(v1, lockp)

        return v3, (focusclear(lockp, v3.Position, u647)), v4
    end

    v11, v12 = aim(1)

    if v12 then
        _roomfocus.pick = 1
    elseif not v4 then
        local v19, v20, v21, v22
        v14 = nil
        local v23 = #_roomfocus.turns

        for n = 2, v23 do
            v19, v20, v21 = aim(n)

            if v20 then
                v22 = v6 and v21:Dot(v6) or -n

                if not v14 or v14 < v22 then
                    v14 = v22
                    v11 = v19
                    _roomfocus.pick = n
                end
            end
        end
    else
        _roomfocus.pick = 1
    end

    _roomfocus.cf = _roomfocus.cf and _roomfocus.cf:Lerp(v11, v18) or v11

    return (v1:Lerp(_roomfocus.cf, _roomfocus.k))
end

function roomcam(a1, a2) -- Line: 3790; upvalues: previewcam (val), u3327 (ref), u4370 (val)
    local v1 = camfov(previewcam)
    local v2 = spunroom(camcframe(previewcam, camtarget()), camtarget(), a2)
    local ViewportSize = a1.ViewportSize
    local v3 = 1 - math.exp(-4.5 * a2)

    freeroom()

    u3327 = u3327 + ((wantdolly(v2, v1, ViewportSize)) - u3327) * v3
    u4370.pan = u4370.pan + (u4370.room.x - u4370.pan) * v3
    v3 = v2 + v2.LookVector * u3327
    v2 = math.max((camtarget() - v3.Position):Dot(v3.LookVector), 0)
    local v4 = math.tan((math.rad(v1 * 0.5)))
    local v5 = v4 * (0 < ViewportSize.Y and ViewportSize.X / ViewportSize.Y or 1)
    a1.FieldOfView = v1
    a1.CFrame = focusroom(v3 - v3.RightVector * (u4370.pan * v2 * v5), v1, ViewportSize, a2)
end

RunService:BindToRenderStep(
    "spawnroomcam",
    3000,
    function(a1)
        -- Line: 3809
        -- upvalues: Parent (val), u4370 (val), u4390 (val), u4385 (val), SpawnOrbit (val), u4375 (val)
        local v1
        local v2 = owncam()
        local v3 = v2 and Parent:GetAttribute("customise") == true

        if u4370.inroom() then
            if not v2 or v3 or not canshow() then
                u4370.leaveroom()
            end
        end

        u4370.picking = Parent.picker.Visible
        local v4 = v2 and not v3 and roomview()

        syncroom(v4)

        local v5 = v3 or v4
        local v6 = v3 and u4390 or u4385

        setroomlight(v5, v6)

        if not v2 then
            SpawnOrbit.reset()
            return
        end

        if v3 then
            return
        end

        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return
        end

        CurrentCamera.CameraType = Enum.CameraType.Scriptable
        local _roomspin = roomspin
        _roomspin.on = v4 == true

        if not v4 then
            roomspin.drag = nil
        end

        if v4 then
            SpawnOrbit.reset()
            roomcam(CurrentCamera, a1)

            return
        end

        v1, v5, v6 = SpawnOrbit.step(a1, u4375)

        if not v1 then
            return
        end

        local ViewportSize = CurrentCamera.ViewportSize
        local v7 = math.tan((math.rad(v5 * 0.5)))
        v2 = v7 * (0 < ViewportSize.Y and ViewportSize.X / ViewportSize.Y or 1)

        freeroom()

        u4370.pan = u4370.pan
            + (u4370.room.x - u4370.pan) * (1 - math.exp(-4.5 * a1))
        CurrentCamera.FieldOfView = v5
        CurrentCamera.CFrame = v1 - v1.RightVector * (u4370.pan * v6 * v2)
    end
)

RunService.RenderStepped:Connect(function(a1) -- Line: 3865; upvalues: sel (val), u3320 (val), u3352 (ref)
    local Enabled, selected, v1
    markspawn()

    if not sel.Visible then
        return
    end

    for k, v in pairs(u3320) do
        v1 = sel:FindFirstChild(v)
        selected = v1 and v1:FindFirstChild("selected")
        Enabled = selected and selected.Enabled and selected:FindFirstChildOfClass("UIGradient")

        if Enabled then
            Enabled.Rotation = (Enabled.Rotation + 28 * v2) % 360
        end
    end

    if not camobox().Visible then
        return
    end

    local UIStroke = u3352 and u3352:FindFirstChildOfClass("UIStroke")
    local UIGradient = UIStroke and UIStroke:FindFirstChildOfClass("UIGradient")

    if UIGradient then
        UIGradient.Rotation = (UIGradient.Rotation + 28 * v2) % 360
    end
end)

;(Intermission:GetPropertyChangedSignal("Value")):Connect(refreshsel)
;(PreMatchTimer:GetPropertyChangedSignal("Value")):Connect(refreshsel)
;(LocalPlayer:GetAttributeChangedSignal("elim_out")):Connect(refreshsel)
;(workspace:GetAttributeChangedSignal("elim_canspawn")):Connect(refreshsel)
;(workspace:GetAttributeChangedSignal("gamemode")):Connect(refreshsel)
;(LocalPlayer:GetPropertyChangedSignal("Team")):Connect(refreshsel)
;(Intermission:GetPropertyChangedSignal("Value")):Connect(refreshtop)
;(PreMatchTimer:GetPropertyChangedSignal("Value")):Connect(refreshtop)
;(workspace:GetAttributeChangedSignal("gamemode")):Connect(refreshtop)
;(workspace:GetAttributeChangedSignal("challenge_mode")):Connect(refreshtop)

if Map then
    Map.ChildAdded:Connect(refreshtop)
    Map.ChildRemoved:Connect(refreshtop)
    Map.ChildAdded:Connect(refreshsel)
    Map.ChildRemoved:Connect(refreshsel)
end

for k12, i9 in pairs(u4211) do
    v2 = i9:WaitForChild("list")
    v3 = v2:WaitForChild("UIListLayout")
    u3355[i9] = v3.CellSize
    v4 = v2:WaitForChild("template")
    v4.Visible = false
    i9.Visible = false
    v2.AutomaticCanvasSize = Enum.AutomaticSize.None

    ;(v3:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function() -- Line: 3921; upvalues: i9 (val)
        fitcamolist(i9)
    end)

    ;(v2:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 3925; upvalues: i9 (val)
        fitcamolist(i9)
    end)

    ;(i9:WaitForChild("close")).MouseButton1Click:Connect(function() -- Line: 3929; upvalues: i9 (val)
        i9.Visible = false
    end)

    fitcamolist(i9)
end

v1 = u3953:FindFirstChild("SpawnGui")

for i2, i10 in ipairs({"Summary", "slot1", "slot2", "slot3", "slot4", "slot5"}) do
    local u2712 = v1

    if u2712 then
        u2712 = v1:FindFirstChild(i10)
    end

    if u2712 then
        u2712.Visible = false
        ;(u2712:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 3946; upvalues: u2712 (val)
            if u2712.Visible then
                u2712.Visible = false
            end
        end)
    end
end

local u2425 = {}
local BindableEvent = Instance.new("BindableEvent")
local u2429 = {"SandGreen", "Tan", "White", "Orig"}
u2425.changed = BindableEvent.Event

function u2425.slot() -- Line: 3962; upvalues: u3320 (val), u3322 (ref), sel (val)
    local v1 = u3320[u3322]
    return v1 and sel:FindFirstChild(v1) or nil, u3322
end

function u2425.ammo() -- Line: 3968; upvalues: u2425 (val)
    local v1 = u2425.slot()
    local SliderContainer = v1 and v1:FindFirstChild("SliderContainer")

    if SliderContainer and SliderContainer:GetAttribute("noslider") == false then
        v1 = tonumber((SliderContainer:GetAttribute("detents"))) or 0

        if v1 < 1 then
            return nil
        end

        local Slider = SliderContainer:FindFirstChild("Slider")

        return (math.clamp(tonumber(Slider and Slider.Text) or v1, 1, v1)), v1
    end

    return nil
end

function u2425.setammo(a1, a2)
    -- Line: 3983
    -- upvalues: u2425 (val), u3324 (ref), u3320 (val), ReplicatedStorage (val), BindableEvent (val)
    local v1, v2 = u2425.slot()
    local SliderContainer = v1 and v1:FindFirstChild("SliderContainer")
    local v3, v4 = u2425.ammo()

    if SliderContainer and v4 then
        local v5 = math.clamp(math.round((tonumber(a1)) or v3), 1, v4)
        local Slider = SliderContainer:FindFirstChild("Slider")

        if Slider and Slider.Text ~= tostring(v5) then
            Slider.Text = tostring(v5)
            refill(SliderContainer)
        end

        if a2 ~= false then
            v4 = u3324 and u3324[u3320[v2]]

            if v4 then
                v4.ammocount = v5
            end

            ReplicatedStorage.AmmoCount:FireServer(u3320[v2], (tostring(v5)))
        end

        BindableEvent:Fire("ammo")
    end
end

function u2425.colours() -- Line: 4012; upvalues: u2425 (val), u2429 (val), u3324 (ref), u3320 (val), u3322 (ref)
    local Enabled, UIStroke, v1, v2
    local v3 = u2425.slot()
    local opened = v3 and v3:FindFirstChild("opened")
    v3 = opened and opened:FindFirstChild("colors")
    local v4 = {}

    if not v3 then
        return v4
    end

    for k, v in pairs(u2429) do
        v2 = v3:FindFirstChild(v)

        if v2 then
            UIStroke = v2:FindFirstChildOfClass("UIStroke")
            v1 = {name = v, colour = v2.BackgroundColor3}
            Enabled = false

            if UIStroke ~= nil then
                Enabled = UIStroke.Enabled
            end

            v1.selected = Enabled
            table.insert(v4, v1)
        end
    end

    v3 = u3324 and u3324[u3320[u3322]]
    table.insert(
        v4,
        {
            name = "camo",
            image = camoimg(v3 and v3.camo),
            selected = camobox().Visible,
        }
    )

    return v4
end

function u2425.setcolour(a1) -- Line: 4037; upvalues: u2425 (val), ColorC (val), u3322 (ref), BindableEvent (val)
    local UIStroke, v1
    local v2, v3 = u2425.slot()
    local opened = v2 and v2:FindFirstChild("opened")
    v2 = opened and opened:FindFirstChild("colors")

    if not v2 then
        return
    end

    if a1 == "camo" then
        togglecamo()
        return
    end

    local v4 = ColorC:InvokeServer(v3, a1)
    local camo = v2:FindFirstChild("camo")

    for k, v in pairs(v2:GetChildren()) do
        if v:IsA("TextButton") and v ~= camo then
            UIStroke = v:FindFirstChildOfClass("UIStroke")

            if UIStroke then
                if not v4 then
                    v1 = not v4 and v.Name == "Orig"
                else
                    v1 = true

                    if v.Name ~= v4 then
                        v1 = not v4 and v.Name == "Orig"
                    end
                end

                UIStroke.Enabled = v1
            end
        end
    end

    if v4 then
        setselcolour(v3, v4)

        if v3 == u3322 then
            repaintpreview()
        end
    end

    BindableEvent:Fire("colour")
end

function u2425.camos() -- Line: 4073; upvalues: u3324 (ref), u3320 (val), u3322 (ref)
    local v1 = u3324 and u3324[u3320[u3322]]
    local v2 = {}

    if not v1 then
        return v2
    end

    for k, v in pairs(ownedcamos()) do
        table.insert(
            v2,
            {
                name = v,
                image = camoimg(v),
                label = camoname(v),
                selected = v == v1.camo,
            }
        )
    end

    return v2
end

function u2425.setcamo(a1) -- Line: 4086
    pickcamo(a1)
end

function u2425.closecamo() -- Line: 4090
    if camobox().Visible then
        hidecamos()
    end
end

function u2425.data() -- Line: 4096; upvalues: u3324 (ref), u3322 (ref)
    return u3324, u3322
end

function u2425.canshow() -- Line: 4100; upvalues: Parent (val)
    return Parent.Enabled and canshow() and not ownchassis()
end

function u2425.customise(a1) -- Line: 4104; upvalues: Parent (val), BindableEvent (val)
    local v1 = true

    if a1 ~= true then
        v1 = nil
    end

    Parent:SetAttribute("customise", v1)
    refreshsel()
    BindableEvent:Fire("customise")
end

function u2425.refresh() -- Line: 4110; upvalues: u3324 (ref), u3322 (ref), BindableEvent (val)
    if u3324 then
        refreshslot(u3322)
    end

    BindableEvent:Fire("colour")
end

local u2454 = {}
u2454.applyselection = applyselection
u2454.setupslider = setupslider
u2454.setupcolors = setupcolors
u2454.togglecamo = togglecamo
u2454.hidecamos = hidecamos
u2454.pickcamo = pickcamo

function applyselection(...) -- Line: 4127; upvalues: u2454 (val), BindableEvent (val)
    u2454.applyselection(...)
    BindableEvent:Fire("slot")
end

function setupslider(...) -- Line: 4132; upvalues: u2454 (val), BindableEvent (val)
    u2454.setupslider(...)
    BindableEvent:Fire("ammo")
end

function setupcolors(...) -- Line: 4137; upvalues: u2454 (val), BindableEvent (val)
    u2454.setupcolors(...)
    BindableEvent:Fire("colour")
end

function togglecamo(...) -- Line: 4142; upvalues: u2454 (val), BindableEvent (val)
    u2454.togglecamo(...)
    BindableEvent:Fire("colour")
end

function hidecamos(...) -- Line: 4147; upvalues: u2454 (val), BindableEvent (val)
    u2454.hidecamos(...)
    BindableEvent:Fire("colour")
end

function pickcamo(...) -- Line: 4152; upvalues: u2454 (val), BindableEvent (val)
    u2454.pickcamo(...)
    BindableEvent:Fire("colour")
end

shared.slotoptions = u2425
local u2689 = 0
local u2690 = false

function v23() -- Line: 4164; upvalues: u2690 (ref)
    if u2690 then
        return
    end

    u2690 = true
    task.defer(function() -- Line: 4169; upvalues: u2690 (upval)
        u2690 = false
        placeside()
        placedock()
    end)
end

for k13, i11 in pairs({side, mapcard}) do
    for k14, i12 in pairs(i11:GetChildren()) do
        if i12:IsA("GuiObject") then
            (i12:GetPropertyChangedSignal("Visible")):Connect(v23)
        end
    end
end

;(sel:GetPropertyChangedSignal("AbsolutePosition")):Connect(v23)
;(sel:GetPropertyChangedSignal("Visible")):Connect(fitpanels)

;(sel:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 4187; upvalues: sel (val), u4370 (val)
    if sel.Visible then
        return
    end

    u4370.hover = nil
    u4370.mark()
end)

;(dock:GetAttributeChangedSignal("loadout")):Connect(u4370.mark)

;(Parent:GetPropertyChangedSignal("Enabled")):Connect(function()
    -- Line: 4196
    -- upvalues: Parent (val), dock (val), u4370 (val), u2690 (ref)
    if not Parent.Enabled then
        dock:SetAttribute("loadout", nil)

        u4370.hover = nil
        u4370.mark()
    end

    if u2690 then
        return
    end

    u2690 = true
    task.defer(function() -- Line: 4169; upvalues: u2690 (upval)
        u2690 = false
        placeside()
        placedock()
    end)
end)

;(Parent:GetAttributeChangedSignal("hasloadout")):Connect(function() -- Line: 4206; upvalues: u3322 (ref)
    markslot(u3322)
end)

RunService.Heartbeat:Connect(function(a1) -- Line: 4211; upvalues: u2689 (ref), Parent (val), dock (val)
    u2689 = u2689 + a1

    if u2689 < 0.25 then
        return
    end

    u2689 = 0

    if Parent.Enabled and dock.Visible then
        placedock()
    end
end)

local hide = left:WaitForChild("hide")
local img_2 = hide:FindFirstChild("img")
local u2558 = false

local function fold(a1) -- Line: 4230; upvalues: u2558 (ref), left (val), hide (val), img_2 (val)
    u2558 = a1
    local v1 = a1

    for k, v in pairs(left:GetChildren()) do
        if v:IsA("GuiObject") and v ~= hide then
            if not v1 then
                if v:GetAttribute("folded") then
                    v:SetAttribute("folded", v1 or nil)

                    v.Visible = not v1
                end
            elseif v.Visible or v:GetAttribute("folded") then
                v:SetAttribute("folded", v1 or nil)

                v.Visible = not v1
            end
        end
    end

    if img_2 then
        img_2.Rotation = if not v1 then 0 else 180
    end
end

hide.MouseButton1Click:Connect(function() -- Line: 4243; upvalues: fold (val), u2558 (ref)
    fold(not u2558)
end)

if game:GetService("UserInputService").PreferredInput == Enum.PreferredInput.Touch then
    fold(true)
end

for k15, i13 in pairs({"settings", "dq"}) do
    v5 = left:FindFirstChild(i13)
    local focus = v5

    if focus then
        focus = v5:FindFirstChild("focus")
    end

    if focus then
        v5.MouseButton1Click:Connect(function() -- Line: 4256; upvalues: focus (val)
            focus.Visible = false
        end)
    end
end

Parent.AttributeChanged:Connect(fitpanels)
;(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(fitpanels)
fitpanels()

_G.refreshnewspawn = refreshsel
;(Parent:GetPropertyChangedSignal("Enabled")):Connect(refreshdock)

Parent.Enabled = not ownchassis()
u3339 = not Parent.Enabled

refreshsel()
refreshtop()
applyselection(u3322)
setroomlight(owncam())

if shared.spawnroomlight then
    dimall()
end