-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.LightMode
-- Decompile time: 4.72 ms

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
            SpawnGui = true,
            spawn = true,
            customise = true,
            mvp = true,
            dialog = true,
            HelpGui = true,
            Notifications = true,
            Prompts = true,
            Toasts = true,
            LayoutEditorChrome = true,
            shop_new = true,
            Admin = true,
            TransitionGui = "TextLabel",
            gameplay = "top",
            SSG = true,
            GameGui = {
                newsettings = true,
                leaderboard = true,
                Leaderboard = true,
                Leaderboard_ = true,
                LeaderboardButton = true,
                dailyquest = true,
                teamcf = true,
                vkf = true,
                vkf_backup = true,
                Music = true,
                moohonk = true,
                progress = true,
            },
            Other = {
                UnibarLeftFrame = true,
                vkl = true,
                play = true,
                map = true,
                modifiers = true,
                waiting = true,
                summary = true,
                warning = true,
                prompt = true,
            },
        },
        tintSkip = {
            "QConsole",
            "Admin",
            "TopBarApp",
            "shop_new",
            "Team 1",
            "Team 2",
            "Quid",
            "points",
            "TransitionGui",
        },
        overlay = {"TransitionGui"},
        solid = {"bar-tile", "bar-tab", "barRound"},
        skipTags = {"ui-keys", "bar-tabshade"},
    }
)

function shared.refreshLightMode() -- Line: 70; upvalues: LightMode (val)
    LightMode.setIntensity(shared.LightModeIntensity)
    LightMode.set(shared.LightMode == true)
end

function shared.refreshThemeColour() -- Line: 75; upvalues: LightMode (val)
    LightMode.setTheme(shared.ThemeColour)
end

LightMode.setIntensity(shared.LightModeIntensity)
LightMode.set(shared.LightMode == true)
LightMode.setTheme(shared.ThemeColour)

task.spawn(function() -- Line: 84; upvalues: ReplicatedStorage (val), LightMode (val), u16 (val)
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