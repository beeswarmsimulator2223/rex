-- Script path: game:GetService("StarterGui").GameGui.newsettings.settingshandler
-- Decompile time: 302.45 ms

local v1, v2, v3, v4, v5, v6
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent
local u1992 = Parent:FindFirstAncestorWhichIsA("ScreenGui")
local DisplayOrder = u1992

if DisplayOrder then
    DisplayOrder = u1992.DisplayOrder
end

local main = Parent:WaitForChild("main")
local opts = (main:WaitForChild("categories")):WaitForChild("opts")
local v7 = main:WaitForChild("display")
local category = v7:WaitForChild("category")
local settings = v7:WaitForChild("settings")
local u2041 = settings:WaitForChild("template")
local header = settings:WaitForChild("header")
local v8 = main:WaitForChild("right")
local search = v8:WaitForChild("search")
local v9 = v8:WaitForChild("close")
v9.Active = true
v9.Selectable = true
local u2089 = ReplicatedStorage:WaitForChild("ghan")
local v10 = ReplicatedStorage:WaitForChild("Loaded")
local v11 = ReplicatedStorage:FindFirstChild("TextFilta")
local getcolors = ReplicatedStorage:FindFirstChild("getcolors")
local colorupd = ReplicatedStorage:FindFirstChild("colorupd")
local oncolorchange = ReplicatedStorage:FindFirstChild("oncolorchange")
u2041.Visible = false
header.Visible = false
local Scale = u2041.Size.Y.Scale
local u2197 = Color3.fromRGB(255, 200, 100)
local u2199 = Color3.fromRGB(0, 128, 240)
local u2201 = Color3.fromRGB(240, 70, 70)
local v12 = if not UserInputService.TouchEnabled then
    0.8
else
    if not UserInputService.MouseEnabled then 1 else if not RunService:IsStudio() then 0.8 else 1
local v13 = UserInputService.TouchEnabled
    and (not UserInputService.MouseEnabled or RunService:IsStudio())
local v14 = not v13
v13 = if not UserInputService.TouchEnabled then
    1.25
else
    if not UserInputService.MouseEnabled then 1 else if not RunService:IsStudio() then 1.25 else 1

local function v15(a1, a2, a3) -- Line: 51
    local v1 = shared[a1]

    if typeof(v1) == "Instance" and v1:IsA(a2) then
        return v1
    end

    v1 = Instance.new(a2)
    v1.Value = a3
    shared[a1] = v1

    return v1
end

local function v16(a1, a2) -- Line: 62
    if shared[a1] == nil then
        shared[a1] = a2
    end
end

local function goofySoundsOn() -- Line: 68
    local GoofySounds = shared.GoofySounds
    local v1 = false

    if typeof(GoofySounds) == "Instance" then
        v1 = GoofySounds.Value == true
    end

    return v1
end

local u176 = setmetatable(
    {},
    {__mode = "k"}
)

local function applyGoofySound(a1) -- Line: 75; upvalues: u176 (val)
    if a1.Name == "GoofySound" and a1:IsA("Sound") then
        local GoofySounds = shared.GoofySounds
        local v1 = false

        if typeof(GoofySounds) == "Instance" then
            v1 = GoofySounds.Value == true
        end

        if not v1 then
            a1.Playing = false
        elseif a1.Looped then
            a1.Playing = true
        end

        if not u176[a1] then
            u176[a1] = true
            ;(a1:GetPropertyChangedSignal("Playing")):Connect(function() -- Line: 88; upvalues: a1 (val)
                if a1.Playing then
                    local GoofySounds = shared.GoofySounds
                    local v1 = false

                    if typeof(GoofySounds) == "Instance" then
                        v1 = GoofySounds.Value == true
                    end

                    if not v1 then
                        a1.Playing = false
                    end
                end
            end)
        end
    end
end

local function v17() -- Line: 96; upvalues: LocalPlayer (val), applyGoofySound (val)
    for i, v in ipairs({workspace, LocalPlayer:FindFirstChildOfClass("PlayerGui")}) do
        for i2, i3 in ipairs(v:GetDescendants()) do
            applyGoofySound(i3)
        end
    end
end

local function applyTankShadowsTo(a1) -- Line: 111
    local TankDetailShadows = shared.TankDetailShadows

    if typeof(TankDetailShadows) ~= "Instance" then
        return
    end

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v.CollisionGroup == "1IGNORED" then
            v.CastShadow = TankDetailShadows.Value
        end
    end
end

local function applyMapGraphics() -- Line: 130
    if shared.refreshMapGraphics then
        pcall(shared.refreshMapGraphics)
    end
end

local v18 = script:FindFirstChild("WindLines")
local v19 = script:FindFirstChild("WindShake")
local u212 = v18

if u212 then
    u212 = require(v18)
end

local u218 = v19

if u218 then
    u218 = require(v19)
end

if u218 then
    u218:SetDefaultSettings({WindSpeed = 20, WindDirection = Vector3.new(1, 0, 0.30000001192092896), WindPower = 0.2})
end

local function applyWind() -- Line: 153; upvalues: u212 (val), u218 (val)
    if u212 and u218 then
        local WindEffects = shared.WindEffects

        if typeof(WindEffects) == "Instance" and WindEffects.Value then
            u212:Init({
                Direction = Vector3.new(1, 0, 0.30000001192092896),
                Speed = 20,
                Lifetime = 1.5,
                SpawnRate = 1,
            })

            u218:Init()

            return
        end

        u212:Cleanup()
        u218:Cleanup()
    end
end

local function v20() -- Line: 172; upvalues: Lighting (val), applyTankShadowsTo (val), applyWind (val)
    local GlobalShadows = shared.GlobalShadows

    if typeof(GlobalShadows) == "Instance" then
        Lighting.GlobalShadows = GlobalShadows.Value
    end

    local Vehicles = workspace:FindFirstChild("Vehicles")

    if Vehicles then
        applyTankShadowsTo(Vehicles)
    end

    if shared.refreshMapGraphics then
        pcall(shared.refreshMapGraphics)
    end

    applyWind()
end

local function isEnemyChassis(a1) -- Line: 179; upvalues: Players (val), LocalPlayer (val)
    local v1 = Players:FindFirstChild((a1.Name:sub(8)))

    if v1 then
        return v1.Team ~= LocalPlayer.Team
    end

    local Attribute = a1:GetAttribute("team")
    local v2 = false

    if type(Attribute) == "string" then
        v2 = false

        if LocalPlayer.Team ~= nil then
            v2 = Attribute ~= LocalPlayer.Team.Name
        end
    end

    return v2
end

local function v21() -- Line: 188
    local showOtherDecors = shared.showOtherDecors
    local v1 = true

    if typeof(showOtherDecors) == "Instance" then
        v1 = showOtherDecors.Value == true
    end

    return v1
end

local function applyDecorVisibilityTo(a1) -- Line: 193; upvalues: LocalPlayer (val), isEnemyChassis (val)
    local v1

    if (a1.Name:sub(8)) == LocalPlayer.Name then
        return
    end

    local v2 = isEnemyChassis(a1)

    if v2 then
        local showOtherDecors = shared.showOtherDecors
        local v3 = true

        if typeof(showOtherDecors) == "Instance" then
            v3 = showOtherDecors.Value == true
        end

        v2 = not v3
    end

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("Model") and v:HasTag("decors") then
            for i2, i3 in ipairs(v:GetDescendants()) do
                if i3:IsA("BasePart") then
                    v1 = if not v2 then i3:GetAttribute("OrigTransp") or 0 else 1
                    i3.Transparency = v1
                elseif i3:IsA("Decal") then
                    i3.Transparency = if not v2 then 0 else 1
                end
            end
        end
    end
end

local function v22() -- Line: 211; upvalues: applyDecorVisibilityTo (val)
    local Vehicles = workspace:FindFirstChild("Vehicles")

    if not Vehicles then
        return
    end

    for i, v in ipairs(Vehicles:GetChildren()) do
        applyDecorVisibilityTo(v)
    end
end

local function v23() -- Line: 221
    if shared.refreshVehicleViewport then
        pcall(shared.refreshVehicleViewport)
    end
end

local function v24(a1) -- Line: 227
    return function() -- Line: 228; upvalues: a1 (val)
        local v1 = shared[a1]

        if v1 then
            pcall(v1)
        end
    end
end

local u256 = "refreshHitCamScale"
local u258 = "refreshMinimap"
local u260 = "refreshRadarScale"
local u262 = "refreshKillfeedScale"
local u264 = "refreshLeaderboardScale"
local u266 = "refreshWavePanelScale"
local u268 = "refreshBottomBar"

local function v25() -- Line: 228; upvalues: u268 (val)
    local v1 = shared[u268]

    if v1 then
        pcall(v1)
    end
end

local u270 = "refreshRadarDock"
local u272 = "refreshLightMode"

local function u273() -- Line: 228; upvalues: u272 (val)
    local v1 = shared[u272]

    if v1 then
        pcall(v1)
    end
end

local u274 = "refreshThemeColour"
local u276 = "refreshUIOpacity"

local function v26() -- Line: 228; upvalues: u276 (val)
    local v1 = shared[u276]

    if v1 then
        pcall(v1)
    end
end

local u278 = nil
local v27 = {}
local v28 = {
    key = "LightMode",
    label = "Light Mode",
    kind = "toggle",
    store = "raw",
    default = false,
    category = "main",
    section = "Theme",
    apply = function() -- Line: 249; upvalues: u273 (val), u278 (ref)
        u273()

        if u278 then
            u278()
        end
    end,
}
local v29 = {
    key = "ThemeColour",
    label = "Theme Colour",
    kind = "colour",
    store = "raw",
    default = false,
    reset = true,
    category = "main",
    section = "Theme",
    apply = function() -- Line: 228; upvalues: u274 (val)
        local v1 = shared[u274]

        if v1 then
            pcall(v1)
        end
    end,
}
local v30 = {
    key = "HitCamScale",
    label = "Scale",
    kind = "slider",
    store = "raw",
    default = 1,
    min = 0.5,
    max = 2,
    step = 0.05,
    category = "main",
    section = "Hit Camera",
    apply = function() -- Line: 228; upvalues: u256 (val)
        local v1 = shared[u256]

        if v1 then
            pcall(v1)
        end
    end,
}
local v31 = {
    key = "MinimapScale",
    label = "Minimap",
    kind = "slider",
    store = "raw",
    default = 1,
    min = 0.5,
    max = 2,
    step = 0.05,
    category = "main",
    section = "HUD Scale",
    apply = function() -- Line: 228; upvalues: u258 (val)
        local v1 = shared[u258]

        if v1 then
            pcall(v1)
        end
    end,
}
local v32 = {
    key = "RadarScale",
    label = "Radar",
    kind = "slider",
    store = "raw",
    min = 0.5,
    max = 2,
    step = 0.05,
    category = "main",
    section = "HUD Scale",
    default = v12,
    apply = function() -- Line: 228; upvalues: u260 (val)
        local v1 = shared[u260]

        if v1 then
            pcall(v1)
        end
    end,
}
local v33 = {
    key = "KillfeedScale",
    label = "Killfeed",
    kind = "slider",
    store = "raw",
    default = 1,
    min = 0.5,
    max = 2,
    step = 0.05,
    category = "main",
    section = "HUD Scale",
    apply = function() -- Line: 228; upvalues: u262 (val)
        local v1 = shared[u262]

        if v1 then
            pcall(v1)
        end
    end,
}
local v34 = {
    key = "LeaderboardScale",
    label = "Leaderboard",
    kind = "slider",
    store = "raw",
    default = 1,
    min = 0.5,
    max = 2,
    step = 0.05,
    category = "main",
    section = "HUD Scale",
    apply = function() -- Line: 228; upvalues: u264 (val)
        local v1 = shared[u264]

        if v1 then
            pcall(v1)
        end
    end,
}
local v35 = {
    key = "WavePanelScale",
    label = "Wave Info",
    kind = "slider",
    store = "raw",
    default = 1,
    min = 0.5,
    max = 2,
    step = 0.05,
    category = "main",
    section = "HUD Scale",
    apply = function() -- Line: 228; upvalues: u266 (val)
        local v1 = shared[u266]

        if v1 then
            pcall(v1)
        end
    end,
}
v27[1] = v28
v27[2] = {
    key = "LightModeIntensity",
    label = "Intensity",
    kind = "slider",
    store = "raw",
    default = 0.8,
    min = 0,
    max = 1,
    step = 0.05,
    requires = "LightMode",
    category = "main",
    section = "Theme",
    apply = u273,
}
v27[3] = v29
v27[4] = {
    key = "GarageUIOpacity",
    label = "Opacity",
    kind = "slider",
    store = "raw",
    default = 0.5,
    min = 0.2,
    max = 1,
    step = 0.05,
    category = "main",
    section = "UI",
    apply = v26,
}
v27[5] = {
    key = "LeaderboardOpacity",
    label = "Leaderboard Opacity",
    kind = "slider",
    store = "raw",
    default = 0.5,
    min = 0.2,
    max = 1,
    step = 0.05,
    category = "main",
    section = "UI",
    apply = v26,
}
v27[6] = {
    key = "VehicleViewport",
    label = "Enabled",
    kind = "toggle",
    store = "BoolValue",
    category = "main",
    section = "Vehicle Viewport",
    hint = "off = no tank render and no updates for it",
    default = v14,
    apply = v23,
}
v27[7] = {
    key = "ViewportScale",
    label = "Scale",
    kind = "slider",
    store = "raw",
    min = 0.5,
    max = 2,
    step = 0.05,
    category = "main",
    section = "Vehicle Viewport",
    default = v13,
    apply = v23,
}
v27[8] = {
    key = "ViewportTextScale",
    label = "Text Scale (off)",
    kind = "slider",
    store = "raw",
    default = 1,
    min = 0.5,
    max = 2,
    step = 0.05,
    category = "main",
    section = "Vehicle Viewport",
    apply = v23,
}
v27[9] = {
    key = "HitCamViewport",
    label = "Vehicle View",
    kind = "toggle",
    store = "BoolValue",
    default = true,
    category = "main",
    section = "Hit Camera",
    hint = "off keeps the damaged-module list",
}
v27[10] = v30
v27[11] = v31
v27[12] = v32
v27[13] = v33
v27[14] = v34
v27[15] = v35
v27[16] = {
    key = "BottomBarScale",
    label = "Bottom Bar",
    kind = "slider",
    store = "raw",
    default = 1,
    min = 0.5,
    max = 2,
    step = 0.05,
    category = "main",
    section = "HUD Scale",
    apply = v25,
}
v29 = {
    key = "RadarDockPlace",
    label = "Radar Buttons",
    kind = "choice",
    store = "raw",
    default = 1,
    category = "main",
    section = "Bottom Bar",
    options = {"Side", "Bottom", "Top"},
    values = {1, 2, 3},
    apply = function() -- Line: 228; upvalues: u270 (val)
        local v1 = shared[u270]

        if v1 then
            pcall(v1)
        end
    end,
}
local v36 = {
    key = "TankDetailShadows",
    label = "Tank Details",
    kind = "toggle",
    store = "BoolValue",
    default = true,
    category = "game",
    section = "Shadows",
    hint = "* = performance heavy",
    apply = function() -- Line: 123; upvalues: applyTankShadowsTo (val)
        local Vehicles = workspace:FindFirstChild("Vehicles")

        if Vehicles then
            applyTankShadowsTo(Vehicles)
        end
    end,
}
local v37 = {
    key = "GlobalShadows",
    label = "*Global",
    kind = "toggle",
    store = "BoolValue",
    default = true,
    category = "game",
    section = "Shadows",
    apply = function() -- Line: 104; upvalues: Lighting (val)
        local GlobalShadows = shared.GlobalShadows

        if typeof(GlobalShadows) == "Instance" then
            Lighting.GlobalShadows = GlobalShadows.Value
        end
    end,
}
v27[17] = {
    key = "HideCommonFunctions",
    label = "Compact Mode",
    kind = "toggle",
    store = "raw",
    default = false,
    pc = true,
    category = "main",
    section = "Bottom Bar",
    hint = "pc only, hides sight and view tiles",
    apply = v25,
}
v27[18] = {
    key = "BarKeyLabels",
    label = "Keybind Labels",
    kind = "toggle",
    store = "raw",
    default = true,
    pc = true,
    category = "main",
    section = "Bottom Bar",
    apply = v25,
}
v27[19] = v29
v27[20] = {
    key = "CombineRepairs",
    label = "Combine Timers",
    kind = "toggle",
    store = "raw",
    default = false,
    category = "main",
    section = "Repairs",
}
v27[21] = {
    key = "SpawnView",
    label = "Camera",
    kind = "choice",
    store = "raw",
    default = 1,
    category = "main",
    section = "Spawn Screen",
    options = {"Orbit", "Room"},
    values = {1, 2},
}
v27[22] = {
    key = "allycolor",
    label = "Ally Colour",
    kind = "colour",
    colourType = "ally",
    category = "main",
    section = "Colours",
    default = u2199,
}
v27[23] = {
    key = "enemycolor",
    label = "Enemy Colour",
    kind = "colour",
    colourType = "enemy",
    category = "main",
    section = "Colours",
    default = u2201,
}
v27[24] = v36
v27[25] = v37
v27[26] = {
    key = "DeathShadow",
    label = "*Tank Death",
    kind = "toggle",
    store = "BoolValue",
    default = true,
    category = "game",
    section = "Shadows",
}
v27[27] = {
    key = "GunfireLights",
    label = "Gunfire",
    kind = "toggle",
    store = "BoolValue",
    default = true,
    category = "game",
    section = "Lighting",
}
v27[28] = {
    key = "ImpactLight",
    label = "Impacts",
    kind = "toggle",
    store = "BoolValue",
    default = true,
    category = "game",
    section = "Lighting",
}
v27[29] = {
    key = "DeathLight",
    label = "*Tank Death",
    kind = "toggle",
    store = "BoolValue",
    default = true,
    category = "game",
    section = "Lighting",
}
v27[30] = {
    key = "MapLights",
    label = "Map",
    kind = "toggle",
    store = "BoolValue",
    default = true,
    category = "game",
    section = "Lighting",
    apply = applyMapGraphics,
}
v27[31] = {
    key = "DetailedHitcam",
    label = "**Detailed Viewports",
    kind = "toggle",
    store = "BoolValue",
    default = false,
    category = "game",
    section = "Details",
    hint = "graphics level 7+ renders the full map",
}
v27[32] = {
    key = "HQTrees",
    label = "*HD Trees",
    kind = "toggle",
    store = "BoolValue",
    default = true,
    category = "game",
    section = "Details",
    apply = applyMapGraphics,
}
v27[33] = {
    key = "HQTracks",
    label = "HD Tracks",
    kind = "toggle",
    store = "BoolValue",
    default = true,
    category = "game",
    section = "Details",
}
v27[34] = {
    key = "RenderTracks",
    label = "***Render Tracks",
    kind = "toggle",
    store = "BoolValue",
    default = true,
    category = "game",
    section = "Details",
}
v27[35] = {
    key = "WindEffects",
    label = "*Wind Effects",
    kind = "toggle",
    store = "BoolValue",
    default = false,
    category = "game",
    section = "Details",
    apply = applyWind,
}
v27[36] = {
    key = "ImpactParticles",
    label = "*Impacts",
    kind = "toggle",
    store = "NumberValue",
    default = 1,
    category = "game",
    section = "Particles",
}
v27[37] = {
    key = "GunfireParticles",
    label = "*Gunfire",
    kind = "toggle",
    store = "NumberValue",
    default = 1,
    category = "game",
    section = "Particles",
}
v27[38] = {
    key = "TrackParticles",
    label = "*Tracks",
    kind = "toggle",
    store = "NumberValue",
    default = 1,
    category = "game",
    section = "Particles",
}
v27[39] = {
    key = "ShowOtherDecors",
    label = "Show Enemy Decor",
    kind = "toggle",
    store = "BoolValue",
    object = "showOtherDecors",
    alias = "ShowOtherDecors",
    default = true,
    category = "game",
    section = "General",
    apply = v22,
}
v27[40] = {
    key = "MAWLaunchesSmoke",
    label = "MAW Launches Smoke",
    kind = "toggle",
    store = "BoolValue",
    default = true,
    category = "game",
    section = "General",
}
v27[41] = {
    key = "CamRollSetting",
    label = "Roll",
    kind = "toggle",
    store = "NumberValue",
    object = "camRollSetting",
    alias = "CamRollSetting",
    default = 1,
    category = "game",
    section = "Camera",
}
v27[42] = {
    key = "CameraSmoothing",
    label = "Smoothing",
    kind = "slider",
    store = "raw",
    default = 0.5,
    min = 0,
    max = 5,
    step = 0.1,
    category = "game",
    section = "Camera",
}
v27[43] = {
    key = "CameraShake",
    label = "Shake",
    kind = "slider",
    store = "raw",
    default = 1,
    min = 0,
    max = 5,
    step = 0.1,
    category = "game",
    section = "Camera",
}
v27[44] = {
    key = "CameraShakeHeli",
    label = "Helicopter Shake",
    kind = "slider",
    store = "raw",
    default = 1,
    min = 0,
    max = 5,
    step = 0.1,
    category = "game",
    section = "Camera",
}
v27[45] = {
    key = "CameraHeight",
    label = "Camera Height (ground)",
    kind = "slider",
    store = "raw",
    default = 0,
    min = -5,
    max = 1,
    step = 0.1,
    category = "game",
    section = "Camera",
}
v27[46] = {
    key = "ThirdPersonSens",
    label = "Normal",
    kind = "slider",
    store = "raw",
    default = 1,
    min = 0.1,
    max = 10,
    step = 0.1,
    category = "game",
    section = "Sensitivity",
}
v27[47] = {
    key = "FirstPersonSens",
    label = "Aimed",
    kind = "slider",
    store = "raw",
    default = 1,
    min = 0.1,
    max = 10,
    step = 0.1,
    category = "game",
    section = "Sensitivity",
}
v27[48] = {
    key = "xGyroSens",
    label = "Horizontal",
    kind = "slider",
    store = "raw",
    default = 0.5,
    min = -5,
    max = 5,
    step = 0.1,
    mobile = true,
    category = "game",
    section = "Gyro Sensitivity",
    hint = "negative = inverted",
}
local v38 = {
    key = "GoofySounds",
    label = "Tank Music",
    kind = "toggle",
    store = "BoolValue",
    default = false,
    category = "sound",
    section = "Extras",
    apply = v17,
}
v27[49] = {
    key = "yGyroSens",
    label = "Vertical",
    kind = "slider",
    store = "raw",
    default = 0.5,
    min = -5,
    max = 5,
    step = 0.1,
    mobile = true,
    category = "game",
    section = "Gyro Sensitivity",
}
v27[50] = {
    key = "aimGyroSens",
    label = "Aimed",
    kind = "slider",
    store = "raw",
    default = 1,
    min = -5,
    max = 5,
    step = 0.1,
    mobile = true,
    category = "game",
    section = "Gyro Sensitivity",
}
v27[51] = {
    key = "MusicVolume",
    label = "Music",
    kind = "slider",
    store = "raw",
    default = 0.25,
    min = 0,
    max = 1,
    step = 0.05,
    category = "sound",
    section = "Volume",
}
v27[52] = {
    key = "maw_vol",
    label = "Missile Approach Warning",
    kind = "slider",
    store = "raw",
    default = 0.5,
    min = 0,
    max = 1,
    step = 0.05,
    category = "sound",
    section = "Volume",
}
v27[53] = {
    key = "lws_vol",
    label = "Laser Warning System",
    kind = "slider",
    store = "raw",
    default = 0.5,
    min = 0,
    max = 1,
    step = 0.05,
    category = "sound",
    section = "Volume",
}
v27[54] = {
    key = "rwr_vol",
    label = "Radar Warning Receiver",
    kind = "slider",
    store = "raw",
    default = 0.5,
    min = 0,
    max = 1,
    step = 0.05,
    category = "sound",
    section = "Volume",
}
v27[55] = v38
v27[56] = {
    key = "CustomKO",
    label = "KO",
    kind = "text",
    store = "raw",
    default = "Target Destroyed!",
    category = "other",
    section = "Custom Text",
}
v27[57] = {
    key = "CustomWO",
    label = "WO",
    kind = "text",
    store = "raw",
    default = "Wiped Out!",
    category = "other",
    section = "Custom Text",
}
v27[58] = {
    key = "CustomAssists",
    label = "Assists",
    kind = "text",
    store = "raw",
    default = "Assist!",
    category = "other",
    section = "Custom Text",
}
v27[59] = {
    key = "CustomCaps",
    label = "Caps",
    kind = "text",
    store = "raw",
    default = "Point Captured!",
    category = "other",
    section = "Custom Text",
}
v27[60] = {
    key = "ImprovedTurretAim",
    label = "Improved Turret Aim",
    kind = "toggle",
    store = "BoolValue",
    default = false,
    category = "other",
    section = "Experimental",
}
v27[61] = {
    key = "DefaultFCSSight",
    label = "Always Use Default FCS Sight",
    kind = "toggle",
    store = "BoolValue",
    default = false,
    category = "other",
    section = "Experimental",
}
v27[62] = {
    key = "ShowNonDamagingSpall",
    label = "Show Non-Damaging Spall",
    kind = "toggle",
    store = "BoolValue",
    default = true,
    category = "other",
    section = "Experimental",
}
v27[63] = {
    key = "InputPriority",
    label = "[Alt/Cursor] Input Priority",
    kind = "toggle",
    store = "BoolValue",
    default = false,
    category = "other",
    section = "Experimental",
}

for i, v in ipairs(v27) do
    if v.store == "raw" then
        v5 = v.key
        v38 = v.default

        if shared[v5] == nil then
            shared[v5] = v38
        end
    elseif v.store then
        v5 = v.object or v.key
        v38 = v.store
        v36 = v.default
        v26 = shared[v5]

        if typeof(v26) ~= "Instance" or not v26:IsA(v38) then
            v26 = Instance.new(v38)
            v26.Value = v36
            shared[v5] = v26
        end
    end
end

local v39 = shared.SpinWheels

if typeof(v39) ~= "Instance" or not v39:IsA("BoolValue") then
    v39 = Instance.new("BoolValue")
    v39.Value = true
    shared.SpinWheels = v39
end

if shared.metric == nil then
    shared.metric = true
end

for i2, i3 in ipairs(v27) do
    if i3.alias then
        shared[i3.alias] = shared[i3.object]
    end
end

local function v40(a1) -- Line: 358
    local _shared = shared
    local object = a1.object or a1.key

    return _shared[object]
end

function v25(a1) -- Line: 362
    if a1.store == "raw" then
        return shared[a1.key]
    end

    local _shared = shared
    local object = a1.object or a1.key
    local v1 = _shared[object]

    if typeof(v1) == "Instance" then
        return v1.Value
    end

    return nil
end

local function v41(a1) -- Line: 373
    local Value, v1

    if a1.store ~= "raw" then
        local _shared = shared
        local object = a1.object or a1.key
        v1 = _shared[object]
        Value = if typeof(v1) ~= "Instance" then nil else v1.Value
    else
        Value = shared[a1.key]
    end

    v1 = true

    if Value ~= true then
        v1 = Value == 1
    end

    return v1
end

local function writeValue(a1, a2) -- Line: 378
    if a1.store == "raw" then
        shared[a1.key] = a2
        return
    end

    local _shared = shared
    local object = a1.object or a1.key
    local v1 = _shared[object]

    if typeof(v1) ~= "Instance" then
        local object_2 = a1.object or a1.key
        local store = a1.store
        local default = a1.default
        local v2 = shared[object_2]

        if typeof(v2) ~= "Instance" or not v2:IsA(store) then
            v2 = Instance.new(store)
            v2.Value = default
            shared[object_2] = v2
        end

        v1 = v2
    end

    v1.Value = if a1.store ~= "NumberValue" or type(a2) ~= "boolean" then
        a2
    else
        if not a2 then 0 else 1
end

local function v42(a1, a2) -- Line: 393
    if a1.kind == "toggle" and a1.store == "NumberValue" then
        if a2 then
            return 1
        end

        return 0
    end

    return a2
end

local u1685 = {}
local u1683 = {}

local function v43(a1, a2) -- Line: 403; upvalues: u1685 (val), u1683 (val), u2089 (val)
    if u1685[a1] == a2 then
        return
    end

    u1685[a1] = a2
    u1683[a1] = true

    u2089:FireServer(math.random(), a1, a2)
end

function v24(a1) -- Line: 412
    return string.lower((string.gsub(string.gsub(tostring(a1), "<[^>]->", ""), "%*", "")))
end

local u1681 = {}
local u1665 = {}
local u467 = {}
local u468 = {}

for i4, j in ipairs(opts:GetChildren()) do
    if j:IsA("ImageButton") then
        u468[j.Name] = j.LayoutOrder
    end
end

function v12(a1) -- Line: 429; upvalues: u468 (val)
    return (u468[a1] or 50) * 10000
end

local function getSection(a1, a2, a3)
    -- Line: 433
    -- upvalues: u467 (val), u1665 (val), header (val), u468 (val), settings (val)
    local v1 = a1 .. "_" .. a2
    local v2 = u467[v1]

    if v2 then
        if a3 and not v2.hint then
            v2.hint = a3
            v2.header.hint.Text = a3
        end

        return v2
    end

    local v3 = 0

    for i, v in ipairs(u1665) do
        if v.category == a1 then
            v3 = v3 + 1
        end
    end

    local v4 = header:Clone()
    v4.Name = "header_" .. v1
    v4.title.Text = string.upper(a2)
    v4.hint.Text = a3 or ""
    v4.LayoutOrder = (u468[a1] or 50) * 10000 + v3 * 100
    v4.Visible = false
    v4.Parent = settings
    v2 = {
        category = a1,
        name = a2,
        hint = a3,
        header = v4,
        rows = {},
        order = v4.LayoutOrder,
    }

    table.insert(u1665, v2)

    u467[v1] = v2

    return v2
end

for i5, k in ipairs(u2041:GetDescendants()) do
    if k:IsA("TextLabel") or k:IsA("TextButton") then
        if not k:FindFirstChildOfClass("UITextSizeConstraint") then
            v38 = Instance.new("UITextSizeConstraint")
            v38.Name = "rowfit"
            v38.Parent = k
        end
    elseif k:IsA("TextBox") and not k:FindFirstChildOfClass("UITextSizeConstraint") then
        v38 = Instance.new("UITextSizeConstraint")
        v38.Name = "rowfit"
        v38.Parent = k
    end
end

local u506 = {natural = 0, compact = false, label = 100, control = 100}
local u507 = {}
local u508 = {}
local u509 = {}
local u510 = {}
local change = u2041.change
local u513 = {
    change.toggle.UIPadding.PaddingTop,
    change.toggle.UIPadding.PaddingBottom,
}
local u520 = {
    change.keybind.UIPadding.PaddingTop,
    change.keybind.UIPadding.PaddingBottom,
}
local u527 = {change.text.Position, change.text.Size}
local u532 = {change.button.Position, change.button.Size}

function v32(a1, a2) -- Line: 482; upvalues: u506 (val)
    local v1 = u506.compact and UDim.new(0, 3) or a2[1]
    a1.PaddingTop = v1
    v1 = u506.compact and UDim.new(0, 3) or a2[2]
    a1.PaddingBottom = v1
end

local function insetPlacement(a1, a2) -- Line: 487; upvalues: u506 (val)
    if u506.compact then
        a1.Position = UDim2.new(a2[1].X, UDim.new(0, 3))
        a1.Size = UDim2.new(a2[2].X, UDim.new(1, -6))

        return
    end

    a1.Position = a2[1]
    a1.Size = a2[2]
end

local function fitRow(a1)
    -- Line: 497
    -- upvalues: u509 (val), u506 (val), Scale (val), u510 (val), u513 (val), u520 (val), insetPlacement (val)
    -- upvalues: u527 (val), u532 (val), u508 (val)
    local label, v1

    if not u509[a1] then
        v1 = u506.compact and UDim2.new(1, 0, 0, 32) or UDim2.new(1, 0, Scale, 0)
        a1.Size = v1
    else
        local setting = a1.setting
        local v2 = u506.compact and UDim2.new(0.5, 0, 0, 32)
            or UDim2.new(0.5, 0, Scale / 0.34, 0)
        setting.Size = v2
        v1 = u510[a1]

        if v1 then
            if not u506.compact then
                v1.Position = UDim2.new(0, 10, Scale / 0.34, 5)
                v1.Size = UDim2.new(0.5, -20, Scale / 0.34, -10)
            else
                v1.Position = UDim2.new(0, 10, 0, 35)
                v1.Size = UDim2.new(0.5, -20, 0, 26)
            end
        end
    end

    local change = a1.change
    local UIPadding = change.toggle.UIPadding
    local v3 = u513
    local v4 = u506.compact and UDim.new(0, 3) or v3[1]
    UIPadding.PaddingTop = v4
    v4 = u506.compact and UDim.new(0, 3) or v3[2]
    UIPadding.PaddingBottom = v4
    local UIPadding_2 = change.keybind.UIPadding
    v3 = u520
    v4 = u506.compact and UDim.new(0, 3) or v3[1]
    UIPadding_2.PaddingTop = v4
    v4 = u506.compact and UDim.new(0, 3) or v3[2]
    UIPadding_2.PaddingBottom = v4

    insetPlacement(change.text, u527)
    insetPlacement(change.button, u532)

    for i, v in ipairs(u508[a1]) do
        label = not (v.Parent ~= a1.setting) and u506.label or u506.control
        v.MaxTextSize = label
    end
end

function v35()
    -- Line: 523
    -- upvalues: Scale (val), settings (val), u506 (val), u507 (val), fitRow (val), u508 (val), u509 (val), u510 (val)
    local v1 = Scale * settings.AbsoluteWindowSize.Y

    if not (v1 <= 0) and v1 ~= u506.natural then
        u506.natural = v1
        u506.compact = v1 < 32
        local v2 = u506.compact and math.max(1, (math.round(v1 * 0.8))) or 100
        u506.label = v2
        v2 = u506.compact and math.max(1, (math.round(v1 * 0.64))) or 100
        u506.control = v2

        for i = #u507, 1, -1 do
            v1 = u507[i]

            if not v1.Parent then
                table.remove(u507, i)

                u508[v1] = nil
                u509[v1] = nil
                u510[v1] = nil
            else
                fitRow(v1)
            end
        end
    end
end

;(settings:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(v35)
v35()

local function newRow(a1, a2)
    -- Line: 548
    -- upvalues: u2041 (val), u508 (val), u507 (val), fitRow (val), settings (val)
    local v1 = u2041:Clone()
    v1.Name = a1
    v1.Visible = false
    v1.setting.Text = a2

    for i, v in ipairs(v1.change:GetChildren()) do
        if v:IsA("GuiObject") then
            v.Visible = false
        end
    end

    local v2 = {}

    for i2, i3 in ipairs(v1:GetDescendants()) do
        if i3.Name == "rowfit" and i3:IsA("UITextSizeConstraint") then
            table.insert(v2, i3)
        end
    end

    u508[v1] = v2
    table.insert(u507, v1)
    fitRow(v1)

    v1.Parent = settings

    return v1
end

local function addRow(a1, a2, a3) -- Line: 571
    a2.LayoutOrder = a1.order + #a1.rows + 1
    a3.frame = a2
    a3.section = a1

    if not a3.hidden then
        function a3.hidden() -- Line: 576
            return false
        end
    end

    a3.search = (string.lower((string.gsub(string.gsub(tostring(a2.setting.Text), "<[^>]->", ""), "%*", ""))))
        .. " "
            .. (string.lower(a2.Name))
                .. " " .. (string.lower(a1.name)) .. " " .. a1.category
    table.insert(a1.rows, a3)

    return a3
end

local function v44(a1, a2) -- Line: 585; upvalues: writeValue (val), u1685 (val), u1683 (val), u2089 (val)
    local Value
    local toggle = a2.change.toggle
    toggle.Visible = true
    local on = toggle.on
    local off = toggle.off

    local function paint(a1) -- Line: 591; upvalues: on (val), off (val)
        on.BackgroundTransparency = if not a1 then 0.7 else 0
        on.TextTransparency = if not a1 then 0.4 else 0
        off.BackgroundTransparency = if not a1 then 0 else 0.7
        off.TextTransparency = if not a1 then 0 else 0.4
    end

    local function set(a1_2, a2)
        -- Line: 598
        -- upvalues: writeValue (upval), a1 (val), on (val), off (val), u1685 (upval), u1683 (upval), u2089 (upval)
        writeValue(a1, a1_2)

        if a1.apply then
            a1.apply()
        end

        on.BackgroundTransparency = if not a1_2 then 0.7 else 0
        on.TextTransparency = if not a1_2 then 0.4 else 0
        off.BackgroundTransparency = if not a1_2 then 0 else 0.7
        off.TextTransparency = if not a1_2 then 0 else 0.4

        if not a2 then
            local v1 = u1685
            local key_2 = a1.key
            v1[key_2] = if a1.kind ~= "toggle" then
                a1_2
            else
                if a1.store ~= "NumberValue" then a1_2 else if not a1_2 then 0 else 1

            return
        end

        local key = a1.key
        local v2 = if a1.kind ~= "toggle" then
            a1_2
        else
            if a1.store ~= "NumberValue" then a1_2 else if not a1_2 then 0 else 1

        if u1685[key] == v2 then
            return
        end

        u1685[key] = v2
        u1683[key] = true

        u2089:FireServer(math.random(), key, v2)
    end

    on.MouseButton1Click:Connect(function()
        -- Line: 611
        -- upvalues: writeValue (upval), a1 (val), on (val), off (val), u1685 (upval), u1683 (upval), u2089 (upval)
        writeValue(a1, true)

        if a1.apply then
            a1.apply()
        end

        on.BackgroundTransparency = 0
        on.TextTransparency = 0
        off.BackgroundTransparency = 0.7
        off.TextTransparency = 0.4
        local key = a1.key
        local v1 = if a1.kind ~= "toggle" then
            true
        else
            if a1.store ~= "NumberValue" then true else 1

        if u1685[key] == v1 then
            return
        end

        u1685[key] = v1
        u1683[key] = true

        u2089:FireServer(math.random(), key, v1)
    end)

    off.MouseButton1Click:Connect(function()
        -- Line: 614
        -- upvalues: writeValue (upval), a1 (val), on (val), off (val), u1685 (upval), u1683 (upval), u2089 (upval)
        writeValue(a1, false)

        if a1.apply then
            a1.apply()
        end

        on.BackgroundTransparency = 0.7
        on.TextTransparency = 0.4
        off.BackgroundTransparency = 0
        off.TextTransparency = 0
        local key = a1.key
        local v1 = if a1.kind ~= "toggle" then
            false
        else
            if a1.store ~= "NumberValue" then false else 0

        if u1685[key] == v1 then
            return
        end

        u1685[key] = v1
        u1683[key] = true

        u2089:FireServer(math.random(), key, v1)
    end)

    if a1.store ~= "raw" then
        local _shared = shared
        local object = a1.object or a1.key
        local v1 = _shared[object]
        Value = if typeof(v1) ~= "Instance" then nil else v1.Value
    else
        Value = shared[a1.key]
    end

    local v2 = true

    if Value ~= true then
        v2 = Value == 1
    end

    on.BackgroundTransparency = if not v2 then 0.7 else 0
    on.TextTransparency = if not v2 then 0.4 else 0
    off.BackgroundTransparency = if not v2 then 0 else 0.7
    off.TextTransparency = if not v2 then 0 else 0.4

    return {
        setSaved = function(a1_2) -- Line: 621; upvalues: writeValue (upval), a1 (val), on (val), off (val), u1685 (upval)
            local v1 = true

            if a1_2 ~= true then
                v1 = a1_2 == 1
            end

            writeValue(a1, v1)

            if a1.apply then
                a1.apply()
            end

            on.BackgroundTransparency = if not v1 then 0.7 else 0
            on.TextTransparency = if not v1 then 0.4 else 0
            off.BackgroundTransparency = if not v1 then 0 else 0.7
            off.TextTransparency = if not v1 then 0 else 0.4
            local v2 = u1685
            local key = a1.key
            v2[key] = if a1.kind ~= "toggle" then
                v1
            else
                if a1.store ~= "NumberValue" then v1 else if not v1 then 0 else 1
        end,
    }
end

local function v45(a1, a2)
    -- Line: 627
    -- upvalues: writeValue (val), u1685 (val), u1683 (val), u2089 (val), u508 (val), u506 (val)
    local Value, rowfit, v1
    local toggle = a2.change.toggle
    toggle.Visible = true
    local on = toggle.on
    toggle.off.Visible = false
    on.Visible = false
    local UIListLayout = toggle:FindFirstChildOfClass("UIListLayout")
    local Offset = UIListLayout and UIListLayout.Padding.Offset or 0
    local v2 = #a1.options
    local u20 = {}
    local u21 = 1

    local function paint() -- Line: 639; upvalues: u20 (val), u21 (ref)
        local v1

        for i, v in ipairs(u20) do
            v1 = if i ~= u21 then 0.7 else 0
            v.BackgroundTransparency = v1
            v1 = if i ~= u21 then 0.4 else 0
            v.TextTransparency = v1
        end
    end

    local function indexOf(a1_2) -- Line: 646; upvalues: a1 (val)
        for i, v in ipairs(a1.values) do
            if v == a1_2 then
                return i
            end
        end

        return 1
    end

    local function set(a1_2, a2)
        -- Line: 655
        -- upvalues: u21 (ref), writeValue (upval), a1 (val), paint (val), u1685 (upval), u1683 (upval), u2089 (upval)
        u21 = a1_2
        writeValue(a1, a1.values[a1_2])

        if a1.apply then
            a1.apply()
        end

        paint()

        if not a2 then
            u1685[a1.key] = a1.values[a1_2]
            return
        end

        local key = a1.key
        local v1 = a1.values[a1_2]

        if u1685[key] == v1 then
            return
        end

        u1685[key] = v1
        u1683[key] = true

        u2089:FireServer(math.random(), key, v1)
    end

    for i, v in ipairs(a1.options) do
        v1 = on:Clone()
        v1.Name = "choice" .. i
        v1.Text = v
        v1.LayoutOrder = i
        v1.Size = UDim2.new(1 / v2, -math.ceil(Offset * (v2 - 1) / v2), 1, 0)
        v1.Visible = true
        rowfit = v1:FindFirstChild("rowfit")

        if rowfit and u508[a2] then
            table.insert(u508[a2], rowfit)

            rowfit.MaxTextSize = u506.control
        end

        v1.Parent = toggle
        v1.MouseButton1Click:Connect(function()
            -- Line: 682
            -- upvalues: i (val), u21 (ref), writeValue (upval), a1 (val), paint (val), u1685 (upval), u1683 (upval)
            -- upvalues: u2089 (upval)
            local v1 = i
            u21 = v1

            writeValue(a1, a1.values[v1])

            if a1.apply then
                a1.apply()
            end

            paint()

            local key = a1.key
            local v2 = a1.values[v1]

            if u1685[key] == v2 then
                return
            end

            u1685[key] = v2
            u1683[key] = true

            u2089:FireServer(math.random(), key, v2)
        end)

        u20[i] = v1
    end

    if a1.store ~= "raw" then
        local _shared = shared
        local object = a1.object or a1.key
        local v3 = _shared[object]
        Value = if typeof(v3) ~= "Instance" then nil else v3.Value
    else
        Value = shared[a1.key]
    end

    for i2, i3 in ipairs(a1.values) do
        if i3 == Value then
            u21 = i2
            paint()

            return {
                setSaved = function(a1_2)
                    -- Line: 692
                    -- upvalues: a1 (val), u21 (ref), writeValue (upval), paint (val), u1685 (upval)
                    local v1
                    local v2 = tonumber(a1_2) or a1_2

                    for i, v in ipairs(a1.values) do
                        if v == v2 then
                            u21 = i
                            writeValue(a1, a1.values[v1])

                            if a1.apply then
                                a1.apply()
                            end

                            paint()

                            u1685[a1.key] = a1.values[v1]

                            return
                        end
                    end

                    u21 = 1
                    writeValue(a1, a1.values[v1])

                    if a1.apply then
                        a1.apply()
                    end

                    paint()

                    u1685[a1.key] = a1.values[v1]
                end,
            }
        end
    end

    u21 = 1
    paint()

    return {
        setSaved = function(a1_2) -- Line: 692; upvalues: a1 (val), u21 (ref), writeValue (upval), paint (val), u1685 (upval)
            local v1
            local v2 = tonumber(a1_2) or a1_2

            for i, v in ipairs(a1.values) do
                if v == v2 then
                    u21 = i
                    writeValue(a1, a1.values[v1])

                    if a1.apply then
                        a1.apply()
                    end

                    paint()

                    u1685[a1.key] = a1.values[v1]

                    return
                end
            end

            u21 = 1
            writeValue(a1, a1.values[v1])

            if a1.apply then
                a1.apply()
            end

            paint()

            u1685[a1.key] = a1.values[v1]
        end,
    }
end

local u561 = {}
local u562 = nil
local u563 = 0
local u564 = 0
local u1501 = {}
local u570 = Color3.fromRGB(189, 203, 255)
local u575 = Color3.fromRGB(25, 25, 25)
local THEME = ReplicatedStorage:FindFirstChild("THEME")
local u581 = {}
local v46 = ReplicatedStorage:FindFirstChild("LightMode")
local u596 = nil

if v46 and v46:IsA("ModuleScript") then
    local v47
    v6, v47 = pcall(require, v46)

    if v6 then
        u596 = v47
    end
end

function v46() -- Line: 718; upvalues: THEME (val), u570 (val)
    return THEME and THEME.Value or u570
end

function v6() -- Line: 722; upvalues: u596 (ref), THEME (val), u570 (val)
    if u596 and u596.defaultTheme then
        return u596.defaultTheme()
    end

    return THEME and THEME.Value or u570
end

local function inkOn(a1, a2, a3) -- Line: 729
    local function lin(a1) -- Line: 730
        return a1 <= 0.04045 and a1 / 12.92 or ((a1 + 0.055) / 1.055) ^ 2.4
    end

    local R = a1.R
    local v1 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
    local v2 = 0.2126 * v1
    local G = a1.G
    local v3 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
    local v4 = v2 + 0.7152 * v3
    local B = a1.B
    v1 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4
    v4 = 0.18 < v4 + 0.0722 * v1 and a2 or a3

    return v4
end

if THEME then
    THEME.Changed:Connect(function()
        -- Line: 737
        -- upvalues: inkOn (val), THEME (val), u570 (val), u575 (val), u581 (val)
        local v1
        local v2 = inkOn(THEME and THEME.Value or u570, u575, Color3.new(1, 1, 1))

        for i = #u581, 1, -1 do
            v1 = u581[i]

            if not v1.Parent then
                table.remove(u581, i)
            else
                v1.TextColor3 = v2
            end
        end
    end)
end

local function v48(a1, a2, a3) -- Line: 753
    return a1 * 65536 + a2 * 256 + a3
end

local function v49(a1) -- Line: 757
    if type(a1) == "number" and not (a1 < 0) and not (a1 > 16777215) then
        local v1 = math.floor(a1)
        return Color3.fromRGB(math.floor(v1 / 65536) % 256, math.floor(v1 / 256) % 256, v1 % 256)
    end

    return nil
end

local function v50() -- Line: 765; upvalues: GuiService (val), UserInputService (val)
    return GuiService:IsTenFootInterface() or UserInputService.GamepadEnabled
end

local function v51(a1, a2)
    -- Line: 769
    -- upvalues: writeValue (val), u1685 (val), u1683 (val), u2089 (val), u562 (ref), inkOn (val), THEME (val)
    -- upvalues: u570 (val), u575 (val), u581 (val), GuiService (val), UserInputService (val), u1501 (val), u561 (val)
    local Value
    local slider = a2.change.slider
    slider.Visible = true
    slider.Active = true
    slider.Selectable = true
    slider.NextSelectionLeft = slider
    slider.NextSelectionRight = slider
    local change = slider.change
    local track = slider.track
    local fill = track.fill
    local knob = track.knob
    local min = a1.min
    local max = a1.max
    local step = a1.step

    local function clampValue(a1_2) -- Line: 782; upvalues: a1 (val), min (val), max (val)
        return (math.clamp(tonumber(a1_2) or a1.default, min, max))
    end

    local function snap(a1_2) -- Line: 786; upvalues: a1 (val), min (val), max (val), step (val)
        return (math.clamp((math.round(((math.clamp(tonumber(a1_2) or a1.default, min, max)) - min) / step)) * step + min, min, max))
    end

    if a1.store ~= "raw" then
        local _shared = shared
        local object = a1.object or a1.key
        local v1 = _shared[object]
        Value = if typeof(v1) ~= "Instance" then nil else v1.Value
    else
        Value = shared[a1.key]
    end

    local u49 = math.clamp(tonumber(Value) or a1.default, min, max)
    local u50 = 0

    local function paint()
        -- Line: 793
        -- upvalues: max (val), min (val), u49 (ref), fill (val), knob (val), change (val)
        local v1 = min < max and (u49 - min) / (max - min) or 0
        fill.Size = UDim2.new(v1, 0, 1, 0)
        knob.Position = UDim2.new(v1, 0, 0.5, 0)
        change.Text = string.format("%.2f", u49)
    end

    local function apply(a1_2, a2)
        -- Line: 800
        -- upvalues: u49 (ref), writeValue (upval), a1 (val), paint (val), u1685 (upval), u1683 (upval), u2089 (upval)
        u49 = a1_2
        writeValue(a1, u49)

        if a1.apply then
            a1.apply()
        end

        paint()

        if a2 then
            local key = a1.key
            local v1 = u49

            if u1685[key] == v1 then
                return
            end

            u1685[key] = v1
            u1683[key] = true

            u2089:FireServer(math.random(), key, v1)
        end
    end

    local function commitLater()
        -- Line: 812
        -- upvalues: u50 (ref), a1 (val), u49 (ref), u1685 (upval), u1683 (upval), u2089 (upval)
        u50 = u50 + 1
        local u2 = u50

        task.delay(
            0.4,
            function()
                -- Line: 815
                -- upvalues: u50 (upval), u2 (val), a1 (upval), u49 (upval), u1685 (upval), u1683 (upval), u2089 (upval)
                if u50 == u2 then
                    local key = a1.key
                    local v1 = u49

                    if u1685[key] == v1 then
                        return
                    end

                    u1685[key] = v1
                    u1683[key] = true

                    u2089:FireServer(math.random(), key, v1)
                end
            end
        )
    end

    local u64 = {}

    function u64.fromX(a1_2)
        -- Line: 824
        -- upvalues: track (val), min (val), max (val), a1 (val), step (val), u49 (ref), writeValue (upval), paint (val)
        local X = track.AbsoluteSize.X

        if X <= 0 then
            return
        end

        u49 = math.clamp((math.round(((math.clamp(tonumber(min + (math.clamp((a1_2 - track.AbsolutePosition.X) / X, 0, 1)) * (max - min)) or a1.default, min, max)) - min) / step)) * step + min, min, max)
        writeValue(a1, u49)

        if a1.apply then
            a1.apply()
        end

        paint()
    end

    function u64.release() -- Line: 833; upvalues: a1 (val), u49 (ref), u1685 (upval), u1683 (upval), u2089 (upval)
        local key = a1.key
        local v1 = u49

        if u1685[key] == v1 then
            return
        end

        u1685[key] = v1
        u1683[key] = true

        u2089:FireServer(math.random(), key, v1)
    end

    function u64.stepBy(a1_2)
        -- Line: 837
        -- upvalues: u49 (ref), step (val), a1 (val), min (val), max (val), writeValue (upval), paint (val), u50 (ref)
        -- upvalues: u1685 (upval), u1683 (upval), u2089 (upval)
        u49 = math.clamp((math.round(((math.clamp(tonumber(u49 + a1_2 * step) or a1.default, min, max)) - min) / step)) * step + min, min, max)
        writeValue(a1, u49)

        if a1.apply then
            a1.apply()
        end

        paint()

        u50 = u50 + 1
        local u43 = u50

        task.delay(
            0.4,
            function()
                -- Line: 815
                -- upvalues: u50 (upval), u43 (val), a1 (upval), u49 (upval), u1685 (upval), u1683 (upval)
                -- upvalues: u2089 (upval)
                if u50 == u43 then
                    local key = a1.key
                    local v1 = u49

                    if u1685[key] == v1 then
                        return
                    end

                    u1685[key] = v1
                    u1683[key] = true

                    u2089:FireServer(math.random(), key, v1)
                end
            end
        )
    end

    slider.InputBegan:Connect(function(a1) -- Line: 842; upvalues: u562 (upval), u64 (val)
        if a1.UserInputType == Enum.UserInputType.MouseButton1
            or a1.UserInputType == Enum.UserInputType.Touch then
            u562 = u64
            u64.fromX(a1.Position.X)
        end
    end)

    change.FocusLost:Connect(function()
        -- Line: 849
        -- upvalues: change (val), a1 (val), min (val), max (val), u49 (ref), writeValue (upval), paint (val)
        -- upvalues: u1685 (upval), u1683 (upval), u2089 (upval)
        local v1 = tonumber(change.Text)

        if not v1 then
            paint()
            return
        end

        local default = tonumber(v1) or a1.default
        u49 = math.round((math.clamp(default, min, max)) * 100) / 100

        writeValue(a1, u49)

        if a1.apply then
            a1.apply()
        end

        paint()

        local key = a1.key
        local v2 = u49

        if u1685[key] == v2 then
            return
        end

        u1685[key] = v2
        u1683[key] = true

        u2089:FireServer(math.random(), key, v2)
    end)

    local u95 = math.max(step, (math.round((max - min) / 20 / step)) * step)

    function u64.nudge(a1_2)
        -- Line: 860
        -- upvalues: u49 (ref), u95 (val), a1 (val), min (val), max (val), step (val), writeValue (upval), paint (val)
        -- upvalues: u50 (ref), u1685 (upval), u1683 (upval), u2089 (upval)
        u49 = math.clamp((math.round(((math.clamp(tonumber(u49 + a1_2 * u95) or a1.default, min, max)) - min) / step)) * step + min, min, max)
        writeValue(a1, u49)

        if a1.apply then
            a1.apply()
        end

        paint()

        u50 = u50 + 1
        local u43 = u50

        task.delay(
            0.4,
            function()
                -- Line: 815
                -- upvalues: u50 (upval), u43 (val), a1 (upval), u49 (upval), u1685 (upval), u1683 (upval)
                -- upvalues: u2089 (upval)
                if u50 == u43 then
                    local key = a1.key
                    local v1 = u49

                    if u1685[key] == v1 then
                        return
                    end

                    u1685[key] = v1
                    u1683[key] = true

                    u2089:FireServer(math.random(), key, v1)
                end
            end
        )
    end

    local Offset = slider.Size.X.Offset
    local Frame = Instance.new("Frame")
    Frame.Name = "steps"
    Frame.BackgroundTransparency = 1
    Frame.AnchorPoint = Vector2.new(1, 0.5)
    Frame.Position = UDim2.new(1, 0, 0.5, 0)
    Frame.Size = UDim2.new(0, 0, 1, 0)
    Frame.Visible = false
    Frame.Parent = a2.change

    local function stepButton(a1, a2, a3)
        -- Line: 875
        -- upvalues: inkOn (upval), THEME (upval), u570 (upval), u575 (upval), u581 (upval), Frame (val)
        local TextButton = Instance.new("TextButton")
        TextButton.Name = a1
        TextButton.Text = a2
        TextButton.Font = Enum.Font.GothamBold
        TextButton.TextScaled = true
        TextButton.TextColor3 = inkOn(THEME and THEME.Value or u570, u575, Color3.new(1, 1, 1))

        table.insert(u581, TextButton)

        TextButton.BackgroundColor3 = u570
        TextButton.BorderSizePixel = 0
        TextButton.AnchorPoint = Vector2.new(a3, 0.5)
        TextButton.Position = UDim2.new(a3, if a3 ~= 0 then -4 else 4, 0.5, 0)
        TextButton.Parent = Frame

        return TextButton
    end

    local u131 = stepButton("minus", "-", 0)
    local u136 = stepButton("plus", "+", 1)
    u131.NextSelectionRight = u136
    u136.NextSelectionLeft = u131

    u131.MouseButton1Click:Connect(function() -- Line: 895; upvalues: u64 (val)
        u64.nudge(-1)
    end)

    u136.MouseButton1Click:Connect(function() -- Line: 898; upvalues: u64 (val)
        u64.nudge(1)
    end)

    local function layoutSteps()
        -- Line: 902
        -- upvalues: GuiService (upval), UserInputService (upval), a2 (val), u131 (val), u136 (val), Frame (val)
        -- upvalues: slider (val), Offset (val)
        local GamepadEnabled = GuiService:IsTenFootInterface() or UserInputService.GamepadEnabled
        local v1 = math.max(0, (math.floor(a2.change.AbsoluteSize.Y)) - 8)
        u131.Size = UDim2.fromOffset(v1, v1)
        u136.Size = UDim2.fromOffset(v1, v1)
        local v2 = GamepadEnabled and v1 * 2 + 12 or 0
        Frame.Size = UDim2.new(0, v2, 1, 0)
        Frame.Visible = GamepadEnabled
        slider.Size = UDim2.new(1, Offset - v2, 1, 0)
    end

    ;(a2.change:GetPropertyChangedSignal("AbsoluteSize")):Connect(layoutSteps)
    table.insert(u1501, layoutSteps)
    layoutSteps()

    u561[slider] = u64
    paint()

    return {
        setSaved = function(a1_2)
            -- Line: 921
            -- upvalues: a1 (val), min (val), max (val), u49 (ref), writeValue (upval), paint (val), u1685 (upval)
            u49 = math.clamp(tonumber(a1_2) or a1.default, min, max)
            writeValue(a1, u49)

            if a1.apply then
                a1.apply()
            end

            paint()

            u1685[a1.key] = u49
        end,
    }
end

UserInputService.InputChanged:Connect(function(a1) -- Line: 928; upvalues: u563 (ref), u562 (ref)
    if a1.KeyCode == Enum.KeyCode.Thumbstick1 then
        local X = a1.Position.X
        u563 = if not (X > 0.5) then if not (X < -0.5) then 0 else -1 else 1

        return
    end

    if u562 then
        if a1.UserInputType == Enum.UserInputType.MouseMovement
            or a1.UserInputType == Enum.UserInputType.Touch then
            u562.fromX(a1.Position.X)
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1) -- Line: 937; upvalues: u562 (ref)
    if u562 then
        if a1.UserInputType == Enum.UserInputType.MouseButton1
            or a1.UserInputType == Enum.UserInputType.Touch then
            local v1 = u562
            u562 = nil

            v1.release()
        end
    end
end)

UserInputService.InputBegan:Connect(function(a1) -- Line: 945; upvalues: u561 (val), GuiService (val)
    local v1 = u561[GuiService.SelectedObject]

    if not v1 then
        return
    end

    if a1.KeyCode == Enum.KeyCode.DPadLeft then
        v1.stepBy(-1)
        return
    end

    if a1.KeyCode == Enum.KeyCode.DPadRight then
        v1.stepBy(1)
    end
end)

RunService.Heartbeat:Connect(function() -- Line: 957; upvalues: u563 (ref), u561 (val), GuiService (val), u564 (ref)
    if u563 == 0 then
        return
    end

    local v1 = u561[GuiService.SelectedObject]

    if v1 and 0.12 < os.clock() - u564 then
        u564 = os.clock()
        v1.stepBy(u563)
    end
end)

local function v52(a1, a2) -- Line: 968; upvalues: u1685 (val), u1683 (val), u2089 (val)
    local text = a2.change.text
    text.Visible = true
    text.PlaceholderText = tostring(a1.default)
    text.Text = ""
    local u9 = 0

    local function commitNow() -- Line: 975; upvalues: a1 (val), u1685 (upval), u1683 (upval), u2089 (upval)
        local key = a1.key
        local v1 = shared[a1.key]

        if u1685[key] == v1 then
            return
        end

        u1685[key] = v1
        u1683[key] = true

        u2089:FireServer(math.random(), key, v1)
    end

    ;(text:GetPropertyChangedSignal("Text")):Connect(function()
        -- Line: 979
        -- upvalues: a1 (val), text (val), u9 (ref), u1685 (upval), u1683 (upval), u2089 (upval)
        local _shared = shared
        local key = a1.key
        local PlaceholderText = not (#text.Text ~= 0) and text.PlaceholderText or text.Text
        _shared[key] = PlaceholderText
        u9 = u9 + 1
        local u17 = u9

        task.delay(
            0.75,
            function()
                -- Line: 983
                -- upvalues: u9 (upval), u17 (val), a1 (upval), u1685 (upval), u1683 (upval), u2089 (upval)
                if u9 == u17 then
                    local key = a1.key
                    local v1 = shared[a1.key]

                    if u1685[key] == v1 then
                        return
                    end

                    u1685[key] = v1
                    u1683[key] = true

                    u2089:FireServer(math.random(), key, v1)
                end
            end
        )
    end)

    text.FocusLost:Connect(function()
        -- Line: 990
        -- upvalues: u9 (ref), a1 (val), u1685 (upval), u1683 (upval), u2089 (upval)
        u9 = u9 + 1
        local key = a1.key
        local v1 = shared[a1.key]

        if u1685[key] == v1 then
            return
        end

        u1685[key] = v1
        u1683[key] = true

        u2089:FireServer(math.random(), key, v1)
    end)

    return {
        setSaved = function(a1_2) -- Line: 996; upvalues: u1685 (upval), a1 (val), text (val)
            u1685[a1.key] = a1_2
            text.Text = tostring(a1_2)
        end,
    }
end

local function HSVtoRGB(a1, a2, a3) -- Line: 1003
    local v1, v2, v3
    local v4 = a1 % 360
    local v5 = a3 * a2
    local v6 = v5 * (1 - math.abs(v4 / 60 % 2 - 1))
    local v7 = a3 - v5

    if v4 < 60 then
        v1 = v5
        v2 = v6
        v3 = 0
    elseif v4 < 120 then
        v1 = v6
        v2 = v5
        v3 = 0
    elseif v4 < 180 then
        v1 = 0
        v2 = v5
        v3 = v6
    elseif v4 < 240 then
        v1 = 0
        v2 = v6
        v3 = v5
    elseif not (v4 < 300) then
        v1 = v5
        v2 = 0
        v3 = v6
    else
        v1 = v6
        v2 = 0
        v3 = v5
    end

    return (v1 + v7) * 255, (v2 + v7) * 255, (v3 + v7) * 255
end

local function RGBtoHSV(a1, a2, a3) -- Line: 1025
    local v1
    local v2 = a1 / 255
    local v3 = a2 / 255
    local v4 = a3 / 255
    local v5 = math.max(v2, v3, v4)
    local v6 = math.min(v2, v3, v4)
    local v7 = v5
    local v8 = v5 - v6
    local v9 = if v5 ~= 0 then v8 / v5 else 0

    if v5 == v6 then
        return 0, v9, v7
    end

    if v5 ~= v2 then
        v1 = if v5 ~= v3 then (v2 - v3) / v8 + 4 else (v4 - v2) / v8 + 2
    else
        v1 = (v3 - v4) / v8

        if v3 < v4 then
            v1 = v1 + 6
        end
    end

    return v1 * 60, v9, v7
end

local function toHex(a1, a2, a3) -- Line: 1054
    return string.format("#%02x%02x%02x", a1, a2, a3)
end

local function fromHex(a1) -- Line: 1058
    local v1 = string.gsub(a1, "#", "")

    if #v1 == 6 then
        local v2 = tonumber(v1:sub(1, 2), 16)
        local v3 = tonumber(v1:sub(3, 4), 16)
        local v4 = tonumber(v1:sub(5, 6), 16)

        if v2 and v3 and v4 then
            return v2, v3, v4
        end
    end

    return nil
end

local function parseColour(a1) -- Line: 1071
    if type(a1) ~= "string" then
        return nil
    end

    local v1, v2, v3 = a1:match("(.+),(.+),(.+)")

    if v1 and v2 and v3 then
        return Color3.fromRGB(tonumber(v1) or 0, tonumber(v2) or 0, tonumber(v3) or 0)
    end

    return nil
end

local function applyTagColours() -- Line: 1082; upvalues: CollectionService (val)
    local v1

    for i, v in ipairs({"ally", "enemy"}) do
        v1 = _G[v .. "color"]

        if typeof(v1) == "Color3" then
            for i2, i3 in ipairs(CollectionService:GetTagged(v .. "color")) do
                if i3:IsA("Frame") then
                    i3.BackgroundColor3 = v1
                elseif i3:IsA("TextLabel") or i3:IsA("TextButton") then
                    i3.TextColor3 = v1
                    i3.BackgroundColor3 = v1
                elseif i3:IsA("ImageLabel") then
                    i3.ImageColor3 = v1
                    i3.BackgroundColor3 = v1
                elseif i3:IsA("BasePart") then
                    i3.Color = v1
                end
            end
        end
    end
end

local function fetchColours() -- Line: 1103; upvalues: getcolors (val), u2199 (val), u2201 (val), oncolorchange (val)
    local allycolordefault, enemycolordefault, v1, v2, v3, v4

    if not getcolors then
        return
    end

    local success, err, v5 = pcall(function() -- Line: 1107; upvalues: getcolors (upval)
        return getcolors:InvokeServer()
    end)

    if not success then
        return
    end

    local __G = _G

    if type(err) == "string" then
        v2, v3, v4 = err:match("(.+),(.+),(.+)")

        if not v2 or not v3 or not v4 then
            allycolordefault = nil
        else
            local fromRGB = Color3.fromRGB
            v1 = tonumber(v3) or 0
            allycolordefault = fromRGB(tonumber(v2) or 0, v1, tonumber(v4) or 0)
        end
    else
        allycolordefault = nil
    end

    if not allycolordefault then
        allycolordefault = _G.allycolordefault or u2199
    end

    __G.allycolor = allycolordefault
    local __G_2 = _G

    if type(v5) == "string" then
        v2, v3, v4 = v5:match("(.+),(.+),(.+)")

        if not v2 or not v3 or not v4 then
            enemycolordefault = nil
        else
            local fromRGB_2 = Color3.fromRGB
            v1 = tonumber(v3) or 0
            enemycolordefault = fromRGB_2(tonumber(v2) or 0, v1, tonumber(v4) or 0)
        end
    else
        enemycolordefault = nil
    end

    if not enemycolordefault then
        enemycolordefault = _G.enemycolordefault or u2201
    end

    __G_2.enemycolor = enemycolordefault

    if oncolorchange then
        oncolorchange:Fire("ally")
        oncolorchange:Fire("enemy")
    end
end

local function updateColours(a1) -- Line: 1121; upvalues: fetchColours (val), applyTagColours (val)
    if not a1 then
        fetchColours()
    end

    applyTagColours()
end

_G.updcol = updateColours

local function v53(a1, a2)
    -- Line: 1130
    -- upvalues: u509 (val), fitRow (val), u596 (ref), THEME (val), u570 (val), RGBtoHSV (val), HSVtoRGB (val)
    -- upvalues: u1685 (val), u1683 (val), u2089 (val), applyTagColours (val), colorupd (val), Parent (val)
    -- upvalues: UserInputService (val), RunService (val), fromHex (val), oncolorchange (val), change (val), u510 (val)
    -- upvalues: u508 (val)
    local Value, v1, v2, v3
    local colour = a2.change.colour
    colour.Visible = true
    a2.Size = UDim2.new(1, 0, 0.34, 0)
    u509[a2] = true

    fitRow(a2)

    local spectrum = colour.spectrum
    local cursor = spectrum.cursor
    local value = colour.value
    local cursor_2 = value.cursor
    local boxes = colour.boxes
    local preview = boxes.preview
    local hex = boxes.hex
    local r = boxes.rgb.r
    local g = boxes.rgb.g
    local b = boxes.rgb.b
    local u31 = a1.store == "raw"
    local colourType = a1.colourType

    if colourType then
        colourType = a1.colourType .. "color"
    end

    local u37 = 0
    local u38 = 1
    local u39 = 1
    local u40 = false
    local u41 = false
    local u42 = false

    local function currentColour()
        -- Line: 1149
        -- upvalues: u31 (val), a1 (val), u596 (upval), THEME (upval), u570 (upval), colourType (val)
        local Value

        if not u31 then
            local v1 = _G[colourType]

            if typeof(v1) == "Color3" then
                return v1
            end

            return a1.default
        end

        local v2 = shared[a1.key]

        if type(v2) ~= "number" or v2 < 0 then
            Value = nil
        elseif not (v2 > 16777215) then
            v2 = math.floor(v2)
            Value = Color3.fromRGB(math.floor(v2 / 65536) % 256, math.floor(v2 / 256) % 256, v2 % 256)
        else
            Value = nil
        end

        if not Value then
            if u596 and u596.defaultTheme then
                return (u596.defaultTheme())
            end

            Value = THEME and THEME.Value or u570
        end

        return Value
    end

    local function loadFrom(a1) -- Line: 1160; upvalues: u37 (ref), u38 (ref), u39 (ref), RGBtoHSV (upval)
        local v1, v2, v3 = RGBtoHSV(a1.R * 255, a1.G * 255, a1.B * 255)
        u37 = v1
        u38 = v2
        u39 = v3
    end

    local function rgb() -- Line: 1164; upvalues: HSVtoRGB (upval), u37 (ref), u38 (ref), u39 (ref)
        local v1, v2, v3 = HSVtoRGB(u37, u38, u39)
        return (math.floor(v1)), (math.floor(v2)), (math.floor(v3))
    end

    local function paint()
        -- Line: 1169
        -- upvalues: HSVtoRGB (upval), u37 (ref), u38 (ref), u39 (ref), r (val), g (val), b (val), hex (val)
        -- upvalues: preview (val), cursor (val), value (val), cursor_2 (val)
        local v1, v2, v3 = HSVtoRGB(u37, u38, u39)
        local v4 = math.floor(v1)
        local v5 = math.floor(v2)
        local v6 = math.floor(v3)
        r.Text = tostring(v4)
        g.Text = tostring(v5)
        b.Text = tostring(v6)
        hex.Text = string.format("#%02x%02x%02x", v4, v5, v6)
        preview.BackgroundColor3 = Color3.fromRGB(v4, v5, v6)
        cursor.Position = UDim2.new(u37 / 360, 0, 1 - u38, 0)
        local UIStroke = cursor.UIStroke
        v2 = u38 > 0.5 and Color3.new(1, 1, 1) or Color3.new(0, 0, 0)
        UIStroke.Color = v2
        v1, v2, v3 = HSVtoRGB(u37, u38, 1)
        value.BackgroundColor3 = Color3.fromRGB(v1, v2, v3)
        cursor_2.Position = UDim2.new(0.5, 0, 1 - u39, 0)
    end

    local function push(a1_2)
        -- Line: 1183
        -- upvalues: HSVtoRGB (upval), u37 (ref), u38 (ref), u39 (ref), u31 (val), paint (val), a1 (val), u1685 (upval)
        -- upvalues: u1683 (upval), u2089 (upval), colourType (val), applyTagColours (upval), colorupd (upval)
        local v1, v2, v3 = HSVtoRGB(u37, u38, u39)
        local v4 = math.floor(v1)
        local v5 = math.floor(v2)
        local v6 = math.floor(v3)

        if not u31 then
            _G[colourType] = (Color3.fromRGB(v4, v5, v6))
            paint()
            applyTagColours()

            if a1_2 and colorupd then
                colorupd:FireServer(a1.colourType, v4, v5, v6)
            end

            return
        end

        paint()

        shared[a1.key] = v4 * 65536 + v5 * 256 + v6

        if a1.apply then
            a1.apply()
        end

        if a1_2 then
            local key = a1.key
            v2 = shared[a1.key]

            if u1685[key] == v2 then
                return
            end

            u1685[key] = v2
            u1683[key] = true

            u2089:FireServer(math.random(), key, v2)
        end
    end

    local function isPointer(a1) -- Line: 1204
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = a1.UserInputType == Enum.UserInputType.Touch
        end

        return v1
    end

    local function moveTo(a1)
        -- Line: 1208
        -- upvalues: u40 (ref), spectrum (val), u37 (ref), u38 (ref), u41 (ref), value (val), u39 (ref), u42 (ref)
        if u40 then
            local AbsoluteSize = spectrum.AbsoluteSize
            local AbsolutePosition = spectrum.AbsolutePosition

            if 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y then
                u37 = math.clamp((a1.X - AbsolutePosition.X) / AbsoluteSize.X, 0, 1)
                    * 360
                u38 = 1
                    - math.clamp((a1.Y - AbsolutePosition.Y) / AbsoluteSize.Y, 0, 1)
            end
        elseif u41 then
            local AbsoluteSize_2 = value.AbsoluteSize

            if 0 < AbsoluteSize_2.Y then
                u39 = 1
                    - math.clamp((a1.Y - value.AbsolutePosition.Y) / AbsoluteSize_2.Y, 0, 1)
            end
        end

        u42 = true
    end

    spectrum.InputBegan:Connect(function(a1) -- Line: 1225; upvalues: Parent (upval), u40 (ref), moveTo (val)
        if Parent.Visible then
            local v1 = true

            if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                v1 = a1.UserInputType == Enum.UserInputType.Touch
            end

            if v1 then
                u40 = true
                moveTo(a1.Position)
            end
        end
    end)

    value.InputBegan:Connect(function(a1) -- Line: 1232; upvalues: Parent (upval), u41 (ref), moveTo (val)
        if Parent.Visible then
            local v1 = true

            if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                v1 = a1.UserInputType == Enum.UserInputType.Touch
            end

            if v1 then
                u41 = true
                moveTo(a1.Position)
            end
        end
    end)

    UserInputService.InputChanged:Connect(function(a1) -- Line: 1239; upvalues: u40 (ref), u41 (ref), moveTo (val)
        if u40 or u41 then
            if a1.UserInputType == Enum.UserInputType.MouseMovement
                or a1.UserInputType == Enum.UserInputType.Touch then
                moveTo(a1.Position)
            end
        end
    end)

    UserInputService.InputEnded:Connect(function(a1)
        -- Line: 1245
        -- upvalues: u40 (ref), u41 (ref), u42 (ref), push (val)
        if u40 or u41 then
            local v1 = true

            if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                v1 = a1.UserInputType == Enum.UserInputType.Touch
            end

            if v1 then
                u40 = false
                u41 = false
                u42 = false

                push(true)
            end
        end
    end)

    RunService.Heartbeat:Connect(function()
        -- Line: 1254
        -- upvalues: u42 (ref), HSVtoRGB (upval), u37 (ref), u38 (ref), u39 (ref), u31 (val), paint (val), a1 (val)
        -- upvalues: colourType (val), applyTagColours (upval)
        if u42 then
            u42 = false
            local v1, v2, v3 = HSVtoRGB(u37, u38, u39)
            local v4 = math.floor(v1)
            local v5 = math.floor(v2)
            local v6 = math.floor(v3)

            if not u31 then
                _G[colourType] = (Color3.fromRGB(v4, v5, v6))
                paint()
                applyTagColours()
            else
                paint()

                shared[a1.key] = v4 * 65536 + v5 * 256 + v6

                if a1.apply then
                    a1.apply()
                end
            end
        end
    end)

    local function fromBoxes()
        -- Line: 1261
        -- upvalues: r (val), g (val), b (val), u37 (ref), u38 (ref), u39 (ref), RGBtoHSV (upval), push (val)
        -- upvalues: paint (val)
        local v1 = tonumber(r.Text)
        local v2 = tonumber(g.Text)
        local v3 = tonumber(b.Text)

        if v1 and v2 and v3 then
            local v4, v5, v6 = RGBtoHSV(math.clamp(v1, 0, 255), math.clamp(v2, 0, 255), (math.clamp(v3, 0, 255)))
            u37 = v4
            u38 = v5
            u39 = v6

            push(true)

            return
        end

        paint()
    end

    r.FocusLost:Connect(fromBoxes)
    g.FocusLost:Connect(fromBoxes)
    b.FocusLost:Connect(fromBoxes)

    hex.FocusLost:Connect(function()
        -- Line: 1275
        -- upvalues: fromHex (upval), hex (val), u37 (ref), u38 (ref), u39 (ref), RGBtoHSV (upval), push (val)
        -- upvalues: paint (val)
        local v1, v2, v3 = fromHex(hex.Text)

        if v1 and v2 and v3 then
            local v4, v5, v6 = RGBtoHSV(v1, v2, v3)
            u37 = v4
            u38 = v5
            u39 = v6

            push(true)

            return
        end

        paint()
    end)

    if oncolorchange then
        oncolorchange.Event:Connect(function(a1_2)
            -- Line: 1286
            -- upvalues: a1 (val), u31 (val), u596 (upval), THEME (upval), u570 (upval), colourType (val), u37 (ref)
            -- upvalues: u38 (ref), u39 (ref), RGBtoHSV (upval), paint (val)
            if a1_2 == a1.colourType then
                local Value, v1, v2, v3

                if not u31 then
                    v1 = _G[colourType]
                    Value = if typeof(v1) ~= "Color3" then a1.default else v1
                else
                    v1 = shared[a1.key]

                    if type(v1) ~= "number" or v1 < 0 then
                        Value = nil
                    elseif not (v1 > 16777215) then
                        v1 = math.floor(v1)
                        Value = Color3.fromRGB(math.floor(v1 / 65536) % 256, math.floor(v1 / 256) % 256, v1 % 256)
                    else
                        Value = nil
                    end

                    if not Value then
                        Value = if not u596 then
                            THEME and THEME.Value or u570
                        else
                            if not u596.defaultTheme then
                                THEME and THEME.Value or u570
                            else
                                u596.defaultTheme()
                    end
                end

                v1, v2, v3 = RGBtoHSV(Value.R * 255, Value.G * 255, Value.B * 255)
                u37 = v1
                u38 = v2
                u39 = v3

                paint()
            end
        end)
    end

    local function setColour(a1_2, a2)
        -- Line: 1294
        -- upvalues: a1 (val), u31 (val), u596 (upval), THEME (upval), u570 (upval), colourType (val), u37 (ref)
        -- upvalues: u38 (ref), u39 (ref), RGBtoHSV (upval), paint (val), u1685 (upval), u1683 (upval), u2089 (upval)
        local Value, v1, v2, v3
        local _shared = shared
        local key = a1.key
        _shared[key] = not (type(a1_2) ~= "number") and a1_2 or false

        if not u31 then
            v1 = _G[colourType]
            Value = if typeof(v1) ~= "Color3" then a1.default else v1
        else
            v1 = shared[a1.key]

            if type(v1) ~= "number" or v1 < 0 then
                Value = nil
            elseif not (v1 > 16777215) then
                v1 = math.floor(v1)
                Value = Color3.fromRGB(math.floor(v1 / 65536) % 256, math.floor(v1 / 256) % 256, v1 % 256)
            else
                Value = nil
            end

            if not Value then
                Value = if not u596 then
                    THEME and THEME.Value or u570
                else
                    if not u596.defaultTheme then
                        THEME and THEME.Value or u570
                    else
                        u596.defaultTheme()
            end
        end

        v1, v2, v3 = RGBtoHSV(Value.R * 255, Value.G * 255, Value.B * 255)
        u37 = v1
        u38 = v2
        u39 = v3

        paint()

        if a1.apply then
            a1.apply()
        end

        if not a2 then
            u1685[a1.key] = shared[a1.key]
            return
        end

        local key_2 = a1.key
        v1 = shared[a1.key]

        if u1685[key_2] == v1 then
            return
        end

        u1685[key_2] = v1
        u1683[key_2] = true

        u2089:FireServer(math.random(), key_2, v1)
    end

    if u31 and a1.reset then
        local v4 = change.keybind.reset:Clone()
        v4.Visible = true
        local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
        UIAspectRatioConstraint.AspectRatio = 2.6
        UIAspectRatioConstraint.Parent = v4
        v4.Parent = a2
        u510[a2] = v4
        local rowfit = v4:FindFirstChild("rowfit")

        if rowfit then
            table.insert(u508[a2], rowfit)
        end

        fitRow(a2)

        v4.MouseButton1Click:Connect(function()
            -- Line: 1321
            -- upvalues: a1 (val), u31 (val), u596 (upval), THEME (upval), u570 (upval), colourType (val), u37 (ref)
            -- upvalues: u38 (ref), u39 (ref), RGBtoHSV (upval), paint (val), u1685 (upval), u1683 (upval)
            -- upvalues: u2089 (upval)
            local Value, v1, v2, v3
            shared[a1.key] = false

            if not u31 then
                v1 = _G[colourType]
                Value = if typeof(v1) ~= "Color3" then a1.default else v1
            else
                v1 = shared[a1.key]

                if type(v1) ~= "number" or v1 < 0 then
                    Value = nil
                elseif not (v1 > 16777215) then
                    v1 = math.floor(v1)
                    Value = Color3.fromRGB(math.floor(v1 / 65536) % 256, math.floor(v1 / 256) % 256, v1 % 256)
                else
                    Value = nil
                end

                if not Value then
                    Value = if not u596 then
                        THEME and THEME.Value or u570
                    else
                        if not u596.defaultTheme then
                            THEME and THEME.Value or u570
                        else
                            u596.defaultTheme()
                end
            end

            v1, v2, v3 = RGBtoHSV(Value.R * 255, Value.G * 255, Value.B * 255)
            u37 = v1
            u38 = v2
            u39 = v3

            paint()

            if a1.apply then
                a1.apply()
            end

            local key = a1.key
            v1 = shared[a1.key]

            if u1685[key] == v1 then
                return
            end

            u1685[key] = v1
            u1683[key] = true

            u2089:FireServer(math.random(), key, v1)
        end)
    end

    if not u31 then
        v1 = _G[colourType]
        Value = if typeof(v1) ~= "Color3" then a1.default else v1
    else
        v1 = shared[a1.key]

        if type(v1) ~= "number" or v1 < 0 then
            Value = nil
        elseif not (v1 > 16777215) then
            v1 = math.floor(v1)
            Value = Color3.fromRGB(math.floor(v1 / 65536) % 256, math.floor(v1 / 256) % 256, v1 % 256)
        else
            Value = nil
        end

        if not Value then
            Value = if not u596 then
                THEME and THEME.Value or u570
            else
                if not u596.defaultTheme then
                    THEME and THEME.Value or u570
                else
                    u596.defaultTheme()
        end
    end

    v1, v2, v3 = RGBtoHSV(Value.R * 255, Value.G * 255, Value.B * 255)
    u37 = v1
    u38 = v2
    u39 = v3

    paint()

    if u31 then
        return {
            setSaved = function(a1_2)
                -- Line: 1331
                -- upvalues: a1 (val), u31 (val), u596 (upval), THEME (upval), u570 (upval), colourType (val), u37 (ref)
                -- upvalues: u38 (ref), u39 (ref), RGBtoHSV (upval), paint (val), u1685 (upval)
                local Value, v1, v2, v3
                local _shared = shared
                local key = a1.key
                _shared[key] = not (type(a1_2) ~= "number") and a1_2 or false

                if not u31 then
                    v1 = _G[colourType]
                    Value = if typeof(v1) ~= "Color3" then a1.default else v1
                else
                    v1 = shared[a1.key]

                    if type(v1) ~= "number" or v1 < 0 then
                        Value = nil
                    elseif not (v1 > 16777215) then
                        v1 = math.floor(v1)
                        Value = Color3.fromRGB(math.floor(v1 / 65536) % 256, math.floor(v1 / 256) % 256, v1 % 256)
                    else
                        Value = nil
                    end

                    if not Value then
                        Value = if not u596 then
                            THEME and THEME.Value or u570
                        else
                            if not u596.defaultTheme then
                                THEME and THEME.Value or u570
                            else
                                u596.defaultTheme()
                    end
                end

                v1, v2, v3 = RGBtoHSV(Value.R * 255, Value.G * 255, Value.B * 255)
                u37 = v1
                u38 = v2
                u39 = v3

                paint()

                if a1.apply then
                    a1.apply()
                end

                u1685[a1.key] = shared[a1.key]
            end,
        }
    end

    return {}
end

local u1513 = false
local u1515 = "main"
local u717 = newRow("noresults", "No settings match your search")
u717.LayoutOrder = -1

local function v54(a1, a2) -- Line: 1344
    if string.find(a1.search, a2, 1, true) then
        return true
    end

    if a1.searchExtra then
        return string.find(a1.searchExtra(), a2, 1, true) ~= nil
    end

    return false
end

local function refresh() -- Line: 1354; upvalues: search (val), category (val), u1515 (ref), u1665 (val), u717 (val)
    local v1, v2, v3
    local v4 = string.gsub(string.gsub(string.lower((string.gsub(string.gsub(tostring(search.Text), "<[^>]->", ""), "%*", ""))), "^%s+", ""), "%s+$", "")
    category.Text = if not (v4 ~= "") then string.upper(u1515) else "SEARCH"
    local v5 = false

    for i, v in ipairs(u1665) do
        v3 = false

        for i2, i3 in ipairs(v.rows) do
            v2 = not i3.hidden()
                and (if not v1 then
                    v.category == u1515
                else
                    if not string.find(i3.search, v4, 1, true) then
                        if not i3.searchExtra then
                            false
                        else
                            string.find(i3.searchExtra(), v4, 1, true) ~= nil
                    else
                        true)
            i3.frame.Visible = v2
            v3 = v3 or v2
        end

        v.header.Visible = v3
        v.header.hint.Text = v1 and string.upper(v.category) or v.hint or ""
        v5 = v5 or v3
    end

    u717.Visible = v1 and not v5
end

u278 = refresh

local function selectCategory(a1)
    -- Line: 1384
    -- upvalues: u1515 (ref), opts (val), search (val), refresh (val), settings (val)
    local v1
    u1515 = a1

    for i, v in ipairs(opts:GetChildren()) do
        if v:IsA("ImageButton") then
            v1 = if v.Name ~= a1 then 0.5 else 0
            v.ImageTransparency = v1
        end
    end

    if search.Text == "" then
        refresh()
    else
        search.Text = ""
    end

    settings.CanvasPosition = Vector2.zero
end

for i6, n in ipairs({
    "Theme",
    "UI",
    "Vehicle Viewport",
    "Hit Camera",
    "HUD Scale",
    "Bottom Bar",
    "Repairs",
    "Spawn Screen",
    "Touch Controls",
    "Colours",
}) do
    getSection("main", n)
end

for i7, m in ipairs(v27) do
    v1 = getSection(m.category, m.section, m.hint)
    v2 = newRow(m.key, m.label)
    v3 = nil

    if m.kind == "toggle" then
        v3 = v44(m, v2)
    elseif m.kind == "slider" then
        v3 = v51(m, v2)
    elseif m.kind == "choice" then
        v3 = v45(m, v2)
    elseif m.kind == "text" then
        v3 = v52(m, v2)
    elseif m.kind == "colour" then
        v3 = v53(m, v2)
    end

    v4 = addRow(
        v1,
        v2,
        {
            def = m,
            control = v3,
            hidden = function() -- Line: 1421; upvalues: m (val), GuiService (val)
                local isMobile

                if m.mobile == true then
                    isMobile = not shared.isMobile

                    if not isMobile then
                        if m.pc ~= true then
                            isMobile = false

                            if m.requires ~= nil then
                                isMobile = shared[m.requires] ~= true
                            end
                        else
                            isMobile = shared.isMobile

                            if not isMobile then
                                isMobile = GuiService:IsTenFootInterface()

                                if not isMobile then
                                    isMobile = false

                                    if m.requires ~= nil then
                                        isMobile = shared[m.requires] ~= true
                                    end
                                end
                            end
                        end
                    end
                elseif m.pc ~= true then
                    isMobile = false

                    if m.requires ~= nil then
                        isMobile = shared[m.requires] ~= true
                    end
                else
                    isMobile = shared.isMobile

                    if not isMobile then
                        isMobile = GuiService:IsTenFootInterface()

                        if not isMobile then
                            isMobile = false

                            if m.requires ~= nil then
                                isMobile = shared[m.requires] ~= true
                            end
                        end
                    end
                end

                return isMobile
            end,
        }
    )
    u1681[m.key] = v4
end

function v53() -- Line: 1428; upvalues: LocalPlayer (val)
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v1 = Vehicles and Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
    local v2 = false

    if v1 ~= nil then
        v2 = v1:GetAttribute("Dead") ~= true
    end

    return v2
end

local function promptSpawnFirst() -- Line: 1434; upvalues: LocalPlayer (val), ReplicatedStorage (val)
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

    if PlayerGui:FindFirstChild("LayoutEditorPrompt") then
        return
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "LayoutEditorPrompt"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.DisplayOrder = 6002
    ScreenGui.Parent = PlayerGui
    local v1 = Instance.new("TextLabel")
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.Position = UDim2.fromScale(0.5, 0.22)
    v1.Size = UDim2.fromScale(0.55, 0.07)
    v1.BackgroundColor3 = Color3.fromRGB(26, 29, 35)
    v1.BackgroundTransparency = 0.08
    v1.TextColor3 = Color3.fromRGB(238, 240, 244)
    v1.Font = Enum.Font.GothamBold
    v1.TextScaled = true
    v1.Text = "Spawn into a vehicle to edit your button layout"
    v1.Parent = ScreenGui
    local v2 = Instance.new("UICorner", v1)
    v2.CornerRadius = UDim.new(0.25, 0)
    v2 = Instance.new("UIStroke", v1)
    v1 = ReplicatedStorage:FindFirstChild("THEME")
    local Value = v1 and v1.Value or Color3.fromRGB(255, 200, 106)
    v2.Color = Value

    task.delay(
        3,
        function() -- Line: 1460; upvalues: ScreenGui (val)
            ScreenGui:Destroy()
        end
    )
end

v45 = getSection("main", "Touch Controls")
v44 = newRow("layouteditor", "Button Layout")
v27 = v44.change.button
v27.Visible = true
v27.Text = "EDIT"

v27.MouseButton1Click:Connect(function()
    -- Line: 1465
    -- upvalues: LocalPlayer (val), promptSpawnFirst (val), Parent (val)
    local LayoutEditor = LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("LayoutEditor")

    if not LayoutEditor then
        return
    end

    local v1 = workspace:FindFirstChild("Vehicles")
    local v2 = v1 and v1:FindFirstChild("Chassis" .. LocalPlayer.Name)
    local v3 = false

    if v2 ~= nil then
        v3 = v2:GetAttribute("Dead") ~= true
    end

    if not v3 then
        promptSpawnFirst()
        return
    end

    Parent.Visible = false
    LayoutEditor.Enabled = true
end)

addRow(
    v45,
    v44,
    {
        hidden = function() -- Line: 1487; upvalues: u1513 (ref)
            return not u1513
        end,
    }
)

function v51() -- Line: 1493; upvalues: LocalPlayer (val)
    return LocalPlayer:GetAttribute("zonky") == true
end

local u808 = {}
local v55 = ReplicatedStorage:FindFirstChild("keycaps")
local v56 = ReplicatedStorage:FindFirstChild("gui")
local v57 = v56 and v56:FindFirstChild("bar")
local link = v57

if link then
    link = v57:FindFirstChild("link")
end

local u843 = v55

if u843 then
    u843 = link

    if u843 then
        u843 = v56:FindFirstChild("keys")

        if u843 then
            u843 = require(v55)
        end
    end
end

local u844 = nil

if u843 then
    task.spawn(u843.start)
end

local function scaleAbove(a1) -- Line: 1513
    local UIScale
    local v1 = 1
    local Parent = a1

    while Parent do
        if not Parent:IsA("GuiBase2d") then
            break
        end

        UIScale = Parent:FindFirstChildOfClass("UIScale")

        if UIScale then
            v1 = v1 * UIScale.Scale
        end

        if Parent:IsA("LayerCollector") then
            break
        end

        Parent = Parent.Parent
    end

    return v1
end

local function mountKeycaps(a1) -- Line: 1528; upvalues: link (val), u843 (val), scaleAbove (val)
    link:Clone().Parent = a1
    local u7 = u843.slot()
    u7.AnchorPoint = Vector2.new(0.5, 0.5)
    u7.Position = UDim2.fromScale(0.5, 0.5)

    u7:AddTag("bar-keys")

    local UIScale = Instance.new("UIScale")
    UIScale.Parent = u7
    local UIPadding = a1:FindFirstChildOfClass("UIPadding")

    local function size()
        -- Line: 1537
        -- upvalues: scaleAbove (upval), a1 (val), UIPadding (val), u7 (val), UIScale (val)
        local v1 = scaleAbove(a1)
        local v2 = UIPadding
            and UIPadding.PaddingLeft.Offset + UIPadding.PaddingRight.Offset
            or 0
        local v3 = math.max(a1.AbsoluteSize.Y / v1, 1) * 0.8 / 16
        local v4 = u7.AbsoluteSize.X / (v1 * UIScale.Scale)
        local v5 = a1.AbsoluteSize.X / v1 - v2

        if v4 > 0 and v5 > 0 then
            v3 = math.min(v3, v5 / v4)
        end

        if 0.001 < (math.abs(UIScale.Scale - v3)) then
            UIScale.Scale = v3
        end
    end

    ;(a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(size)
    ;(u7:GetPropertyChangedSignal("AbsoluteSize")):Connect(size)

    u7.Parent = a1
    size()

    return u7
end

function v2(a1) -- Line: 1557; upvalues: u2197 (val)
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Name = "rebinding"
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Color = u2197
    UIStroke.Thickness = 2
    UIStroke.Enabled = false
    UIStroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.ZIndex = 10
    UIStroke.Parent = a1

    return UIStroke
end

function v3() -- Line: 1571; upvalues: u844 (ref), Parent (val), GuiService (val)
    local v1 = u844
    u844 = nil

    if not v1 then
        return
    end

    local button = v1.button

    if Parent.Visible
        and GuiService.SelectedObject == nil
        and button.Parent
        and button:FindFirstAncestorWhichIsA("PlayerGui") then
        GuiService.SelectedObject = button
    end
end

local function startPadRebind(a1, a2, a3) -- Line: 1583; upvalues: u844 (ref), GuiService (val)
    local u3 = {action = a2, button = a3}
    u3.held = {}
    u844 = u3
    GuiService.SelectedObject = nil

    task.delay(
        5,
        function() -- Line: 1587; upvalues: u844 (upval), u3 (val), a1 (val), a2 (val)
            if u844 == u3
                and next(u3.held) == nil
                and a1.rebinding() == a2
                and #a1.sequence(a2) == 0 then
                a1.cancelRebind()
            end
        end
    )
end

local function v58(a1) -- Line: 1594
    local Name = a1.Name
    local v1 = true

    if Name:match("^Button") == nil then
        v1 = Name:match("^DPad") ~= nil
    end

    return v1
end

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 1599; upvalues: u844 (ref)
    local v1 = u844

    if v1 and not a2 then
        local Name = a1.KeyCode.Name
        local v2 = true

        if Name:match("^Button") == nil then
            v2 = Name:match("^DPad") ~= nil
        end

        if v2 then
            v1.held[a1.KeyCode] = true
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1) -- Line: 1607; upvalues: u844 (ref)
    local v1 = u844

    if v1 and v1.held[a1.KeyCode] then
        v1.held[a1.KeyCode] = nil
        local keybindEngine = shared.keybindEngine

        if next(v1.held) == nil
            and keybindEngine
            and keybindEngine.rebinding() == v1.action then
            keybindEngine.confirmRebind()
        end
    end
end)

local function v59()
    -- Line: 1619
    -- upvalues: getSection (val), newRow (val), addRow (val), u1513 (ref), refresh (val), u843 (val)
    -- upvalues: mountKeycaps (val), u2197 (val), startPadRebind (val), LocalPlayer (val), u808 (val), u844 (ref)
    -- upvalues: Parent (val), GuiService (val)
    local paint, v1, v2
    local v3 = getSection("keybinds", "Keybinds")
    local v4 = newRow("keybindsloading", "Loading keybinds...")
    local v5 = addRow(
        v3,
        v4,
        {
            hidden = function() -- Line: 1623; upvalues: u1513 (upval)
                return u1513
            end,
        }
    )

    refresh()

    local keybindEngine = shared.keybindEngine
    local v6 = 0

    while not keybindEngine do
        if not (v6 < 90) then
            break
        end

        task.wait(0.5)

        v6 = v6 + 0.5
        keybindEngine = shared.keybindEngine
    end

    if not keybindEngine then
        v4.setting.Text = "Keybinds unavailable"
        v5.search = "keybinds unavailable keybinds"

        refresh()

        return
    end

    for i, v in ipairs(keybindEngine.categories()) do
        v6 = getSection("keybinds", v)

        for i2, i3 in ipairs(keybindEngine.actions(v)) do
            local u113 = keybindEngine.info(i3)

            if u113 and not u113.hidden then
                v1 = newRow("kb_" .. i3, (tostring(u113.ident or i3)))
                local keybind = v1.change.keybind
                keybind.Visible = true
                local keybind_2 = keybind.keybind
                local sequence = u843

                if sequence then
                    sequence = keybindEngine.sequence

                    if sequence then
                        sequence = mountKeycaps(keybind_2)
                    end
                end

                local UIStroke = Instance.new("UIStroke")
                UIStroke.Name = "rebinding"
                UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                UIStroke.Color = u2197
                UIStroke.Thickness = 2
                UIStroke.Enabled = false
                UIStroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner
                UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
                UIStroke.ZIndex = 10
                UIStroke.Parent = keybind_2
                local u145 = ""

                function paint()
                    -- Line: 1657
                    -- upvalues: keybindEngine (ref), i3 (val), sequence (val), u145 (ref), u843 (upval)
                    -- upvalues: keybind_2 (val), u2197 (upval), UIStroke (val), keybind (val)
                    local v1 = keybindEngine.rebinding() == i3

                    if not sequence then
                        keybind_2.Text = keybindEngine.displayString(i3)
                    else
                        local v2 = keybindEngine.sequence(i3)
                        local v3 = table.create(#v2)

                        for i, v in ipairs(v2) do
                            v3[i] = v.Name
                        end

                        sequence:SetAttribute("seq", (table.concat(v3, ",")))

                        u145 = string.lower(u843.text(v2))
                        keybind_2.Text = if not (#v2 > 0) then
                            v1 and keybindEngine.displayString(i3) or "Not Bound"
                        else
                            ""
                    end

                    keybind_2.TextColor3 = v1 and u2197 or Color3.new(1, 1, 1)
                    UIStroke.Enabled = v1
                    keybind.rebind.Text = if not v1 then
                        if not keybindEngine.hasBinding(i3) then "SET" else "CHANGE"
                    else
                        "APPLY"
                end

                keybind.rebind.MouseButton1Click:Connect(function()
                    -- Line: 1676
                    -- upvalues: keybindEngine (ref), i3 (val), startPadRebind (upval), keybind (val)
                    if keybindEngine.rebinding() == i3 then
                        keybindEngine.confirmRebind()
                        return
                    end

                    keybindEngine.startRebind(i3)

                    if keybindEngine.sequence and keybindEngine.platform() == "console" then
                        startPadRebind(keybindEngine, i3, keybind.rebind)
                    end
                end)

                keybind.reset.MouseButton1Click:Connect(function()
                    -- Line: 1686
                    -- upvalues: keybindEngine (ref), i3 (val)
                    keybindEngine.resetToDefault(i3)
                end)

                keybind.delete.MouseButton1Click:Connect(function()
                    -- Line: 1689
                    -- upvalues: keybindEngine (ref), i3 (val)
                    keybindEngine.deleteKeybind(i3)
                end)

                v2 = addRow(
                    v6,
                    v1,
                    {
                        hidden = function() -- Line: 1694; upvalues: u1513 (upval), u113 (val), LocalPlayer (upval)
                            local v1 = u1513

                            if not v1 then
                                v1 = false

                                if u113.dev == true then
                                    v1 = not (LocalPlayer:GetAttribute("zonky") == true)
                                end
                            end

                            return v1
                        end,
                    }
                )

                function v2.searchExtra() -- Line: 1698; upvalues: keybind_2 (val), u145 (ref)
                    return string.lower((string.gsub(string.gsub(tostring(keybind_2.Text), "<[^>]->", ""), "%*", "")))
                        .. " " .. u145
                end

                u808[i3] = paint

                paint()
            end
        end
    end

    keybindEngine.changed:Connect(function(a1)
        -- Line: 1707
        -- upvalues: u808 (upval), u844 (upval), keybindEngine (ref), Parent (upval), GuiService (upval)
        if not a1 then
            for k, v in pairs(u808) do
                v()
            end
        elseif not u808[a1] then
            for k2, i in pairs(u808) do
                i()
            end
        else
            u808[a1]()
        end

        if u844 and keybindEngine.rebinding() ~= u844.action then
            local v1 = u844
            u844 = nil

            if not v1 then
                return
            end

            local button = v1.button

            if Parent.Visible
                and GuiService.SelectedObject == nil
                and button.Parent
                and button:FindFirstAncestorWhichIsA("PlayerGui") then
                GuiService.SelectedObject = button
            end
        end
    end)

    v4:Destroy()

    for i4, j in ipairs(v3.rows) do
        if j == v5 then
            table.remove(v3.rows, i4)
            break
        end
    end

    refresh()
end

local function applySaved(a1, a2) -- Line: 1730; upvalues: u1681 (val)
    local v1 = u1681[a1]

    if v1 then
        if v1.def.restore ~= false and v1.control and v1.control.setSaved then
            v1.control.setSaved(a2)
            return
        end

        return
    end

    if type(a2) ~= "boolean" and type(a2) ~= "number" then
        return
    end

    v1 = shared[a1]

    if v1 ~= nil and typeof(v1) ~= "Instance" then
        shared[a1] = a2
        return
    end

    v1 = if not string.find(a1, "Particle") then "BoolValue" else "NumberValue"
    local v2 = shared[a1]

    if typeof(v2) ~= "Instance" or not v2:IsA(v1) then
        v2 = Instance.new(v1)
        shared[a1] = v2
    end

    if v1 ~= "BoolValue" then
        v2.Value = tonumber(a2) or (if not a2 then 0 else 1)
        return
    end

    local v3 = true

    if a2 ~= true then
        v3 = a2 == 1
    end

    v2.Value = v3
end

local function restore(a1)
    -- Line: 1760
    -- upvalues: u1683 (val), applySaved (val), Lighting (val), applyTankShadowsTo (val), applyWind (val), refresh (val)
    local err, success_2
    local inventory = a1.inventory
    local miscstuff = false

    if type(inventory) == "table" then
        miscstuff = inventory.miscstuff
    end

    if type(miscstuff) ~= "table" then
        return
    end

    for k, v in pairs(miscstuff) do
        if not u1683[k] then
            success_2, err = pcall(applySaved, k, v)

            if not success_2 then
                warn("[settings] failed to apply '" .. (tostring(k)) .. "':", err)
            end
        end
    end

    local GlobalShadows = shared.GlobalShadows

    if typeof(GlobalShadows) == "Instance" then
        Lighting.GlobalShadows = GlobalShadows.Value
    end

    local v1 = workspace:FindFirstChild("Vehicles")

    if v1 then
        applyTankShadowsTo(v1)
    end

    if shared.refreshMapGraphics then
        pcall(shared.refreshMapGraphics)
    end

    applyWind()
    refresh()
end

v10.OnClientEvent:Connect(function(...) -- Line: 1778; upvalues: restore (val)
    local v1
    local v2 = table.pack(...)
    local n = v2.n

    for i = 1, n do
        v1 = v2[i]

        if type(v1) == "table" and type(v1.inventory) == "table" then
            restore(v1)
            return
        end
    end
end)

task.spawn(function() -- Line: 1789; upvalues: ReplicatedStorage (val), restore (val)
    local GetSettings = ReplicatedStorage:WaitForChild("GetSettings", 30)

    if GetSettings and GetSettings:IsA("RemoteFunction") then
        local success, err = pcall(GetSettings.InvokeServer, GetSettings)

        if success and type(err) == "table" then
            restore({inventory = {miscstuff = err}})
        end
    end
end)

if v11 then
    v11.OnClientEvent:Connect(function(a1, a2) -- Line: 1801; upvalues: u1681 (val)
        local v1 = u1681[a1]

        if v1 and v1.def.kind == "text" and type(a2) == "string" then
            shared[a1] = a2
        end
    end)
end

function v11()
    -- Line: 1809
    -- upvalues: UserInputService (val), GuiService (val), u1513 (ref), opts (val), u1501 (val), main (val), u1515 (ref)
    -- upvalues: selectCategory (val), refresh (val)
    local _shared = shared
    local v1 = false

    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        v1 = not GuiService:IsTenFootInterface() and not shared.kbEn and not shared.mouseEn
    end

    _shared.isMobile = v1
    u1513 = UserInputService.TouchEnabled
        and not UserInputService.KeyboardEnabled and not UserInputService.MouseEnabled
    local keybinds = opts:FindFirstChild("keybinds")

    if keybinds then
        keybinds.Visible = not u1513
    end

    for i, v in ipairs(u1501) do
        v()
    end

    if _G.PLATFORM == nil then
        local Attribute = main:GetAttribute(if not u1513 then "pc" else "mobile")

        if typeof(Attribute) == "UDim2" then
            main.Size = Attribute
        end
    end

    if u1513 and u1515 == "keybinds" then
        selectCategory("main")
        return
    end

    refresh()
end

for i8, i52 in ipairs({"PreferredInput", "TouchEnabled", "KeyboardEnabled", "MouseEnabled"}) do
    (UserInputService:GetPropertyChangedSignal(i52)):Connect(v11)
end

UserInputService.GamepadConnected:Connect(v11)
UserInputService.GamepadDisconnected:Connect(v11)

for i9, i62 in ipairs(opts:GetChildren()) do
    if i62:IsA("ImageButton") then
        i62.MouseButton1Click:Connect(function() -- Line: 1843; upvalues: selectCategory (val), i62 (val)
            selectCategory(i62.Name)
        end)
    end
end

local Parent_2 = opts.Parent
local ScrollBarThickness = opts.ScrollBarThickness

local function v60() -- Line: 1854; upvalues: opts (val), Parent_2 (val), ScrollBarThickness (val)
    local v1 = {}

    for i, v in ipairs(opts:GetChildren()) do
        if v:IsA("ImageButton") and v.Visible then
            table.insert(v1, v)
        end
    end

    local v2 = #v1
    local Offset = Parent_2.Size.X.Offset

    if v2 ~= 0 and not (Offset <= 0) and not (Parent_2.AbsoluteSize.X <= 0) then
        local v3 = Parent_2.AbsoluteSize.X / Offset
        local UIPadding = Parent_2:FindFirstChildOfClass("UIPadding")
        local UIPadding_2 = opts:FindFirstChildOfClass("UIPadding")
        local UIListLayout = opts:FindFirstChildOfClass("UIListLayout")
        local logo = Parent_2:FindFirstChild("logo")
        local v4 = logo
            and logo:IsA("GuiObject") and logo.Visible and logo.Size.Y.Offset + 5
            or 0
        opts.Size = UDim2.new(1, 0, 1, -v4)
        local v5 = Parent_2.AbsoluteSize.Y / v3
        v3 = Offset

        if UIPadding then
            v5 = v5 - (UIPadding.PaddingTop.Offset + UIPadding.PaddingBottom.Offset)
            v3 = v3 - (UIPadding.PaddingLeft.Offset + UIPadding.PaddingRight.Offset)
        end

        local v6 = v5 - v4

        if UIPadding_2 then
            v6 = v6 - (UIPadding_2.PaddingTop.Offset + UIPadding_2.PaddingBottom.Offset)
            v3 = v3 - (UIPadding_2.PaddingLeft.Offset + UIPadding_2.PaddingRight.Offset)
        end

        if v3 <= 0 then
            return
        end

        v5 = math.min(v3, (v6 - (UIListLayout and UIListLayout.Padding.Offset or 0) * (v2 - 1)) / v2)
        v4 = v5 >= 28
        v5 = math.clamp(v5, math.min(28, v3), v3)

        for i2, i3 in ipairs(v1) do
            i3.Size = UDim2.new(v5 / v3, 0, 1, 0)
        end

        opts.ScrollingEnabled = not v4
        opts.ScrollBarThickness = if not v4 then ScrollBarThickness else 0

        if v4 then
            opts.CanvasPosition = Vector2.zero
        end
    end
end

;(Parent_2:GetPropertyChangedSignal("AbsoluteSize")):Connect(v60)

for i10, i72 in ipairs(opts:GetChildren()) do
    if i72:IsA("ImageButton") then
        (i72:GetPropertyChangedSignal("Visible")):Connect(v60)
    end
end

v60()

;(search:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 1909; upvalues: refresh (val), settings (val)
    refresh()

    settings.CanvasPosition = Vector2.zero
end)

v9.MouseButton1Click:Connect(function() -- Line: 1914; upvalues: Parent (val)
    Parent.Visible = false
end)

;(Parent:GetPropertyChangedSignal("Visible")):Connect(function()
    -- Line: 1918
    -- upvalues: Parent (val), u1992 (val), DisplayOrder (val), updateColours (val), applyTagColours (val)
    _G.settingsshowing = Parent.Visible

    if u1992 then
        u1992.DisplayOrder = if not Parent.Visible then DisplayOrder else 6000
    end

    if Parent.Visible then
        task.spawn(updateColours)
        return
    end

    applyTagColours()

    local keybindEngine = shared.keybindEngine

    if keybindEngine then
        keybindEngine.cancelRebind()
    end
end)

_G.settingsshowing = Parent.Visible
v60 = workspace:FindFirstChild("Vehicles")

if v60 then
    v60.ChildAdded:Connect(function(a1)
        -- Line: 1939
        -- upvalues: applyTankShadowsTo (val), applyDecorVisibilityTo (val)
        task.delay(
            2,
            function() -- Line: 1940; upvalues: a1 (val), applyTankShadowsTo (upval), applyDecorVisibilityTo (upval)
                if a1.Parent then
                    applyTankShadowsTo(a1)
                    applyDecorVisibilityTo(a1)
                end
            end
        )
    end)
end

;(LocalPlayer:GetPropertyChangedSignal("Team")):Connect(v22)
;(LocalPlayer:GetAttributeChangedSignal("zonky")):Connect(refresh)
workspace.DescendantAdded:Connect(applyGoofySound)

v22 = LocalPlayer:FindFirstChildOfClass("PlayerGui")

if v22 then
    v22.DescendantAdded:Connect(applyGoofySound)
end

v17()
v20()

v17 = nil

for i11, i82 in ipairs(opts:GetChildren()) do
    if i82:IsA("ImageButton") then
        if v17 == nil or i82.LayoutOrder < v17.LayoutOrder then
            v17 = i82
        end
    end
end

selectCategory(v17 and v17.Name or "main")
v11()
task.spawn(v59)
task.spawn(updateColours)