-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageConcept.Play
-- Decompile time: 166.29 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalizationService = game:GetService("LocalizationService")
local Theme = require(script.Parent.Theme)
local Ui = require(script.Parent.Ui)
local Bridge = require(script.Parent.Bridge)
local Popup = require(script.Parent.Popup)
local ModuleBanPicker = require(ReplicatedStorage:WaitForChild("ModuleBanPicker"))
local u46 = {}
u46.__index = u46
local u47 = {}
local v1 = {
    key = "basic",
    name = "Basic",
    challenge = "Challenge1",
    image = "rbxassetid://13065797927",
    crates = 4,
    color = Color3.fromRGB(226, 235, 255),
}
local v2 = {
    key = "intermediate",
    name = "Intermediate",
    challenge = "Challenge2",
    image = "rbxassetid://87303280338003",
    crates = 8,
    level = 20,
    color = Color3.fromRGB(255, 239, 174),
}
local v3 = {
    key = "insane",
    name = "Insane",
    challenge = "Challenge3",
    image = "rbxassetid://15234638432",
    crates = 11,
    level = 50,
    color = Color3.fromRGB(255, 194, 194),
}
u47[1] = v1
u47[2] = v2
u47[3] = v3
local u66 = {}

for i, v in ipairs(u47) do
    u66[v.name] = v
end

local u79 = {
    "King Of The Hill",
    "Capture The Flag",
    "Kill Confirmed",
    "Domination",
    "Battle",
    "Skirmish",
    "MVP",
    "Team Deathmatch",
}
local u88 = {"600", "1200", "1800", "3600", "7200"}
local u94 = {"Any", "Future", "Contemporary", "Cold War", "WWII", "Interwar", "WWI"}
local u102 = {TDM = "Team Deathmatch"}
local u107 = Color3.fromRGB(85, 204, 240)
local u112 = Color3.fromRGB(205, 164, 108)
local LocalPlayer = Players.LocalPlayer

local function metrics(a1) -- Line: 39
    if a1 then
        return {
            compact = true,
            headerH = 40,
            pad = 8,
            topRowH = 34,
            rowH = 52,
            imageW = 84,
            btnH = 34,
            gap = 6,
            titleSize = 13,
            subSize = 11,
            fieldH = 36,
        }
    end

    return {
        compact = false,
        headerH = 60,
        pad = 24,
        topRowH = 44,
        rowH = 72,
        imageW = 128,
        btnH = 44,
        gap = 8,
        titleSize = 15,
        subSize = 12,
        fieldH = 42,
    }
end

local u116 = {}

local function load(a1, a2) -- Line: 71; upvalues: u116 (val)
    if u116[a1] == nil then
        local success, err = pcall(a2)
        u116[a1] = success and err or false
    end

    return u116[a1] or nil
end

local function mapImages() -- Line: 79; upvalues: ReplicatedStorage (val), u116 (val)
    if u116.map_imgs == nil then
        local success, err = pcall(function() -- Line: 80; upvalues: ReplicatedStorage (upval)
            return require(ReplicatedStorage:WaitForChild("map_imgs", 5))
        end)
        u116.map_imgs = success and err or false
    end

    return u116.map_imgs or nil or {}
end

local function regions() -- Line: 85; upvalues: ReplicatedStorage (val), u116 (val)
    if u116.regions == nil then
        local success, err = pcall(function() -- Line: 86; upvalues: ReplicatedStorage (upval)
            return require(ReplicatedStorage:WaitForChild("RegionsMS", 5)).getRegions()
        end)
        u116.regions = success and err or false
    end

    return u116.regions or nil or {}
end

local function playerLimits() -- Line: 91; upvalues: ReplicatedStorage (val), u116 (val)
    if u116.plr_limits == nil then
        local success, err = pcall(function() -- Line: 92; upvalues: ReplicatedStorage (upval)
            return require(ReplicatedStorage:WaitForChild("plr_limits", 5))
        end)
        u116.plr_limits = success and err or false
    end

    return u116.plr_limits or nil or {}
end

local function mapsModule() -- Line: 97; upvalues: Bridge (val), u116 (val)
    if u116.maps == nil then
        local success, err = pcall(function() -- Line: 98; upvalues: Bridge (upval)
            return require((((Bridge.gui:WaitForChild("Garage")):WaitForChild("play")):WaitForChild("play_handler")):WaitForChild("Maps", 5))
        end)
        u116.maps = success and err or false
    end

    return u116.maps or nil or {}
end

local function mapImage(a1) -- Line: 103; upvalues: ReplicatedStorage (val), u116 (val)
    if u116.map_imgs == nil then
        local success, err = pcall(function() -- Line: 80; upvalues: ReplicatedStorage (upval)
            return require(ReplicatedStorage:WaitForChild("map_imgs", 5))
        end)
        u116.map_imgs = success and err or false
    end

    local v1 = u116.map_imgs or nil or {}
    local v2 = false

    if type(a1) == "string" then
        v2 = v1[a1]
    end

    if type(v2) == "string" and #v2 > 0 then
        return v2
    end

    local other = v1.other

    return not (type(other) ~= "string") and other or ""
end

local function mapName(a1) -- Line: 113
    if type(a1) ~= "table" then
        return nil
    end

    if type(a1.activeMap) == "string" and #a1.activeMap > 0 then
        return a1.activeMap
    end

    if type(a1.map) == "string" and #a1.map > 0 then
        return a1.map
    end

    return nil
end

local function regionText(a1) -- Line: 126; upvalues: ReplicatedStorage (val), u116 (val)
    if u116.regions == nil then
        local success, err = pcall(function() -- Line: 86; upvalues: ReplicatedStorage (upval)
            return require(ReplicatedStorage:WaitForChild("RegionsMS", 5)).getRegions()
        end)
        u116.regions = success and err or false
    end

    local v1 = u116.regions or nil or {}

    if typeof(a1) ~= "table" then
        if typeof(a1) == "string" and #a1 > 0 and a1 ~= "Waiting..." then
            local v2 = v1[a1]
            return v2 and v2.Emoji or a1
        end

        return "Starting up"
    end

    local countryCode = a1.countryCode and v1[a1.countryCode]
    local Emoji = countryCode and countryCode.Emoji or tostring(a1.countryCode or "")

    return (((Emoji .. " " .. tostring(a1.regionName or "")):gsub("^%s+", "")):gsub("%s+$", ""))
end

local function countryCode(a1) -- Line: 141
    local country = a1 and a1.country

    if typeof(country) == "table" then
        return country.countryCode and string.upper((tostring(country.countryCode))) or nil
    end

    if typeof(country) == "string" and #country > 0 then
        return string.upper(country)
    end

    return nil
end

local function uptimeText(a1) -- Line: 151
    local v1 = math.floor((math.floor((tonumber(a1)) or 0)) / 60)
    local v2 = math.floor(v1 / 60)
    v1 = v1 - v2 * 60

    if v2 > 0 then
        return string.format("%dh %02dm", v2, v1)
    end

    return string.format("%dm", v1)
end

local function shortId(a1) -- Line: 162
    local v1 = tostring(a1 or "")
    return #v1 > 0 and v1:sub(1, 8) or ""
end

local function sep() -- Line: 167; upvalues: Ui (val), Theme (val)
    return "  <font color=\"" .. (Ui.hex(Theme.lineHeavy)) .. "\">/</font>  "
end

local function colored(a1, a2) -- Line: 171; upvalues: Ui (val)
    return "<font color=\"" .. (Ui.hex(a2)) .. "\">" .. a1 .. "</font>"
end

local function escape(a1) -- Line: 175
    return (((tostring(a1 or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"))
end

local function bansLabel(a1) -- Line: 180
    local v1 = tonumber(a1) or 0

    if v1 <= 0 then
        return nil
    end

    if v1 == 1 then
        return "1 module banned"
    end

    return v1 .. " modules banned"
end

local function timerLabel(a1) -- Line: 188
    local v1 = tonumber(a1) or 0

    if v1 >= 3600 then
        return (tostring((math.floor(v1 / 3600)))) .. "h"
    end

    return (tostring((math.floor(v1 / 60)))) .. "m"
end

local function selectorOptions(a1) -- Line: 196
    local Selector = a1 and a1:FindFirstChild("Selector")
    local UIPageLayout = Selector and Selector:FindFirstChildOfClass("UIPageLayout")

    if not UIPageLayout then
        return nil, nil
    end

    local v1 = {}

    for i, v in ipairs(Selector:GetChildren()) do
        if v:IsA("GuiObject") then
            table.insert(v1, v)
        end
    end

    if UIPageLayout.SortOrder ~= Enum.SortOrder.Name then
        table.sort(
            v1,
            function(a1, a2) -- Line: 213
                if a1.LayoutOrder == a2.LayoutOrder then
                    return a1.Name < a2.Name
                end

                return a1.LayoutOrder < a2.LayoutOrder
            end
        )
    else
        table.sort(
            v1,
            function(a1, a2) -- Line: 209
                return a1.Name < a2.Name
            end
        )
    end

    local v2 = {}

    for i2, i3 in ipairs(v1) do
        table.insert(v2, i3.Name)
    end

    if #v2 == 0 then
        return nil, nil
    end

    local CurrentPage = UIPageLayout.CurrentPage and UIPageLayout.CurrentPage.Name

    return v2, CurrentPage
end

local function legacySettings() -- Line: 231; upvalues: Bridge (val)
    local success, err = pcall(function() -- Line: 232; upvalues: Bridge (upval)
        return Bridge.gui.Garage.play.create.settings
    end)
    return success and err or nil
end

local function playSound(a1) -- Line: 238; upvalues: ReplicatedStorage (val)
    local Sounds = ReplicatedStorage:FindFirstChild("Sounds")
    local v1 = Sounds and Sounds:FindFirstChild(a1)

    if v1 and v1:IsA("Sound") then
        v1:Play()
    end
end

local function myTier() -- Line: 246; upvalues: Bridge (val)
    return tonumber(Bridge.state.tier) or tonumber(_G.lasttier110) or 1
end

local function myLevel() -- Line: 250; upvalues: Bridge (val)
    return tonumber(shared.level) or tonumber(Bridge.state.level) or 0
end

local function isFull(a1, a2) -- Line: 254
    if not a1 then
        return false
    end

    return (if a2 == "custom" then
        tonumber(a1.maxPlayers) or 50
    else
        a2 == "pve" and tonumber(a1.plrlimit) or 16)
        <= (tonumber(a1.numplayers) or 0)
end

local function bypass() -- Line: 269; upvalues: LocalPlayer (val)
    if LocalPlayer:GetAttribute("zonky") then
        return true
    end

    return false
end

local function sampleData() -- Line: 273; upvalues: Bridge (val)
    local v1 = {}
    local v2 = {}
    local v3 = {serverid = "pub-aaaa1111", numplayers = 4, upTime = 320, activeMap = "Red Desert"}
    local v4 = tonumber(Bridge.state.tier) or tonumber(_G.lasttier110) or 1
    v3.tier15 = v4
    v3.country = {countryCode = "US", regionName = "Virginia"}
    v4 = {serverid = "pub-bbbb2222", numplayers = 12, upTime = 5400, activeMap = "Arctic Sea"}
    local v5 = tonumber(Bridge.state.tier) or tonumber(_G.lasttier110) or 1
    v4.tier15 = v5
    v4.country = {countryCode = "GB", regionName = "England"}
    v5 = {serverid = "pub-cccc3333", numplayers = 16, upTime = 22000, activeMap = "Fields of Ae"}
    local v6 = tonumber(Bridge.state.tier) or tonumber(_G.lasttier110) or 1
    v5.tier15 = v6
    v5.country = {countryCode = "DE", regionName = "Hesse"}
    v2[1] = v3
    v2[2] = v4
    v2[3] = v5
    v1.public = v2
    v1.custom = {
        {
            serverid = "cus-dddd4444",
            numplayers = 6,
            maxPlayers = 20,
            upTime = 900,
            map = "Karelia",
            gamemode = "Domination",
            damage = "On",
            owner = "builderman",
            ownerDisplayName = "Builder",
            maxTier = 8,
            desc = "Friendly scrims, no camping",
            country = {countryCode = "US", regionName = "Texas"},
        },
        {
            serverid = "cus-eeee5555",
            numplayers = 2,
            maxPlayers = 50,
            upTime = 120,
            map = "The Square",
            gamemode = "King Of The Hill",
            damage = "Off",
            owner = "tankfan",
            ownerDisplayName = "Tank Fan",
            password = "x",
            maxEra = "Cold War",
            country = {countryCode = "AU", regionName = "Sydney"},
        },
    }
    v1.friendsCustom = {}
    v1.friendsPublic = {
        {
            1,
            "builderman",
            "Builder",
            "pub-aaaa1111",
            tonumber(Bridge.state.tier) or tonumber(_G.lasttier110) or 1,
            {countryCode = "US", regionName = "Virginia"},
        },
    }
    v2 = {}
    v3 = {
        serverid = "pve-ffff6666",
        numplayers = 2,
        plrlimit = 6,
        challenge = "Intermediate",
        creator = {"tankfan", "Tank Fan"},
    }
    v4 = tonumber(Bridge.state.tier) or tonumber(_G.lasttier110) or 1
    v3.servertier = v4
    v4 = tonumber(Bridge.state.tier) or tonumber(_G.lasttier110) or 1
    v3.plr_tier_min_req = v4
    v2[1] = v3
    v1.pve = v2

    return v1
end

function u46.new(a1, a2, a3)
    -- Line: 294
    -- upvalues: u46 (val), metrics (val), Ui (val), Bridge (val), LocalizationService (val), LocalPlayer (val)
    -- upvalues: ReplicatedStorage (val)
    local u6 = setmetatable(
        {},
        u46
    )
    u6.stage = a1
    u6.dialog = a2
    u6.handlers = a3
    u6.M = metrics(a1.compact)
    u6.maid = Ui.maid()
    u6.isOpen = false
    u6.visible = true
    u6.tab = "public"
    u6.customView = "list"
    u6.pveView = "challenges"
    u6.pending = false
    u6.pendingToken = 0
    u6.createLocked = false
    u6.createToken = 0
    u6.customSent = false
    u6.rewards = {}
    u6.rewardFetching = {}
    u6.form = nil
    u6.joinTarget = nil
    u6.country = nil

    u6:build()

    u6.maid:give(
        (Bridge.changed:Connect(function(a1) -- Line: 318; upvalues: u6 (val)
            if a1 == "servers" or a1 == "pve" or a1 == "tier" then
                if u6.isOpen then
                    u6:refresh()
                end
            elseif a1 == "wallet" and u6.isOpen then
                u6:refresh()
            end
        end))
    )

    task.spawn(function() -- Line: 326; upvalues: LocalizationService (upval), LocalPlayer (upval), u6 (val)
        local success, err = pcall(function() -- Line: 327; upvalues: LocalizationService (upval), LocalPlayer (upval)
            return LocalizationService:GetCountryRegionForPlayerAsync(LocalPlayer)
        end)

        if success and type(err) == "string" and #err > 0 then
            u6.country = string.upper(err)
        end
    end)

    task.spawn(function() -- Line: 335; upvalues: ReplicatedStorage (upval), u6 (val)
        local JoinServer = ReplicatedStorage:WaitForChild("JoinServer", 30)

        if JoinServer then
            u6.maid:give(
                (JoinServer.OnClientEvent:Connect(function(a1) -- Line: 338; upvalues: u6 (upval)
                    u6:onJoinStatus(a1)
                end))
            )
        end
    end)

    task.spawn(function() -- Line: 343; upvalues: ReplicatedStorage (upval), u6 (val)
        local JoinFailed = ReplicatedStorage:WaitForChild("JoinFailed", 30)

        if JoinFailed then
            u6.maid:give(
                (JoinFailed.OnClientEvent:Connect(function(a1) -- Line: 346; upvalues: u6 (upval)
                    u6:endPending()

                    if u6.joinTarget and u6.dialog:isOpen() then
                        u6.dialog:showError((tostring(a1 or "Could not join that server")))
                    end
                end))
            )
        end
    end)

    task.spawn(function() -- Line: 354; upvalues: ReplicatedStorage (upval), u6 (val)
        local BattleButton = ReplicatedStorage:WaitForChild("BattleButton", 30)

        if BattleButton then
            u6.maid:give(
                (BattleButton.OnClientEvent:Connect(function(a1) -- Line: 357; upvalues: u6 (upval)
                    if a1 then
                        u6:creatingProgress()
                    end
                end))
            )
        end
    end)

    return u6
end

function u46:build() -- Line: 367; upvalues: Ui (val), Theme (val), LocalPlayer (val), Popup (val)
    local button_2, text_8, v1, v2, v3
    local M = self.M
    local compact = M.compact
    local v4 = Ui.frame({
        Name = "Play",
        Visible = false,
        ZIndex = 10,
        Active = true,
        BackgroundColor3 = Theme.dim,
        BackgroundTransparency = if not compact then 0.45 else 0.25,
        Size = UDim2.fromScale(1, 1),
        Parent = self.stage.root,
    })
    self.root = v4
    local v5 = Ui.frame({BackgroundColor3 = Color3.fromRGB(13, 13, 13), Parent = v4})

    Ui.stroke(v5, Color3.fromRGB(46, 46, 46), 1)

    self.panel = v5
    self:layout()

    self.maid:give(
        ((self.stage.root:GetPropertyChangedSignal("Size")):Connect(function() -- Line: 389; upvalues: self (val)
            self:layout()
        end))
    )

    local v6 = Ui.frame({BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, M.headerH), Parent = v5})
    Ui.frame({
        BackgroundColor3 = Theme.line,
        Position = UDim2.new(0, 0, 1, -1),
        Size = UDim2.new(1, 0, 0, 1),
        Parent = v6,
    })

    local v7 = Ui.frame({
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.X,
        Position = UDim2.fromOffset(if not compact then 24 else 12, 0),
        Size = UDim2.fromOffset(0, M.headerH),
        Parent = v6,
    })
    Ui.list(v7, Enum.FillDirection.Horizontal, if not compact then 14 else 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    Ui.text({
        RichText = true,
        LayoutOrder = 1,
        Text = Ui.headingText("PLAY"),
        TextSize = if not compact then 22 else 18,
        FontFace = Theme.heavy,
        AutomaticSize = Enum.AutomaticSize.X,
        TextTruncate = Enum.TextTruncate.None,
        Size = UDim2.fromOffset(0, M.headerH),
        Parent = v7,
    })

    self.tierLabel = Ui.text({
        Text = "",
        LayoutOrder = 2,
        TextSize = if not compact then 13 else 11,
        TextColor3 = Theme.textMute,
        AutomaticSize = Enum.AutomaticSize.X,
        TextTruncate = Enum.TextTruncate.None,
        Size = UDim2.fromOffset(0, M.headerH),
        Parent = v7,
    })
    v7 = Ui.button({
        BackgroundColor3 = Color3.fromRGB(26, 26, 26),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, if not compact then -8 else -4, 0.5, 0),
        Size = UDim2.fromOffset(if not compact then 44 else 40, if not compact then 44 else 34),
        Parent = v6,
    })

    Ui.text({
        Text = "X",
        TextSize = if not compact then 16 else 14,
        FontFace = Theme.heavy,
        TextXAlignment = Enum.TextXAlignment.Center,
        Size = UDim2.fromScale(1, 1),
        Parent = v7,
    })

    self.maid:give(
        (v7.Activated:Connect(function() -- Line: 440; upvalues: self (val)
            self:close()
        end))
    )

    self.status = Ui.text({
        Text = "",
        TextSize = if not compact then 12 else 11,
        FontFace = Theme.heavy,
        TextColor3 = Theme.accent,
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, if not compact then -64 else -52, 0, 0),
        Size = UDim2.fromOffset(if not compact then 240 else 120, M.headerH),
        Parent = v6,
    })
    v7 = {}
    local v8 = {"pve", if not compact then "PvE Challenges" else "PvE"}
    v7[1] = {"public", if not compact then "Public Servers" else "Public"}
    v7[2] = {"custom", if not compact then "Custom Servers" else "Custom"}
    v7[3] = v8
    v7[4] = {"friends", if not compact then "Join Friends" else "Friends"}
    self.tabs = {}
    local frame_6 = Ui.frame
    local v9 = {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, M.headerH),
        Size = UDim2.new(1, 0, 1, -M.headerH),
        Parent = v5,
    }
    local v10 = frame_6(v9)

    if not compact then
        v5 = Ui.frame({BackgroundTransparency = 1, Size = UDim2.new(0, 272, 1, 0), Parent = v10})
        Ui.frame({
            BackgroundColor3 = Theme.line,
            Position = UDim2.fromOffset(271, 0),
            Size = UDim2.new(0, 1, 1, 0),
            Parent = v10,
        })

        Ui.pad(v5, 16, 20, 17, 20)
        Ui.list(v5, Enum.FillDirection.Vertical, 6)

        Ui.list(
            Ui.frame({
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Parent = v5,
            }),
            Enum.FillDirection.Vertical,
            6
        )

        Ui.frame({
            LayoutOrder = 2,
            BackgroundColor3 = Theme.line,
            Size = UDim2.new(1, 0, 0, 1),
            Parent = v5,
        })

        Ui.text({
            RichText = true,
            TextSize = 11,
            LayoutOrder = 3,
            Text = Ui.headingText("PARTY"),
            FontFace = Theme.heavy,
            TextColor3 = Theme.textDim,
            Size = UDim2.new(1, 0, 0, 26),
            Parent = v5,
        })

        v8 = Ui.frame({
            LayoutOrder = 4,
            BackgroundColor3 = Color3.fromRGB(20, 20, 20),
            Size = UDim2.new(1, 0, 0, 44),
            Parent = v5,
        })
        Ui.stroke(v8, Theme.line, 1)

        Ui.stroke(
            Ui.image({
                BackgroundTransparency = 0,
                Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=150&h=150",
                BackgroundColor3 = Color3.fromRGB(35, 39, 51),
                Position = UDim2.fromOffset(10, 8),
                Size = UDim2.fromOffset(28, 28),
                ScaleType = Enum.ScaleType.Crop,
                Parent = v8,
            }),
            Theme.lineHeavy,
            1
        )

        local text_6 = Ui.text
        local v11 = {TextSize = 13}
        local DisplayName = not (LocalPlayer.DisplayName == "") and LocalPlayer.DisplayName
            or LocalPlayer.Name
        v11.Text = DisplayName
        v11.Position = UDim2.fromOffset(48, 0)
        v11.Size = UDim2.new(1, -110, 1, 0)
        v11.Parent = v8

        text_6(v11)

        v5 = Ui.text({
            Text = "YOU",
            TextSize = 10,
            BackgroundTransparency = 0,
            FontFace = Theme.heavy,
            TextColor3 = Theme.ink,
            BackgroundColor3 = Theme.accent,
            TextXAlignment = Enum.TextXAlignment.Center,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -10, 0.5, 0),
            Size = UDim2.fromOffset(38, 18),
            Parent = v8,
        })
        v5.TextTruncate = Enum.TextTruncate.None
    else
        Ui.list(
            Ui.frame({
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0.5, 0, 0, 3),
                Size = UDim2.fromOffset(396, M.headerH - 6),
                Parent = v6,
            }),
            Enum.FillDirection.Horizontal,
            4,
            Enum.HorizontalAlignment.Center,
            Enum.VerticalAlignment.Center
        )

        self.status.Visible = false
    end

    for i, v in ipairs(v7) do
        button_2 = Ui.button
        v2 = {Text = "", BackgroundColor3 = Color3.fromRGB(20, 20, 20)}
        v3 = compact and UDim2.fromOffset(96, M.headerH - 6) or UDim2.new(1, 0, 0, 48)
        v2.Size = v3
        v2.LayoutOrder = i
        v2.Parent = v9
        v6 = button_2(v2)
        v1 = Ui.stroke(v6, Theme.line, 1)
        text_8 = Ui.text
        v3 = {Text = v[2]}
        v3.TextSize = if not compact then 13 else 12
        v3.FontFace = Theme.heavy
        v3.TextColor3 = Theme.textDim
        v3.TextXAlignment = compact and Enum.TextXAlignment.Center
            or Enum.TextXAlignment.Left
        v3.Position = UDim2.fromOffset(if not compact then 14 else 0, 0)
        v3.Size = UDim2.new(1, if not compact then -40 else 0, 1, 0)
        v3.Parent = v6
        v2 = text_8(v3)
        v3 = Ui.slashes({
            TextSize = 14,
            Visible = false,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -12, 0, 0),
            Parent = v6,
        })
        self.tabs[v[1]] = {button = v6, stroke = v1, label = v2, slashes = v3}

        self.maid:give(
            (v6.Activated:Connect(function() -- Line: 548; upvalues: self (val), v (val)
                self:setTab(v[1])
            end))
        )
    end

    v9 = Ui.frame({
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(if not compact then 272 else 0, 0),
        Size = UDim2.new(1, if not compact then -272 else 0, 1, 0),
        Parent = v10,
    })
    Ui.pad(v9, M.pad, if not compact then 20 else 8, M.pad, if not compact then 24 else 8)

    self.content = v9
    self.pages = {}

    self:buildPublic()
    self:buildCustom()
    self:buildPve()
    self:buildFriends()

    self.popup = Popup.new(self.stage, v4, 30)
end

function u46:layout() -- Line: 571
    local Size = self.stage.root.Size
    local Offset = Size.X.Offset
    local Offset_2 = Size.Y.Offset
    local M = self.M
    local topHeight = self.stage.topHeight or (if not M.compact then 56 else 44)
    local v1 = topHeight + (if not M.compact then 32 else 6)
    local v2 = if not M.compact then
        math.max(16, (math.floor((Offset - 1360) / 2)))
    else
        4
    local v3 = if not M.compact then 36 else 4
    self.panel.Position = UDim2.fromOffset(v2, v1)
    self.panel.Size = UDim2.fromOffset(math.max(0, Offset - v2 * 2), (math.max(0, Offset_2 - v1 - v3)))
end

function u46:page(a2) -- Line: 583; upvalues: Ui (val)
    local v1 = Ui.frame({
        BackgroundTransparency = 1,
        Visible = false,
        Name = a2,
        Size = UDim2.fromScale(1, 1),
        Parent = self.content,
    })
    self.pages[a2] = v1

    return v1
end

function u46:topRow(a2, a3) -- Line: 589; upvalues: Ui (val), Theme (val)
    local M = self.M
    local v1 = Ui.frame({BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, M.topRowH), Parent = a2})
    local v2 = Ui.frame({
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, M.topRowH),
        Parent = v1,
    })

    Ui.list(v2, Enum.FillDirection.Horizontal, 12, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    local v3 = Ui.text({
        RichText = true,
        LayoutOrder = 1,
        Text = Ui.headingText(a3),
        TextSize = if not M.compact then 13 else 12,
        FontFace = Theme.heavy,
        AutomaticSize = Enum.AutomaticSize.X,
        TextTruncate = Enum.TextTruncate.None,
        Size = UDim2.fromOffset(0, M.topRowH),
        Parent = v2,
    })
    local v4 = Ui.text({
        Text = "",
        LayoutOrder = 2,
        TextSize = if not M.compact then 12 else 11,
        TextColor3 = Theme.textMute,
        AutomaticSize = Enum.AutomaticSize.X,
        TextTruncate = Enum.TextTruncate.None,
        Size = UDim2.fromOffset(0, M.topRowH),
        Parent = v2,
    })
    v2 = Ui.frame({
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, M.topRowH),
        Parent = v1,
    })

    Ui.list(v2, Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)

    return v1, v3, v4, v2
end

function u46:actionButton(a2, a3, a4, a5) -- Line: 627; upvalues: Ui (val), Theme (val)
    local M = self.M
    local button = Ui.button
    local v1 = {Text = a3}
    v1.TextSize = if not M.compact then 12 else 11
    v1.FontFace = Theme.heavy
    local ink = a4 and Theme.ink or Theme.text
    v1.TextColor3 = ink
    local accent = a4 and Theme.accent or Color3.fromRGB(20, 20, 20)
    v1.BackgroundColor3 = accent
    v1.AutomaticSize = Enum.AutomaticSize.X
    v1.Size = UDim2.fromOffset(0, M.topRowH)
    v1.LayoutOrder = a5 or 1
    v1.Parent = a2
    local v2 = button(v1, a4 and Color3.fromRGB(205, 216, 255) or nil)

    Ui.pad(v2, if not M.compact then 16 else 12, 0, if not M.compact then 16 else 12, 0)

    if not a4 then
        Ui.stroke(v2, Theme.lineStrong, 1)
    end

    return v2
end

function u46:scroller(a2, a3) -- Line: 647; upvalues: Ui (val), Theme (val)
    local M = self.M
    local v1 = Ui.new(
        "ScrollingFrame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 4,
            Position = UDim2.fromOffset(0, a3),
            Size = UDim2.new(1, 0, 1, -a3),
            CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarImageColor3 = Theme.lineHeavy,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            Parent = a2,
        }
    )

    Ui.list(v1, Enum.FillDirection.Vertical, M.gap)
    Ui.pad(v1, 0, 0, 10, 4)

    return v1
end

function u46:emptyLabel(a2, a3) -- Line: 666; upvalues: Ui (val), Theme (val)
    return Ui.text({
        Text = "",
        TextWrapped = true,
        Visible = false,
        TextSize = if not self.M.compact then 14 else 12,
        TextColor3 = Theme.textMute,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextTruncate = Enum.TextTruncate.None,
        Position = UDim2.fromOffset(0, a3 + 24),
        Size = UDim2.new(1, 0, 0, 40),
        Parent = a2,
    })
end

function u46:row(a2, a3) -- Line: 681; upvalues: Ui (val), Theme (val)
    local v1
    local M = self.M
    local compact = M.compact
    local v2 = Ui.frame({
        BackgroundColor3 = Color3.fromRGB(20, 20, 20),
        Size = UDim2.new(1, 0, 0, M.rowH),
        LayoutOrder = a3.order or 0,
        Parent = a2,
    })

    Ui.stroke(v2, Theme.line, 1)

    local rowH = a3.square and M.rowH or M.imageW
    local image = Ui.image
    local v3 = {BackgroundTransparency = 0, Image = a3.image or ""}
    local imageColor = a3.imageColor or Color3.new(1, 1, 1)
    v3.ImageColor3 = imageColor
    v3.BackgroundColor3 = Color3.fromRGB(26, 30, 26)
    v3.ScaleType = Enum.ScaleType.Crop
    v3.Size = UDim2.fromOffset(rowH, M.rowH)
    v3.Parent = v2
    local v4 = image(v3)

    if a3.accent then
        Ui.frame({BackgroundColor3 = a3.accent, Size = UDim2.new(0, 3, 1, 0), Parent = v4})
    end

    v4 = rowH + (if not compact then 16 else 10)
    v3 = if not a3.players then 0 else if not compact then 84 else 58
    local v5 = v4 + (if not compact then 108 else 76) + v3
    local v6 = -(v5 + (if not compact then 28 else 16))

    Ui.text({
        RichText = true,
        Text = a3.title or "",
        TextSize = M.titleSize,
        FontFace = Theme.heavy,
        Position = UDim2.fromOffset(v4, if not compact then 13 else 7),
        Size = UDim2.new(1, v6, 0, if not compact then 20 else 18),
        Parent = v2,
    })

    local text_2 = Ui.text
    v5 = {
        RichText = true,
        Text = a3.sub or "",
        TextSize = M.subSize,
        TextColor3 = Theme.textMute,
        Position = UDim2.fromOffset(v4, if not compact then 39 else 28),
        Size = UDim2.new(1, v6, 0, if not compact then 18 else 16),
        Parent = v2,
    }

    text_2(v5)

    if a3.players then
        v6 = Ui.frame({
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -(v1 + (if not compact then 24 else 14)), 0, 0),
            Size = UDim2.new(0, v3, 1, 0),
            Parent = v2,
        })
        local text_3 = Ui.text
        v5 = {Text = a3.players}
        v5.TextSize = if not compact then 17 else 14
        v5.FontFace = Theme.number
        local due = a3.full and Theme.due or Theme.text
        v5.TextColor3 = due
        v5.TextXAlignment = Enum.TextXAlignment.Right
        v5.Position = UDim2.fromOffset(0, if not compact then 14 else 8)
        v5.Size = UDim2.new(1, 0, 0, if not compact then 22 else 18)
        v5.Parent = v6

        text_3(v5)

        Ui.text({
            Text = "PLAYERS",
            TextSize = 9,
            FontFace = Theme.heavy,
            TextColor3 = Theme.textMute,
            TextXAlignment = Enum.TextXAlignment.Right,
            Position = UDim2.fromOffset(0, if not compact then 38 else 28),
            Size = UDim2.new(1, 0, 0, 12),
            Parent = v6,
        })
    end

    v3 = a3.enabled ~= false
    local button = Ui.button
    v5 = {}
    v5.Text = a3.action or "JOIN"
    v5.TextSize = if not compact then 13 else 12
    v5.FontFace = Theme.heavy
    local ink = v3 and Theme.ink or Theme.textMute
    v5.TextColor3 = ink
    local accent = v3 and Theme.accent or Color3.fromRGB(28, 28, 28)
    v5.BackgroundColor3 = accent
    v5.AnchorPoint = Vector2.new(1, 0.5)
    v5.Position = UDim2.new(1, if not compact then -14 else -8, 0.5, 0)
    v5.Size = UDim2.fromOffset(v1, if not compact then 44 else 36)
    v5.Parent = v2
    v4 = button(v5, v3 and Color3.fromRGB(205, 216, 255) or false)

    if v3 and a3.onClick then
        v4.Activated:Connect(function() -- Line: 768; upvalues: self (val), a3 (val)
            if self.pending then
                return
            end

            a3.onClick()
        end)

        if self.pending then
            v4.TextTransparency = 0.5
            v4.BackgroundTransparency = 0.4
        end
    end

    return v2
end

function u46:buildPublic() -- Line: 782
    local v1, v2
    local M = self.M
    local v3 = self:page("public")
    _, _, v1, v2 = self:topRow(v3, "PUBLIC SERVERS")
    self.publicSub = v1
    self.quickButton = self:actionButton(v2, "Quick join", false, 1)
    self.startButton = self:actionButton(v2, "Start new server", true, 2)

    self.maid:give(
        (self.quickButton.Activated:Connect(function() -- Line: 789; upvalues: self (val)
            self:quickJoin()
        end))
    )

    self.maid:give(
        (self.startButton.Activated:Connect(function() -- Line: 792; upvalues: self (val)
            self:startPublic()
        end))
    )

    local topRowH = M.topRowH
    v2 = topRowH + (if not M.compact then 12 else 6)
    self.publicList = self:scroller(v3, v2)
    self.publicEmpty = self:emptyLabel(v3, v2)
end

function u46:buildCustom() -- Line: 800; upvalues: Ui (val)
    local v1, v2, v3
    local M = self.M
    local v4 = self:page("custom")
    local v5 = Ui.frame({BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = v4})
    _, _, v2, v3 = self:topRow(v5, "CUSTOM SERVERS")
    self.customSub = v2
    self.createOpenButton = self:actionButton(v3, "Create server", true, 1)

    self.maid:give(
        (self.createOpenButton.Activated:Connect(function() -- Line: 807; upvalues: self (val)
            self:setCustomView("create")
        end))
    )

    local topRowH = M.topRowH
    v3 = topRowH + (if not M.compact then 12 else 6)
    self.customList = self:scroller(v5, v3)
    self.customEmpty = self:emptyLabel(v5, v3)
    self.customListView = v5
    v2 = Ui.frame({BackgroundTransparency = 1, Visible = false, Size = UDim2.fromScale(1, 1), Parent = v4})
    _, _, _, v1 = self:topRow(v2, "CREATE CUSTOM SERVER")

    self.maid:give(
        ((self:actionButton(v1, "Back to list", false, 1)).Activated:Connect(function()
            -- Line: 818
            -- upvalues: self (val)
            self:setCustomView("list")
        end))
    )

    self.customCreateView = v2
    self:buildCreateForm(v2, v3)
end

function u46:buildPve() -- Line: 825; upvalues: Ui (val), u47 (val), Theme (val)
    local v1, v2, v3, v4, v5, v6, v7
    local M = self.M
    local compact = M.compact
    local v8 = self:page("pve")
    _, _, v6, v7 = self:topRow(v8, "PVE CHALLENGES")
    self.pveSub = v6
    self.pveToggle = {}

    for i, v in ipairs({{"challenges", "Challenges"}, {"lobbies", "Lobbies"}}) do
        v6 = self:actionButton(v7, v[2], false, i)
        self.pveToggle[v[1]] = v6

        self.maid:give(
            (v6.Activated:Connect(function() -- Line: 835; upvalues: self (val), v (val)
                self.pveView = v[1]
                self:renderPve()
            end))
        )
    end

    v7 = M.topRowH + (if not compact then 12 else 6)
    local frame = Ui.frame
    local v9 = {BackgroundTransparency = 1, Position = UDim2.fromOffset(0, v7)}
    local v10 = compact and UDim2.new(1, 0, 1, -v7) or UDim2.new(1, 0, 0, 400)
    v9.Size = v10
    v9.Parent = v8
    local v11 = frame(v9)

    Ui.list(v11, Enum.FillDirection.Horizontal, if not compact then 12 else 8)

    self.pveCards = v11
    self.challengeCards = {}

    for i2, i3 in ipairs(u47) do
        v5 = Ui.frame({
            ClipsDescendants = true,
            BackgroundColor3 = Color3.fromRGB(18, 18, 18),
            Size = UDim2.new(0.3333333333333333, if not compact then -8 else -6, 1, 0),
            LayoutOrder = i2,
            Parent = v11,
        })
        Ui.stroke(v5, Theme.line, 1)

        Ui.image({
            ImageTransparency = 0.82,
            Image = i3.image,
            ImageColor3 = i3.color,
            ScaleType = Enum.ScaleType.Crop,
            Size = UDim2.fromScale(1, 1),
            Parent = v5,
        })

        Ui.frame({BackgroundColor3 = i3.color, Size = UDim2.new(1, 0, 0, 3), Parent = v5})

        v1 = Ui.frame({BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = v5})
        Ui.pad(v1, if not compact then 18 else 12, if not compact then 20 else 12, if not compact then 18 else 12, if not compact then 18 else 12)

        Ui.text({
            Text = string.upper(i3.name),
            TextSize = if not compact then 26 else 18,
            FontFace = Theme.heavy,
            TextColor3 = i3.color,
            Size = UDim2.new(1, 0, 0, if not compact then 30 else 22),
            Parent = v1,
        })

        v5 = Ui.text({
            Text = "",
            TextSize = if not compact then 13 else 11,
            TextColor3 = Theme.textDim,
            Position = UDim2.fromOffset(0, if not compact then 34 else 24),
            Size = UDim2.new(1, 0, 0, 16),
            Parent = v1,
        })
        Ui.text({
            RichText = true,
            TextSize = 10,
            Text = Ui.headingText("REWARDS"),
            FontFace = Theme.heavy,
            TextColor3 = Theme.textMute,
            Position = UDim2.fromOffset(0, if not compact then 74 else 52),
            Size = UDim2.new(1, 0, 0, 14),
            Parent = v1,
        })

        v2 = Ui.text({
            Text = "",
            RichText = true,
            TextWrapped = true,
            TextSize = if not compact then 14 else 12,
            FontFace = Theme.number,
            TextTruncate = Enum.TextTruncate.None,
            TextYAlignment = Enum.TextYAlignment.Top,
            Position = UDim2.fromOffset(0, if not compact then 94 else 70),
            Size = UDim2.new(1, 0, 0, if not compact then 64 else 48),
            Parent = v1,
        })
        v3 = Ui.text({
            Text = "",
            TextSize = if not compact then 12 else 11,
            FontFace = Theme.heavy,
            TextColor3 = Theme.due,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, -(if not compact then 64 else 46)),
            Size = UDim2.new(1, 0, 0, 16),
            Parent = v1,
        })
        v4 = Ui.button(
            {
                Text = "START",
                TextSize = if not compact then 18 else 14,
                FontFace = Theme.heavy,
                TextColor3 = Theme.ink,
                BackgroundColor3 = Theme.accent,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0, 1),
                Size = UDim2.new(1, 0, 0, if not compact then 54 else 38),
                Parent = v1,
            },
            Color3.fromRGB(205, 216, 255)
        )
        self.challengeCards[i3.key] = {
            players = v5,
            reward = v2,
            lock = v3,
            start = v4,
            def = i3,
        }

        self.maid:give(
            (v4.Activated:Connect(function() -- Line: 930; upvalues: self (val), i3 (val)
                self:startPve(i3)
            end))
        )
    end

    self.pveList = self:scroller(v8, v7)
    self.pveEmpty = self:emptyLabel(v8, v7)
end

function u46:buildFriends() -- Line: 938
    local v1
    local M = self.M
    local v2 = self:page("friends")
    _, _, v1 = self:topRow(v2, "JOIN FRIENDS")
    self.friendsSub = v1
    local topRowH = M.topRowH
    v1 = topRowH + (if not M.compact then 12 else 6)
    self.friendsList = self:scroller(v2, v1)
    self.friendsEmpty = self:emptyLabel(v2, v1)
end

function u46:formRow(a2, a3) -- Line: 948; upvalues: Ui (val)
    return Ui.frame({
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, self.M.fieldH + 22),
        LayoutOrder = a3,
        Parent = a2,
    })
end

function u46:field(a2, a3, a4) -- Line: 952; upvalues: Ui (val), Theme (val)
    local M = self.M
    local frame = Ui.frame
    local v1 = {BackgroundTransparency = 1}
    local v2 = not (a4 ~= "right") and UDim2.new(0.5, 8, 0, 0) or UDim2.fromOffset(0, 0)
    v1.Position = v2
    v2 = not (a4 ~= "full") and UDim2.fromScale(1, 1) or UDim2.new(0.5, -8, 1, 0)
    v1.Size = v2
    v1.Parent = a2
    local v3 = frame(v1)

    Ui.text({
        TextSize = 10,
        Text = a3,
        FontFace = Theme.heavy,
        TextColor3 = Theme.textMute,
        Size = UDim2.new(1, 0, 0, 16),
        Parent = v3,
    })

    return Ui.frame({
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 22),
        Size = UDim2.new(1, 0, 0, M.fieldH),
        Parent = v3,
    })
end

function u46:segmented(a2, a3, a4, a5) -- Line: 971; upvalues: Theme (val), Ui (val)
    local button, new, new_2, v1, v2, v3, v4
    local v5 = #a3
    local u6 = {}

    local function paint() -- Line: 974; upvalues: a4 (val), u6 (val), Theme (upval)
        local accent, button, button_2, ink, v1
        local v2 = a4()

        for k, v in pairs(u6) do
            v1 = k == v2
            button = v.button
            accent = v1 and Theme.accent or Color3.fromRGB(22, 22, 22)
            button.BackgroundColor3 = accent
            button_2 = v.button
            ink = v1 and Theme.ink or Theme.textDim
            button_2.TextColor3 = ink
            v.stroke.Enabled = not v1
        end
    end

    for i, v in ipairs(a3) do
        button = Ui.button
        v3 = {Text = v[2]}
        v3.TextSize = if not self.M.compact then 13 else 12
        v3.FontFace = Theme.heavy
        v3.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
        new = UDim2.new
        v4 = if i ~= 1 then 2 else 0
        v3.Position = new((i - 1) / v5, v4, 0, 0)
        new_2 = UDim2.new
        v4 = if i == 1 then -2 else if i ~= v5 then -4 else -2
        v3.Size = new_2(1 / v5, v4, 1, 0)
        v3.Parent = v1
        v2 = button(v3, false)
        v3 = Ui.stroke(v2, Color3.fromRGB(46, 46, 46), 1)
        u6[v[1]] = {button = v2, stroke = v3}

        v2.Activated:Connect(function() -- Line: 995; upvalues: a5 (val), v (val), paint (val), self (val)
            a5(v[1])
            paint()
            self:refreshPreview()
        end)
    end

    paint()

    return paint
end

function u46:textInput(a2, a3, a4, a5, a6) -- Line: 1005; upvalues: Ui (val), Theme (val)
    local u42 = Ui.new(
        "TextBox",
        {
            ClearTextOnFocus = false,
            BorderSizePixel = 0,
            Text = a4() or "",
            PlaceholderText = a3,
            PlaceholderColor3 = Color3.fromRGB(125, 125, 125),
            TextSize = if not self.M.compact then 14 else 13,
            FontFace = Theme.bold,
            TextColor3 = Theme.text,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            BackgroundColor3 = Color3.fromRGB(22, 22, 22),
            Size = UDim2.fromScale(1, 1),
            Parent = a2,
        }
    )
    Ui.pad(u42, 12, 0, 12, 0)
    Ui.stroke(u42, Color3.fromRGB(46, 46, 46), 1)

    u42.FocusLost:Connect(function() -- Line: 1023; upvalues: a6 (val), u42 (val), a5 (val), self (val)
        if not a6 then
            a5(u42.Text)
        else
            local v1 = tonumber((u42.Text:gsub("%D", "")))

            if not v1 then
                u42.Text = ""
                a5(nil)
            else
                v1 = math.clamp(math.floor(v1), 2, 50)
                u42.Text = tostring(v1)

                a5(v1)
            end
        end

        self:refreshPreview()
    end)

    return u42
end

function u46:dropdown(a2, a3, a4, a5) -- Line: 1042; upvalues: Ui (val), Theme (val)
    local u17 = Ui.button({
        Text = "",
        BackgroundColor3 = Color3.fromRGB(22, 22, 22),
        Size = UDim2.fromScale(1, 1),
        Parent = a2,
    })
    Ui.stroke(u17, Color3.fromRGB(46, 46, 46), 1)

    local u49 = Ui.text({
        Text = "",
        TextSize = if not self.M.compact then 14 else 13,
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.new(1, -40, 1, 0),
        Parent = u17,
    })
    Ui.text({
        Text = "v",
        TextSize = 12,
        FontFace = Theme.heavy,
        TextColor3 = Theme.textMute,
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 0),
        Size = UDim2.new(0, 20, 1, 0),
        Parent = u17,
    })

    local function paint() -- Line: 1068; upvalues: a4 (val), a3 (val), u49 (val)
        local v1 = a4()
        local v2 = tostring(v1 or "")

        for i, v in ipairs(a3()) do
            if v[1] == v1 then
                v2 = v[2]
                break
            end
        end

        u49.Text = v2
    end

    u17.Activated:Connect(function()
        -- Line: 1079
        -- upvalues: self (val), u17 (val), a3 (val), a4 (val), a5 (val), paint (val)
        self:openPopup(
            u17,
            a3(),
            a4(),
            function(a1) -- Line: 1080; upvalues: a5 (upval), paint (upval), self (upval)
                a5(a1)
                paint()
                self:refreshForm()
            end
        )
    end)

    paint()

    return paint
end

function u46:openPopup(a2, a3, a4, a5) -- Line: 1090
    self.popup:open(a2, a3, a4, a5)
end

function u46:closePopup() -- Line: 1094; upvalues: ModuleBanPicker (val)
    self.popup:close()

    if self.banPickerOpen then
        self.banPickerOpen = false
        ModuleBanPicker.close()
    end
end

function u46:banButton(a2, a3, a4) -- Line: 1102; upvalues: Ui (val), Theme (val), ModuleBanPicker (val)
    local v1 = Ui.button({
        Text = "",
        BackgroundColor3 = Color3.fromRGB(22, 22, 22),
        Size = UDim2.fromScale(1, 1),
        Parent = a2,
    })
    Ui.stroke(v1, Color3.fromRGB(46, 46, 46), 1)

    local u48 = Ui.text({
        Text = "",
        TextSize = if not self.M.compact then 14 else 13,
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.new(1, -40, 1, 0),
        Parent = v1,
    })
    Ui.text({
        Text = ">",
        TextSize = 12,
        FontFace = Theme.heavy,
        TextColor3 = Theme.textMute,
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 0),
        Size = UDim2.new(0, 20, 1, 0),
        Parent = v1,
    })

    v1.Activated:Connect(function()
        -- Line: 1131
        -- upvalues: self (val), ModuleBanPicker (upval), a3 (val), a4 (val), u48 (val)
        self.popup:close()

        self.banPickerOpen = true
        ModuleBanPicker.open({
            editable = true,
            selected = a3(),
            onChange = function(a1) -- Line: 1137; upvalues: a4 (upval), u48 (upval), a3 (upval), self (upval)
                a4(a1)

                local v1 = u48
                local v2 = tonumber(#(a3())) or 0
                v1.Text = (if not (v2 <= 0) then
                    if v2 ~= 1 then v2 .. " modules banned" else "1 module banned"
                else
                    nil)
                    or "None"

                self:refreshPreview()
            end,
            onClose = function(a1) -- Line: 1142; upvalues: self (upval), a4 (upval), u48 (upval), a3 (upval)
                self.banPickerOpen = false
                a4(a1)

                local v1 = u48
                local v2 = tonumber(#(a3())) or 0
                v1.Text = (if not (v2 <= 0) then
                    if v2 ~= 1 then v2 .. " modules banned" else "1 module banned"
                else
                    nil)
                    or "None"

                self:refreshPreview()
            end,
        })
    end)

    local v2 = tonumber(#(a3())) or 0
    u48.Text = (if not (v2 <= 0) then
        if v2 ~= 1 then v2 .. " modules banned" else "1 module banned"
    else
        nil)
        or "None"

    return function() -- Line: 1128; upvalues: u48 (val), a3 (val)
        local v1 = tonumber(#(a3())) or 0
        u48.Text = (if not (v1 <= 0) then
            if v1 ~= 1 then v1 .. " modules banned" else "1 module banned"
        else
            nil)
            or "None"
    end
end

function u46.formOptions(a1)
    -- Line: 1154
    -- upvalues: Bridge (val), selectorOptions (val), u116 (val), u79 (val), u88 (val), u94 (val)
    local success, err = pcall(function() -- Line: 232; upvalues: Bridge (upval)
        return Bridge.gui.Garage.play.create.settings
    end)
    local v1 = success and err or nil
    local v2, v3 = selectorOptions(v1 and v1:FindFirstChild("Map"))

    if not v2 then
        v2 = {}
        local _pairs = pairs

        if u116.maps == nil then
            local success_2, err_2 = pcall(function() -- Line: 98; upvalues: Bridge (upval)
                return require((((Bridge.gui:WaitForChild("Garage")):WaitForChild("play")):WaitForChild("play_handler")):WaitForChild("Maps", 5))
            end)
            u116.maps = success_2 and err_2 or false
        end

        for k in _pairs(
            u116.maps or nil or {}
        ) do
            if not k:find("^%[") then
                table.insert(v2, k)
            end
        end

        table.sort(v2)
    end

    local v4, v5 = selectorOptions(v1 and v1:FindFirstChild("Gamemode"))
    local v6, v7 = selectorOptions(v1 and v1:FindFirstChild("Time"))
    local v8, v9 = selectorOptions(v1 and v1:FindFirstChild("MaxTier"))
    local v10, v11 = selectorOptions(v1 and v1:FindFirstChild("MaxEra"))

    if not v8 then
        for i = 13, 1, -1 do
            table.insert(
                {},
                (tostring(i))
            )
        end
    end

    return {
        maps = v2,
        modes = v4 or u79,
        times = v6 or u88,
        tiers = v8,
        eras = v10 or u94,
        defaults = {
            map = v3 or v2[1],
            mode = v5 or "King Of The Hill",
            time = tonumber(v7) or 1800,
            tier = v9 or "13",
            era = v11 or "Any",
        },
    }
end

function u46.supportedModes(a1, a2) -- Line: 1192; upvalues: Bridge (val), u116 (val)
    if u116.maps == nil then
        local success, err = pcall(function() -- Line: 98; upvalues: Bridge (upval)
            return require((((Bridge.gui:WaitForChild("Garage")):WaitForChild("play")):WaitForChild("play_handler")):WaitForChild("Maps", 5))
        end)
        u116.maps = success and err or false
    end

    local v1 = u116.maps or nil or {}
    local v2 = v1[a2]

    if v2 and type(v2.playable_modes) == "table" then
        v1 = {}

        for i, v in ipairs(v2.playable_modes) do
            v1[v] = true
        end

        return v1
    end

    return nil
end

function u46:buildCreateForm(a2, a3) -- Line: 1204; upvalues: Ui (val), Theme (val), u102 (val)
    local v1, v2, v3, v4, v5, v6
    local compact = self.M.compact
    local u8 = self:formOptions()
    self.formOpts = u8
    self.form = {
        tickets = "Unlimited",
        damage = "Off",
        team = "Yes",
        unbreakable = "No",
        players = 50,
        desc = "",
        password = "",
        map = u8.defaults.map,
        mode = u8.defaults.mode,
        time = u8.defaults.time,
        tier = u8.defaults.tier,
        era = u8.defaults.era,
        bans = {},
    }
    local form = self.form

    if not compact then
        v6 = Ui.new(
            "ScrollingFrame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 4,
                Position = UDim2.fromOffset(0, a3),
                Size = UDim2.new(1, -424, 1, -a3),
                CanvasSize = UDim2.new(),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollBarImageColor3 = Theme.lineHeavy,
                Parent = a2,
            }
        )
    else
        Ui.pad(
            Ui.new(
                "ScrollingFrame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ScrollBarThickness = 4,
                    Position = UDim2.fromOffset(0, a3),
                    Size = UDim2.new(1, 0, 1, -a3),
                    CanvasSize = UDim2.new(),
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarImageColor3 = Theme.lineHeavy,
                    Parent = a2,
                }
            ),
            0,
            0,
            10,
            6
        )
    end

    local v7 = Ui.frame({
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = v6,
    })
    Ui.list(v7, Enum.FillDirection.Vertical, if not compact then 14 else 10)

    v6 = {}

    for i = 1, 7 do
        v6[i] = (self:formRow(v7, i))
    end

    local v8 = {
        map = self:dropdown(
            self:field(v6[1], "MAP", "left"),
            function() -- Line: 1261; upvalues: u8 (val)
                local v1 = {}

                for i, v in ipairs(u8.maps) do
                    table.insert(
                        v1,
                        {v, v}
                    )
                end

                return v1
            end,
            function() -- Line: 1294; upvalues: form (val)
                return form.map
            end,
            function(a1) -- Line: 1296; upvalues: form (val)
                form.map = a1
            end
        ),
    }
    v8.mode = self:dropdown(
        self:field(v6[1], "GAMEMODE", "right"),
        function() -- Line: 1268; upvalues: self (val), form (val), u8 (val), u102 (upval)
            local v1
            local v2 = self:supportedModes(form.map)
            local v3 = {}

            for i, v in ipairs(u8.modes) do
                v1 = u102[v] or v

                if not v2 or v2[v1] then
                    table.insert(
                        v3,
                        {v, v1}
                    )
                end
            end

            return v3
        end,
        function() -- Line: 1299; upvalues: form (val)
            return form.mode
        end,
        function(a1) -- Line: 1301; upvalues: form (val)
            form.mode = a1
        end
    )
    v8.tier = self:dropdown(
        self:field(v6[2], "MAX TIER", "left"),
        function() -- Line: 1279; upvalues: u8 (val)
            local v1, v2
            local v3 = {}

            for i, v in ipairs(u8.tiers) do
                v2 = {}
                v1 = if v ~= "13" then "Up to tier " .. v else "All tiers"
                v2[1] = v
                v2[2] = v1

                table.insert(v3, v2)
            end

            return v3
        end,
        function() -- Line: 1304; upvalues: form (val)
            return form.tier
        end,
        function(a1) -- Line: 1306; upvalues: form (val)
            form.tier = a1
        end
    )
    v8.era = self:dropdown(
        self:field(v6[2], "MAX ERA", "right"),
        function() -- Line: 1286; upvalues: u8 (val)
            local v1, v2
            local v3 = {}

            for i, v in ipairs(u8.eras) do
                v2 = {}
                v1 = if v ~= "Any" then "Up to " .. v else "All eras"
                v2[1] = v
                v2[2] = v1

                table.insert(v3, v2)
            end

            return v3
        end,
        function() -- Line: 1309; upvalues: form (val)
            return form.era
        end,
        function(a1) -- Line: 1311; upvalues: form (val)
            form.era = a1
        end
    )

    self:textInput(
        self:field(v6[3], "MAX PLAYERS", "left"),
        "2 to 50",
        function() -- Line: 1314; upvalues: form (val)
            return (tostring(form.players or ""))
        end,
        function(a1) -- Line: 1316; upvalues: form (val)
            form.players = a1
        end,
        true
    )

    self:segmented(
        self:field(v6[3], "TICKETS", "right"),
        {{"Normal", "Normal"}, {"Unlimited", "Unlimited"}},
        function() -- Line: 1319; upvalues: form (val)
            return form.tickets
        end,
        function(a1) -- Line: 1321; upvalues: form (val)
            form.tickets = a1
        end
    )

    local v9 = {}
    local v10, v11 = a3, a2

    for i2, v in ipairs(u8.times) do
        v3 = {}
        v4 = tonumber(v)
        v1 = tonumber(v) or 0
        v5 = if not (v1 >= 3600) then
            (tostring((math.floor(v1 / 60)))) .. "m"
        else
            (tostring((math.floor(v1 / 3600)))) .. "h"
        v3[1] = v4
        v3[2] = v5

        table.insert(v9, v3)
    end

    table.sort(
        v9,
        function(a1, a2) -- Line: 1328
            return a1[1] < a2[1]
        end
    )

    self:segmented(
        self:field(v6[4], "MATCH TIMER", "full"),
        v9,
        function() -- Line: 1331; upvalues: form (val)
            return form.time
        end,
        function(a1) -- Line: 1333; upvalues: form (val)
            form.time = a1
        end
    )

    self:segmented(
        self:field(v6[5], "DAMAGE", "left"),
        {{"On", "On"}, {"Off", "Off"}},
        function() -- Line: 1336; upvalues: form (val)
            return form.damage
        end,
        function(a1) -- Line: 1338; upvalues: form (val)
            form.damage = a1
        end
    )

    self:segmented(
        self:field(v6[5], "TEAM CHANGE", "right"),
        {{"Yes", "Allowed"}, {"No", "Locked"}},
        function() -- Line: 1341; upvalues: form (val)
            return form.team
        end,
        function(a1) -- Line: 1343; upvalues: form (val)
            form.team = a1
        end
    )

    self:textInput(
        self:field(v6[6], "ROOM DESCRIPTION", "left"),
        "Optional",
        function() -- Line: 1346; upvalues: form (val)
            return form.desc
        end,
        function(a1) -- Line: 1348; upvalues: form (val)
            form.desc = a1
        end
    )

    self:textInput(
        self:field(v6[6], "PASSWORD", "right"),
        "Optional",
        function() -- Line: 1351; upvalues: form (val)
            return form.password
        end,
        function(a1) -- Line: 1353; upvalues: form (val)
            form.password = a1
        end
    )

    v8.bans = self:banButton(
        self:field(v6[7], "BANNED MODULES", "left"),
        function() -- Line: 1356; upvalues: form (val)
            return form.bans or {}
        end,
        function(a1) -- Line: 1358; upvalues: form (val)
            form.bans = a1
        end
    )
    self:segmented(
        self:field(v6[7], "UNBREAKABLE STRUCTURES", "right"),
        {{"Yes", "On"}, {"No", "Off"}},
        function() -- Line: 1361; upvalues: form (val)
            return form.unbreakable
        end,
        function(a1) -- Line: 1363; upvalues: form (val)
            form.unbreakable = a1
        end
    )

    self.formPaints = v8

    if not compact then
        v9 = Ui.frame({
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, 0, 0, v10),
            Size = UDim2.new(0, 400, 1, -v10),
            Parent = v11,
        })
        local v12 = Ui.image({
            Image = "",
            BackgroundTransparency = 0,
            BackgroundColor3 = Color3.fromRGB(20, 26, 20),
            ScaleType = Enum.ScaleType.Crop,
            Size = UDim2.new(1, 0, 0, 225),
            Parent = v9,
        })

        Ui.stroke(v12, Color3.fromRGB(46, 46, 46), 1)

        self.previewArt = v12
        self.previewMap = Ui.text({
            Text = "",
            TextSize = 18,
            FontFace = Theme.heavy,
            Position = UDim2.fromOffset(0, 239),
            Size = UDim2.new(1, 0, 0, 22),
            Parent = v9,
        })
        self.previewMode = Ui.text({
            Text = "",
            TextSize = 11,
            FontFace = Theme.heavy,
            TextColor3 = Theme.accent,
            Position = UDim2.fromOffset(0, 263),
            Size = UDim2.new(1, 0, 0, 16),
            Parent = v9,
        })
        v12 = Ui.frame({
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(0, 292),
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = v9,
        })
        local v13 = Ui.list(v12, Enum.FillDirection.Horizontal, 6)
        v13.Wraps = true
        self.previewChips = v12
        v2 = Ui.frame({
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 64),
            Parent = v9,
        })
    else
        v2 = Ui.frame({
            BackgroundTransparency = 1,
            LayoutOrder = 20,
            Size = UDim2.new(1, 0, 0, 48),
            Parent = v7,
        })
    end

    v8 = Ui.button(
        {BackgroundColor3 = Theme.accent, Size = UDim2.fromScale(1, 1), Parent = v2},
        Color3.fromRGB(205, 216, 255)
    )
    self.createTitle = Ui.text({
        Text = "START SERVER",
        TextSize = if not compact then 20 else 16,
        FontFace = Theme.heavy,
        TextColor3 = Theme.ink,
        Position = UDim2.fromOffset(if not compact then 20 else 14, if not compact then 12 else 6),
        Size = UDim2.new(1, -80, 0, if not compact then 24 else 20),
        Parent = v8,
    })
    self.createSub = Ui.text({
        Text = "",
        TextSize = 11,
        FontFace = Theme.heavy,
        TextColor3 = Theme.ink,
        Position = UDim2.fromOffset(if not compact then 20 else 14, if not compact then 37 else 27),
        Size = UDim2.new(1, -80, 0, 14),
        Parent = v8,
    })

    Ui.text({
        Text = "//",
        TextSize = if not compact then 30 else 24,
        FontFace = Theme.number,
        TextColor3 = Theme.ink,
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -16, 0.5, 0),
        Size = UDim2.fromOffset(50, 40),
        Parent = v8,
    })

    self.createButton = v8
    self.maid:give(
        (v8.Activated:Connect(function() -- Line: 1428; upvalues: self (val)
            self:createCustom()
        end))
    )

    self:refreshForm()
end

function u46:refreshForm() -- Line: 1434; upvalues: u102 (val)
    local form = self.form

    if not form then
        return
    end

    local v1 = self:supportedModes(form.map)
    local mode = u102[form.mode] or form.mode

    if v1 and not v1[mode] then
        for i, v in ipairs(self.formOpts.modes) do
            if v1[u102[v] or v] then
                form.mode = v
                break
            end
        end
    end

    local _pairs = pairs
    local formPaints = self.formPaints or {}

    for k, i2 in _pairs(formPaints) do
        i2()
    end

    self:refreshPreview()
end

function u46:refreshPreview()
    -- Line: 1455
    -- upvalues: u102 (val), ReplicatedStorage (val), u116 (val), Ui (val), Theme (val)
    local v1
    local form = self.form

    if not form then
        return
    end

    local mode = u102[form.mode] or form.mode

    if not self.customSent then
        self.createSub.Text = "CUSTOM, " .. string.upper((tostring(form.map or "")))
    end

    if not self.previewArt then
        return
    end

    local previewArt = self.previewArt
    local map_2 = form.map

    if u116.map_imgs == nil then
        local success, err = pcall(function() -- Line: 80; upvalues: ReplicatedStorage (upval)
            return require(ReplicatedStorage:WaitForChild("map_imgs", 5))
        end)
        u116.map_imgs = success and err or false
    end

    local v2 = u116.map_imgs or nil or {}
    local v3 = false

    if type(map_2) == "string" then
        v3 = v2[map_2]
    end

    if type(v3) ~= "string" or not (#v3 > 0) then
        local other = v2.other
        v1 = not (type(other) ~= "string") and other or ""
    else
        v1 = v3
    end

    previewArt.Image = v1
    self.previewMap.Text = tostring(form.map or "")
    self.previewMode.Text = string.upper((tostring(mode or "")))

    Ui.clear(self.previewChips)

    local v4 = {}
    local v5 = if form.tier ~= "13" then "Up to tier " .. tostring(form.tier) else "All tiers"
    v1 = if form.era ~= "Any" then "Up to " .. tostring(form.era) else "All eras"
    local v6 = tonumber(form.time) or 0
    v2 = if not (v6 >= 3600) then
        (tostring((math.floor(v6 / 60)))) .. "m"
    else
        (tostring((math.floor(v6 / 3600)))) .. "h"
    local v7 = v2 .. " timer"
    v2 = form.tickets .. " tickets"
    v3 = "Damage " .. string.lower(form.damage)
    v6 = if form.team ~= "Yes" then "Team change locked" else "Team change allowed"
    local v8 = tostring(form.players or 50)
    v4[1] = v5
    v4[2] = v1
    v4[3] = v7
    v4[4] = v2
    v4[5] = v3
    v4[6] = v6
    v4[7] = v8 .. " players max"

    if form.unbreakable == "Yes" then
        table.insert(v4, "Unbreakable structures")
    end

    if form.password and form.password ~= "" then
        table.insert(v4, "Password set")
    end

    local bans = form.bans or {}
    v1 = tonumber(#bans) or 0
    v5 = if not (v1 <= 0) then if v1 ~= 1 then v1 .. " modules banned" else "1 module banned" else nil

    if v5 then
        table.insert(v4, v5)
    end

    for i, v in ipairs(v4) do
        Ui.pad(
            Ui.text({
                TextSize = 11,
                BackgroundTransparency = 0,
                Text = v,
                TextColor3 = Theme.textDim,
                BackgroundColor3 = Color3.fromRGB(28, 28, 28),
                AutomaticSize = Enum.AutomaticSize.X,
                TextTruncate = Enum.TextTruncate.None,
                Size = UDim2.fromOffset(0, 24),
                LayoutOrder = i,
                Parent = self.previewChips,
            }),
            9,
            0,
            9,
            0
        )
    end
end

function u46:setCustomView(a2) -- Line: 1507
    if a2 == "create" and self.createLocked and not self.customSent then
        return
    end

    self.customView = a2
    self.customListView.Visible = a2 == "list"
    self.customCreateView.Visible = a2 == "create"

    self:closePopup()

    if a2 == "create" then
        self:refreshForm()
    end
end

function u46:setTab(a2) -- Line: 1520; upvalues: Theme (val)
    local accent, button, label, stroke, text, v1, v2
    self.tab = a2

    self:closePopup()

    local v3, v4 = self, a2

    for k, v in pairs(self.tabs) do
        v1 = k == v4
        button = v.button
        v2 = v1 and Color3.fromRGB(26, 29, 38) or Color3.fromRGB(20, 20, 20)
        button.BackgroundColor3 = v2

        v.button:SetAttribute("locked", v1)

        stroke = v.stroke
        accent = v1 and Theme.accent or Theme.line
        stroke.Color = accent
        v2 = if not v1 then 1 else 2
        v.stroke.Thickness = v2
        label = v.label
        text = v1 and Theme.text or Theme.textDim
        label.TextColor3 = text
        v.slashes.Visible = v1 and not v3.M.compact
    end

    for k2, i in pairs(v3.pages) do
        v1 = k2 == v4
        i.Visible = v1
    end

    v3:refresh()
end

function u46.lists(a1) -- Line: 1538; upvalues: Bridge (val), RunService (val), sampleData (val)
    local state = Bridge.state
    local v1 = {}
    local publicList = state.publicList or {}
    v1.public = publicList
    local customList = state.customList or {}
    v1.custom = customList
    local friendsCustom = state.friendsCustom or {}
    v1.friendsCustom = friendsCustom
    local friendsPublic = state.friendsPublic or {}
    v1.friendsPublic = friendsPublic
    local pveList = state.pveList or {}
    v1.pve = pveList
    local tierCounts = state.tierCounts or {}
    v1.tiers = tierCounts

    if RunService:IsStudio() and #v1.public == 0 and #v1.custom == 0 then
        local v2 = sampleData()
        v1.public = v2.public
        v1.custom = v2.custom
        local friendsPublic_2 = #v1.friendsPublic > 0 and v1.friendsPublic
            or v2.friendsPublic
        v1.friendsPublic = friendsPublic_2
        local pve = #v1.pve > 0 and v1.pve or v2.pve
        v1.pve = pve
        v1.sample = true
    end

    return v1
end

function u46:refresh() -- Line: 1559; upvalues: Bridge (val)
    if not self.isOpen then
        return
    end

    local v1 = tonumber(Bridge.state.tier) or tonumber(_G.lasttier110) or 1
    local tierLabel = self.tierLabel
    local v2 = self.M.compact and "Tier " .. v1 or "Your tier is " .. v1
    tierLabel.Text = v2
    self.lastLists = self:lists()

    if self.tab == "public" then
        self:renderPublic()
    elseif self.tab == "custom" then
        self:renderCustom()
    elseif self.tab == "pve" then
        self:renderPve()
    elseif self.tab == "friends" then
        self:renderFriends()
    end

    self:refreshButtons()
end

function u46:refreshButtons() -- Line: 1578; upvalues: Bridge (val), Theme (val)
    local accent, def, level, start_2, start_3, textMute, v1
    local createLocked = self.createLocked
    local v2 = if not createLocked then 0 else 0.5
    self.startButton.TextTransparency = v2
    v2 = if not createLocked then 0 else 0.4
    self.startButton.BackgroundTransparency = v2
    self.createOpenButton.TextTransparency = if not createLocked then
        0
    else
        if self.customSent then 0 else 0.5
    self.createOpenButton.BackgroundTransparency = if not createLocked then
        0
    else
        if self.customSent then 0 else 0.4

    if self.customSent then
        self.createButton.BackgroundTransparency = 0.3
    end

    if self.pending then
        self.status.Text = "JOINING SERVER"
    elseif self.customSent then
        self.status.Text = "CREATING SERVER"
    elseif not createLocked then
        self.status.Text = ""
    else
        self.status.Text = "STARTING SERVER"
    end

    for k, v in pairs(self.challengeCards) do
        def = v.def
        level = def.level

        if level then
            v1 = tonumber(shared.level) or tonumber(Bridge.state.level) or 0
            level = v1 < def.level
        end

        v.start.Text = level and "LEVEL " .. def.level or "START"
        start_2 = v.start
        accent = level and Color3.fromRGB(28, 28, 28) or Theme.accent
        start_2.BackgroundColor3 = accent
        start_3 = v.start
        textMute = level and Theme.textMute or Theme.ink
        start_3.TextColor3 = textMute
        v.start.TextTransparency = if not level and not createLocked then 0 else if level then 0 else 0.5
        v.lock.Text = level and "Unlocks at level " .. def.level or ""
    end
end

function u46.sortedPublic(a1, a2) -- Line: 1608
    local v1 = {}

    for k, v in pairs(a2) do
        table.insert(v1, v)
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 1613
            return (tostring(a1.serverid)) < tostring(a2.serverid)
        end
    )

    return v1
end

function u46:renderPublic()
    -- Line: 1619
    -- upvalues: Bridge (val), Ui (val), LocalPlayer (val), ReplicatedStorage (val), u116 (val), regionText (val)
    -- upvalues: Theme (val), uptimeText (val)
    local err, other, publicList, success, tier15, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    local lastLists = self.lastLists
    local v14 = tonumber(Bridge.state.tier) or tonumber(_G.lasttier110) or 1
    local v15 = self:sortedPublic(lastLists.public)
    local v16 = lastLists.tiers["tier" .. v14]

    if v16 == nil or lastLists.sample then
        v16 = #v15
    end

    self.publicSub.Text = "Tier "
        .. v14
            .. ", "
                .. (tostring(v16))
                    .. (if v16 ~= 1 then " servers" else " server")
                        .. (if not lastLists.sample then "" else ", sample data in Studio")
    Ui.clear(self.publicList)

    for i, v in ipairs(v15) do
        v16 = if v then 16 <= (tonumber(v.numplayers) or 0) else false
        v1 = (if type(v) ~= "table" then
            nil
        else
            if type(v.activeMap) ~= "string" then
                if type(v.map) ~= "string" then
                    nil
                else
                    if not (#v.map > 0) then nil else v.map
            else
                if #v.activeMap > 0 then
                    v.activeMap
                else
                    if type(v.map) ~= "string" then
                        nil
                    else
                        if not (#v.map > 0) then nil else v.map)
            or "Battle"
        tier15 = v.tier15 or v.tier
        v2 = tonumber(tier15) or v14
        v3 = v2 < v14
        v4 = "JOIN"
        v5 = true

        if not v16 then
            if v3 then
                v4 = "TIER " .. v2
                v5 = false
            end
        elseif not not not LocalPlayer:GetAttribute("zonky") then
            v4 = "FULL"
            v5 = false
        elseif v3 then
            v4 = "TIER " .. v2
            v5 = false
        end

        publicList = self.publicList
        v6 = {order = i}

        if u116.map_imgs == nil then
            success, err = pcall(function() -- Line: 80; upvalues: ReplicatedStorage (upval)
                return require(ReplicatedStorage:WaitForChild("map_imgs", 5))
            end)
            u116.map_imgs = success and err or false
        end

        v3 = u116.map_imgs or nil or {}
        v8 = false

        if type(v1) == "string" then
            v8 = v3[v1]
        end

        if type(v8) ~= "string" or not (#v8 > 0) then
            other = v3.other
            v7 = not (type(other) ~= "string") and other or ""
        else
            v7 = v8
        end

        v6.image = v7
        v6.title = ((tostring(v1 or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
        v8 = regionText(v.country)
        v9 = "  <font color=\"" .. (Ui.hex(Theme.lineHeavy)) .. "\">/</font>  "
        v10 = uptimeText(v.upTime)
        v11 = "  <font color=\"" .. (Ui.hex(Theme.lineHeavy)) .. "\">/</font>  "
        v12 = "  <font color=\"" .. (Ui.hex(Theme.lineHeavy)) .. "\">/</font>  "
        v13 = tostring(v.serverid or "")
        v6.sub = v8
            .. v9
                .. v10
                    .. v11 .. "Tier " .. v2 .. v12 .. (#v13 > 0 and v13:sub(1, 8) or "")
        v6.players = (tostring(v.numplayers or 0)) .. "/" .. 16
        v6.full = v16
        v6.action = v4
        v6.enabled = v5

        function v6.onClick() -- Line: 1649; upvalues: self (val), v (val)
            self:joinPublic(v)
        end

        self:row(publicList, v6)
    end

    self.publicEmpty.Text = "No Tier " .. v14 .. " servers right now. Start a new one."
    self.publicEmpty.Visible = #v15 == 0
    self.quickButton.Visible = #self:quickCandidates() > 0
end

function u46:renderCustom()
    -- Line: 1659
    -- upvalues: Ui (val), Theme (val), u102 (val), ReplicatedStorage (val), u116 (val), LocalPlayer (val)
    local customList, err, gamemode, other, success, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local lastLists = self.lastLists
    local v12 = self:sortedPublic(lastLists.custom)
    self.customSub.Text = (tostring(#v12))
        .. (if #v12 ~= 1 then " rooms" else " room")
            .. (if not lastLists.sample then "" else ", sample data in Studio")

    Ui.clear(self.customList)

    for i, v in ipairs(v12) do
        v1 = if v then
            (tonumber(v.maxPlayers) or 50) <= (tonumber(v.numplayers) or 0)
        else
            false
        v10 = (if type(v) ~= "table" then
            nil
        else
            if type(v.activeMap) ~= "string" then
                if type(v.map) ~= "string" then
                    nil
                else
                    if not (#v.map > 0) then nil else v.map
            else
                if #v.activeMap > 0 then
                    v.activeMap
                else
                    if type(v.map) ~= "string" then
                        nil
                    else
                        if not (#v.map > 0) then nil else v.map)
            or "Custom"
        v11 = tostring(v.damage) == "On"
        v2 = {}
        v3 = tostring(v.owner or "")
        v4 = tostring(v.ownerDisplayName or v3)

        if v3 ~= "" then
            table.insert(v2, (((tostring(v4 or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")) .. " (@" .. (((tostring(v3 or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")) .. ")")
        end

        v6 = v11 and "<font color=\"" .. (Ui.hex(Theme.due)) .. "\">Damage on</font>"
            or "<font color=\"" .. (Ui.hex(Theme.good)) .. "\">Damage off</font>"
        table.insert(v2, v6)

        v4 = tonumber(v.maxTier)

        if v4 and v4 < 13 then
            table.insert(v2, "Up to tier " .. v4)
        end

        if v.maxEra and v.maxEra ~= "Any" then
            table.insert(v2, "Up to " .. (((tostring(v.maxEra or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")))
        end

        v5 = tonumber(v.banCount) or 0
        v4 = if not (v5 <= 0) then if v5 ~= 1 then v5 .. " modules banned" else "1 module banned" else nil

        if v4 then
            table.insert(v2, v4)
        end

        if v.unbreakable then
            table.insert(v2, "Unbreakable")
        end

        v4 = false

        if type(v.password) == "string" then
            v4 = #v.password > 0
        end

        if v4 then
            table.insert(v2, "<font color=\"" .. (Ui.hex(Theme.yen)) .. "\">Password</font>")
        end

        v3 = ((tostring(v10 or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")

        if v.gamemode then
            v6 = Ui.hex(Theme.textMute)
            gamemode = u102[v.gamemode] or v.gamemode
            v3 = v3
                .. "  <font color=\""
                    .. v6
                        .. "\">"
                            .. ((tostring(gamemode or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
                                .. "</font>"
        end

        if type(v.desc) == "string" and #v.desc > 0 then
            v3 = v3
                .. "  <i><font color=\""
                    .. (Ui.hex(Theme.textDim))
                        .. "\">"
                            .. ((tostring(v.desc or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
                                .. "</font></i>"
        end

        customList = self.customList
        v7 = {order = i}

        if u116.map_imgs == nil then
            success, err = pcall(function() -- Line: 80; upvalues: ReplicatedStorage (upval)
                return require(ReplicatedStorage:WaitForChild("map_imgs", 5))
            end)
            u116.map_imgs = success and err or false
        end

        v11 = u116.map_imgs or nil or {}
        v9 = false

        if type(v10) == "string" then
            v9 = v11[v10]
        end

        if type(v9) ~= "string" or not (#v9 > 0) then
            other = v11.other
            v8 = not (type(other) ~= "string") and other or ""
        else
            v8 = v9
        end

        v7.image = v8
        v7.title = v3
        v7.sub = table.concat(v2, "  <font color=\"" .. (Ui.hex(Theme.lineHeavy)) .. "\">/</font>  ")
        v7.players = (tostring(v.numplayers or 0))
            .. "/" .. tostring((tonumber(v.maxPlayers)) or 50)
        v7.full = v1
        v7.action = if not v1 then
            if not v4 then "JOIN" else "ENTER"
        else
            if not not LocalPlayer:GetAttribute("zonky") then
                if not v4 then "JOIN" else "ENTER"
            else
                "FULL"
        v7.enabled = not (v1 and not not not LocalPlayer:GetAttribute("zonky"))

        function v7.onClick() -- Line: 1709; upvalues: self (val), v (val)
            self:joinCustom(v)
        end

        self:row(customList, v7)
    end

    self.customEmpty.Text = "No custom rooms are open. Create one to play your own rules."
    self.customEmpty.Visible = #v12 == 0
    self.customListView.Visible = self.customView == "list"
    self.customCreateView.Visible = self.customView == "create"
end

function u46:challengeReward(a2) -- Line: 1720; upvalues: Bridge (val), ReplicatedStorage (val)
    local u11 = tonumber(Bridge.state.tier)

    if not u11 then
        u11 = tonumber(_G.lasttier110)

        if not u11 then
            u11 = 1
        end
    end

    local rewards = self.rewards
    local challenge = a2.challenge
    local v1 = self.rewards[a2.challenge] or {}
    rewards[challenge] = v1
    local v2 = self.rewards[a2.challenge][u11]

    if v2 then
        return v2
    end

    local u34 = a2.challenge .. "_" .. u11

    if not self.rewardFetching[u34] then
        self.rewardFetching[u34] = true
        task.spawn(function()
            -- Line: 1730
            -- upvalues: ReplicatedStorage (upval), a2 (val), u11 (val), self (val), u34 (val)
            local getchallengerewards = ReplicatedStorage:FindFirstChild("getchallengerewards")
            local success, err = pcall(function()
                -- Line: 1732
                -- upvalues: getchallengerewards (val), a2 (upval), u11 (upval)
                local v1 = u11
                return getchallengerewards:InvokeServer(a2.challenge, v1)
            end)
            self.rewardFetching[u34] = nil

            if success and type(err) == "table" then
                local v1 = self.rewards[a2.challenge]
                v1[u11] = err

                if self.isOpen and self.tab == "pve" then
                    self:renderPve()
                end
            end
        end)
    end

    return nil
end

function u46:renderPve()
    -- Line: 1747
    -- upvalues: ReplicatedStorage (val), u116 (val), Theme (val), Bridge (val), Ui (val), u107 (val), u112 (val)
    -- upvalues: u66 (val), u47 (val), LocalPlayer (val)
    local UIStroke, accent, color, creator, def, display, ink, level, map_img_2, players, pveList_2, reward, v1, v2,
        v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14

    if u116.plr_limits == nil then
        local success, err = pcall(function() -- Line: 92; upvalues: ReplicatedStorage (upval)
            return require(ReplicatedStorage:WaitForChild("plr_limits", 5))
        end)
        u116.plr_limits = success and err or false
    end

    local v15 = u116.plr_limits or nil or {}
    local pve = self.lastLists and self.lastLists.pve or {}

    for k, v in pairs(self.pveToggle) do
        accent = k == self.pveView and Theme.accent or Color3.fromRGB(20, 20, 20)
        v.BackgroundColor3 = accent
        ink = v13 and Theme.ink or Theme.text
        v.TextColor3 = ink
        UIStroke = v:FindFirstChildOfClass("UIStroke")

        if UIStroke then
            UIStroke.Enabled = not v13
        end
    end

    self.pveToggle.lobbies.Text = "Lobbies (" .. #pve .. ")"
    self.pveCards.Visible = self.pveView == "challenges"
    self.pveList.Visible = self.pveView == "lobbies"
    local pveSub = self.pveSub
    local v16 = tonumber(Bridge.state.tier) or tonumber(_G.lasttier110) or 1
    pveSub.Text = "Tier " .. v16

    for k2, i in pairs(self.challengeCards) do
        def = i.def
        v14 = v15[def.challenge]
        players = i.players
        v2 = v14 and (tostring(v14[1])) .. " to " .. (tostring(v14[2])) .. " players" or ""
        players.Text = v2
        v14 = self:challengeReward(def)

        if not v14 then
            i.reward.Text = "<font color=\"" .. (Ui.hex(Theme.textMute)) .. "\">Loading</font>"
        else
            v1 = Ui.commas(v14[1] or 0)
            v2 = Ui.commas(v14[2] or 0)
            reward = i.reward
            v6 = "💴 " .. v1
            v5 = "<font color=\"" .. (Ui.hex(Theme.yen)) .. "\">" .. v6 .. "</font>"
            v8 = "XP " .. v2
            v7 = "<font color=\"" .. (Ui.hex(u107)) .. "\">" .. v8 .. "</font>"
            v9 = def.crates .. " crates"
            reward.Text = v5
                .. "\n"
                    .. v7
                        .. "\n" .. "<font color=\"" .. (Ui.hex(u112)) .. "\">" .. v9 .. "</font>"
        end
    end

    Ui.clear(self.pveList)

    v15 = tonumber(Bridge.state.tier) or tonumber(_G.lasttier110) or 1

    for i2, j in ipairs(pve) do
        v13 = tostring(j.challenge or "Basic")
        local u145 = u66[v13]

        if not u145 then
            u145 = u47[1]
        end

        creator = j.creator
        v2 = ""

        if type(creator) == "table" then
            v3 = tostring(creator[1] or creator.user or "")
            display = creator[2] or creator.display or v3
            v2 = (((tostring((tostring(display)) or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"))
                .. " (@"
                    .. ((tostring(v3 or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;") .. ")"
        elseif creator then
            v2 = ((tostring(creator or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
        end

        v1 = tonumber(j.plr_tier_min_req)
        v3 = if j then
            (tonumber(j.plrlimit) or 16) <= (tonumber(j.numplayers) or 0)
        else
            false
        level = u145.level
        v5 = "JOIN"
        v6 = true

        if v3 then
            v7 = not not LocalPlayer:GetAttribute("zonky")

            if not v7 then
                v5 = "FULL"
                v6 = false
            elseif not v1 then
                if level then
                    v7 = tonumber(shared.level) or tonumber(Bridge.state.level) or 0

                    if v7 < level then
                        v5 = "LEVEL " .. level
                        v6 = false
                    end
                end
            elseif v1 ~= v15 then
                v5 = "TIER " .. v1
                v6 = false
            elseif level then
                v7 = tonumber(shared.level) or tonumber(Bridge.state.level) or 0

                if v7 < level then
                    v5 = "LEVEL " .. level
                    v6 = false
                end
            end
        elseif not v1 then
            if level then
                v7 = tonumber(shared.level) or tonumber(Bridge.state.level) or 0

                if v7 < level then
                    v5 = "LEVEL " .. level
                    v6 = false
                end
            end
        elseif v1 ~= v15 then
            v5 = "TIER " .. v1
            v6 = false
        elseif level then
            v7 = tonumber(shared.level) or tonumber(Bridge.state.level) or 0

            if v7 < level then
                v5 = "LEVEL " .. level
                v6 = false
            end
        end

        v4 = false

        if type(j.map_img) == "string" then
            v4 = #j.map_img > 0
        end

        pveList_2 = self.pveList
        v9 = {order = i2}
        map_img_2 = v4 and j.map_img or u145.image
        v9.image = map_img_2
        color = v4 and Color3.new(1, 1, 1) or u145.color
        v9.imageColor = color
        v9.accent = u145.color
        v10 = "<font color=\"" .. (Ui.hex(u145.color)) .. "\">" .. v13 .. "</font>"
        v11 = type(j.map_name) == "string"
            and #j.map_name > 0
                and "  "
                    .. ((tostring(j.map_name or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
            or ""
        v9.title = v10 .. v11
        v11 = j.servertier
            and ("  <font color=\"" .. (Ui.hex(Theme.lineHeavy)) .. "\">/</font>  ")
                .. "Tier " .. tostring(j.servertier)
            or ""
        v12 = v1
            and ("  <font color=\"" .. (Ui.hex(Theme.lineHeavy)) .. "\">/</font>  ")
                .. "Tier " .. v1 .. " only"
            or ""
        v9.sub = v2 .. v11 .. v12
        v9.players = (tostring(j.numplayers or 0))
            .. "/" .. tostring((tonumber(j.plrlimit)) or 16)
        v9.full = v3
        v9.action = v5
        v9.enabled = v6

        function v9.onClick() -- Line: 1813; upvalues: self (val), j (val), u145 (val)
            self:joinPveLobby(j, u145)
        end

        self:row(pveList_2, v9)
    end

    self.pveEmpty.Text = "No PvE lobbies are open. Start a challenge to host one."
    local pveEmpty = self.pveEmpty
    local v17 = false

    if self.pveView == "lobbies" then
        v17 = #pve == 0
    end

    pveEmpty.Visible = v17
    self:refreshButtons()
end

function u46:renderFriends()
    -- Line: 1823
    -- upvalues: Ui (val), Bridge (val), regionText (val), uptimeText (val), Theme (val)
    local lastLists = self.lastLists
    Ui.clear(self.friendsList)

    local u15 = tonumber(Bridge.state.tier)

    if not u15 then
        u15 = tonumber(_G.lasttier110)

        if not u15 then
            u15 = 1
        end
    end

    local u16 = 0

    local function add(a1, a2)
        -- Line: 1828
        -- upvalues: u16 (ref), regionText (upval), lastLists (val), u15 (val), uptimeText (upval), self (val)
        -- upvalues: Ui (upval), Theme (upval)
        local v1, v2, v3, v4
        u16 = u16 + 1
        local v5 = tonumber(a1[1]) or 0
        local v6 = tostring(a1[2] or "?")
        local v7 = tostring(a1[3] or v6)
        local u19 = tostring(a1[4] or "")
        local v8 = nil
        local v9 = nil

        if a2 ~= "custom" then
            v3 = regionText(a1[6])
            v8 = tonumber(a1[5])

            for k, v in pairs(lastLists.public) do
                if v.serverid == u19 then
                    v9 = v
                    break
                end
            end
        else
            v3 = regionText(a1[5])

            for k2, i in pairs(lastLists.custom) do
                if i.serverid == u19 then
                    v9 = i
                    v4 = false

                    if a2 == "public" then
                        v4 = v8 and v8 < u15
                    end

                    v1 = {
                        "@" .. ((tostring(v6 or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"),
                        if a2 ~= "custom" then "Public, tier " .. tostring(v8 or "?") else "Custom room",
                    }
                    v1[3] = v3

                    if v9 and v9.upTime then
                        table.insert(v1, (uptimeText(v9.upTime)))
                    end

                    v2 = nil

                    if v9 then
                        v2 = (tostring(v9.numplayers or 0))
                            .. "/"
                                .. tostring(if a2 ~= "custom" then 16 else tonumber(v9.maxPlayers) or 50)
                    end

                    self:row(
                        self.friendsList,
                        {
                            square = true,
                            order = u16,
                            image = v5 > 0 and "rbxthumb://type=AvatarHeadShot&id=" .. v5 .. "&w=150&h=150" or "",
                            title = ((tostring(v7 or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"),
                            sub = table.concat(v1, "  <font color=\"" .. (Ui.hex(Theme.lineHeavy)) .. "\">/</font>  "),
                            players = v2,
                            action = v4 and "TIER " .. v8 or "JOIN",
                            enabled = not v4,
                            onClick = function() -- Line: 1871; upvalues: a2 (val), self (upval), u19 (val)
                                if a2 == "custom" then
                                    self:joinFriendCustom(u19)
                                    return
                                end

                                self:joinFriendPublic(u19)
                            end,
                        }
                    )

                    return
                end
            end
        end

        v4 = false

        if a2 == "public" then
            v4 = v8 and v8 < u15
        end

        v1 = {
            "@" .. ((tostring(v6 or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"),
            if a2 ~= "custom" then "Public, tier " .. tostring(v8 or "?") else "Custom room",
        }
        v1[3] = v3

        if v9 and v9.upTime then
            table.insert(v1, (uptimeText(v9.upTime)))
        end

        v2 = nil

        if v9 then
            v2 = (tostring(v9.numplayers or 0))
                .. "/" .. tostring(if a2 ~= "custom" then 16 else tonumber(v9.maxPlayers) or 50)
        end

        self:row(
            self.friendsList,
            {
                square = true,
                order = u16,
                image = v5 > 0 and "rbxthumb://type=AvatarHeadShot&id=" .. v5 .. "&w=150&h=150" or "",
                title = ((tostring(v7 or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"),
                sub = table.concat(v1, "  <font color=\"" .. (Ui.hex(Theme.lineHeavy)) .. "\">/</font>  "),
                players = v2,
                action = v4 and "TIER " .. v8 or "JOIN",
                enabled = not v4,
                onClick = function() -- Line: 1871; upvalues: a2 (val), self (upval), u19 (val)
                    if a2 == "custom" then
                        self:joinFriendCustom(u19)
                        return
                    end

                    self:joinFriendPublic(u19)
                end,
            }
        )
    end

    for i, v in ipairs(lastLists.friendsCustom) do
        add(v, "custom")
    end

    for i2, i3 in ipairs(lastLists.friendsPublic) do
        add(i3, "public")
    end

    self.friendsSub.Text = if u16 ~= 0 then
        (tostring(u16)) .. (if u16 ~= 1 then " friends playing" else " friend playing")
    else
        ""
    self.friendsEmpty.Text = "None of your friends are in a battle right now."
    self.friendsEmpty.Visible = u16 == 0
end

function u46:beginPending(a2) -- Line: 1891; upvalues: ReplicatedStorage (val)
    if self.pending then
        return false
    end

    self.pending = true
    self.pendingToken = self.pendingToken + 1
    local pendingToken = self.pendingToken

    if a2 then
        local Sounds = ReplicatedStorage:FindFirstChild("Sounds")
        local BattleClick = Sounds and Sounds:FindFirstChild("BattleClick")

        if BattleClick and BattleClick:IsA("Sound") then
            BattleClick:Play()
        end

        task.spawn(function() -- Line: 1900; upvalues: self (val), pendingToken (val), ReplicatedStorage (upval)
            local Sounds, Tick
            task.wait(1.45)

            while self.pending do
                if self.pendingToken ~= pendingToken then
                    break
                end

                Sounds = ReplicatedStorage:FindFirstChild("Sounds")
                Tick = Sounds and Sounds:FindFirstChild("Tick")

                if Tick and Tick:IsA("Sound") then
                    Tick:Play()
                end

                task.wait(1)
            end
        end)
    end

    task.delay(
        12,
        function() -- Line: 1908; upvalues: self (val), pendingToken (val)
            if self.pendingToken == pendingToken then
                self.pending = false
                self:refresh()
            end
        end
    )

    self:refresh()

    return true
end

function u46:endPending() -- Line: 1918
    if not self.pending then
        return
    end

    self.pending = false
    self.pendingToken = self.pendingToken + 1

    self:refresh()
end

function u46:lockCreates() -- Line: 1927
    if self.createLocked then
        return false
    end

    self.createLocked = true
    self.createToken = self.createToken + 1
    local createToken = self.createToken

    task.delay(
        10,
        function() -- Line: 1934; upvalues: self (val), createToken (val)
            if self.createToken == createToken then
                self.createLocked = false
                self:refreshButtons()
            end
        end
    )

    self:refreshButtons()

    return true
end

function u46.fire(a1, a2, ...) -- Line: 1944; upvalues: ReplicatedStorage (val)
    local v1 = ReplicatedStorage:FindFirstChild(a2)

    if v1 and v1:IsA("RemoteEvent") then
        v1:FireServer(...)
        return true
    end

    return false
end

function u46:joinPublic(a2) -- Line: 1953; upvalues: LocalPlayer (val)
    if (if a2 then 16 <= (tonumber(a2.numplayers) or 0) else false)
        and not not not LocalPlayer:GetAttribute("zonky") then
        return
    end

    if not self:beginPending() then
        return
    end

    if not self:fire("JoinServer", a2.serverid, false, "") then
        self:endPending()
    end
end

function u46:joinCustom(a2) -- Line: 1965; upvalues: LocalPlayer (val)
    if (if a2 then
            (tonumber(a2.maxPlayers) or 50) <= (tonumber(a2.numplayers) or 0)
        else
            false)
        and not not not LocalPlayer:GetAttribute("zonky") then
        return
    end

    local v1 = false

    if type(a2.password) == "string" then
        v1 = #a2.password > 0
    end

    if v1 then
        self:promptPassword(a2)
        return
    end

    if not self:beginPending() then
        return
    end

    if not self:fire("JoinServer", a2.serverid, true, "") then
        self:endPending()
    end
end

function u46:promptPassword(a2) -- Line: 1982
    self.joinTarget = a2.serverid
    self.dialog:open(
        {
            kicker = "PRIVATE ROOM",
            message = "This room needs a password to join.",
            input = "Password",
            confirm = "Join",
            title = (if type(a2) ~= "table" then
                nil
            else
                if type(a2.activeMap) ~= "string" then
                    if type(a2.map) ~= "string" then
                        nil
                    else
                        if not (#a2.map > 0) then nil else a2.map
                else
                    if #a2.activeMap > 0 then
                        a2.activeMap
                    else
                        if type(a2.map) ~= "string" then
                            nil
                        else
                            if not (#a2.map > 0) then nil else a2.map)
                or "Custom room",
        },
        function(a1, a2_2) -- Line: 1990; upvalues: self (val), a2 (val)
            if not a1 then
                self.joinTarget = nil
                return
            end

            if self.pending then
                return "keep"
            end

            self.pending = true
            local v1 = self
            v1.pendingToken = v1.pendingToken + 1
            local pendingToken = self.pendingToken

            task.delay(
                12,
                function() -- Line: 2001; upvalues: self (upval), pendingToken (val)
                    if self.pendingToken == pendingToken then
                        self.pending = false
                        self:refresh()
                    end
                end
            )

            self.dialog:setBusy("Checking")

            if not self:fire("JoinServer", a2.serverid, true, a2_2 or "") then
                self:endPending()
                self.dialog:showError("Could not reach the server list")
            end

            return "keep"
        end
    )
end

function u46:onJoinStatus(a2) -- Line: 2016
    if a2 == "CustomFalse" then
        self:endPending()

        if self.joinTarget and self.dialog:isOpen() then
            self.dialog:showError("Incorrect password")
            return
        end

        return
    end

    if a2 == "CustomTrue" then
        if self.joinTarget then
            self.joinTarget = nil
            self.dialog:close()
        end
    elseif a2 == "NormalTrue" and self.joinTarget then
        self.joinTarget = nil
        self.dialog:close()
    end
end

function u46:joinFriendCustom(a2) -- Line: 2030
    local lastLists = self.lastLists or self:lists()
    local v1 = nil
    local v2 = nil

    for k, v in pairs(lastLists.custom) do
        if v.serverid == a2 then
            v1 = v
        end
    end

    for k2, i in pairs(lastLists.public) do
        if i.serverid == a2 then
            v2 = i
        end
    end

    if not v1 and v2 then
        self:joinPublic(v2)
        return
    end

    if v1 then
        self:joinCustom(v1)
        return
    end

    if not self:beginPending() then
        return
    end

    if not self:fire("JoinServer", a2, true, "") then
        self:endPending()
    end
end

function u46:joinFriendPublic(a2) -- Line: 2059
    local lastLists = self.lastLists or self:lists()
    local v1 = nil
    local v2 = nil

    for k, v in pairs(lastLists.public) do
        if v.serverid == a2 then
            v1 = v
        end
    end

    for k2, i in pairs(lastLists.custom) do
        if i.serverid == a2 then
            v2 = i
        end
    end

    if not v1 and v2 then
        self:joinCustom(v2)
        return
    end

    if v1 then
        self:joinPublic(v1)
        return
    end

    if not self:beginPending() then
        return
    end

    if not self:fire("JoinServer", a2, false, "") then
        self:endPending()
    end
end

function u46:quickCandidates() -- Line: 2088; upvalues: Bridge (val)
    local v1
    local v2 = {}
    local v3 = tonumber(Bridge.state.tier) or tonumber(_G.lasttier110) or 1
    local _pairs = pairs

    for k, v in _pairs(
        self.lastLists and self.lastLists.public or {}
    ) do
        v1 = tonumber(v.tier15 or v.tier)

        if not (if v then 16 <= (tonumber(v.numplayers) or 0) else false) then
            if not v1 or not (v1 < v3) then
                table.insert(v2, v)
            end
        end
    end

    return v2
end

function u46:quickJoin() -- Line: 2100; upvalues: countryCode (val)
    local country, v1, v2, v3, v4
    local v5 = nil
    local v6 = (-1 / 0)
    local v7 = self

    for i, v in ipairs(self:quickCandidates()) do
        v4 = math.clamp(((tonumber(v.numplayers)) or 0) / 16, 0, 1) - 0.45
        v3 = math.exp(-(v4 * v4) / 0.125)
        v4 = tonumber(v.upTime) or 0
        v1 = if not (v4 < 21600) then math.max(0.2, 1 - (v4 - 21600) / 21600 * 0.8) else 1
        country = v7.country and (countryCode(v)) == v7.country
        v2 = (if not country then 0 else 1) + v3 * 0.6 + v1 * 0.3

        if v6 < v2 then
            v5 = v
            v6 = v2
        end
    end

    if v5 then
        v7:joinPublic(v5)
    end
end

function u46:startPublic() -- Line: 2119
    if self.createLocked or not self:beginPending(true) then
        return
    end

    if not self:lockCreates() then
        self:endPending()
        return
    end

    if not self:fire("BattleButton") then
        self:endPending()
    end
end

function u46:startPve(a2) -- Line: 2135; upvalues: Bridge (val)
    if a2.level then
        local v1 = tonumber(shared.level) or tonumber(Bridge.state.level) or 0

        if v1 < a2.level then
            return
        end
    end

    if self.createLocked or not self:lockCreates() or not self:beginPending(true) then
        return
    end

    if not self:fire("StartPve", a2.key) then
        self:endPending()
    end
end

function u46:joinPveLobby(a2, a3) -- Line: 2153; upvalues: LocalPlayer (val), Bridge (val)
    local v1

    if (if a2 then
            (tonumber(a2.plrlimit) or 16) <= (tonumber(a2.numplayers) or 0)
        else
            false)
        and not not not LocalPlayer:GetAttribute("zonky") then
        return
    end

    local v2 = tonumber(a2.plr_tier_min_req)

    if v2 then
        v1 = tonumber(Bridge.state.tier) or tonumber(_G.lasttier110) or 1

        if v2 ~= v1 then
            return
        end
    end

    if a3.level then
        v1 = tonumber(shared.level) or tonumber(Bridge.state.level) or 0

        if v1 < a3.level then
            return
        end
    end

    if not self:beginPending() then
        return
    end

    if self:fire("join_pve", a2.serverid) then
        task.delay(
            2,
            function() -- Line: 2168; upvalues: self (val)
                self:endPending()
            end
        )
        return
    end

    self:endPending()
end

function u46:createCustom() -- Line: 2176; upvalues: ReplicatedStorage (val)
    if self.customSent then
        return
    end

    local form = self.form
    local v1 = tonumber(form.players) or 50
    self.customSent = true
    self.createTitle.Text = "SAVING"
    self.createSub.Text = "SENDING YOUR ROOM SETTINGS"

    self:refreshButtons()

    local map = form.map
    local damage = form.damage
    local mode = form.mode
    local v2 = tonumber(form.time) or 1800
    local tickets = form.tickets
    local v3 = form.password or ""
    local v4 = form.desc or ""
    local team = form.team
    local v5 = tostring(form.tier or "13")
    local v6 = form.era or "Any"
    local bans = form.bans or {}

    if not self:fire("BattleButton", map, damage, mode, v2, tickets, v3, v4, team, v5, v1, v6, bans, form.unbreakable) then
        self.customSent = false
        self.createTitle.Text = "START SERVER"

        self:refreshPreview()

        return
    end

    local Sounds = ReplicatedStorage:FindFirstChild("Sounds")
    v1 = Sounds and Sounds:FindFirstChild("BattleClick")

    if v1 and v1:IsA("Sound") then
        v1:Play()
    end

    task.spawn(function() -- Line: 2209; upvalues: self (val), ReplicatedStorage (upval)
        local Sounds, Tick
        task.wait(1.45)

        while self.customSent do
            if not self.root.Parent then
                break
            end

            Sounds = ReplicatedStorage:FindFirstChild("Sounds")
            Tick = Sounds and Sounds:FindFirstChild("Tick")

            if Tick and Tick:IsA("Sound") then
                Tick:Play()
            end

            task.wait(1)
        end
    end)
end

function u46:creatingProgress() -- Line: 2218
    self.customSent = true
    local u2 = {"CREATING SERVER", "PLEASE BE PATIENT", "THIS IS TAKING A WHILE", "ANY TIME NOW"}
    self.progressToken = (self.progressToken or 0) + 1
    local progressToken = self.progressToken

    task.spawn(function() -- Line: 2223; upvalues: u2 (val), self (val), progressToken (val)
        for i, v in ipairs(u2) do
            if self.progressToken == progressToken and self.root.Parent then
                self.createTitle.Text = v
                self.createSub.Text = "HOLD ON, YOU WILL BE MOVED"

                task.wait(10)
                continue
            end

            return
        end
    end)

    self:refreshButtons()
end

function u46:open(a2) -- Line: 2236; upvalues: Bridge (val), ReplicatedStorage (val)
    if self.isOpen then
        if a2 then
            self:setTab(a2)
        end

        return true
    end

    if not self.opening and not _G.GARAGE_TUTORIAL_ACTIVE then
        self.opening = true
        Bridge.closeAll()

        if not _G.acknowledged then
            local TermsSignal = ReplicatedStorage:FindFirstChild("TermsSignal")
            local success, err = pcall(function() -- Line: 2250; upvalues: TermsSignal (val)
                return TermsSignal and TermsSignal:Invoke()
            end)

            if not _G.acknowledged then
                if success and err ~= false then
                    self.opening = false
                    self.isOpen = true
                    _G.showing6 = true
                    _G.play_showing = true
                    self.root.Visible = self.visible

                    pcall(function() -- Line: 2263; upvalues: ReplicatedStorage (upval)
                        ReplicatedStorage.ViewServerButtonIsOpen:FireServer(true)
                    end)

                    if type(_G.pveOnlySlots) == "table" then
                        for k, v in pairs(_G.pveOnlySlots) do
                            if v then
                                Bridge.notify("You have a PvE only slot. It can only be used in PvE or custom servers.", Color3.fromRGB(255, 190, 70), 9)
                                break
                            end
                        end
                    end

                    self:setTab(a2 or self.tab)

                    if self.handlers.opened then
                        self.handlers.opened()
                    end

                    return true
                end

                self.opening = false

                return false
            end
        end

        self.opening = false
        self.isOpen = true
        _G.showing6 = true
        _G.play_showing = true
        self.root.Visible = self.visible

        pcall(function() -- Line: 2263; upvalues: ReplicatedStorage (upval)
            ReplicatedStorage.ViewServerButtonIsOpen:FireServer(true)
        end)

        if type(_G.pveOnlySlots) == "table" then
            for k2, i in pairs(_G.pveOnlySlots) do
                if i then
                    Bridge.notify("You have a PvE only slot. It can only be used in PvE or custom servers.", Color3.fromRGB(255, 190, 70), 9)
                    break
                end
            end
        end

        self:setTab(a2 or self.tab)

        if self.handlers.opened then
            self.handlers.opened()
        end

        return true
    end

    return false
end

function u46:close() -- Line: 2281; upvalues: ReplicatedStorage (val)
    if not self.isOpen then
        return
    end

    self.isOpen = false
    _G.showing6 = false
    _G.play_showing = false
    self.root.Visible = false

    self:closePopup()

    if self.joinTarget then
        self.joinTarget = nil
        self.dialog:close()
    end

    pcall(function() -- Line: 2294; upvalues: ReplicatedStorage (upval)
        ReplicatedStorage.ViewServerButtonIsOpen:FireServer(false)
    end)

    if self.handlers.closed then
        self.handlers.closed()
    end
end

function u46.setVisible(a1, a2) -- Line: 2302
    a1.visible = a2
    a1.root.Visible = a2 and a1.isOpen

    if not a2 then
        a1:closePopup()
    end
end

function u46.destroy(a1) -- Line: 2310; upvalues: ReplicatedStorage (val)
    if a1.isOpen then
        _G.showing6 = false
        _G.play_showing = false

        pcall(function() -- Line: 2314; upvalues: ReplicatedStorage (upval)
            ReplicatedStorage.ViewServerButtonIsOpen:FireServer(false)
        end)
    end

    a1.isOpen = false
    a1.maid:clean()
    a1.root:Destroy()
end

return u46