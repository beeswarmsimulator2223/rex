-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["LightMode.local 2"]
-- Decompile time: 2.31 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LightMode = require(ReplicatedStorage:WaitForChild("LightMode"))
local u16 = {}
u16.keyface = Color3.fromRGB(46, 46, 48)
u16.keyheld = Color3.fromRGB(70, 70, 73)
u16.keycapbase = Color3.fromRGB(14, 14, 16)
u16.keycapink = Color3.fromRGB(244, 244, 244)
u16.keyplus = Color3.fromRGB(105, 105, 105)
u16.keyflat = Color3.fromRGB(46, 46, 48)
u16.keyflatink = Color3.fromRGB(244, 244, 244)
u16.faint = Color3.fromRGB(185, 189, 196)

LightMode.start(
    Players.LocalPlayer:WaitForChild("PlayerGui"),
    {
        roots = {
            Garage = true,
            TopBar = true,
            dealer = true,
            Dealership = true,
            PlayerInfo = true,
            shop_new = true,
            Admin = true,
            dailyrewards = true,
            changelogs = true,
            HelpGui = true,
            GameplayAgreement = true,
            SurveyGui = true,
            prompt_main = true,
            Notifications = true,
            Prompts = true,
            Tutorial = true,
            GarageTutorial = true,
            loadout = true,
            SlotTransfer = true,
            LayoutEditorPrompt = true,
            LayoutEditorConfirm = true,
            LayoutEditorChrome = true,
            Toasts = true,
            testdrive = "newsettings",
            SSG = true,
        },
        skip = {"ViewServerButton", "ViewServerButtonBG"},
        tintSkip = {
            "QConsole",
            "Admin",
            "TopBarApp",
            "shop_new",
            "Team 1",
            "Team 2",
            "Quid",
            "points",
            "pve/basic",
        },
        solid = {"bar-tile", "bar-tab", "barRound"},
        skipTags = {"ui-keys", "bar-tabshade"},
    }
)

function shared.refreshLightMode() -- Line: 55; upvalues: LightMode (val)
    LightMode.setIntensity(shared.GarageLightModeIntensity)
    LightMode.set(shared.GarageLightMode == true)
end

function shared.refreshThemeColour() -- Line: 60; upvalues: LightMode (val)
    LightMode.setTheme(shared.ThemeColour)
end

LightMode.setIntensity(shared.GarageLightModeIntensity)
LightMode.set(shared.GarageLightMode == true)
LightMode.setTheme(shared.ThemeColour)

task.spawn(function() -- Line: 69; upvalues: ReplicatedStorage (val), LightMode (val), u16 (val)
    local gui = ReplicatedStorage:WaitForChild("gui", 30)
    local bar = gui and gui:WaitForChild("bar", 30)
    local style = bar and bar:WaitForChild("style", 30)

    if style then
        LightMode.token(style, "themefade")
    end

    local house = gui and gui:WaitForChild("house", 30)

    if house then
        for i, j in u16 do
            LightMode.token(house, i, j)
        end
    end
end)