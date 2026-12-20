-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.spawn.newspawn
-- Decompile time: 216.96 ms

local __real_registers = {}
local u956, v2
__real_registers[4] = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local TextChatService = game:GetService("TextChatService")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = __real_registers[4].LocalPlayer
local u3500 = LocalPlayer:WaitForChild("PlayerGui")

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
__real_registers[5] = top:WaitForChild("mid")
local info = right:WaitForChild("info")
local name = __real_registers[5]:WaitForChild("song"):WaitForChild("name")
__real_registers[6] = left:WaitForChild("mute")
local txt = __real_registers[6]:WaitForChild("txt")
__real_registers[7] = __real_registers[5]:WaitForChild("GameStart")
local status = __real_registers[7]:WaitForChild("status")
local info_2 = __real_registers[7]:WaitForChild("info")
local u142 = __real_registers[5]:WaitForChild("timer")
local u147 = right:FindFirstChild("ResponsiveScale")
local status_2 = u142:WaitForChild("status")
local spectate = mapcard:WaitForChild("spectate")
__real_registers[8] = left:WaitForChild("vk")
local specnav = mapcard:WaitForChild("specnav")
local who = (specnav:WaitForChild("target")):WaitForChild("who")
local u3538 = side:WaitForChild("return")
local minimap = mapcard:WaitForChild("minimap")
local img = minimap:WaitForChild("img")
local mappreview = mapcard:WaitForChild("mappreview")
local slottext = mappreview:WaitForChild("slottext")
local detail = mappreview:WaitForChild("detail")
local ImageLabel = mappreview:WaitForChild("ImageLabel")
local reward = side:WaitForChild("reward")
local mvp = u3500:WaitForChild("mvp")
local template = mvp:WaitForChild("template")
local template_2 = (StarterGui:WaitForChild("mvp")):WaitForChild("template")
local ownstats = mvp:WaitForChild("ownstats")
local main = vote:WaitForChild("main")
__real_registers[9] = main:WaitForChild("topbar")
local title = __real_registers[9]:WaitForChild("title")
local map = (__real_registers[9]:WaitForChild("right")):WaitForChild("map")
local UITextSizeConstraint = map:WaitForChild("UITextSizeConstraint")
local bar = (__real_registers[9]:WaitForChild("time")):WaitForChild("bar")
local u270 = ((main:WaitForChild("contents")):WaitForChild("options")):WaitForChild("list")
local template_3 = u270:WaitForChild("template")
local UIGridLayout = u270:FindFirstChildOfClass("UIGridLayout")
local u3557 = {}
u3557.sel = dock:WaitForChild("camo")
local GameGui = u3500:WaitForChild("GameGui")
local vkf = GameGui:WaitForChild("vkf")
local MapBG = GameGui:WaitForChild("MapBG")
local leaderboard = GameGui:WaitForChild("leaderboard")
local Notification = require(ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (u3500:WaitForChild("Notifications")):WaitForChild("Notifications")
local SliderModule = require(ReplicatedStorage:WaitForChild("SliderModule"))
__real_registers[10] = require(ReplicatedStorage:WaitForChild("crewtbl"))
local SpawnOrbit = require(ReplicatedStorage:WaitForChild("SpawnOrbit"))
local GarageCatalog = require(ReplicatedStorage:WaitForChild("GarageCatalog"))
local LightMode = require(ReplicatedStorage:WaitForChild("LightMode"))
local Map = workspace:FindFirstChild("Map")
local spawnroom = shared.spawnroom

if not spawnroom then
    spawnroom = workspace:WaitForChild("spawn_room")
end

local tankpreview = spawnroom:WaitForChild("tankpreview")
local previewcam = spawnroom:WaitForChild("previewcam")
shared.spawnroom = spawnroom
local u379 = spawnroom:WaitForChild("projector"):WaitForChild("SurfaceGui"):WaitForChild("map")
local summary = spawnroom:WaitForChild("summary")
local roundendcam = spawnroom:WaitForChild("roundendcam")
local SlotVP = ReplicatedStorage:WaitForChild("SlotVP")
local SpawnClick = ReplicatedStorage:WaitForChild("SpawnClick")
local ColorC = ReplicatedStorage:WaitForChild("ColorC")
local CamoC = ReplicatedStorage:FindFirstChild("CamoC")
local RequestModels = ReplicatedStorage:WaitForChild("RequestModels")
local Intermission = ReplicatedStorage:WaitForChild("Intermission")
local PreMatchTimer = ReplicatedStorage:WaitForChild("PreMatchTimer")
__real_registers[11] = ReplicatedStorage:WaitForChild("Shared")
__real_registers[12] = __real_registers[11]:WaitForChild("RemoteEvent")
local RemoteFunction = __real_registers[11]:WaitForChild("RemoteFunction")
local u434 = Color3.fromRGB(35, 35, 35)
local u439 = Color3.fromRGB(200, 200, 200)
local u444 = Color3.fromRGB(255, 97, 100)
local u3601 = {
    {"spawn", "prompt"},
    {"spawn", "picker"},
    {"spawn", "invite"},
    {"GameGui", "newsettings"},
    {"Other", "modifiers"},
}
local u465 = TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local u3604 = TweenInfo.new(1, Enum.EasingStyle.Linear)
local u470 = {
    on = false,
    gen = 0,
    delay = 3,
    linger = 1.25,
    poll = 0.1,
}
u470.move = TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
u470.size = UDim2.new(0.25, 0, 0.215, 0)
u470.pos = UDim2.new(0.873, 0, 0.93, 0)
u470.home = main.Size
u470.homepos = main.Position
u470.cell = UIGridLayout.CellSize
local u3606 = {
    gap = 7,
    side = 5,
    sidegap = 10,
    sidemin = 110,
    sidewant = 150,
    refh = 900,
    k = 1,
    top = 80,
    settle = 0.25,
    pan = 0,
    selpos = sel.Position,
    selsize = sel.Size,
    sidepos = side.Position,
    sidesize = side.Size,
    dockpos = dock.Position,
    docksize = dock.Size,
    ownsize = ownstats.Size,
}
u3606.fade = {cover = 0.2, reveal = 0.3, frames = 2, wait = 2}
u3606.room = {w = 1, h = 1, x = 0}
u3606.mini = {
    grow = 1.15,
    pulse = 1.8,
    spread = 0.6,
    fade = 0.6,
    reach = 0.2,
    reachmin = 32,
    drag = 10,
}
u3606.back = Parent:WaitForChild("roomback")
u3606.big = {}

function u3606.inroom() -- Line: 190; upvalues: Parent (val)
    return Parent:GetAttribute("loadoutroom") == true
end

function u3606.seltop() -- Line: 195; upvalues: sel (val)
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

local u518 = {
    blur = 14,
    gap = 10,
    edge = 10,
    shrink = 0.85,
    column = 0.32,
}
u518.cell = UDim2.new(0.5, -5, 0.5, -5)
local u525 = {"BasePart", "Model", "Folder", "Bone", "DataModelMesh", "Decal", "SurfaceAppearance"}
HARDPOINTS = {
    Missile = true,
    Rocket = true,
    Gun = true,
    Bomb = true,
    Pylon = true,
}
local u3609 = {
    Brightness = 1.79,
    ClockTime = 12.3,
    EnvironmentDiffuseScale = 0.76,
    EnvironmentSpecularScale = 0.006,
    ExposureCompensation = 0,
    GeographicLatitude = 55.701,
    GlobalShadows = true,
    ShadowSoftness = 0.15,
}
u3609.Ambient = Color3.fromRGB(182, 182, 182)
u3609.ColorShift_Bottom = Color3.fromRGB(0, 0, 0)
u3609.ColorShift_Top = Color3.fromRGB(255, 236, 178)
u3609.OutdoorAmbient = Color3.fromRGB(61, 58, 89)
local u3612 = table.clone(u3609)
local u563 = {Density = 0, Offset = 0, Glare = 0, Haze = 0}
local u3615 = u3609

do
    local u565 = {Blur = true, DepthOfField = true, ThermalBlur = true}
    local u569 = {"Density", "Offset", "Glare", "Haze", "Color", "Decay"}
    local u576 = {"Enabled"}
    local u578 = {Density = 0.4, Haze = 0.5}
    local spawn_atmo = ReplicatedStorage:FindFirstChild("spawn_atmo")

    function roomatmoval(a1)
        -- Line: 262
        -- upvalues: u3615 (ref), u3612 (val), u563 (val), u578 (val), spawn_atmo (val)
        if u3615 == u3612 then
            local v1 = u563[a1]

            if v1 ~= nil then
                return v1
            end

            return if a1 == "Color" then
                Color3.new(0, 0, 0) or 0
            else
                not (a1 ~= "Decay") and Color3.new(0, 0, 0) or 0
        end

        if u578[a1] ~= nil and sumview and sumview() then
            return u578[a1]
        end

        if spawn_atmo and spawn_atmo:IsA("Atmosphere") then
            local success, err = pcall(function() -- Line: 276; upvalues: spawn_atmo (upval), a1 (val)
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

    local u584 = {}
    u584.SandGreen = Color3.new(0.470588, 0.564706, 0.509804)
    u584.Tan = Color3.new(0.831373, 0.737255, 0.6)
    u584.White = Color3.new(1, 1, 1)
    local u600 = {["No Camo"] = true}
    local u602 = {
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

    local u659 = {}
    __real_registers[13] = {
        plate = "mvparea",
        light = "mvplight",
        title = "MVP //",
        wide = 1.04,
        tall = 1.08,
        color = Color3.fromRGB(255, 196, 58),
    }
    __real_registers[14] = {
        plate = "secondbest",
        light = "secondlight",
        title = "2ND //",
        color = Color3.fromRGB(200, 208, 222),
    }
    __real_registers[15] = {
        plate = "thirdbest",
        light = "thirdlight",
        title = "3RD //",
        color = Color3.fromRGB(214, 132, 74),
    }
    u659[1] = __real_registers[13]
    u659[2] = __real_registers[14]
    u659[3] = __real_registers[15]
    local u679 = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical", "Decor"}
    local u703 = (CFrame.Angles(0, 3.6651914291880923, 0)) * CFrame.Angles(-0.5235987755982988, 0, 0)
        * CFrame.new(0, 0, 500)
    local u3617 = {map = "MAP VOTING", mode = "MODE VOTING", modifier = "MODIFIER VOTING"}
    local u708 = {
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
    shared.mapimgs = u708.map
    local u3618 = {"slot1", "slot2", "slot3", "slot4", "slot5"}
    local u758 = {}

    for k, v in pairs(__real_registers[10]) do
        u758[v] = true
    end

    local u3620 = 1
    local u3622 = nil
    local u3566 = {}
    local u775 = {}
    local u776 = {}
    local u877 = nil
    local Position = nil
    local u885 = nil
    local u781 = 0
    local u782 = nil
    local u783 = nil
    local u784 = false
    local u3625 = 6
    local u786 = 24
    local u3628 = false
    local u788 = nil
    local u3630 = nil
    local ImageTransparency = img.ImageTransparency
    local u3633 = 0
    local u3635 = true
    local u3638 = false
    local u3641 = false
    local u796 = false
    local u797 = {}
    local u3643 = nil
    local u3645 = nil
    local u800 = nil
    local u801 = {}
    local u802 = {}
    local u803 = {}
    local u804 = {}
    local u3648 = nil
    local u3651 = {}
    local u3653 = nil
    local u808 = {}
    local u809 = {}
    local u810 = {}
    local u3656 = false
    local u3658 = false
    local u3660 = {}
    local u3662 = false
    local u815 = false
    local u3664 = false
    local BlurEffect = Instance.new("BlurEffect")
    BlurEffect.Name = "statsblur"
    BlurEffect.Size = u518.blur

    if not spawnroom:GetAttribute("lowered") then
        spawnroom:PivotTo((spawnroom:GetPivot()) + Vector3.new(0, -20500, 0))
        spawnroom:SetAttribute("lowered", true)
    end

    __real_registers[16] = spawnroom:FindFirstChild("tankpreviewarea")

    if __real_registers[16] then
        u877 = __real_registers[16].Position.Y
            + (math.abs(__real_registers[16].CFrame.UpVector.Y))
                * __real_registers[16].Size.Y
                * 0.5
            + (math.abs(__real_registers[16].CFrame.RightVector.Y))
                * __real_registers[16].Size.X
                * 0.5
            + (math.abs(__real_registers[16].CFrame.LookVector.Y))
                * __real_registers[16].Size.Z
                * 0.5
        Position = __real_registers[16].Position
        u885 = math.max(__real_registers[16].Size.Y, __real_registers[16].Size.Z)
            * 0.5
    end

    __real_registers[17] = nil

    for k2, i in pairs(tankpreview:GetChildren()) do
        if i:IsA("Model") and i:FindFirstChild("HullNode") then
            __real_registers[17] = i
            break
        end
    end

    if not __real_registers[17] then
        __real_registers[16] = spawnroom:FindFirstChild("tankpreviewarea")
        __real_registers[18] = __real_registers[16] and __real_registers[16].Position
            or tankpreview:GetPivot().Position
        u956 = (CFrame.new(__real_registers[18].X, __real_registers[18].Y + 1.943, __real_registers[18].Z))
            * CFrame.Angles(0, -0.5890486225480862, 0)
    else
        u956 = (CFrame.new(__real_registers[17]:GetPivot().Position))
            * CFrame.Angles(0, -0.5890486225480862, 0)
    end

    function camtarget() -- Line: 516; upvalues: u956 (ref), tankpreview (val)
        return u956 and u956.Position or tankpreview:GetPivot().Position
    end

    function camfov(a1) -- Line: 520
        local Attribute = a1:GetAttribute("fov")
        return not (typeof(Attribute) ~= "number") and Attribute > 0 and Attribute or 70
    end

    function camcframe(a1, a2) -- Line: 526
        local CFrame_2 = a1.CFrame
        local LookVector = CFrame_2.LookVector

        if a2 and (LookVector:Dot((a2 - CFrame_2.Position).Unit)) < 0 then
            LookVector = -LookVector
        end

        return CFrame.lookAt(CFrame_2.Position, CFrame_2.Position + LookVector)
    end

    function freeroom() -- Line: 537; upvalues: u3606 (val), Parent (val), dock (val), minimap (val)
        local room = u3606.room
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
                + u3606.gap
            local v3 = AbsoluteSize.X - (Parent:GetAttribute("safer") or 0) - u3606.side

            if minimap.Visible then
                v3 = math.min(v3, minimap.AbsolutePosition.X - Parent.AbsolutePosition.X - u3606.gap)
            end

            if v3 - v2 < AbsoluteSize.X * 0.3 then
                return
            end

            room.w = (v3 - v2) / AbsoluteSize.X
            room.h = (math.max(AbsoluteSize.Y - (v1 + u3606.gap) * 2, AbsoluteSize.Y * 0.3))
                / AbsoluteSize.Y
            room.x = (v2 + v3) / AbsoluteSize.X - 1
        end
    end

    function wantdolly(a1, a2, a3) -- Line: 561; upvalues: u783 (ref), u3606 (val), u786 (ref)
        local v1

        if not u783 then
            return 6
        end

        local v2 = math.tan((math.rad(a2 * 0.5))) * 0.88
        local v3 = v2 * u3606.room.h
        local v4 = v2 * (0 < a3.Y and a3.X / a3.Y or 1) * u3606.room.w
        local v5 = nil

        for k, v in pairs(u783) do
            v2 = a1:PointToObjectSpace(v)
            v1 = -v2.Z
                - math.max(math.abs(v2.Y) / v3, (math.abs(v2.X)) / v4)

            if not v5 or v1 < v5 then
                v5 = v1
            end
        end

        return (math.clamp(v5 or 0, -u786, 10))
    end

    function ownchassis() -- Line: 579; upvalues: LocalPlayer (val)
        local v1
        local Vehicles = workspace:FindFirstChild("Vehicles")

        if not Vehicles then
            v1 = nil
        else
            local Attribute = LocalPlayer:GetAttribute("CrewChassis")
                or ("Chassis%*"):format(LocalPlayer.Name)
            v1 = Vehicles:FindFirstChild(Attribute) or nil
        end

        return v1
    end

    function owncam() -- Line: 585; upvalues: Parent (val)
        return Parent.Enabled and not _G.spectating and not ownchassis()
    end

    if shared.spawnroomlight == nil then
        shared.spawnroomlight = false
    end

    function shadowpref(a1) -- Line: 593
        if shared.GlobalShadows then
            return shared.GlobalShadows.Value
        end

        return a1
    end

    function setlight(a1, a2) -- Line: 601
        if a1 == "GlobalShadows" then
            a2 = shadowpref(a2)
        end

        game.Lighting[a1] = a2
    end

    function fxkeys(a1) -- Line: 609; upvalues: u565 (val), u569 (val), u576 (val)
        if u565[a1.Name] then
            return nil
        end

        if a1:IsA("Atmosphere") then
            return u569
        end

        if not a1:IsA("ColorCorrectionEffect")
            and not a1:IsA("BloomEffect")
            and not a1:IsA("SunRaysEffect") then
            return nil
        end

        return u576
    end

    function roomval(a1, a2) -- Line: 621
        if a2 == "Enabled" then
            return false
        end

        if a1:IsA("Atmosphere") then
            return roomatmoval(a2)
        end

        return 0
    end

    local u1056 = {}

    function watchfx(a1) -- Line: 630; upvalues: u1056 (val)
        if u1056[a1] then
            return
        end

        local u5 = fxkeys(a1)

        if not u5 then
            return
        end

        u1056[a1] = (a1.Changed:Connect(function(a1_2) -- Line: 637; upvalues: u5 (val), a1 (val)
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

    function unwatchall() -- Line: 651; upvalues: u1056 (val)
        for k, v in pairs(u1056) do
            v:Disconnect()

            u1056[k] = nil
        end
    end

    function dimfx(a1) -- Line: 658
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

    function undimfx(a1) -- Line: 674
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

    function dimall() -- Line: 688
        for k, v in pairs(game.Lighting:GetChildren()) do
            dimfx(v)
        end
    end

    function restashall() -- Line: 694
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

    function queuedim() -- Line: 706; upvalues: u796 (ref)
        if u796 then
            return
        end

        u796 = true
        task.defer(function() -- Line: 711; upvalues: u796 (upval)
            u796 = false

            if shared.spawnroomlight then
                dimall()
            end
        end)
    end

    function mirrored() -- Line: 720; upvalues: u3609 (val)
        for k in pairs(u3609) do
            if game.Lighting:GetAttribute(k) == nil then
                return false
            end
        end

        return true
    end

    function setroomlight(a1, a2) -- Line: 730; upvalues: u3609 (val), u3615 (ref)
        local Attribute, spawnroomlight
        local v1 = a2 or u3609

        if a1 and not mirrored() then
            return
        end

        if a1 ~= shared.spawnroomlight then
            spawnroomlight = shared.spawnroomlight
            shared.spawnroomlight = a1
            u3615 = v1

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

            for k4 in pairs(u3609) do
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

        if a1 and v1 ~= u3615 then
            spawnroomlight = shared.spawnroomlight
            shared.spawnroomlight = a1
            u3615 = v1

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

            for k in pairs(u3609) do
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

    function comma(a1) -- Line: 768
        local v1, v2
        local v3 = tostring(a1)

        repeat
            v1, v2 = v3:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
            v3 = v1
        until v2 == 0

        return v3
    end

    function short(a1) -- Line: 780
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

    function unscale(a1, a2) -- Line: 801
        return UDim2.new(a1.X.Scale / a2, a1.X.Offset / a2, a1.Y.Scale / a2, a1.Y.Offset / a2)
    end

    function compact(a1, a2) -- Line: 805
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

    function chatrect() -- Line: 819; upvalues: TextChatService (val), StarterGui (val)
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

    function placereward() -- Line: 844; upvalues: reward (val)
        reward.Visible = reward:GetAttribute("want") == true
    end

    function placeside() -- Line: 849; upvalues: Parent (val), top (val), u3606 (val), side (val), mapcard (val)
        local AbsoluteSize = Parent.AbsoluteSize

        if AbsoluteSize.Y <= 0 then
            return
        end

        local Attribute = Parent:GetAttribute("barh") or top.AbsoluteSize.Y
        local v1 = Attribute + u3606.sidegap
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

        local v4 = u3606.seltop() - Parent.AbsolutePosition.Y - u3606.gap - v1
            - Offset * math.max(v3 - 1, 0)
        v3 = math.max(u3606.sidesize.X.Scale * AbsoluteSize.Y, u3606.sidewant)

        if v2 > 0 then
            v3 = math.min(v3, v4 / v2)
        end

        side.Position = UDim2.new(u3606.sidepos.X.Scale, u3606.sidepos.X.Offset - (Parent:GetAttribute("safer") or 0), 0, v1)
        side.Size = UDim2.fromOffset(math.max(math.floor(v3), u3606.sidemin), (math.max(math.floor(v4), 1)))
    end

    function placedock() -- Line: 888; upvalues: Parent (val), u3606 (val), top (val), dock (val)
        local v1, v2, v3, v4
        local AbsoluteSize = Parent.AbsoluteSize

        if AbsoluteSize.Y <= 0 then
            return
        end

        local v5 = (math.floor(u3606.dockpos.X.Scale * AbsoluteSize.X))
            + (Parent:GetAttribute("safel") or 0)
        local Attribute = Parent:GetAttribute("barh") or top.AbsoluteSize.Y
        local v6 = Attribute + u3606.gap
        local Y_2 = u3606.inroom() and u3606.back.AbsolutePosition.Y
            or u3606.seltop()
        local v7 = Y_2 - Parent.AbsolutePosition.Y - u3606.gap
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

        v3 = math.floor((math.clamp(v7 - v6, 1, u3606.docksize.Y.Scale * AbsoluteSize.Y)))
        v4 = UDim2.fromOffset(v5, v6)
        local v9 = UDim2.fromOffset(v3 * 2, v3)

        if dock.Position ~= v4 then
            dock.Position = v4
        end

        if dock.Size ~= v9 then
            dock.Size = v9
        end
    end

    function statsarea()
        -- Line: 913
        -- upvalues: Parent (val), vote (val), top (val), u518 (val), side (val), u470 (val)
        local X = Parent.AbsolutePosition.X
        local X_2 = Parent.AbsoluteSize.X
        local Y = vote.AbsolutePosition.Y
        local Y_2 = vote.AbsoluteSize.Y
        local points = top:FindFirstChild("points")
        local gap = u518.gap
        local v1 = math.floor(X + (Parent:GetAttribute("safel") or 0) + u518.edge)
        local v2 = math.floor(side.Visible and side.AbsolutePosition.X - gap or X + X_2 - (Parent:GetAttribute("safer") or 0) - u518.edge)
        local v3 = top.AbsolutePosition.Y + top.AbsoluteSize.Y
        local v4 = math.floor(Parent.AbsolutePosition.Y + Parent.AbsoluteSize.Y - gap)
        local v5 = math.floor(Y + Y_2 + u470.homepos.Y.Offset - u470.home.Y.Scale * Y_2)
        local v6 = v2 - math.floor((v2 - v1) * u518.column)

        if points and points.Visible then
            v3 = math.max(v3, points.AbsolutePosition.Y + points.AbsoluteSize.Y)
        end

        v3 = math.floor(v3 + gap)

        return {
            full = Rect.new(v1, v3, v2, v4),
            stack = Rect.new(v1, v3, v2, v5 - gap),
            side = Rect.new(v1, v3, v6 - gap, v4),
            column = Rect.new(v6, v3, v2, v4),
        }
    end

    function dockspot() -- Line: 939; upvalues: u3662 (ref), u815 (ref), u470 (val), vote (val)
        if u3662 and u815 then
            local column = statsarea().column
            return (UDim2.fromOffset(column.Width, column.Height)),
                UDim2.fromOffset(column.Min.X + column.Width * 0.5 - vote.AbsolutePosition.X, column.Max.Y - vote.AbsolutePosition.Y)
        end

        return u470.size, u470.pos
    end

    function votecells() -- Line: 949; upvalues: UIGridLayout (val), u470 (val), u3662 (ref), u815 (ref), u518 (val)
        local cell = u470.on and u3662 and u815 and u518.cell or u470.cell
        UIGridLayout.CellSize = cell
    end

    function fitpanels()
        -- Line: 953
        -- upvalues: Parent (val), top (val), u3606 (val), sel (val), ownstats (val), main (val), u470 (val), u808 (val)
        local ViewportSize = workspace.CurrentCamera.ViewportSize
        local Attribute = Parent:GetAttribute("barh") or top.AbsoluteSize.Y
        local v1 = Parent:GetAttribute("safel") or 0
        local v2 = Parent:GetAttribute("safer") or 0
        local v3 = -(u3606.side + v2)
        local v4 = -u3606.gap
        local v5 = 0 < ViewportSize.Y and math.min(1, ViewportSize.Y / u3606.refh)
            or 1
        u3606.k = v5
        u3606.top = Attribute + u3606.gap
        sel.Position = u3606.selpos + UDim2.fromOffset(math.round((v1 - v2) * 0.5), 0)
        sel.Size = u3606.selsize - UDim2.fromOffset(v1 + v2, 0)
        ownstats.Position = UDim2.new(0.5, 0, 1, v4)
        ownstats.Size = unscale(u3606.ownsize, v5)

        placereward()
        placeside()
        placedock()

        if sel.Visible then
            v4 = -math.ceil(Parent.AbsolutePosition.Y + Parent.AbsoluteSize.Y - u3606.seltop() + u3606.gap)
        end

        compact(ownstats, v5)
        compact(main, v5)

        u470.homepos = UDim2.new(u470.homepos.X, UDim.new(1, v4))
        u470.pos = UDim2.new(1 - u470.size.X.Scale * 0.5, v3, 1, v4)
        local v6, v7 = dockspot()
        main.Size = unscale(u470.on and v6 or u470.home, v5)
        main.Position = u470.on and v7 or u470.homepos

        votecells()

        for k, v in pairs(u808) do
            compact(v, v5)
        end
    end

    function strip(a1) -- Line: 997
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

    function whiten(a1) -- Line: 1017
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

    function paintable(a1) -- Line: 1035
        local Attribute = a1:GetAttribute("Color")

        if typeof(Attribute) == "boolean" then
            return Attribute
        end

        return a1:IsA("MeshPart") and a1.BrickColor.Name == "Sand green"
    end

    function paint(a1, a2, a3, a4, a5) -- Line: 1045
        for k, v in pairs(a1:GetDescendants()) do
            if v:IsA("BasePart") and paintable(v) then
                v.Color = Color3.new(a2, a3, a4)
                v.MaterialVariant = a5

                v:SetAttribute("Color", true)
            end
        end
    end

    function selcolour(a1) -- Line: 1055; upvalues: u3622 (ref), u3618 (val)
        local v1 = u3622 and u3622[("slot%*"):format((tostring(u3622.currentAslot)))]
        local v2 = v1 and v1[u3618[a1]]

        return v2 and v2.selectedcolor
    end

    function setselcolour(a1, a2) -- Line: 1062; upvalues: u3622 (ref), u3618 (val)
        local v1 = u3622 and u3622[("slot%*"):format((tostring(u3622.currentAslot)))]

        if not v1 then
            return
        end

        local v2 = u3618[a1]
        local v3 = v1[v2] or {}
        v1[v2] = v3
        v1[v2].selectedcolor = a2
    end

    function paintcolour(a1, a2) -- Line: 1073; upvalues: u584 (val)
        local v1 = u584[selcolour(a2)]

        if v1 then
            return v1.R, v1.G, v1.B
        end

        if a1.colour then
            return a1.colour[1], a1.colour[2], a1.colour[3]
        end

        return nil
    end

    function showtracks(a1) -- Line: 1087
        for k, v in pairs(a1:GetDescendants()) do
            if v:IsA("MeshPart") then
                if v.Name == "Left Track" or v.Name == "Right Track" then
                    v.Transparency = 0
                end
            end
        end
    end

    function darktracks(a1) -- Line: 1095; upvalues: u434 (val)
        for k, v in pairs(a1:GetDescendants()) do
            if v:IsA("MeshPart") then
                if v.Name == "Left Track" or v.Name == "Right Track" then
                    v.Color = u434
                end
            end
        end
    end

    function worldhalfy(a1, a2) -- Line: 1103
        return (math.abs(a1.UpVector.Y)) * a2.Y * 0.5
            + (math.abs(a1.RightVector.Y)) * a2.X * 0.5
            + (math.abs(a1.LookVector.Y)) * a2.Z * 0.5
    end

    function groundmodel(a1, a2) -- Line: 1109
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

    function viewcorners(a1) -- Line: 1127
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

    function slim(a1) -- Line: 1168; upvalues: u525 (val)
        local v1

        for k, v in pairs(a1:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = false
                v.CanQuery = false
                v.CanTouch = false
                v.Massless = true
            elseif not v:IsA("Attachment") then
                v1 = false

                for k2, i in pairs(u525) do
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

                for k3, j in pairs(u525) do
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

                for k4, k5 in pairs(u525) do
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

                for k6, n in pairs(u525) do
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

    function anchorall(a1) -- Line: 1197
        for k, v in pairs(a1:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Anchored = true
            end
        end
    end

    function crewcount(a1) -- Line: 1205; upvalues: u758 (val)
        local v1 = 0

        for k, v in pairs(a1:GetDescendants()) do
            if v:IsA("BasePart") and u758[v.Name] then
                v1 = v1 + 1
            end
        end

        return v1
    end

    function calcammo(a1, a2) -- Line: 1217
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

    function tiermodel(a1, a2) -- Line: 1232; upvalues: ReplicatedStorage (val)
        local v1 = ReplicatedStorage:FindFirstChild(a1)
        return v1 and not (typeof(a2) ~= "string") and v1:FindFirstChild(a2) or nil
    end

    function tierof(a1, a2) -- Line: 1238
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

    function needmodels(a1, a2) -- Line: 1264; upvalues: ReplicatedStorage (val)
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

    function assemble(a1, a2) -- Line: 1278; upvalues: RequestModels (val), ReplicatedStorage (val)
        if needmodels(a1, a2) then
            pcall(function() -- Line: 1280; upvalues: RequestModels (upval)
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

    function fitcam(a1, a2, a3) -- Line: 1324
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

    function slotview(a1) -- Line: 1368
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

    function refitslot(a1) -- Line: 1379
        local v1 = slotview(a1)
        local Model = v1 and v1:FindFirstChildOfClass("Model")

        if Model then
            fitcam(v1, Model)
        end
    end

    function fillviewport(a1, a2, a3) -- Line: 1388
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

    function loadoutkey(a1) -- Line: 1412; upvalues: u3566 (val)
        if typeof(a1.hullstr) ~= "string" then
            return nil
        end

        if table.find(u3566, a1.hullstr) then
            return a1.hullstr
        end

        local hullstr_3 = istd(a1) and a1.hullstr or a1.turretstr

        if typeof(hullstr_3) == "string" and hullstr_3 ~= "" then
            return (("%*|%*"):format(a1.hullstr, hullstr_3))
        end

        return a1.hullstr
    end

    function istd(a1) -- Line: 1423; upvalues: ReplicatedStorage (val)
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

    function setlabels(a1, a2, a3, a4, a5) -- Line: 1430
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

    function camoimg(a1) -- Line: 1469; upvalues: GarageCatalog (val), u602 (val)
        local v1 = GarageCatalog.paint(a1)
        return u602[a1] or v1 and v1.image or ""
    end

    function camoname(a1) -- Line: 1475; upvalues: u600 (val)
        if u600[a1] then
            return a1
        end

        local v1 = ((a1:gsub("[Cc][Aa][Mm][Oo]", "")):gsub("%s+", " ")):match("^%s*(.-)%s*$")

        return not (v1 == "") and v1 or a1
    end

    function camoswatch(a1) -- Line: 1483
        local opened = a1:FindFirstChild("opened")
        local colors = opened and opened:FindFirstChild("colors")

        return colors and colors:FindFirstChild("camo") or nil
    end

    function camobox() -- Line: 1490; upvalues: u3557 (val)
        return u3557.sel
    end

    function hidecamos() -- Line: 1494; upvalues: u3557 (val)
        for k, v in pairs(u3557) do
            v.Visible = false
        end
    end

    function fitcamolist(a1) -- Line: 1500; upvalues: u3651 (val)
        local list = a1.list
        local UIListLayout = list.UIListLayout
        local CellSize = u3651[a1] or UIListLayout.CellSize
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

    function ownedcamos() -- Line: 1526; upvalues: GarageCatalog (val), u3622 (ref)
        local v1 = {}

        for k, v in pairs(GarageCatalog.paints(u3622, true)) do
            if not v.locked then
                table.insert(v1, v.name)
            end
        end

        return v1
    end

    function markcamo() -- Line: 1538; upvalues: u3622 (ref), u3618 (val), u3620 (ref), u3648 (ref), u803 (ref)
        local v1 = u3622 and u3622[u3618[u3620]]
        local camo = v1 and v1.camo
        u3648 = nil

        for k, v in pairs(u803) do
            v1 = k == camo
            v.selected.Enabled = v1

            if v1 then
                u3648 = v
            end
        end
    end

    function clearcamos() -- Line: 1555; upvalues: u804 (ref), u803 (ref), u3648 (ref), u3557 (val)
        for k, v in pairs(u804) do
            v:Disconnect()
        end

        u804 = {}
        u803 = {}
        u3648 = nil

        for k2, i in pairs(u3557) do
            for k3, j in pairs(i.list:GetChildren()) do
                if j:IsA("ImageButton") and j.Name ~= "template" then
                    j:Destroy()
                end
            end
        end
    end

    function showcamos() -- Line: 1573; upvalues: u803 (ref), u804 (ref)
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
            u803[v] = v1

            table.insert(
                u804,
                (v1.MouseButton1Click:Connect(function() -- Line: 1594; upvalues: v (val)
                    pickcamo(v)
                end))
            )
        end

        markcamo()
        fitcamolist(v2)
    end

    function refreshcamo() -- Line: 1603
        if not camobox().Visible then
            return
        end

        showcamos()
    end

    function togglecamo() -- Line: 1609
        local v1 = camobox()
        v1.Visible = not v1.Visible

        if v1.Visible then
            showcamos()
        end
    end

    function setswatch(a1, a2) -- Line: 1619
        local v1 = a1 and camoswatch(a1)
        local img = v1 and v1:FindFirstChild("img")

        if img then
            img.Image = camoimg(a2)
        end
    end

    function pickcamo(a1)
        -- Line: 1628
        -- upvalues: CamoC (ref), ReplicatedStorage (val), u3620 (ref), u3618 (val), u3622 (ref), sel (val)
        CamoC = CamoC or ReplicatedStorage:FindFirstChild("CamoC")

        if not CamoC then
            return
        end

        local v1 = u3620
        local v2 = u3618[v1]
        local v3 = u3622 and u3622[v2]

        if v3 and v3.camo ~= a1 then
            local v4 = CamoC:InvokeServer(v1, a1)

            if not v4 then
                return
            end

            v3.camo = v4
            v3 = u3622[("slot%*"):format((tostring(u3622.currentAslot)))]
            local v5 = v3 and v3[v2]

            if v5 then
                v5.camo = v4
            end

            setswatch(sel:FindFirstChild(v2), v4)

            if u3620 ~= v1 then
                return
            end

            markcamo()
            repaintpreview()
        end
    end

    function setupcolors(a1, a2, a3, a4) -- Line: 1660; upvalues: u776 (val), ColorC (val), u3620 (ref)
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

        if u776[a2] then
            for k, v in pairs(u776[a2]) do
                v:Disconnect()
            end
        end

        u776[a2] = {}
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
                    u776[a2],
                    (i.MouseButton1Click:Connect(function()
                        -- Line: 1696
                        -- upvalues: ColorC (upval), a2 (val), i (val), colors (val), u127 (val), u3620 (upval)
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

                        if a2 == u3620 then
                            repaintpreview()
                        end
                    end))
                )
            end
        end
    end

    function setupslider(a1, a2, a3, a4)
        -- Line: 1720
        -- upvalues: ReplicatedStorage (val), SliderModule (val), u3606 (val)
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
        task.delay(u3606.settle, refill, SliderContainer)
    end

    function refill(a1) -- Line: 1752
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

    function watchslot(a1) -- Line: 1767
        local SliderContainer = a1:FindFirstChild("SliderContainer")

        if not SliderContainer then
            return
        end

        ;(SliderContainer:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
            -- Line: 1772
            -- upvalues: SliderContainer (val)
            refill(SliderContainer)
        end)
    end

    function refreshslot(a1)
        -- Line: 1777
        -- upvalues: u3618 (val), sel (val), u3622 (ref), u3566 (val), u775 (val), ReplicatedStorage (val)
        local v1 = u3618[a1]
        local v2 = sel:FindFirstChild(v1)
        local v3 = u3622 and u3622[v1]

        if v2 and v3 then
            v1 = table.find(u3566, v3.hullstr) ~= nil
            local v4 = ("%*|%*|%*"):format(v3.hullstr, v3.turretstr, v3.gunstr)

            if u775[a1] ~= v4 then
                local v5 = slotview(v2)
                local v6 = v5 and fillviewport(v5, v3, v1)

                if not v6 then
                    return
                end

                u775[a1] = v4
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

    function overplate(a1) -- Line: 1814; upvalues: Position (ref), u885 (ref)
        if Position and u885 then
            local v1 = Vector2.new(Position.X, Position.Z)
            local v2 = u885 * 1.12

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
        -- Line: 1829
        -- upvalues: u3620 (ref), u3618 (val), u3622 (ref), u782 (ref), u784 (ref), tankpreview (val), u781 (ref)
        -- upvalues: u3566 (val), u956 (ref), u877 (ref), u783 (ref)
        local u29, u36

        if not roomview() then
            return
        end

        local u2 = u3620
        local v1 = u3618[u2]
        local u7 = u3622

        if u7 then
            u7 = u3622[v1]
        end

        if not u7 then
            return
        end

        v1 = ("%*|%*|%*"):format(u7.hullstr, u7.turretstr, u7.gunstr)

        if v1 ~= u782 then
            u782 = v1
            u781 = u781 + 1
            u29 = u781
            u36 = table.find(u3566, u7.hullstr) ~= nil

            task.spawn(function()
                -- Line: 1851
                -- upvalues: u7 (val), u36 (val), u29 (val), u781 (upval), u782 (upval), u2 (val), u956 (upval)
                -- upvalues: u877 (upval), tankpreview (upval), u784 (upval), u783 (upval)
                local v1, v2 = assemble(u7, u36)

                if not v1 then
                    if u29 == u781 then
                        u782 = nil
                    end

                    return
                end

                if u29 ~= u781 then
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

                v1:PivotTo(u956)
                groundmodel(v1, u877)

                v1.Name = "loaded"
                v5 = viewcorners(v1)
                v4 = false

                if v5 ~= nil then
                    v4 = overplate(v5)
                end

                for k, v in pairs(tankpreview:GetChildren()) do
                    v:Destroy()
                end

                u784 = v4

                if not v4 then
                    u783 = v5
                    v1.Parent = tankpreview
                else
                    u783 = nil
                    v1:Destroy()
                end

                refreshviewnotif()
            end)

            return
        end

        if not u784 and not tankpreview:FindFirstChild("loaded") then
            u782 = v1
            u781 = u781 + 1
            u29 = u781
            u36 = table.find(u3566, u7.hullstr) ~= nil

            task.spawn(function()
                -- Line: 1851
                -- upvalues: u7 (val), u36 (val), u29 (val), u781 (upval), u782 (upval), u2 (val), u956 (upval)
                -- upvalues: u877 (upval), tankpreview (upval), u784 (upval), u783 (upval)
                local v1, v2 = assemble(u7, u36)

                if not v1 then
                    if u29 == u781 then
                        u782 = nil
                    end

                    return
                end

                if u29 ~= u781 then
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

                v1:PivotTo(u956)
                groundmodel(v1, u877)

                v1.Name = "loaded"
                v5 = viewcorners(v1)
                v4 = false

                if v5 ~= nil then
                    v4 = overplate(v5)
                end

                for k, v in pairs(tankpreview:GetChildren()) do
                    v:Destroy()
                end

                u784 = v4

                if not v4 then
                    u783 = v5
                    v1.Parent = tankpreview
                else
                    u783 = nil
                    v1:Destroy()
                end

                refreshviewnotif()
            end)

            return
        end

        repaintpreview()
    end

    function repaintpreview() -- Line: 1905; upvalues: tankpreview (val), u3622 (ref), u3618 (val), u3620 (ref)
        local loaded = tankpreview:FindFirstChild("loaded")
        local v1 = u3622 and u3622[u3618[u3620]]

        if loaded and v1 then
            local v2, v3, v4 = paintcolour(v1, u3620)

            if not v2 then
                return
            end

            paint(loaded, v2, v3, v4, v1.camo)
            darktracks(loaded)
        end
    end

    function roomview() -- Line: 1919; upvalues: u3606 (val)
        return u3606.inroom() or tonumber(shared.SpawnView) == 2
    end

    function clearpreview() -- Line: 1923; upvalues: u781 (ref), u782 (ref), u783 (ref), u784 (ref), tankpreview (val)
        u781 = u781 + 1
        u782 = nil
        u783 = nil
        u784 = false

        for k, v in pairs(tankpreview:GetChildren()) do
            v:Destroy()
        end

        refreshviewnotif()
    end

    function u3606.keepmark() -- Line: 1937; upvalues: dock (val), LocalPlayer (val)
        local v1 = true

        if dock:GetAttribute("loadout") ~= true then
            v1 = false

            if workspace:GetAttribute("spawn_wave_enabled") == true then
                v1 = LocalPlayer:GetAttribute("spawn_wave_queued") == true
            end
        end

        return v1
    end

    function u3606.mark() -- Line: 1942; upvalues: u3618 (val)
        for k in pairs(u3618) do
            markslot(k)
        end
    end

    function markslot(a1)
        -- Line: 1949
        -- upvalues: sel (val), u3618 (val), u3622 (ref), u3606 (val), u3620 (ref), u3566 (val), Parent (val)
        local v1
        local v2 = sel:FindFirstChild(u3618[a1])

        if not v2 then
            return
        end

        local v3 = u3622 and u3622[u3618[a1]]
        local selected = v2:FindFirstChild("selected")
        local loadout = v2:FindFirstChild("loadout")

        if selected then
            v1 = true

            if a1 ~= u3606.hover then
                v1 = false

                if a1 == u3620 then
                    v1 = u3606.keepmark()
                end
            end

            selected.Enabled = v1
        end

        if loadout then
            v1 = false

            if v3 ~= nil then
                v1 = true

                if table.find(u3566, v3.hullstr) == nil then
                    v1 = false

                    if a1 == u3620 then
                        v1 = Parent:GetAttribute("hasloadout") == true
                    end
                end
            end

            loadout.Visible = v1
        end
    end

    function applyselection(a1)
        -- Line: 1965
        -- upvalues: u3620 (ref), u3622 (ref), u3618 (val), Parent (val), u3566 (val)
        u3620 = a1
        local v1 = u3622 and u3622[u3618[a1]]

        Parent:SetAttribute("airhull", v1 and table.find(u3566, v1.hullstr) and v1.hullstr or nil)
        Parent:SetAttribute("lovehicle", v1 and loadoutkey(v1) or nil)

        for k in pairs(u3618) do
            markslot(k)
        end

        markcamo()
        loadpreview()
        pickdefaultspawn()

        if wavereselect then
            wavereselect()
        end
    end

    local u1552 = {"MapBGDetail", "LineContainer", "LineBG", "mapexpand"}

    function dockmap(a1)
        -- Line: 1986
        -- upvalues: u3630 (ref), u788 (ref), MapBG (val), u1552 (val), GameGui (val), img (val)
        -- upvalues: ImageTransparency (val), u379 (val)
        local v1

        if a1 == u3630 then
            return
        end

        if a1 and not u3630 then
            shared.mapdocked = true
            u788 = MapBG.Parent

            for k, v in pairs(u1552) do
                v1 = GameGui:FindFirstChild(v)

                if v1 then
                    v1:SetAttribute("vis_before", v1.Visible)

                    v1.Visible = false
                end
            end
        end

        u3630 = a1
        img.ImageTransparency = if a1 ~= "mini" then ImageTransparency else 1

        if a1 then
            MapBG.AnchorPoint = Vector2.new(0.5, 0.5)
            MapBG.Position = UDim2.new(0.5, 0, 0.5, 0)
            MapBG.Size = UDim2.new(1, 0, 1, 0)
            MapBG.Visible = true
            MapBG.Parent = not (a1 ~= "mini") and img or u379

            return
        end

        shared.mapdocked = false
        MapBG.Parent = u788 or GameGui

        for k2, i in pairs(u1552) do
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

    function refreshdock() -- Line: 2031; upvalues: Parent (val), minimap (val)
        dockmap(if not Parent.Enabled then nil else if not minimap.Visible then "proj" else "mini")
    end

    for k3, j in pairs(u1552) do
        local u3671 = GameGui:FindFirstChild(j)

        if u3671 then
            (u3671:GetPropertyChangedSignal("Visible")):Connect(function()
                -- Line: 2041
                -- upvalues: u3630 (ref), u3671 (val)
                if u3630 and u3671.Visible then
                    u3671.Visible = false
                end
            end)
        end
    end

    function canshow() -- Line: 2049; upvalues: Intermission (val), PreMatchTimer (val), LocalPlayer (val)
        if _G.spectating then
            return false
        end

        if not Intermission.Value and not PreMatchTimer.Value then
            if workspace:GetAttribute("gamemode") ~= "Elimination" then
                if workspace:GetAttribute("gamemode") == "boss"
                    and LocalPlayer.Team
                    and LocalPlayer.Team:GetAttribute("boss") then
                    return false
                end

                return true
            end

            if not LocalPlayer:GetAttribute("elim_out") and workspace:GetAttribute("elim_canspawn") then
                if workspace:GetAttribute("gamemode") == "boss"
                    and LocalPlayer.Team
                    and LocalPlayer.Team:GetAttribute("boss") then
                    return false
                end

                return true
            end

            return false
        end

        return false
    end

    function refreshviewnotif() -- Line: 2065; upvalues: viewnotif (val), u784 (ref), Parent (val)
        viewnotif.Visible = u784
            and roomview() and not _G.spectating and Parent:GetAttribute("customise") ~= true
    end

    function refreshsel()
        -- Line: 2069
        -- upvalues: Parent (val), u3606 (val), sel (val), minimap (val), mappreview (val), u3662 (ref), dock (val)
        -- upvalues: bottom (val), side (val), mapcard (val), spectate (val), specnav (val)
        local v1 = canshow()
        local v2 = Parent:GetAttribute("customise") == true
        local v3 = u3606.inroom()
        sel.Visible = v1 and not v2 and not v3
        minimap.Visible = v1 and not v2 and not v3 and mapfolder() ~= nil
        mappreview.Visible = not v2
            and not v3 and not minimap.Visible and not sumview() and not u3662
        dock.Visible = v1 and not v2
        bottom.Visible = sel.Visible
        side.Visible = not v2 and not v3
        u3606.back.Visible = dock.Visible and v3
        local Visible = minimap.Visible
            or mappreview.Visible or spectate.Visible or specnav.Visible
        mapcard.Visible = Visible

        placereward()
        placeside()
        placedock()
        refreshdock()
        refreshviewnotif()
    end

    function mapfolder() -- Line: 2091; upvalues: Map (val)
        return Map and Map:FindFirstChildWhichIsA("Folder")
    end

    function mapmode() -- Line: 2095
        local v1 = mapfolder()
        local Name = v1 and v1.Name
        v1 = workspace:GetAttribute("gamemode")

        if Name and v1 then
            return (("%*, %*"):format(Name, v1))
        end

        return Name or v1 or ""
    end

    function refreshmapcard()
        -- Line: 2107
        -- upvalues: Intermission (val), PreMatchTimer (val), u708 (val), minimap (val), slottext (val), detail (val)
        -- upvalues: status (val), ImageLabel (val)
        local v1 = mapfolder()
        local Name = v1 and v1.Name or ""
        local Value = Intermission.Value or PreMatchTimer.Value
        local v2 = tostring((workspace:GetAttribute("gamemode")) or ""):upper()
        local Attribute_2 = u708.map[Name] or v1 and v1:GetAttribute("MapImage") or ""
        v1 = minimap:FindFirstChild("slottext")
        local detail_2 = minimap:FindFirstChild("detail")
        slottext.Text = Name
        detail.Text = not Value and v2 or status.Text:upper()
        ImageLabel.Image = Attribute_2

        if v1 then
            v1.Text = Name
        end

        if detail_2 then
            detail_2.Text = v2
        end
    end

    function refreshtop()
        -- Line: 2124
        -- upvalues: Intermission (val), PreMatchTimer (val), info_2 (val), status (val), u142 (val)
        local Value = Intermission.Value or PreMatchTimer.Value
        local v1 = not Value
        info_2.Text = mapmode()

        refreshmapcard()

        status.Visible = not v1
        info_2.Visible = v1 and info_2.Text ~= ""
        u142.Visible = v1
    end

    function setbar(a1, a2) -- Line: 2136
        local v1 = math.clamp(a2, 0, 1)
        a1.Size = UDim2.new(v1, 0, 1, 0)
        a1.Position = UDim2.new(v1, 0, 0.5, 0)
    end

    function fillbar(a1, a2, a3) -- Line: 2143; upvalues: TweenService (val)
        local v1 = math.clamp(a2, 0, 1)
        TweenService:Create(
            a1,
            a3,
            {Size = UDim2.new(v1, 0, 1, 0), Position = UDim2.new(v1, 0, 0.5, 0)}
        ):Play()
    end

    function refreshpicked() -- Line: 2152; upvalues: u801 (ref), TweenService (val), u465 (val), u800 (ref)
        local img

        for k, v in pairs(u801) do
            img = v.img
            TweenService:Create(
                img,
                u465,
                {
                    ImageTransparency = if u800 == nil then 0.1 else if k ~= u800 then 0.45 else 0.1,
                }
            ):Play()
        end
    end

    function clearvote() -- Line: 2160; upvalues: u802 (ref), u801 (ref), u800 (ref), u270 (val), template_3 (val)
        for k, v in pairs(u802) do
            v:Disconnect()
        end

        u802 = {}
        u801 = {}
        u800 = nil

        for k2, i in pairs(u270:GetChildren()) do
            if i:IsA("TextButton") and i ~= template_3 then
                i:Destroy()
            end
        end
    end

    function dockvote(a1) -- Line: 2176; upvalues: u470 (val), TweenService (val), main (val), u3606 (val)
        if u470.on == a1 then
            return
        end

        u470.on = a1
        local v1, v2 = dockspot()
        local move = u470.move
        local v3 = {Size = unscale(a1 and v1 or u470.home, u3606.k)}
        v3.Position = a1 and v2 or u470.homepos
        local v4 = TweenService:Create(main, move, v3)

        votecells()

        if not a1 then
            refreshownstats()
        else
            v4.Completed:Once(refreshownstats)
        end

        v4:Play()
    end

    function overvote() -- Line: 2198; upvalues: main (val)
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

    function queuedock() -- Line: 2213; upvalues: u470 (val), vote (val), u800 (ref)
        local v1 = u470
        v1.gen = v1.gen + 1
        local gen = u470.gen

        task.spawn(function() -- Line: 2218; upvalues: u470 (upval), gen (val), vote (upval), u800 (upval)
            local v1 = os.clock() + u470.delay

            while os.clock() < v1 do
                task.wait(u470.poll)

                if gen == u470.gen and vote.Visible and u800 then
                    if overvote() then
                        v1 = math.max(v1, (os.clock()) + u470.linger)
                    end

                    continue
                end

                return
            end

            dockvote(true)
        end)
    end

    function hidevote() -- Line: 2235; upvalues: u3643 (ref), u3645 (ref), u470 (val), vote (val)
        u3643 = nil
        u3645 = nil
        u470.gen = u470.gen + 1
        vote.Visible = false

        dockvote(false)
        clearvote()
    end

    function showvote(a1, a2, a3, a4)
        -- Line: 2246
        -- upvalues: u3662 (ref), Intermission (val), u3653 (ref), u3658 (ref), u3664 (ref), u470 (val), u815 (ref)
        -- upvalues: u3643 (ref), u3645 (ref), title (val), u3617 (val), map (val), u708 (val), template_3 (val)
        -- upvalues: u270 (val), u801 (ref), u802 (ref), u800 (ref), RemoteFunction (val), bar (val), vote (val)
        local v1
        clearvote()

        if not u3662 and Intermission.Value then
            if u3653 ~= nil or u3658 then
                startstats()
            end
        end

        u3664 = false
        local v2 = u470
        v2.gen = v2.gen + 1
        local v3 = u3662 and u815

        dockvote(v3)

        u3643 = a1
        u3645 = not (typeof(a3) ~= "number") and a3 > 0 and a3 or nil
        v3 = u3617[a1] or ("%* VOTING"):format((tostring(a1):upper()))
        title.Text = v3
        map.Text = not (a1 == "map") and not (typeof(a4) ~= "string") and a4:upper() or ""
        map.Visible = map.Text ~= ""
        v2 = u708[a1] or {}

        for k, v in pairs(a2) do
            v1 = template_3:Clone()
            v1.Name = v
            v1.LayoutOrder = k
            v1.img.Image = v2[v] or ""
            v1.img.ImageTransparency = 0.1
            v1.detail.name.Text = v

            setbar(v1.votes.bar, 0)

            v1.Visible = true
            v1.Parent = u270
            u801[v] = v1

            table.insert(
                u802,
                (v1.MouseButton1Click:Connect(function()
                    -- Line: 2284
                    -- upvalues: u470 (upval), u800 (upval), RemoteFunction (upval), a1 (val), v (val), u3643 (upval)
                    local v1 = u470
                    v1.gen = v1.gen + 1
                    u800 = RemoteFunction:InvokeServer("vote", a1, v) and v or nil

                    refreshpicked()

                    if u800 and u3643 == a1 then
                        queuedock()
                    end
                end))
            )
        end

        setbar(bar, 1)

        vote.Visible = true
    end

    function refreshvotes(a1) -- Line: 2302; upvalues: u801 (ref), u465 (val)
        local v1 = {}
        local v2 = 0

        for k, v in pairs(a1) do
            v1[v] = (v1[v] or 0) + 1
            v2 = v2 + 1
        end

        for k2, i in pairs(u801) do
            fillbar(i.votes.bar, v2 > 0 and (v1[k2] or 0) / v2 or 0, u465)
        end
    end

    function sumplate(a1) -- Line: 2316; upvalues: u659 (val), summary (val)
        local v1 = u659[a1]
        return v1 and summary:FindFirstChild(v1.plate) or nil
    end

    function sumlight(a1) -- Line: 2322; upvalues: u659 (val), summary (val)
        local v1 = u659[a1]
        return v1 and summary:FindFirstChild(v1.light) or nil
    end

    function basebright(a1) -- Line: 2328
        local Attribute = a1:GetAttribute("basebright")

        if Attribute == nil then
            a1:SetAttribute("basebright", a1.Brightness)
        end

        return Attribute
    end

    function litfixture(a1, a2) -- Line: 2340
        if not a1 then
            return
        end

        local v1 = if not a2 then 0.5 else 1

        for k, v in pairs(a1:GetDescendants()) do
            if v:IsA("Light") or v:IsA("Beam") then
                v.Brightness = basebright(v) * v1
            end
        end
    end

    function standpos(a1) -- Line: 2352
        return a1.Position + Vector3.new(0, worldhalfy(a1.CFrame, a1.Size), 0)
    end

    function sumright() -- Line: 2356
        local v1 = sumfacing()
        return (Vector3.new(-v1.Z, 0, v1.X))
    end

    function platecharpos(a1) -- Line: 2362
        local v1 = sumfacing()
        local v2 = sumright()
        local v3 = (math.min(a1.Size.Y, a1.Size.Z)) * 0.5

        return (standpos(a1)) + (v1 * 0.75 - v2 * 0.41) * v3
    end

    function fullmodel(a1) -- Line: 2369
        local v1

        if not a1:WaitForChild("Humanoid", 10)
            or not a1:WaitForChild("HumanoidRootPart", 10)
            or not a1:WaitForChild("Head", 10) then
            return false
        end

        local v2 = -1

        for i = 1, 50 do
            v1 = #a1:GetDescendants()

            if v1 == v2 then
                break
            end

            v2 = v1
            task.wait(0.2)
        end

        return true
    end

    function sumview() -- Line: 2389; upvalues: Intermission (val), u3653 (ref), u3658 (ref), u3662 (ref)
        return owncam()
            and Intermission.Value and (if u3653 ~= nil then not u3662 else u3658 and not u3662)
    end

    function pointsof(a1) -- Line: 2393
        if not a1 then
            return 0
        end

        return (math.floor((math.abs((tonumber(a1.capsAdjust) or 0) * 300 + (tonumber(a1.kills) or 0) * 100 + (tonumber(a1.assists) or 0) * 50 + (tonumber(a1.kothHold) or 0) * 75 + ((tonumber(a1.additionalpoints)) or 0)))))
    end

    function fillstats(a1, a2) -- Line: 2405
        a1.P.Text = comma(pointsof(a2))
        a1.K.Text = tostring(a2 and a2.kills or 0)
        a1.D.Text = tostring(a2 and a2.deaths or 0)
        a1.A.Text = tostring(a2 and a2.assists or 0)
        a1.C.Text = tostring(a2 and a2.caps or 0)
    end

    function sumcard(a1) -- Line: 2413; upvalues: u808 (val), template_2 (val), mvp (val), u3606 (val)
        local v1 = u808[a1]

        if v1 then
            return v1
        end

        v1 = template_2:Clone()
        v1.Name = ("place%*"):format(a1)
        v1.Visible = false

        for k, v in pairs({v1, v1.stats, v1.topbar, v1.stats.topbar}) do
            v:SetAttribute("tone", "keep")
        end

        v1.Parent = mvp
        compact(v1, u3606.k)

        u808[a1] = v1

        return v1
    end

    function fillcard(a1, a2) -- Line: 2436; upvalues: u659 (val), LightMode (val), template (val)
        local v1 = u659[a1]
        local v2 = sumcard(a1)
        local contents = v2.contents
        local v3 = LightMode.enabled()
        local v4 = (v3 and Color3.new(1, 1, 1) or Color3.new()):Lerp(v1.color, if not v3 then 0.25 else 0.3)
        v2.topbar.title.Text = v1.title
        v2.BackgroundColor3 = v4
        v2.BackgroundTransparency = template.BackgroundTransparency
        v2.stats.BackgroundColor3 = v4
        v2.stats.BackgroundTransparency = template.stats.BackgroundTransparency
        v2.topbar.BackgroundColor3 = v1.color
        v2.topbar.BackgroundTransparency = 0.55
        v2.stats.topbar.BackgroundColor3 = v1.color
        v2.stats.topbar.BackgroundTransparency = 0.7
        local ImageLabel = contents.ImageLabel
        local v5 = a2.userid and ("rbxthumb://type=AvatarHeadShot&id=%*&w=420&h=420"):format(a2.userid)
            or ""
        ImageLabel.Image = v5
        contents.Frame.name.Text = ("%*%*"):format(if not a2.bot then "" else "[BOT] ", a2.display or a2.name)
        local level = contents.Frame.level
        v5 = a2.level and ("Level %*"):format(a2.level) or (if not a2.bot then "" else "BOT")
        level.Text = v5

        fillstats(v2.stats.contents, a2)
    end

    function sumfacing() -- Line: 2461; upvalues: roundendcam (val)
        local v1 = sumplate(1)
        local Position = v1 and v1.Position or roundendcam.Position
        v1 = (roundendcam.Position - Position) * Vector3.new(1, 0, 1)

        return 0 < v1.Magnitude and v1.Unit or Vector3.new(0, 0, -1)
    end

    function clearchars() -- Line: 2469; upvalues: u809 (ref), u810 (ref)
        for k, v in pairs(u809) do
            v:Destroy()
        end

        for k2, i in pairs(u810) do
            i:Destroy()
        end

        u809 = {}
        u810 = {}
    end

    function lookmodel(a1) -- Line: 2482; upvalues: ReplicatedStorage (val)
        local v1
        local summarychars = ReplicatedStorage:FindFirstChild("summarychars")
        local tanks = summarychars and summarychars:WaitForChild("tanks", 10)
        local v2 = tanks and tanks:WaitForChild(a1.name, 10)

        if not v2 then
            return nil
        end

        local v3 = -1

        for i = 1, 25 do
            v1 = #v2:GetDescendants()

            if v1 == v3 then
                break
            end

            v3 = v1
            task.wait(0.1)
        end

        if not v2.Parent then
            return nil
        end

        v3 = v2:Clone()
        local PrimaryPart = v3.PrimaryPart or v3:FindFirstChildWhichIsA("BasePart", true)

        return v3, PrimaryPart
    end

    function placetank(a1, a2) -- Line: 2508; upvalues: u3566 (val), u3653 (ref), u810 (ref), summary (val)
        local v1, v2
        local tank = a2 and a2.tank
        local v3 = tank and sumplate(a1)

        if not v3 then
            return
        end

        local v4 = nil
        local v5 = nil

        if tank.look then
            v1, v2 = lookmodel(a2)
            v4 = v1
            v5 = v2
        end

        if not v4 then
            v1 = {hullstr = tank.hull, turretstr = tank.turret, gunstr = tank.gun}
            v2 = true

            if tank.heli ~= true then
                v2 = table.find(u3566, v1.hullstr) ~= nil
            end

            local v6, v7 = assemble(v1, v2)
            v4 = v6
            local v8 = v7

            if not v4 then
                return
            end

            slim(v4)

            v5 = v8:FindFirstChild("HullNode") or v8.PrimaryPart
        end

        if u3653 and u3653[a1] == a2 then
            showtracks(v4)
            darktracks(v4)
            anchorall(v4)

            v4.PrimaryPart = v5
            v1 = sumfacing()
            v2 = sumright()
            v5 = standpos(v3)

            v4:PivotTo((CFrame.lookAt(v5, v5 + (v2 * 0.8191520442889918 + v1 * 0.573576436351046).Unit)))
            fitonplate(v4, v3)
            groundmodel(v4, v5.Y)

            if u810[a1] then
                u810[a1]:Destroy()
            end

            v4.Name = ("tank%*"):format(a1)
            v4.Parent = summary
            u810[a1] = v4

            return
        end

        v4:Destroy()
    end

    function placetanks() -- Line: 2562; upvalues: u3653 (ref)
        if not u3653 then
            return
        end

        for k, v in pairs(u3653) do
            task.spawn(placetank, k, v)
        end
    end

    local u1724 = {
        [Enum.HumanoidRigType.R15] = "rbxassetid://507766388",
        [Enum.HumanoidRigType.R6] = "rbxassetid://180435571",
    }

    function playpose(a1, a2) -- Line: 2575; upvalues: u1724 (val), summary (val)
        local Humanoid = a1:FindFirstChildOfClass("Humanoid")

        if not Humanoid then
            return
        end

        local v1 = u1724[Humanoid.RigType]

        if typeof(a2) ~= "string" or a2 == "" then
            a2 = v1
        end

        if not a2 then
            return
        end

        local Animator = Humanoid:FindFirstChildOfClass("Animator")

        if not Animator then
            Animator = Instance.new("Animator")
        end

        Animator.Parent = Humanoid
        local u29 = Instance.new("Animation")
        u29.AnimationId = a2
        local u31 = nil

        pcall(function() -- Line: 2598; upvalues: u29 (val), u31 (ref)
            (game:GetService("ContentProvider")):PreloadAsync(
                {u29},
                function(a1, a2) -- Line: 2599; upvalues: u31 (upval)
                    u31 = a2
                end
            )
        end)

        if u31 ~= Enum.AssetFetchStatus.Success and v1 and a2 ~= v1 then
            u29.AnimationId = v1
        end

        if a1.Parent ~= summary then
            return
        end

        local success_2, err = pcall(function() -- Line: 2610; upvalues: Animator (val), u29 (val)
            return Animator:LoadAnimation(u29)
        end)

        if success_2 and err then
            err.Priority = Enum.AnimationPriority.Action
            err.Stopped:Connect(function() -- Line: 2618; upvalues: a1 (val), summary (upval), err (val)
                if a1.Parent == summary and not (err.Length <= 0) then
                    err:Play(0.2)
                end
            end)

            err.Looped = true
            err:Play(0.2)
        end
    end

    function placechar(a1) -- Line: 2629; upvalues: u3653 (ref), u809 (ref), summary (val), RunService (val)
        if not u3653 then
            return
        end

        local v1 = nil

        for k, v in pairs(u3653) do
            if v.name == a1.Name then
                v1 = k
                break
            end
        end

        local v2 = v1 and sumplate(v1)

        if not v2 or not fullmodel(a1) then
            return
        end

        if u3653 and u3653[v1] and u3653[v1].name == a1.Name then
            local v3

            if u809[v1] then
                u809[v1]:Destroy()

                u809[v1] = nil
            end

            local v4 = a1:Clone()
            local Humanoid = v4:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                Humanoid.EvaluateStateMachine = false
            end

            local HumanoidRootPart = v4:FindFirstChild("HumanoidRootPart") or v4.PrimaryPart
            local v5 = platecharpos(v2)

            if not HumanoidRootPart then
                anchorall(v4)

                v3 = a1
            else
                local v6
                v3 = a1

                for k2, i in pairs(v4:GetDescendants()) do
                    if i:IsA("BasePart") then
                        v6 = i == HumanoidRootPart
                        i.Anchored = v6
                    end
                end
            end

            v4:PivotTo((CFrame.lookAt(v5, v5 + (sumfacing()))))

            v4.Parent = summary
            RunService.Heartbeat:Wait()
            RunService.Heartbeat:Wait()

            if v4.Parent == summary
                and u3653
                and u3653[v1]
                and u3653[v1].name == v3.Name then
                if not HumanoidRootPart then
                    anchorall(v4)
                end

                groundmodel(v4, v5.Y)

                u809[v1] = v4
                playpose(v4, v3:GetAttribute("anim"))

                return
            end

            v4:Destroy()
        end
    end

    function placechars() -- Line: 2696; upvalues: ReplicatedStorage (val)
        local summarychars = ReplicatedStorage:FindFirstChild("summarychars")

        if not summarychars then
            return
        end

        for k, v in pairs(summarychars:GetChildren()) do
            if v:IsA("Model") then
                task.spawn(placechar, v)
            end
        end
    end

    function refreshownstats() -- Line: 2708; upvalues: ownstats (val), u3658 (ref), u470 (val), vote (val)
        ownstats.Visible = u3658 and sumview() and (u470.on or not vote.Visible)
    end

    function refreshsummary() -- Line: 2712; upvalues: Parent (val), u3662 (ref), u659 (val), u3653 (ref), u808 (val)
        local none, v1, v2, v3
        local v4 = sumview()

        Parent:SetAttribute("summary", v4 or u3662 or nil)

        for k in pairs(u659) do
            v1 = u3653 and u3653[k] or nil
            v2 = sumplate(k)
            none = v2 and v2:FindFirstChild("none")
            v3 = none and none:FindFirstChild("board")

            if v3 then
                v3.Enabled = v4 and v1 == nil
            end

            v3 = not v4 or v1 ~= nil
            litfixture(v2, v3)
            litfixture(sumlight(k), v3)

            if v1 then
                fillcard(k, v1)
            end

            v3 = u808[k]

            if v3 then
                v3.Visible = v4 and v1 ~= nil
            end
        end

        refreshsel()
        refreshownstats()
        queuedim()
    end

    function startsummary(a1) -- Line: 2749; upvalues: u3653 (ref)
        u3653 = a1
        clearchars()
        refreshsummary()
        placechars()
        placetanks()
    end

    function endsummary() -- Line: 2758; upvalues: u3653 (ref), u3658 (ref), u3662 (ref)
        u3653 = nil
        u3658 = false
        u3662 = false

        clearchars()
        refreshsummary()
        refreshsel()
    end

    function startstats() -- Line: 2768; upvalues: u3662 (ref)
        u3662 = true
        placestats()
        refreshsummary()
        refreshsel()
    end

    function statsfit(a1, a2) -- Line: 2776
        return (math.min(1, a1.Width / a2.X, a1.Height / a2.Y))
    end

    function placestats()
        -- Line: 2780
        -- upvalues: u3662 (ref), leaderboard (val), u518 (val), u815 (ref), u3643 (ref), u470 (val), u3664 (ref)
        -- upvalues: vote (val), BlurEffect (val)
        local v1 = u3662 and owncam()
        local full = nil

        if v1 then
            local v2 = statsarea()
            local Attribute = leaderboard:GetAttribute("natural")
            local v3 = Attribute and statsfit(v2.stack, Attribute) or 1
            local v4 = false

            if v3 < u518.shrink then
                v4 = v3 < statsfit(v2.side, Attribute)
            end

            if v4 ~= u815 then
                u815 = v4

                if not u3643 or u470.on == v4 then
                    fitpanels()
                else
                    dockvote(v4)
                end
            end

            full = if not u3664 or vote.Visible then
                v4 and v2.side or v2.stack
            else
                v2.full
        end

        BlurEffect.Parent = v1 and workspace.CurrentCamera or nil

        if leaderboard:GetAttribute("dock") ~= full then
            leaderboard:SetAttribute("dock", full)
        end
    end

    function placecards(a1)
        -- Line: 2814
        -- upvalues: template (val), u659 (val), u808 (val), side (val), u3606 (val), mvp (val)
        local v1, v2, wide_3, wide_5, x_2, x_4
        local ViewportSize = a1.ViewportSize
        local Size = template.Size
        local Position = template.Position
        local v3 = {}

        for k2 in pairs(u659) do
            v1 = u808[k2]
            v2 = sumplate(k2)

            if v1 and v1.Visible and v2 then
                table.insert(
                    v3,
                    {
                        card = v1,
                        x = (a1:WorldToViewportPoint(v2.Position)).X,
                        wide = u659[k2].wide or 1,
                        tall = u659[k2].tall or 1,
                    }
                )
            end
        end

        local v4 = #v3

        if v4 == 0 then
            return
        end

        table.sort(
            v3,
            function(a1, a2) -- Line: 2835
                return a1.x < a2.x
            end
        )

        local v5 = 0

        for k3, v in pairs(v3) do
            v5 = v5 + v.wide
        end

        local v6 = math.min(Size.X.Scale * ViewportSize.X + Size.X.Offset, (ViewportSize.X - (v4 - 1) * 12) / v5)

        for i = 2, v4 do
            v6 = math.min(v6, (v3[i].x - v3[i - 1].x - 12) / ((v3[i].wide + v3[i - 1].wide) * 0.5))
        end

        v6 = math.max(math.floor(v6), 1)
        v5 = v6 * v3[1].wide * 0.5

        for j = 1, v4 do
            v2 = v3[j]
            v2.x = math.max(v3[j].x, v5)
            x_2 = v3[j].x
            wide_3 = v3[j].wide
            v5 = x_2 + v6 * (wide_3 + (v3[j + 1] and v3[j + 1].wide or 0)) * 0.5
                + 12
        end

        local X_2 = side.Visible and side.AbsolutePosition.X - 12 or ViewportSize.X
        v5 = X_2 - v6 * v3[v4].wide * 0.5

        for k4 = v4, 1, -1 do
            v2 = v3[k4]
            v2.x = math.min(v3[k4].x, v5)
            x_4 = v3[k4].x
            wide_5 = v3[k4].wide
            v5 = x_4 - v6 * (wide_5 + (v3[k4 - 1] and v3[k4 - 1].wide or 0)) * 0.5
                - 12
        end

        local k = u3606.k
        local X_3 = mvp.AbsolutePosition.X

        for k5, n in pairs(v3) do
            n.card.Size = UDim2.new(0, math.floor(v6 * n.wide) / k, Size.Y.Scale * n.tall / k, Size.Y.Offset * n.tall / k)
            n.card.Position = UDim2.new(0, n.x - X_3, Position.Y.Scale, u3606.top)
        end
    end

    function sumfov(a1, a2) -- Line: 2876; upvalues: roundendcam (val), u659 (val)
        local v1, v2, v3, v4
        local v5 = camfov(roundendcam)
        local v6 = 0 < a2.Y and a2.X / a2.Y or 1
        local v7 = 0

        for k in pairs(u659) do
            v1 = sumplate(k)

            if v1 then
                v2 = math.min(v1.Size.Y, v1.Size.Z) * 0.5

                for i = 1, 16 do
                    v3 = i * 3.141592653589793 / 8
                    v4 = a1:PointToObjectSpace(v1.CFrame * (Vector3.new(0, math.cos(v3) * v2, (math.sin(v3)) * v2)))

                    if v4.Z < 0 then
                        v7 = math.max(v7, (math.abs(v4.X)) / -v4.Z)
                    end
                end
            end
        end

        if v7 <= 0 then
            return v5
        end

        return (math.clamp(math.deg((math.atan(v7 * 1.06 / v6)) * 2), v5, 90))
    end

    function fitonplate(a1, a2) -- Line: 2903
        local v1
        local v2 = viewcorners(a1)

        if not v2 then
            return
        end

        local Pivot = a1:GetPivot()
        local v3 = nil
        local v4 = nil
        local v5, v6 = a2, a1

        for k, v in pairs(v2) do
            v1 = Pivot:PointToObjectSpace(v)
            v3 = v3 and v3:Min(v1) or v1
            v4 = v4 and v4:Max(v1) or v1
        end

        v2 = Vector2.new(v4.X - v3.X, v4.Z - v3.Z).Magnitude * 0.5
        local v7 = math.min(v5.Size.Y, v5.Size.Z) * 0.5 * 0.9
        local v8 = v7 < v2 and v7 / v2 or 1
        v7 = Pivot.Position + (Pivot * ((v3 + v4) * 0.5) - Pivot.Position) * v8

        if v8 < 1 then
            v6:ScaleTo((v6:GetScale()) * v8)
        end

        v6:PivotTo((v6:GetPivot()) + (v5.Position - v7) * Vector3.new(1, 0, 1))
    end

    function cratebox(a1, a2) -- Line: 2930; upvalues: ownstats (val), u679 (val), ReplicatedStorage (val), u703 (val)
        local crates = ownstats.contents.crates
        local v1 = crates.template:Clone()
        v1.Name = a1
        local v2 = table.find(u679, a1) or #u679 + 1
        v1.LayoutOrder = v2
        v1.Image = ""
        v1.A.Text = ("x%*"):format(a2)
        local Crates = ReplicatedStorage:FindFirstChild("Crates")
        local v3 = Crates and Crates:FindFirstChild(a1)

        if v3 and v3.PrimaryPart then
            v2 = v3:Clone()
            local ViewportFrame = Instance.new("ViewportFrame")
            local Camera = Instance.new("Camera")
            Camera.FieldOfView = 1
            Camera.CFrame = (CFrame.new(v2.PrimaryPart.Position)) * u703
            Camera.Parent = ViewportFrame
            ViewportFrame.Name = "view"
            ViewportFrame.CurrentCamera = Camera
            ViewportFrame.Size = UDim2.new(1, 0, 1, 0)
            ViewportFrame.BackgroundTransparency = 1
            ViewportFrame.ZIndex = 0
            ViewportFrame.Ambient = Color3.fromRGB(200, 200, 200)
            ViewportFrame.LightColor = Color3.fromRGB(255, 252, 148)
            ViewportFrame.LightDirection = v2.PrimaryPart.Position - Camera.CFrame.Position
                + Vector3.new(400, 200, 400)
            v2.Parent = ViewportFrame
            ViewportFrame.Parent = v1
        end

        v1.Visible = true
        v1.Parent = crates

        return v1
    end

    function refreshcrates() -- Line: 2970; upvalues: ownstats (val), u3660 (ref)
        local crates = ownstats.contents.crates

        for k, v in pairs(crates:GetChildren()) do
            if v:IsA("ImageLabel") and v ~= crates.template then
                v:Destroy()
            end
        end

        local v1 = false

        for k2, i in pairs(u3660) do
            if i > 0 then
                v1 = true
                cratebox(k2, i)
            end
        end

        crates.nocrates.Visible = not v1
    end

    function fitcurr(a1) -- Line: 2991; upvalues: u797 (val), u147 (val), TextService (val)
        local TextLabel = a1 and a1:FindFirstChild("TextLabel")

        if TextLabel and TextLabel:IsA("TextLabel") then
            local v1 = u797[a1]

            if not v1 then
                u797[a1] = {ratio = 1, base = a1.Size}
            end

            local v2 = math.max(u147 and u147.Scale or 1, 0.001)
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

    function topbtn(a1) -- Line: 3045; upvalues: top (val), bottom (val), right (val)
        return top:FindFirstChild(a1, true)
            or bottom:FindFirstChild(a1, true) or right:WaitForChild(a1)
    end

    function livespawn(a1) -- Line: 3049
        local v1 = false

        if a1 ~= nil then
            v1 = false

            if typeof(a1) == "Instance" then
                v1 = a1:IsA("BasePart") and a1.Parent ~= nil
            end
        end

        return v1
    end

    function ownspawn(a1) -- Line: 3053; upvalues: LocalPlayer (val)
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

    function friendlyspawn(a1) -- Line: 3059; upvalues: u3618 (val), u3620 (ref)
        if not ownspawn(a1) then
            return false
        end

        local v1 = true

        if a1:GetAttribute("spawntype") == "air" then
            v1 = u3618[u3620] == "slot5"
        end

        return v1
    end

    function pickdefaultspawn() -- Line: 3065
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

    function spawnbtn(a1) -- Line: 3085; upvalues: u3606 (val), MapBG (val)
        local v1
        local mini = u3606.mini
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

    function nearestspawn(a1) -- Line: 3109; upvalues: img (val), u3606 (val), MapBG (val)
        local Magnitude, Visible
        local Value = nil
        local v1 = math.max(img.AbsoluteSize.X * u3606.mini.reach, u3606.mini.reachmin)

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

    function markspawn() -- Line: 3127; upvalues: u3606 (val), img (val), u3630 (ref), minimap (val)
        local mini = u3606.mini
        local mark = img:FindFirstChild("mark")

        if not mark then
            return
        end

        local Visible = false

        if u3630 == "mini" then
            Visible = minimap.Visible
        end

        if Visible and not ownspawn(shared.selspawn) then
            pickdefaultspawn()
        end

        local v1 = Visible and spawnbtn(shared.selspawn) or nil
        local v2 = v1
            and v1.AbsolutePosition + v1.AbsoluteSize * 0.5 - img.AbsolutePosition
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

    function u3606.leaveroom(a1)
        -- Line: 3182
        -- upvalues: u3606 (val), Parent (val), dock (val), sel (val), u3618 (val), u3620 (ref)
        if not u3606.inroom() then
            return
        end

        local GuiService = game:GetService("GuiService")
        local v1 = GuiService.SelectedObject == u3606.back

        Parent:SetAttribute("loadoutroom", nil)

        if a1 ~= true then
            dock:SetAttribute("loadout", nil)
        end

        u3606.regrace()
        refreshsel()

        if v1 then
            local v2 = sel.Visible and sel:FindFirstChild(u3618[u3620]) or nil
            GuiService.SelectedObject = v2
        end
    end

    function u3606.roomscene(a1) -- Line: 3203
        if tonumber(shared.SpawnView) == 2 then
            task.spawn(a1)
            return
        end

        coverscene(a1)
    end

    function u3606.backout() -- Line: 3211; upvalues: u3606 (val)
        if u3606.inroom() then
            u3606.roomscene(u3606.leaveroom)
        end
    end

    function u3606.openroom()
        -- Line: 3218
        -- upvalues: u3620 (ref), u3622 (ref), u3618 (val), u3635 (ref), u3606 (val), dock (val), Parent (val)
        -- upvalues: RunService (val), u784 (ref), tankpreview (val)
        local u0 = u3620
        local v1 = u3622 and u3622[u3618[u0]]

        if v1 and u3635 then
            local u14 = ("%*|%*|%*"):format(v1.hullstr, v1.turretstr, v1.gunstr)

            if u3606.big[u14] then
                dock:SetAttribute("loadout", true)
                return
            end

            local function enter()
                -- Line: 3231
                -- upvalues: u3620 (upval), u0 (val), Parent (upval), dock (upval), RunService (upval), u3606 (upval)
                -- upvalues: u784 (upval), tankpreview (upval), u14 (val)
                if u3620 == u0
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

                        if not u3606.inroom() or u784 or tankpreview:FindFirstChild("loaded") then
                            break
                        end

                        v1 = os.clock() - v3
                    until u3606.fade.wait < v1

                    if not u3606.inroom() then
                        return
                    end

                    if not u784 and tankpreview:FindFirstChild("loaded") then
                        if v2 then
                            GuiService.SelectedObject = u3606.back
                        end

                        return
                    end

                    u3606.big[u14] = u784 or nil
                    u3606.leaveroom(true)
                end
            end

            u3606.roomscene(function() -- Line: 3258; upvalues: enter (val), u3606 (upval)
                local success, err = pcall(enter)

                if not success then
                    warn((("[newspawn] loadout room failed: %*"):format(err)))
                    u3606.leaveroom()
                end
            end)
        end
    end

    u3606.back.MouseButton1Click:Connect(u3606.backout)

    ;(game:GetService("UserInputService")).InputBegan:Connect(function(a1) -- Line: 3271; upvalues: u3606 (val)
        if a1.KeyCode == Enum.KeyCode.ButtonB and not u3606.picking then
            u3606.backout()
        end
    end)

    function cancelscene() -- Line: 3277
        scenegen = (scenegen or 0) + 1
        scenebusy = false
    end

    function coverscene(a1) -- Line: 3282; upvalues: u3606 (val), RunService (val)
        if scenebusy then
            return
        end

        if shared.closetransition
            and shared.opentransition
            and not workspace:GetAttribute("loadingmap") then
            scenegen = (scenegen or 0) + 1
            scenebusy = true
            local _scenegen = scenegen

            task.spawn(function()
                -- Line: 3295
                -- upvalues: u3606 (upval), _scenegen (val), a1 (val), RunService (upval)
                shared.closetransition(u3606.fade.cover)

                if _scenegen ~= scenegen then
                    return
                end

                a1()

                scenebusy = false
                local frames = u3606.fade.frames

                for i = 1, frames do
                    RunService.RenderStepped:Wait()
                end

                if _scenegen ~= scenegen then
                    return
                end

                shared.opentransition(u3606.fade.reveal)
            end)

            return
        end

        a1()
    end

    local u1796 = nil

    function spawnrefusal(a1, a2) -- Line: 3317; upvalues: Notification (val), Notifications (val)
        if a1 == 1 then
            Notification.New(
                Notifications,
                "Map is too small to spawn this!",
                false,
                {TextColor3 = Color3.fromRGB(255, 82, 47)}
            )
            return
        end

        if a1 == 2 then
            Notification.New(
                Notifications,
                ("This vehicle is above this room's max tier (Tier %*)!"):format((workspace:GetAttribute("custom_max_tier")) or 13),
                false,
                {TextColor3 = Color3.fromRGB(255, 82, 47)}
            )
            return
        end

        if a1 == 3 then
            Notification.New(
                Notifications,
                ("This vehicle is later than this room's max era (%*)!"):format((workspace:GetAttribute("custom_max_era")) or "any"),
                false,
                {TextColor3 = Color3.fromRGB(255, 82, 47)}
            )
            return
        end

        if a1 == 4 then
            Notification.New(
                Notifications,
                "This loadout has PvE only weapons. Change it to spawn!",
                false,
                {TextColor3 = Color3.fromRGB(255, 82, 47)}
            )
            return
        end

        if a1 == 5 then
            Notification.New(
                Notifications,
                ("%* is banned in this room!"):format(not (type(a2) ~= "string") and a2 or "A module on this vehicle"),
                false,
                {TextColor3 = Color3.fromRGB(255, 82, 47)}
            )
            return
        end

        if a1 == 6 then
            Notification.New(
                Notifications,
                "Not in this event",
                false,
                {TextColor3 = Color3.fromRGB(255, 82, 47)}
            )
            return
        end

        if a1 == 7 then
            Notification.New(
                Notifications,
                "Event vehicles only",
                false,
                {TextColor3 = Color3.fromRGB(255, 82, 47)}
            )
            return
        end

        if a1 == 8 then
            local New_8 = Notification.New
            local v1 = {TextColor3 = Color3.fromRGB(255, 82, 47)}

            New_8(Notifications, not (type(a2) ~= "string") and a2 or "A teammate already has a part on this vehicle!", false, v1)
        end
    end

    function dospawn()
        -- Line: 3338
        -- upvalues: u3635 (ref), u3500 (val), Intermission (val), PreMatchTimer (val), Notification (val)
        -- upvalues: Notifications (val), LocalPlayer (val), u3618 (val), u3620 (ref), ReplicatedStorage (val)
        -- upvalues: SpawnClick (val), u1796 (ref), Parent (val)
        if not u3635 or shared.RTB ~= false or u3500:FindFirstChild("LoadingGui") then
            return
        end

        if not Intermission.Value and not PreMatchTimer.Value then
            if workspace:GetAttribute("gamemode") == "Elimination" then
                if LocalPlayer:GetAttribute("elim_out") then
                    Notification.New(
                        Notifications,
                        "You're eliminated. Spectate until next round!",
                        false,
                        {TextColor3 = Color3.fromRGB(255, 82, 47)}
                    )
                    return
                end

                if not workspace:GetAttribute("elim_canspawn") then
                    Notification.New(
                        Notifications,
                        "Wait for the round to start!",
                        false,
                        {TextColor3 = Color3.fromRGB(255, 190, 70)}
                    )
                    return
                end
            end

            if _G.crewCanDeploy and not _G.crewCanDeploy() then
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

            local v1 = u3618[u3620]

            if shared.selspawn:GetAttribute("spawntype") == "air" and v1 ~= "slot5" then
                Notification.New(
                    Notifications,
                    "That spawn point is air only!",
                    false,
                    {TextColor3 = Color3.fromRGB(255, 82, 47)}
                )
                return
            end

            u3635 = false
            local v2, v3, v4 = (ReplicatedStorage:WaitForChild("canspawn")):InvokeServer(v1)

            spawnrefusal(v3, v4)

            if not v2 then
                u3635 = true
                return
            end

            task.spawn(function() -- Line: 3387; upvalues: ReplicatedStorage (upval)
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

            if workspace:GetAttribute("spawn_wave_enabled") == true then
                SpawnClick:FireServer(v1, shared.selspawn)

                u1796 = {slot = u3620, spawn = shared.selspawn}

                if _G.spawnwaveenqueue then
                    _G.spawnwaveenqueue()
                end

                task.delay(
                    1,
                    function() -- Line: 3406; upvalues: u3635 (upval)
                        u3635 = true
                    end
                )

                return
            end

            cancelscene()

            if shared.closetransition then
                shared.closetransition()
            end

            Parent.Enabled = false
            refreshdock()

            local SpawnGui = u3500:FindFirstChild("SpawnGui")

            if SpawnGui then
                SpawnGui.Enabled = false
            end

            SpawnClick:FireServer(v1, shared.selspawn)

            task.delay(
                5,
                function() -- Line: 3427; upvalues: u3635 (upval)
                    u3635 = true
                end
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

    local u1803 = 0

    local function v20() -- Line: 3438; upvalues: LocalPlayer (val)
        local v1 = false

        if workspace:GetAttribute("spawn_wave_enabled") == true then
            v1 = LocalPlayer:GetAttribute("spawn_wave_queued") == true
        end

        return v1
    end

    function wavereselect()
        -- Line: 3442
        -- upvalues: u1796 (ref), LocalPlayer (val), u3620 (ref), u1803 (ref), u3618 (val), ReplicatedStorage (val)
        -- upvalues: u3622 (ref), SpawnClick (val)
        if u1796 then
            local v1 = false

            if workspace:GetAttribute("spawn_wave_enabled") == true then
                v1 = LocalPlayer:GetAttribute("spawn_wave_queued") == true
            end

            if v1 then
                if u1796.slot == u3620 and u1796.spawn == shared.selspawn then
                    return
                end

                u1803 = u1803 + 1
                local u24 = u1803

                task.defer(function()
                    -- Line: 3450
                    -- upvalues: u24 (val), u1803 (upval), u1796 (upval), LocalPlayer (upval), u3620 (upval)
                    -- upvalues: u3618 (upval), ReplicatedStorage (upval), u3622 (upval), SpawnClick (upval)
                    if u24 == u1803 and u1796 then
                        local v1 = false

                        if workspace:GetAttribute("spawn_wave_enabled") == true then
                            v1 = LocalPlayer:GetAttribute("spawn_wave_queued") == true
                        end

                        if v1 then
                            if not ownspawn(shared.selspawn) then
                                pickdefaultspawn()
                            end

                            v1 = u3620
                            local selspawn = shared.selspawn
                            local v2 = u3618[v1]

                            if not ownspawn(selspawn) then
                                return
                            end

                            if selspawn:GetAttribute("spawntype") == "air" and v2 ~= "slot5" then
                                return
                            end

                            local v3, v4, v5 = (ReplicatedStorage:WaitForChild("canspawn")):InvokeServer(v2)

                            if u24 == u1803 and u1796 then
                                local v6 = false

                                if workspace:GetAttribute("spawn_wave_enabled") == true then
                                    v6 = LocalPlayer:GetAttribute("spawn_wave_queued") == true
                                end

                                if v6 then
                                    if v3 then
                                        SpawnClick:FireServer(v2, selspawn)

                                        u1796 = {slot = v1, spawn = selspawn}

                                        return
                                    end

                                    spawnrefusal(v4, v5)

                                    if u3620 ~= u1796.slot
                                        and u3622
                                        and u3622[u3618[u1796.slot]] then
                                        applyselection(u1796.slot)
                                    end
                                end
                            end
                        end
                    end
                end)
            end
        end
    end

    shared.onspawnpicked = wavereselect

    ;(LocalPlayer:GetAttributeChangedSignal("spawn_wave_queued")):Connect(function()
        -- Line: 3484
        -- upvalues: LocalPlayer (val), u1796 (ref), u1803 (ref)
        if LocalPlayer:GetAttribute("spawn_wave_queued") == true then
            wavereselect()
            return
        end

        u1796 = nil
        u1803 = u1803 + 1
    end)

    __real_registers[19] = GameGui:WaitForChild("GameStart")
    local TextLabel = __real_registers[19]:WaitForChild("TextLabel")
    local TextLabel_2 = GameGui:WaitForChild("Timer"):WaitForChild("TextLabel")

    ;(TextLabel:GetPropertyChangedSignal("Text")):Connect(function()
        -- Line: 3501
        -- upvalues: status (val), TextLabel (val)
        status.Text = TextLabel.Text
        refreshmapcard()
    end)

    ;(TextLabel_2:GetPropertyChangedSignal("Text")):Connect(function()
        -- Line: 3507
        -- upvalues: status_2 (val), TextLabel_2 (val)
        status_2.Text = TextLabel_2.Text
    end)

    __real_registers[19].Visible = false
    status.Text = TextLabel.Text
    status_2.Text = TextLabel_2.Text
    local Music = GameGui:WaitForChild("Music")
    local MapName = Music:WaitForChild("MapName")

    local function v22() -- Line: 3521; upvalues: MapName (val), name (val)
        local v1 = MapName.Text:match("^%s*(.-)%s*$")
        name.Text = not (v1 == "") and v1 or "..."
    end

    local function v23() -- Line: 3527; upvalues: u3500 (val), Music (val), Parent (val)
        local gameplay = u3500:FindFirstChild("gameplay")
        Music.Visible = not Parent.Enabled and not (gameplay and gameplay.Enabled)
    end

    _G.refreshmusicvis = v23

    local function v24(a1) -- Line: 3535; upvalues: txt (val), TweenService (val), u444 (val), u439 (val)
        txt.Text = "♫"
        txt.TextTransparency = 0
        local v1 = TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

        TweenService:Create(
            txt,
            v1,
            {TextColor3 = a1 and u444 or u439}
        ):Play()
    end

    ;(MapName:GetPropertyChangedSignal("Text")):Connect(v22)
    ;(Parent:GetPropertyChangedSignal("Enabled")):Connect(v23)

    __real_registers[6].MouseButton1Click:Connect(function() -- Line: 3547
        if _G.togglemusicmute then
            _G.togglemusicmute()
        end
    end)

    _G.onmusicmutestate = v24
    v22()
    v23()
    v24(shared.musicmuted == true)

    ;(Parent:GetPropertyChangedSignal("Enabled")):Connect(function() -- Line: 3561
        if _G.refreshgameguivis then
            _G.refreshgameguivis()
        end
    end)

    task.defer(function() -- Line: 3569
        if _G.refreshgameguivis then
            _G.refreshgameguivis()
        end

        if _G.refreshpointsbar then
            _G.refreshpointsbar()
        end
    end)

    for k4, k5 in pairs(u3618) do
        local u3484 = sel:FindFirstChild(k5)
        v2 = u3484 and slotview(u3484)

        if v2 then
            (v2:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 3583; upvalues: u3484 (val)
                refitslot(u3484)
            end)
        end
    end

    SlotVP.OnClientEvent:Connect(function(a1, a2, a3)
        -- Line: 3590
        -- upvalues: u3622 (ref), u3633 (ref), u3620 (ref), u3618 (val)
        if not a3 then
            return
        end

        u3622 = a3
        u3633 = u3633 + 1
        local u5 = u3633

        task.spawn(function()
            -- Line: 3598
            -- upvalues: u3620 (upval), u3618 (upval), u5 (val), u3633 (upval), u3622 (upval)
            local v1 = {u3620}

            for k in pairs(u3618) do
                if k ~= u3620 then
                    table.insert(v1, k)
                end
            end

            for k2, v in pairs(v1) do
                if u5 ~= u3633 then
                    return
                end

                refreshslot(v)
                task.wait()
            end

            if u5 ~= u3633 then
                return
            end

            if not u3622[u3618[u3620]] then
                local v2 = #u3618

                for i = 1, v2 do
                    if u3622[u3618[i]] then
                        u3620 = i
                        break
                    end
                end
            end

            applyselection(u3620)
            refreshcamo()
        end)
    end)

    task.spawn(function() -- Line: 3632; upvalues: ReplicatedStorage (val), u3566 (val), SlotVP (val)
        local success, err = pcall(function() -- Line: 3633; upvalues: ReplicatedStorage (upval)
            return ReplicatedStorage:WaitForChild("requesthelis"):InvokeServer()
        end)

        if success and typeof(err) == "table" then
            for k, v in pairs(err) do
                table.insert(u3566, v)
            end
        end

        SlotVP:FireServer("init")
    end)

    ;(ReplicatedStorage:WaitForChild("Loaded")).OnClientEvent:Connect(function(a1)
        -- Line: 3647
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
            local v3 = right:FindFirstChild("yen")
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
    end)

    hidevote()

    ;(title:GetPropertyChangedSignal("TextBounds")):Connect(function()
        -- Line: 3696
        -- upvalues: title (val), u3606 (val), UITextSizeConstraint (val)
        local v1 = math.round(title.TextBounds.Y / u3606.k)

        if v1 >= 1 then
            UITextSizeConstraint.MaxTextSize = v1
        end
    end)

    __real_registers[12].OnClientEvent:Connect(function(a1, a2, a3, a4, ...)
        -- Line: 3704
        -- upvalues: u3617 (val), Intermission (val), u3664 (ref), u3643 (ref), u3645 (ref), bar (val), u3604 (val)
        if a1 == "vote" then
            if u3617[a2] and typeof(a3) == "table" then
                showvote(a2, a3, a4, ...)
                return
            end

            return
        end

        if a1 == "summary" then
            if typeof(a2) ~= "table" then
                return
            end

            startsummary(a2)

            return
        end

        if a1 == "endtest" then
            local v1 = true

            if a2 ~= true then
                v1 = a3 == true
            end

            Intermission.Value = v1

            return
        end

        if a1 == "stopvoting" then
            if a2 == "mode" or a2 == "modifier" then
                u3664 = true
            end

            if not u3643 then
                return
            end

            if a2 ~= nil and a2 ~= true and a2 ~= u3643 then
                return
            end

            hidevote()

            return
        end

        if a1 == "updatevotes" then
            local v2 = ...

            if a2 == u3643 and typeof(v2) == "table" then
                refreshvotes(v2)
                return
            end

            return
        end

        if a1 == "updatetime"
            and u3643
            and u3645
            and typeof(a2) == "string"
            and a2:match("^Vote For") then
            fillbar(bar, (tonumber(a3) or 0) / u3645, u3604)
        end
    end)

    SpawnClick.OnClientEvent:Connect(function(a1) -- Line: 3736; upvalues: Parent (val), u3635 (ref)
        if a1 == "enable" then
            cancelscene()

            Parent.Enabled = false
            refreshdock()

            return
        end

        if a1 ~= "disable" and a1 ~= "wave_failed" then
            if a1 == "wave_release" then
                cancelscene()

                if shared.closetransition then
                    shared.closetransition()
                end

                Parent.Enabled = false
                refreshdock()
            end

            return
        end

        u3635 = true
        coverscene(function() -- Line: 3745; upvalues: Parent (upval)
            Parent.Enabled = true
            hidecamos()
            refreshsel()
        end)
    end)

    local u1992 = os.clock()

    __real_registers[12] = function(a1) -- Line: 3763; upvalues: Parent (val)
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

    local function covered() -- Line: 3773; upvalues: u3601 (val), u3500 (val)
        local v1, v2

        for k, v in pairs(u3601) do
            v1 = u3500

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

    ;(Parent:GetPropertyChangedSignal("Enabled")):Connect(function() -- Line: 3789; upvalues: Parent (val), u1992 (ref)
        if Parent.Enabled then
            u1992 = os.clock()
        end
    end)

    function u3606.regrace() -- Line: 3795; upvalues: u1992 (ref)
        u1992 = os.clock()
    end

    function u3606.guarded() -- Line: 3800; upvalues: u1992 (ref)
        return os.clock() - u1992 < 0.5
    end

    v22 = _G

    function v22.quickdeploy() -- Line: 3804; upvalues: u1992 (ref), covered (val), sel (val), Parent (val)
        if not (os.clock() - u1992 < 0.5) and not covered() then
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

    __real_registers[8].MouseButton1Click:Connect(function() -- Line: 3814; upvalues: vkf (val)
        vkf.Visible = not vkf.Visible
    end)

    local u2031 = GameGui:WaitForChild("newsettings")
    local dailyquest = GameGui:WaitForChild("dailyquest")
    local leaderboard_2 = GameGui:WaitForChild("leaderboard")

    ;(topbtn("settings")).MouseButton1Click:Connect(function() -- Line: 3823; upvalues: u2031 (val)
        u2031.Visible = not u2031.Visible
        _G.settingsshowing = u2031.Visible
    end)

    ;(topbtn("dq")).MouseButton1Click:Connect(function() -- Line: 3829; upvalues: leaderboard_2 (val), dailyquest (val)
        if leaderboard_2.Visible then
            return
        end

        dailyquest.Visible = not dailyquest.Visible
    end)

    ;(topbtn("ct")).MouseButton1Click:Connect(function() -- Line: 3835; upvalues: GameGui (val)
        local teamcf = GameGui:WaitForChild("teamcf")
        teamcf.Visible = not teamcf.Visible
    end)

    ReplicatedStorage:WaitForChild("ChangeTeam").OnClientEvent:Connect(function() -- Line: 3842
        task.defer(pickdefaultspawn)
    end)

    local u2073 = nil

    function v20(a1) -- Line: 3849
        local UserInputType = a1.UserInputType
        local v1 = true

        if UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = UserInputType == Enum.UserInputType.Touch
        end

        return v1
    end

    MapBG.InputBegan:Connect(function(a1) -- Line: 3855; upvalues: u3630 (ref), u2073 (ref)
        if u3630 == "mini" then
            local UserInputType = a1.UserInputType
            local v1 = true

            if UserInputType ~= Enum.UserInputType.MouseButton1 then
                v1 = UserInputType == Enum.UserInputType.Touch
            end

            if v1 then
                u2073 = Vector2.new(a1.Position.X, a1.Position.Y)
            end
        end
    end)

    MapBG.InputEnded:Connect(function(a1)
        -- Line: 3861
        -- upvalues: u2073 (ref), u3630 (ref), minimap (val), u3606 (val)
        local v1 = u2073
        local UserInputType = a1.UserInputType
        local v2 = true

        if UserInputType ~= Enum.UserInputType.MouseButton1 then
            v2 = UserInputType == Enum.UserInputType.Touch
        end

        if not v2 then
            return
        end

        u2073 = nil

        if v1 and u3630 == "mini" and minimap.Visible then
            v2 = Vector2.new(a1.Position.X, a1.Position.Y)

            if u3606.mini.drag < (v2 - v1).Magnitude then
                return
            end

            v1 = nearestspawn(v2)

            if v1 and v1 ~= shared.selspawn and shared.selectspawn then
                shared.selectspawn(v1)
            end
        end
    end)

    spectate.MouseButton1Click:Connect(function() -- Line: 3882
        if _G.togglespectate then
            _G.togglespectate()
        end
    end)

    for k6, n in pairs({"prev", "target", "next"}) do
        (specnav:WaitForChild(n)).MouseButton1Click:Connect(function() -- Line: 3889; upvalues: n (val)
            if _G.cyclespectate then
                _G.cyclespectate(if n ~= "prev" then 1 else -1)
            end
        end)
    end

    __real_registers[19] = _G

    __real_registers[19].onspectatestate = function(a1, a2, a3) -- Line: 3896; upvalues: spectate (val), specnav (val)
        spectate.Visible = a1 or a2 and not a3
        specnav.Visible = a2
        local spawntext = spectate:FindFirstChild("spawntext")

        if spawntext then
            spawntext.Text = if not a2 then "Spectate" else "Stop"
        end

        refreshsel()
        refreshsummary()
    end

    __real_registers[19] = _G

    __real_registers[19].onspectatetarget = function(a1) -- Line: 3910; upvalues: who (val)
        who.Text = a1 or ""
    end

    local THEME = ReplicatedStorage:WaitForChild("THEME")
    local fill = u3538:WaitForChild("fill")
    fill.Size = UDim2.new(0, 0, 1, 0)

    function v22() -- Line: 3920; upvalues: u3638 (ref), u3641 (ref), fill (val)
        u3638 = false

        if not u3641 then
            fill.Size = UDim2.new(0, 0, 1, 0)
        end
    end

    u3538.MouseButton1Down:Connect(function()
        -- Line: 3928
        -- upvalues: u3641 (ref), u3638 (ref), u3538 (val), fill (val), THEME (val), ReplicatedStorage (val)
        if u3641 then
            return
        end

        u3638 = true
        local v1 = os.clock()
        local TextLabel = u3538:FindFirstChild("TextLabel")
        fill.BackgroundColor3 = THEME.Value

        while u3638 do
            if not (os.clock() - v1 < 1) then
                break
            end

            fill.Size = UDim2.new((os.clock() - v1) / 1, 0, 1, 0)
            task.wait()
        end

        if not u3638 then
            return
        end

        fill.Size = UDim2.new(1, 0, 1, 0)
        u3638 = false
        u3641 = true

        if TextLabel and TextLabel:IsA("TextLabel") then
            TextLabel.Text = "Saving..."
        end

        v1 = ReplicatedStorage:WaitForChild("RTB")
        v1.OnClientEvent:Once(function() -- Line: 3956; upvalues: TextLabel (val)
            shared.RTB = true

            if TextLabel and TextLabel:IsA("TextLabel") then
                TextLabel.Text = "Teleporting..."
            end

            ;(game:GetService("TeleportService")):Teleport(if game.PlaceId ~= 9888471444 then 6608498361 else 9888455725)
        end)

        v1:FireServer()
    end)

    u3538.MouseButton1Up:Connect(v22)
    u3538.MouseLeave:Connect(v22)

    for k7, m in pairs({"yen", "quid"}) do
        local u3318 = right:FindFirstChild(m)
        v2 = u3318 and u3318:FindFirstChild("TextLabel")

        if v2 and v2:IsA("TextLabel") then
            (v2:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 3978; upvalues: u3318 (val)
                fitcurr(u3318)
            end)

            ;(v2:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 3982; upvalues: u3318 (val)
                fitcurr(u3318)
            end)

            task.spawn(fitcurr, u3318)
        end
    end

    for k8, i5 in pairs(u3618) do
        __real_registers[1] = sel:FindFirstChild(i5)

        if __real_registers[1] then
            function v2() -- Line: 3994; upvalues: u3620 (ref), k8 (val)
                if u3620 ~= k8 then
                    applyselection(k8)
                end
            end

            __real_registers[1].MouseButton1Click:Connect(function()
                -- Line: 4001
                -- upvalues: u3622 (ref), i5 (val), u3620 (ref), k8 (val), u3606 (val), LocalPlayer (val)
                if u3622 and not u3622[i5] then
                    return
                end

                if u3620 ~= k8 then
                    applyselection(k8)
                end

                if u3606.guarded() then
                    return
                end

                if workspace:GetAttribute("spawn_wave_enabled") == true
                    and LocalPlayer:GetAttribute("spawn_wave_queued") == true then
                    return
                end

                dospawn()
            end)

            for k9, i6 in pairs({__real_registers[1].MouseEnter, __real_registers[1].SelectionGained}) do
                i6:Connect(function() -- Line: 4013; upvalues: u3606 (val), k8 (val)
                    u3606.hover = k8
                    u3606.mark()
                end)
            end

            for k10, i7 in pairs({__real_registers[1].MouseLeave, __real_registers[1].SelectionLost}) do
                i7:Connect(function() -- Line: 4020; upvalues: u3606 (val), k8 (val)
                    if u3606.hover == k8 then
                        u3606.hover = nil
                    end

                    u3606.mark()
                end)
            end

            ;(__real_registers[1]:WaitForChild("customise")).MouseButton1Click:Connect(function()
                -- Line: 4027
                -- upvalues: u3620 (ref), k8 (val)
                local customiseroom = shared.customiseroom

                if u3620 ~= k8 then
                    applyselection(k8)
                end

                if type(customiseroom) == "table" and customiseroom.available() then
                    customiseroom.open()
                end
            end)

            ;(__real_registers[1]:WaitForChild("loadout")).MouseButton1Click:Connect(function()
                -- Line: 4037
                -- upvalues: u3620 (ref), k8 (val), dock (val), u3606 (val)
                local v1 = false

                if u3620 == k8 then
                    v1 = dock:GetAttribute("loadout") == true
                end

                if u3620 ~= k8 then
                    applyselection(k8)
                end

                if v1 then
                    dock:SetAttribute("loadout", nil)
                    return
                end

                u3606.openroom()
            end)

            watchslot(__real_registers[1])
        end
    end

    game.Lighting.Changed:Connect(function(a1) -- Line: 4053; upvalues: u3615 (ref)
        if not shared.spawnroomlight then
            return
        end

        local v1 = u3615[a1]

        if v1 == nil then
            return
        end

        if a1 == "GlobalShadows" then
            v1 = shadowpref(v1)
        end

        if game.Lighting[a1] ~= v1 then
            setlight(a1, u3615[a1])
            queuedim()
        end
    end)

    game.Lighting.ChildAdded:Connect(function() -- Line: 4070
        if not shared.spawnroomlight then
            return
        end

        queuedim()
    end)

    __real_registers[19] = camcframe(previewcam, camtarget())
    v20 = RaycastParams.new()
    v20.FilterType = Enum.RaycastFilterType.Include
    v20.FilterDescendantsInstances = {spawnroom}
    v22 = workspace:Raycast(previewcam.Position, -__real_registers[19].LookVector * 500, v20)

    if v22 then
        u786 = (math.max((v22.Position - previewcam.Position).Magnitude - 3, 0))
    end

    local function onvehicle(a1) -- Line: 4091; upvalues: LocalPlayer (val)
        local Name = a1.Name
        local Attribute = LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name)

        if Name == Attribute then
            setroomlight(false)
        end
    end

    local function watch(a1) -- Line: 4097; upvalues: LocalPlayer (val), onvehicle (val)
        local Attribute, Name

        for k, v in pairs(a1:GetChildren()) do
            Name = v.Name
            Attribute = LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name)

            if Name == Attribute then
                setroomlight(false)
            end
        end

        a1.ChildAdded:Connect(onvehicle)
    end

    v22 = workspace:FindFirstChild("Vehicles")

    if not v22 then
        local u2235 = nil
        u2235 = (workspace.ChildAdded:Connect(function(a1) -- Line: 4112; upvalues: u2235 (ref), watch (val)
            if a1.Name == "Vehicles" then
                u2235:Disconnect()
                watch(a1)
            end
        end))
    else
        watch(v22)
    end

    function syncroom(a1) -- Line: 4121; upvalues: u3628 (ref), spawnroom (val)
        local v1 = roomview()

        if v1 ~= u3628 then
            u3628 = v1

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
    __real_registers[19] = game:GetService("UserInputService")

    __real_registers[19].InputBegan:Connect(function(a1, a2) -- Line: 4149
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

    __real_registers[19].InputChanged:Connect(function(a1) -- Line: 4160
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

    __real_registers[19].InputEnded:Connect(function(a1) -- Line: 4184
        local drag = roomspin.drag

        if drag then
            if a1 == drag or a1.UserInputType == drag.UserInputType then
                roomspin.drag = nil
                roomspin.last = nil
            end
        end
    end)

    function spunroom(a1, a2, a3) -- Line: 4195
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

    function focusclear(a1, a2, a3) -- Line: 4229; upvalues: tankpreview (val)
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

    function focusroom(a1, a2, a3, a4) -- Line: 4266; upvalues: tankpreview (val)
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
        local loadoutpresets = shared.loadoutpresets
        local v15 = nil
        local v16 = nil
        local u647 = nil
        local v17 = nil

        if type(loadoutpresets) == "table"
            and type((rawget(loadoutpresets, "focuspoint"))) == "function" then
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
                    if not (0 <= ((Vector3.new(Unit.X, 0, Unit.Z)):Dot(Unit_3))) then
                        -1
                    else
                        1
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

        local function span(a1) -- Line: 4393; upvalues: lockcorners_2 (val), u573 (val), u537 (val)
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
            -- Line: 4411
            -- upvalues: _roomfocus (val), Unit (ref), u600 (val), lockcorners_2 (val), span (val), lockp (ref)
            -- upvalues: u606 (val), u647 (ref)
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

    function roomcam(a1, a2) -- Line: 4473; upvalues: previewcam (val), u3625 (ref), u3606 (val)
        local v1 = camfov(previewcam)
        local v2 = spunroom(camcframe(previewcam, camtarget()), camtarget(), a2)
        local ViewportSize = a1.ViewportSize
        local v3 = 1 - math.exp(-4.5 * a2)

        freeroom()

        u3625 = u3625 + ((wantdolly(v2, v1, ViewportSize)) - u3625) * v3
        u3606.pan = u3606.pan + (u3606.room.x - u3606.pan) * v3
        v3 = v2 + v2.LookVector * u3625
        v2 = math.max((camtarget() - v3.Position):Dot(v3.LookVector), 0)
        local v4 = math.tan((math.rad(v1 * 0.5)))
        local v5 = v4 * (0 < ViewportSize.Y and ViewportSize.X / ViewportSize.Y or 1)
        a1.FieldOfView = v1
        a1.CFrame = focusroom(v3 - v3.RightVector * (u3606.pan * v2 * v5), v1, ViewportSize, a2)
    end

    RunService:BindToRenderStep(
        "spawnroomcam",
        3000,
        function(a1)
            -- Line: 4492
            -- upvalues: Parent (val), u3606 (val), Intermission (val), u3653 (ref), u3658 (ref), u3662 (ref)
            -- upvalues: u3612 (val), u3609 (val), u3656 (ref), SpawnOrbit (val), roundendcam (val)
            local v1
            local v2 = owncam()
            local v3 = v2 and Parent:GetAttribute("customise") == true

            if u3606.inroom() then
                if not v2 or v3 or not canshow() then
                    u3606.leaveroom()
                end
            end

            u3606.picking = Parent.picker.Visible
            local Value = v2
                and not v3
                    and Intermission.Value
                        and (if u3653 ~= nil then not u3662 else u3658 and not u3662)
            local v4 = v2 and not v3 and not Value and roomview()

            syncroom(v4 or Intermission.Value and not ownchassis())

            local v5 = Value or v3 or v4
            local v6 = v3 and u3612 or u3609

            setroomlight(v5, v6)
            placestats()

            if Value ~= u3656 then
                u3656 = Value
                refreshsummary()
            end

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

            if Value then
                v2 = sumplate(1)
                CurrentCamera.CFrame = camcframe(roundendcam, v2 and v2.Position or nil)
                CurrentCamera.FieldOfView = sumfov(CurrentCamera.CFrame, CurrentCamera.ViewportSize)

                placecards(CurrentCamera)

                return
            end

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

            v1, v5, v6 = SpawnOrbit.step(a1)

            if not v1 then
                return
            end

            local ViewportSize = CurrentCamera.ViewportSize
            local v7 = math.tan((math.rad(v5 * 0.5)))
            local v8 = v7 * (0 < ViewportSize.Y and ViewportSize.X / ViewportSize.Y or 1)

            freeroom()

            u3606.pan = u3606.pan
                + (u3606.room.x - u3606.pan) * (1 - math.exp(-4.5 * a1))
            CurrentCamera.FieldOfView = v5
            CurrentCamera.CFrame = v1 - v1.RightVector * (u3606.pan * v6 * v8)
        end
    )

    RunService.RenderStepped:Connect(function(a1) -- Line: 4566; upvalues: sel (val), u3618 (val), u3648 (ref)
        local Enabled, selected, v1
        markspawn()

        if not sel.Visible then
            return
        end

        for k, v in pairs(u3618) do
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

        local UIStroke = u3648 and u3648:FindFirstChildOfClass("UIStroke")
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

    if Map then
        Map.ChildAdded:Connect(refreshtop)
        Map.ChildRemoved:Connect(refreshtop)
        Map.ChildAdded:Connect(refreshsel)
        Map.ChildRemoved:Connect(refreshsel)
    end

    for k11, i8 in pairs(u3557) do
        __real_registers[1] = i8:WaitForChild("list")
        v2 = __real_registers[1]:WaitForChild("UIListLayout")
        u3651[i8] = v2.CellSize
        __real_registers[2] = __real_registers[1]:WaitForChild("template")
        __real_registers[2].Visible = false
        i8.Visible = false
        __real_registers[1].AutomaticCanvasSize = Enum.AutomaticSize.None

        ;(v2:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function() -- Line: 4621; upvalues: i8 (val)
            fitcamolist(i8)
        end)

        ;(__real_registers[1]:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
            -- Line: 4625
            -- upvalues: i8 (val)
            fitcamolist(i8)
        end)

        ;(i8:WaitForChild("close")).MouseButton1Click:Connect(function() -- Line: 4629; upvalues: i8 (val)
            i8.Visible = false
        end)

        fitcamolist(i8)
    end

    ;(ReplicatedStorage:WaitForChild("SummaryRE")).OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6)
        -- Line: 4637
        -- upvalues: ownstats (val), LocalPlayer (val), u3658 (ref)
        local status = ownstats.topbar.status
        local Attribute = workspace:GetAttribute("custom")
        local v1 = not (typeof(a5) ~= "table") and a5 or {}
        local v2 = not (typeof(a6) ~= "table") and a6 or {}
        local v3 = if not Attribute then
            math.floor((tonumber(v1.maincurr) or 0) + ((tonumber(v2[1])) or 0))
        else
            0
        local v4 = if not Attribute then
            math.floor((tonumber(v1.xp) or 0) + ((tonumber(v2[2])) or 0))
        else
            0
        v2 = a4 == true
        v1 = a4 == "Draw"
        ownstats.contents.yen.amt.Text = ("+%* YEN"):format((comma(v3)))
        ownstats.contents.xp.amt.Text = ("+%* XP"):format((comma(v4)))
        status.Text = if not v1 then if not v2 then "ROUND LOST" else "ROUND WON" else "DRAW"
        status.win.Enabled = v2
        local v5 = not v2 and not v1
        status.lose.Enabled = v5
        v4 = nil

        if typeof(a1) == "table" then
            for k, v in pairs(a1) do
                if typeof(v) == "table" and v[LocalPlayer.Name] then
                    v4 = v[LocalPlayer.Name]
                    break
                end
            end
        end

        fillstats(ownstats.contents2, v4)

        u3658 = true
        refreshsummary()
    end)

    ;(ReplicatedStorage:WaitForChild("EraseCrate")).OnClientEvent:Connect(function()
        -- Line: 4672
        -- upvalues: u3660 (ref)
        u3660 = {}
        refreshcrates()
    end)

    ;(ReplicatedStorage:WaitForChild("CrateGiver")).OnClientEvent:Connect(function(a1, a2)
        -- Line: 4677
        -- upvalues: u3660 (ref)
        if workspace:GetAttribute("custom") or typeof(a2) ~= "string" then
            return
        end

        u3660[a2] = (u3660[a2] or 0) + (tonumber(a1) or 0)
        refreshcrates()
    end)

    ;(vote:GetPropertyChangedSignal("Visible")):Connect(refreshownstats)
    LightMode.changed:Connect(refreshsummary)
    ;(template:GetPropertyChangedSignal("BackgroundTransparency")):Connect(refreshsummary)

    ;(Intermission:GetPropertyChangedSignal("Value")):Connect(function() -- Line: 4690; upvalues: Intermission (val)
        if Intermission.Value then
            refreshsummary()
            return
        end

        endsummary()
    end)

    ;(workspace:GetAttributeChangedSignal("loadingmap")):Connect(function() -- Line: 4698
        if workspace:GetAttribute("loadingmap") == nil then
            return
        end

        endsummary()
    end)

    __real_registers[19] = function(a1) -- Line: 4705
        a1.ChildAdded:Connect(function(a1) -- Line: 4706
            if a1:IsA("Model") then
                task.spawn(placechar, a1)
            end
        end)
    end

    v20 = ReplicatedStorage:FindFirstChild("summarychars")

    if not v20 then
        local u2601 = nil
        u2601 = (ReplicatedStorage.ChildAdded:Connect(function(a1) -- Line: 4720; upvalues: u2601 (ref)
            if a1.Name == "summarychars" then
                u2601:Disconnect()

                a1.ChildAdded:Connect(function(a1) -- Line: 4706
                    if a1:IsA("Model") then
                        task.spawn(placechar, a1)
                    end
                end)
            end
        end))
    else
        __real_registers[19](v20)
    end

    __real_registers[19] = u3500:FindFirstChild("SpawnGui")

    for i2, i9 in ipairs({"Summary", "slot1", "slot2", "slot3", "slot4", "slot5"}) do
        local u2940 = __real_registers[19]

        if u2940 then
            u2940 = __real_registers[19]:FindFirstChild(i9)
        end

        if u2940 then
            u2940.Visible = false
            ;(u2940:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 4738; upvalues: u2940 (val)
                if u2940.Visible then
                    u2940.Visible = false
                end
            end)
        end
    end

    refreshcrates()

    local u2634 = {}
    local BindableEvent = Instance.new("BindableEvent")
    local u2638 = {"SandGreen", "Tan", "White", "Orig"}
    u2634.changed = BindableEvent.Event

    function u2634.slot() -- Line: 4756; upvalues: u3618 (val), u3620 (ref), sel (val)
        local v1 = u3618[u3620]
        return v1 and sel:FindFirstChild(v1) or nil, u3620
    end

    function u2634.ammo() -- Line: 4762; upvalues: u2634 (val)
        local v1 = u2634.slot()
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

    function u2634.setammo(a1, a2)
        -- Line: 4777
        -- upvalues: u2634 (val), u3622 (ref), u3618 (val), ReplicatedStorage (val), BindableEvent (val)
        local v1, v2 = u2634.slot()
        local SliderContainer = v1 and v1:FindFirstChild("SliderContainer")
        local v3, v4 = u2634.ammo()

        if SliderContainer and v4 then
            local v5 = math.clamp(math.round((tonumber(a1)) or v3), 1, v4)
            local Slider = SliderContainer:FindFirstChild("Slider")

            if Slider and Slider.Text ~= tostring(v5) then
                Slider.Text = tostring(v5)
                refill(SliderContainer)
            end

            if a2 ~= false then
                v4 = u3622 and u3622[u3618[v2]]

                if v4 then
                    v4.ammocount = v5
                end

                ReplicatedStorage.AmmoCount:FireServer(u3618[v2], (tostring(v5)))
            end

            BindableEvent:Fire("ammo")
        end
    end

    function u2634.colours() -- Line: 4806; upvalues: u2634 (val), u2638 (val), u3622 (ref), u3618 (val), u3620 (ref)
        local Enabled, UIStroke, v1, v2
        local v3 = u2634.slot()
        local opened = v3 and v3:FindFirstChild("opened")
        v3 = opened and opened:FindFirstChild("colors")
        local v4 = {}

        if not v3 then
            return v4
        end

        for k, v in pairs(u2638) do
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

        v3 = u3622 and u3622[u3618[u3620]]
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

    function u2634.setcolour(a1) -- Line: 4831; upvalues: u2634 (val), ColorC (val), u3620 (ref), BindableEvent (val)
        local UIStroke, v1
        local v2, v3 = u2634.slot()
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

            if v3 == u3620 then
                repaintpreview()
            end
        end

        BindableEvent:Fire("colour")
    end

    function u2634.camos() -- Line: 4867; upvalues: u3622 (ref), u3618 (val), u3620 (ref)
        local v1 = u3622 and u3622[u3618[u3620]]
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

    function u2634.setcamo(a1) -- Line: 4880
        pickcamo(a1)
    end

    function u2634.closecamo() -- Line: 4884
        if camobox().Visible then
            hidecamos()
        end
    end

    function u2634.data() -- Line: 4890; upvalues: u3622 (ref), u3620 (ref)
        return u3622, u3620
    end

    function u2634.canshow() -- Line: 4894; upvalues: Parent (val)
        return Parent.Enabled and canshow() and not ownchassis()
    end

    function u2634.customise(a1) -- Line: 4898; upvalues: Parent (val), BindableEvent (val)
        local v1 = true

        if a1 ~= true then
            v1 = nil
        end

        Parent:SetAttribute("customise", v1)
        refreshsel()
        BindableEvent:Fire("customise")
    end

    function u2634.refresh() -- Line: 4904; upvalues: u3622 (ref), u3620 (ref), BindableEvent (val)
        if u3622 then
            refreshslot(u3620)
        end

        BindableEvent:Fire("colour")
    end

    local u2663 = {}
    u2663.applyselection = applyselection
    u2663.setupslider = setupslider
    u2663.setupcolors = setupcolors
    u2663.togglecamo = togglecamo
    u2663.hidecamos = hidecamos
    u2663.pickcamo = pickcamo

    function applyselection(...) -- Line: 4921; upvalues: u2663 (val), BindableEvent (val)
        u2663.applyselection(...)
        BindableEvent:Fire("slot")
    end

    function setupslider(...) -- Line: 4926; upvalues: u2663 (val), BindableEvent (val)
        u2663.setupslider(...)
        BindableEvent:Fire("ammo")
    end

    function setupcolors(...) -- Line: 4931; upvalues: u2663 (val), BindableEvent (val)
        u2663.setupcolors(...)
        BindableEvent:Fire("colour")
    end

    function togglecamo(...) -- Line: 4936; upvalues: u2663 (val), BindableEvent (val)
        u2663.togglecamo(...)
        BindableEvent:Fire("colour")
    end

    function hidecamos(...) -- Line: 4941; upvalues: u2663 (val), BindableEvent (val)
        u2663.hidecamos(...)
        BindableEvent:Fire("colour")
    end

    function pickcamo(...) -- Line: 4946; upvalues: u2663 (val), BindableEvent (val)
        u2663.pickcamo(...)
        BindableEvent:Fire("colour")
    end

    shared.slotoptions = u2634
    local u2917 = 0
    local u2918 = false

    function v22() -- Line: 4958; upvalues: u2918 (ref)
        if u2918 then
            return
        end

        u2918 = true
        task.defer(function() -- Line: 4963; upvalues: u2918 (upval)
            u2918 = false
            placeside()
            placedock()
        end)
    end

    for k12, i10 in pairs({side, mapcard}) do
        for k13, i11 in pairs(i10:GetChildren()) do
            if i11:IsA("GuiObject") then
                (i11:GetPropertyChangedSignal("Visible")):Connect(v22)
            end
        end
    end

    ;(sel:GetPropertyChangedSignal("AbsolutePosition")):Connect(v22)
    ;(sel:GetPropertyChangedSignal("Visible")):Connect(fitpanels)

    ;(sel:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 4981; upvalues: sel (val), u3606 (val)
        if sel.Visible then
            return
        end

        u3606.hover = nil
        u3606.mark()
    end)

    ;(dock:GetAttributeChangedSignal("loadout")):Connect(u3606.mark)
    ;(LocalPlayer:GetAttributeChangedSignal("spawn_wave_queued")):Connect(u3606.mark)

    ;(Parent:GetPropertyChangedSignal("Enabled")):Connect(function()
        -- Line: 4991
        -- upvalues: Parent (val), dock (val), u3606 (val), u2918 (ref)
        if not Parent.Enabled then
            dock:SetAttribute("loadout", nil)

            u3606.hover = nil
            u3606.mark()
        end

        if u2918 then
            return
        end

        u2918 = true
        task.defer(function() -- Line: 4963; upvalues: u2918 (upval)
            u2918 = false
            placeside()
            placedock()
        end)
    end)

    ;(Parent:GetAttributeChangedSignal("hasloadout")):Connect(function() -- Line: 5001; upvalues: u3620 (ref)
        markslot(u3620)
    end)

    RunService.Heartbeat:Connect(function(a1) -- Line: 5006; upvalues: u2917 (ref), Parent (val), dock (val)
        u2917 = u2917 + a1

        if u2917 < 0.25 then
            return
        end

        u2917 = 0

        if Parent.Enabled and dock.Visible then
            placedock()
        end
    end)

    local hide = left:WaitForChild("hide")
    local img_2 = hide:FindFirstChild("img")
    local u2776 = false

    local function fold(a1) -- Line: 5025; upvalues: u2776 (ref), left (val), hide (val), img_2 (val)
        u2776 = a1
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

    hide.MouseButton1Click:Connect(function() -- Line: 5038; upvalues: fold (val), u2776 (ref)
        fold(not u2776)
    end)

    if game:GetService("UserInputService").PreferredInput == Enum.PreferredInput.Touch then
        fold(true)
    end

    for k14, i12 in pairs({"settings", "dq"}) do
        __real_registers[3] = left:FindFirstChild(i12)
        local focus = __real_registers[3]

        if focus then
            focus = __real_registers[3]:FindFirstChild("focus")
        end

        if focus then
            __real_registers[3].MouseButton1Click:Connect(function() -- Line: 5051; upvalues: focus (val)
                focus.Visible = false
            end)
        end
    end

    Parent.AttributeChanged:Connect(fitpanels)
    ;(reward:GetAttributeChangedSignal("want")):Connect(fitpanels)
    ;(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(fitpanels)
    fitpanels()

    _G.refreshnewspawn = refreshsel
    Parent.Enabled = not ownchassis()

    refreshsel()
    refreshtop()
    applyselection(u3620)
end

setroomlight(owncam())
refreshsummary()

if shared.spawnroomlight then
    dimall()
end