-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageConcept.Dealer
-- Decompile time: 406.68 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local TweenService = game:GetService("TweenService")
local Theme = require(script.Parent.Theme)
local Ui = require(script.Parent.Ui)
local Bridge = require(script.Parent.Bridge)
local Popup = require(script.Parent.Popup)
local u40 = {}
u40.__index = u40
local u41 = {
    {id = "Joe's Shack", label = "Joe's Shack", sub = "Joe's Shack, priced in Yen"},
    {id = "Crafting", label = "Blueprints", sub = "Blueprints, crafted from materials"},
    {id = "Support", label = "Support", sub = "Support vehicles, priced in Yen"},
}
local u45 = {}

for i, v in ipairs(u41) do
    u45[v.id] = v
end

local u58 = {"hulls", "turrets", "guns"}
local u62 = {"ground", "air"}
local u65 = {
    hulls = "h",
    turrets = "t",
    guns = "g",
    ground = "s",
    air = "s",
}
local u66 = {h = 1, t = 2, g = 3, s = 4}
local u67 = {
    hulls = "Hulls",
    turrets = "Turrets",
    guns = "Guns",
    ground = "Ground",
    air = "Air",
}
local u68 = {
    hulls = "HULL",
    turrets = "TURRET",
    guns = "GUN",
    ground = "GROUND",
    air = "AIR",
}
local u69 = {"Eyeball Mk.1", "Stereoscopic", "Laser"}
local u77 = Color3.fromRGB(255, 213, 0)

local function metrics(a1) -- Line: 34
    if a1 then
        return {
            compact = true,
            side = 4,
            filterTop = 6,
            filterH = 36,
            stripH = 30,
            detailW = 252,
            gap = 8,
            cols = 3,
            cardH = 118,
            cardGap = 8,
            testBarH = 44,
            mainH = 46,
            subH = 34,
        }
    end

    return {
        compact = false,
        side = 16,
        filterTop = 14,
        filterH = 44,
        railW = 72,
        tierH = 44,
        detailW = 436,
        gap = 16,
        cols = 4,
        cardH = 176,
        cardGap = 12,
        testBarH = 64,
        mainH = 64,
        subH = 44,
    }
end

local u79 = {}

local function lazy(a1) -- Line: 71; upvalues: u79 (val), ReplicatedStorage (val)
    if u79[a1] == nil then
        local success, err = pcall(function() -- Line: 73; upvalues: ReplicatedStorage (upval), a1 (val)
            return require(ReplicatedStorage:WaitForChild(a1, 5))
        end)
        u79[a1] = success and err or false
    end

    return u79[a1] or nil
end

local function realCategory(a1) -- Line: 81
    if a1 ~= "ground" and a1 ~= "air" then
        return a1
    end

    return "hulls"
end

local function isSupportCat(a1) -- Line: 85
    local v1 = true

    if a1 ~= "ground" then
        v1 = a1 == "air"
    end

    return v1
end

local function index(a1, a2) -- Line: 89
    if type(a1) ~= "table" then
        return nil
    end

    local v1 = a1[a2]

    if v1 == nil then
        v1 = a1[tostring(a2)]
    end

    return v1
end

local function ownsIn(a1, a2, a3, a4) -- Line: 100
    local v1 = false

    if type(a1) == "table" then
        v1 = false

        if type(a1[a2]) == "table" then
            v1 = a1[a2][a3]
        end
    end

    local v2 = false

    if type(v1) == "table" then
        v2 = table.find(v1, a4) ~= nil
    end

    return v2
end

local function ownsEntry(a1, a2, a3) -- Line: 105
    local v1, v2

    if a2.dealer == "Crafting" then
        local nameactual = a2.nameactual
        v2 = false

        if type(a1) == "table" then
            v2 = false

            if type(a1.blueprints) == "table" then
                v2 = a1.blueprints[a3]
            end
        end

        v1 = false

        if type(v2) == "table" then
            v1 = table.find(v2, nameactual) ~= nil
        end

        if v1 then
            return true
        end
    end

    local nameactual_2 = a2.nameactual
    v2 = false

    if type(a1) == "table" then
        v2 = false

        if type(a1.normal) == "table" then
            v2 = a1.normal[a3]
        end
    end

    v1 = false

    if type(v2) == "table" then
        v1 = table.find(v2, nameactual_2) ~= nil
    end

    return v1
end

local function rarityOf(a1) -- Line: 112; upvalues: Theme (val)
    return Theme.rarity[a1] or Theme.rarity.Common
end

local function moduleImage(a1) -- Line: 116
    if type(a1) == "number" then
        return "rbxthumb://type=Asset&id=" .. (tostring(a1)) .. "&w=420&h=420"
    end

    if type(a1) == "string" and a1:match("^%d+$") then
        return "rbxthumb://type=Asset&id=" .. (tostring(a1)) .. "&w=420&h=420"
    end

    return not (type(a1) ~= "string") and a1 or ""
end

local function canon(a1, a2) -- Line: 123; upvalues: u79 (val), ReplicatedStorage (val)
    if u79.ModuleOrigin == nil then
        local u4 = "ModuleOrigin"
        local success, err = pcall(function() -- Line: 73; upvalues: ReplicatedStorage (upval), u4 (val)
            return require(ReplicatedStorage:WaitForChild(u4, 5))
        end)
        u79.ModuleOrigin = success and err or false
    end

    local v1 = u79.ModuleOrigin or nil

    if v1 and v1.canon then
        local success_2, err_2 = pcall(v1.canon, a1, a2)

        if success_2 and err_2 then
            return err_2
        end
    end

    if a2 ~= nil and a2 ~= "" then
        return (tostring(a2))
    end

    return "Unspecified"
end

local function gs(a1, ...) -- Line: 137; upvalues: u79 (val), ReplicatedStorage (val)
    if u79.GarageStats == nil then
        local u3 = "GarageStats"
        local success, err = pcall(function() -- Line: 73; upvalues: ReplicatedStorage (upval), u3 (val)
            return require(ReplicatedStorage:WaitForChild(u3, 5))
        end)
        u79.GarageStats = success and err or false
    end

    local v1 = u79.GarageStats or nil

    if v1 and v1[a1] then
        local success_2, err_2 = pcall(v1[a1], ...)

        if success_2 then
            return err_2
        end
    end

    return nil
end

local function round1(a1) -- Line: 148; upvalues: gs (val)
    local v1 = tonumber(a1)

    if not v1 then
        return nil
    end

    return gs("round1", v1) or math.floor(v1 * 10 + 0.5) / 10
end

local function fmt(a1) -- Line: 156
    local v1 = tonumber(a1)

    if not v1 then
        return nil
    end

    if v1 == math.floor(v1) then
        return (tostring(v1))
    end

    return (tostring((math.floor(v1 * 100 + 0.5)) / 100))
end

local function ammoStorage(a1) -- Line: 167
    local v1 = tonumber(a1)

    if not v1 then
        return nil
    end

    return v1 > 0 and (tostring((math.floor(v1 * 1000 + 0.5)) / 10)) .. " units" or "None"
end

local function limitsText(a1) -- Line: 175
    if type(a1) ~= "string" then
        return nil
    end

    return ((a1:gsub("%s", "")):gsub(",", " / ")) .. "°"
end

local function zoomText(a1) -- Line: 182; upvalues: gs (val)
    if typeof(a1) ~= "Vector2" then
        return nil
    end

    local v1 = tonumber(a1.X)
    local v2 = tostring(if v1 then gs("round1", v1) or math.floor(v1 * 10 + 0.5) / 10 else nil)
    local v3 = tonumber(a1.Y)

    return v2
        .. "x to "
            .. (tostring(if v3 then gs("round1", v3) or math.floor(v3 * 10 + 0.5) / 10 else nil))
                .. "x"
end

local function countdown(a1) -- Line: 189
    local v1 = math.max(0, (math.floor(a1)))
    local v2 = math.floor(v1 / 86400)
    local v3 = math.floor(v1 % 86400 / 3600)
    local v4 = math.floor(v1 % 3600 / 60)

    if v2 > 0 then
        return string.format("%dd %dh", v2, v3)
    end

    if v3 > 0 then
        return string.format("%dh %dm", v3, v4)
    end

    return string.format("%dm", (math.max(1, v4)))
end

local function packWindow(a1) -- Line: 202
    local v1 = os.time()
    local v2 = tonumber(a1.windowstart)
    local v3 = tonumber(a1.window)

    if v2 and v1 < v2 then
        return false, "before", v2
    end

    if v3 and v3 <= v1 then
        return false, "after", nil
    end

    if not v2 and not v3 then
        return true, "none", nil
    end

    return true, "during", v3
end

local function setDesks(a1) -- Line: 216; upvalues: CollectionService (val)
    for i, v in ipairs(CollectionService:GetTagged("cd")) do
        pcall(function() -- Line: 218; upvalues: v (val), a1 (val)
            v.MaxActivationDistance = a1
        end)
    end
end

local function deskCamera(a1) -- Line: 224
    pcall(function() -- Line: 225; upvalues: a1 (val)
        local v1
        local v2 = a1 and workspace.yaarhoonk.blueprrr.bp["Meshes/Desk_Plane.003"]
            or workspace.yaarhoonk.Desk.Screen["Meshes/OldPc_Circle.002"]
        local CFrame_2 = v2.CFrame
        local v3 = a1 and CFrame.new(0, 1.4, -7) or CFrame.new(0, 0.5, -7)
        local v4 = CFrame_2 * v3
        v1, v3 = CFrame.new(v4.Position, v2.Position):ToOrientation()
        shared.xPos = v4.Position.X
        shared.yPos = v4.Position.Y
        shared.zPos = v4.Position.Z
        shared.xAngle = math.deg(v3)
        shared.yAngle = math.deg(v1)
    end)
end

local function priceText(a1, a2) -- Line: 237; upvalues: Ui (val)
    return (if a1 ~= "quid" then
        if a1 ~= "tokens" then if a1 ~= "robux" then "💴 " else "R$ " else "⭐ "
    else
        "💷 ")
        .. Ui.commas(a2)
end

local function balance(a1) -- Line: 242; upvalues: Bridge (val)
    local state = Bridge.state

    if a1 == "quid" then
        return tonumber(state.quid) or 0
    end

    if a1 == "tokens" then
        return tonumber(state.tokens) or 0
    end

    return tonumber(state.yen) or 0
end

local function currencyName(a1) -- Line: 252
    if a1 == "quid" then
        return "Quid"
    end

    if a1 == "tokens" then
        return "Tokens"
    end

    return "Yen"
end

function u40.new(a1, a2, a3) -- Line: 256; upvalues: u40 (val), metrics (val), Ui (val), Bridge (val)
    local u6 = setmetatable(
        {},
        u40
    )
    u6.stage = a1
    u6.dialog = a2
    u6.handlers = a3
    u6.M = metrics(a1.compact)
    u6.maid = Ui.maid()
    u6.isOpen = false
    u6.visible = true
    u6.active = true
    u6.dealer = "Joe's Shack"
    u6.cat = "hulls"
    u6.tier = 1
    u6.tierPicked = false
    u6.selection = nil
    u6.pendingSelect = nil
    u6.search = ""
    u6.nation = nil
    u6.era = nil
    u6.testMode = false
    u6.testBuild = {}
    u6.statCache = {}
    u6.statPending = {}
    u6.kills = nil
    u6.buying = false

    u6:buildUi()

    u6.maid:give(
        (Bridge.changed:Connect(function(a1) -- Line: 283; upvalues: u6 (val)
            if a1 == "dealer" then
                u6:onData()
                return
            end

            if a1 == "wallet" and u6.isOpen then
                u6:renderDetails()
            end
        end))
    )

    task.spawn(function() -- Line: 290; upvalues: Bridge (upval), u6 (val)
        local dealer = Bridge.gui:WaitForChild("dealer", 30)
        local BG = dealer

        if BG then
            BG = dealer:WaitForChild("BG", 10)
        end

        if not BG then
            return
        end

        u6.maid:give(
            ((BG:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 296; upvalues: BG (val), u6 (upval)
                if BG.Visible and u6.active then
                    task.defer(function() -- Line: 298; upvalues: BG (upval), u6 (upval)
                        if BG.Visible and u6.active then
                            BG.Visible = false
                            local dealer = if shared.phoameopen then
                                "Crafting"
                            else
                                if _G.lastscreen ~= "blueprint" then
                                    not (u6.dealer == "Crafting") and u6.dealer or "Joe's Shack"
                                else
                                    "Crafting"

                            if u6.handlers.legacyOpened then
                                u6.handlers.legacyOpened(dealer)
                            end
                        end
                    end)
                end
            end))
        )
    end)

    return u6
end

function u40:buildUi() -- Line: 314; upvalues: Ui (val), Theme (val), u41 (val), Popup (val)
    local button_2, v1, v2, v3, v4, v5
    local M = self.M
    local compact = M.compact
    local v6 = Ui.frame({
        Name = "Dealer",
        BackgroundTransparency = 0.12,
        Visible = false,
        ZIndex = 10,
        Active = true,
        BackgroundColor3 = Theme.dim,
        Size = UDim2.fromScale(1, 1),
        Parent = self.stage.root,
    })
    self.root = v6
    local v7 = Ui.frame({BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, M.filterH), Parent = v6})
    self.filter = v7
    local v8 = Ui.frame({
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, M.filterH),
        Parent = v7,
    })
    local v9 = if not compact then 16 else 8

    Ui.list(v8, Enum.FillDirection.Horizontal, v9, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    local v10 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, M.filterH),
        Parent = v8,
    })
    Ui.list(v10, Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    self.dealerTabs = {}

    for i, v in ipairs(u41) do
        v1 = Ui.button({
            Text = v.label,
            TextSize = if not compact then 13 else 12,
            FontFace = Theme.heavy,
            TextColor3 = Theme.textDim,
            BackgroundColor3 = Color3.fromRGB(20, 20, 20),
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, M.filterH),
            LayoutOrder = i,
            Parent = v10,
        })
        v4 = if not compact then 16 else 10
        v5 = if not compact then 16 else 10

        Ui.pad(v1, v4, 0, v5, 0)

        v2 = Ui.frame({
            Visible = false,
            BackgroundColor3 = Theme.accent,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, if not compact then -16 else -10, 1, 0),
            Size = UDim2.new(1, if not compact then 32 else 20, 0, 3),
            Parent = v1,
        })
        self.dealerTabs[v.id] = {button = v1, line = v2}

        self.maid:give(
            (v1.Activated:Connect(function() -- Line: 359; upvalues: self (val), v (val)
                self:setDealer(v.id)
            end))
        )
    end

    local frame_5 = Ui.frame
    local v11 = {
        LayoutOrder = 2,
        BackgroundColor3 = Color3.fromRGB(46, 46, 46),
        Size = UDim2.fromOffset(1, if not compact then 28 else 22),
        Parent = v8,
    }

    frame_5(v11)

    v10 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, M.filterH),
        Parent = v8,
    })
    Ui.list(v10, Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    self.catTabs = v10
    self.catButtons = {}
    local frame_7 = Ui.frame
    local v12 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, M.filterH),
        Parent = v7,
    }
    local u142 = frame_7(v12)
    local v13 = if not compact then 8 else 4

    Ui.list(u142, Enum.FillDirection.Horizontal, v13, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)

    local function filterButton(a1, a2, a3) -- Line: 379; upvalues: Ui (upval), M (val), u142 (val), compact (val)
        local v1 = Ui.button({
            Text = "",
            BackgroundColor3 = Color3.fromRGB(20, 20, 20),
            Size = UDim2.fromOffset(a2, M.filterH),
            LayoutOrder = a3,
            Parent = u142,
        })
        local v2 = Ui.stroke(v1, Color3.fromRGB(46, 46, 46), 1)
        local text = Ui.text

        return v1,
            (text({
                Text = a1,
                TextSize = if not compact then 13 else 12,
                Position = UDim2.fromOffset(if not compact then 12 else 8, 0),
                Size = UDim2.new(1, if not compact then -24 else -16, 1, 0),
                Parent = v1,
            })), v2
    end

    if compact then
        v12, v11 = filterButton("Search", 64, 1)
        v11.TextXAlignment = Enum.TextXAlignment.Center

        self.maid:give(
            (v12.Activated:Connect(function() -- Line: 401; upvalues: self (val)
                self:setSearchOpen(not self.searchOpen)
            end))
        )

        self.searchToggle = v12
    end

    if not compact then
        self.searchBox = self:makeSearchBox(
            Ui.frame({
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromOffset(250, M.filterH),
                Parent = u142,
            }),
            "Search modules"
        )
    end

    v12, v11 = filterButton("All nations", if not compact then 150 else 92, 2)
    self.nationButton = v12
    self.nationLabel = v11
    v12, v11 = filterButton("All eras", if not compact then 130 else 80, 3)
    self.eraButton = v12
    self.eraLabel = v11

    self.maid:give(
        (self.nationButton.Activated:Connect(function() -- Line: 412; upvalues: self (val)
            self.popup:open(
                self.nationButton,
                self:originOptions("Nation"),
                self.nation or "",
                function(a1) -- Line: 413; upvalues: self (upval)
                    self.nation = not (a1 == "") and a1 or nil
                    self:render()
                end,
                {minWidth = 200}
            )
        end))
    )

    self.maid:give(
        (self.eraButton.Activated:Connect(function() -- Line: 418; upvalues: self (val)
            self.popup:open(
                self.eraButton,
                self:originOptions("Era"),
                self.era or "",
                function(a1) -- Line: 419; upvalues: self (upval)
                    self.era = not (a1 == "") and a1 or nil
                    self:render()
                end,
                {minWidth = 170}
            )
        end))
    )

    v12, v11, v9 = filterButton(if not compact then "Test modules" else "Test", if not compact then 150 else 56, 4)
    v11.TextXAlignment = Enum.TextXAlignment.Center
    v11.FontFace = Theme.heavy
    self.testToggle = {button = v12, label = v11, stroke = v9}

    self.maid:give(
        (v12.Activated:Connect(function() -- Line: 428; upvalues: self (val)
            self:setTestMode(not self.testMode)
        end))
    )

    if not compact then
        v12 = Ui.frame({
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(M.railW, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = v6,
        })
        Ui.list(v12, Enum.FillDirection.Vertical, 4, Enum.HorizontalAlignment.Center)

        self.rail = v12
    else
        v9 = Ui.new(
            "ScrollingFrame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 0,
                CanvasSize = UDim2.new(),
                AutomaticCanvasSize = Enum.AutomaticSize.X,
                ScrollingDirection = Enum.ScrollingDirection.X,
                Parent = v6,
            }
        )
        Ui.list(v9, Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

        self.rail = v9
        v9 = Ui.frame({BackgroundTransparency = 1, Visible = false, Parent = v6})
        self.searchRow = v9
        self.searchBox = self:makeSearchBox(
            Ui.frame({BackgroundTransparency = 1, Size = UDim2.new(1, -40, 1, 0), Parent = v9}),
            "Search modules"
        )

        self.maid:give(
            ((Ui.button({
                Text = "X",
                TextSize = 13,
                FontFace = Theme.heavy,
                BackgroundColor3 = Color3.fromRGB(26, 26, 26),
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.fromScale(1, 0),
                Size = UDim2.new(0, 36, 1, 0),
                Parent = v9,
            })).Activated:Connect(function() -- Line: 458; upvalues: self (val)
                self:setSearchOpen(false)
            end))
        )
    end

    local text = Ui.text
    local v14 = {
        Text = "TIER",
        TextSize = 10,
        LayoutOrder = 0,
        FontFace = Theme.heavy,
        TextColor3 = Theme.textMute,
        TextXAlignment = Enum.TextXAlignment.Center,
    }
    v1 = compact and UDim2.fromOffset(36, M.stripH) or UDim2.new(1, 0, 0, 20)
    v14.Size = v1
    v14.Parent = self.rail
    v8 = text(v14)
    v8.TextTruncate = Enum.TextTruncate.None
    self.tierButtons = {}

    for i2 = 1, 13 do
        button_2 = Ui.button
        v3 = {Text = tostring(i2)}
        v3.TextSize = if not compact then 16 else 13
        v3.FontFace = Theme.number
        v3.TextColor3 = Theme.textDim
        v3.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        v4 = compact and UDim2.fromOffset(36, M.stripH)
            or UDim2.new(1, 0, 0, M.tierH)
        v3.Size = v4
        v3.LayoutOrder = i2
        v3.Parent = self.rail
        v8 = button_2(v3)
        v2 = Ui.stroke(v8, Theme.line, 1)
        self.tierButtons[i2] = {button = v8, stroke = v2}

        self.maid:give(
            (v8.Activated:Connect(function() -- Line: 491; upvalues: self (val), i2 (val)
                self:setTier(i2)
            end))
        )
    end

    v13 = Ui.frame({BackgroundTransparency = 1, Parent = v6})
    self.column = v13
    v14 = Ui.frame({
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, if not compact then 24 else 0),
        Visible = not compact,
        Parent = v13,
    })
    self.headerTitle = Ui.text({
        Text = "",
        RichText = true,
        TextSize = 16,
        FontFace = Theme.heavy,
        Size = UDim2.new(0.6, 0, 1, 0),
        Parent = v14,
    })
    self.headerSub = Ui.text({
        Text = "",
        TextSize = 12,
        TextColor3 = Theme.textMute,
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0.4, 0, 1, 0),
        Parent = v14,
    })
    v14 = Ui.new(
        "ScrollingFrame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 4,
            CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarImageColor3 = Theme.lineHeavy,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            Parent = v13,
        }
    )
    v4 = if not compact then 12 else 8

    Ui.list(v14, Enum.FillDirection.Vertical, v4)
    Ui.pad(v14, 0, 2, 10, 8)

    self.scroll = v14
    self.empty = Ui.text({
        Text = "",
        TextWrapped = true,
        Visible = false,
        TextSize = if not compact then 14 else 12,
        TextColor3 = Theme.textMute,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextTruncate = Enum.TextTruncate.None,
        Size = UDim2.new(1, 0, 0, 60),
        Position = UDim2.fromOffset(0, if not compact then 60 else 20),
        Parent = v13,
    })

    self:buildTestBar()
    self:buildDetails()
    self:buildFolderSheet()

    self.popup = Popup.new(self.stage, v6, 40)
    self:layout()

    self.maid:give(
        ((self.stage.root:GetPropertyChangedSignal("Size")):Connect(function() -- Line: 547; upvalues: self (val)
            self:layout()
        end))
    )
end

function u40:makeSearchBox(a2, a3) -- Line: 552; upvalues: Ui (val), Theme (val)
    local u36 = Ui.new(
        "TextBox",
        {
            Text = "",
            ClearTextOnFocus = false,
            BorderSizePixel = 0,
            PlaceholderText = a3,
            PlaceholderColor3 = Color3.fromRGB(125, 125, 125),
            TextSize = if not self.M.compact then 13 else 13,
            FontFace = Theme.bold,
            TextColor3 = Theme.text,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            BackgroundColor3 = Color3.fromRGB(20, 20, 20),
            Size = UDim2.fromScale(1, 1),
            Parent = a2,
        }
    )
    Ui.pad(u36, 12, 0, 12, 0)
    Ui.stroke(u36, Color3.fromRGB(46, 46, 46), 1)

    local u55 = 0
    self.maid:give(
        ((u36:GetPropertyChangedSignal("Text")):Connect(function()
            -- Line: 571
            -- upvalues: u55 (ref), u36 (val), self (val)
            u55 = u55 + 1
            local u2 = u55

            task.delay(
                0.2,
                function() -- Line: 574; upvalues: u2 (val), u55 (upval), u36 (upval), self (upval)
                    if u2 ~= u55 then
                        return
                    end

                    local v1 = (u36.Text:gsub("^%s+", "")):gsub("%s+$", "")

                    if v1 ~= self.search then
                        self.search = v1
                        self:render()
                    end
                end
            )
        end))
    )

    return u36
end

function u40:setSearchOpen(a2) -- Line: 588
    self.searchOpen = not not a2

    if self.searchRow then
        self.searchRow.Visible = self.searchOpen
        self.rail.Visible = not self.searchOpen
    end

    if a2 then
        if self.searchBox then
            self.searchBox:CaptureFocus()
        end

        return
    end

    self.searchBox.Text = ""
    self.search = ""

    self:render()
end

function u40:buildTestBar() -- Line: 603; upvalues: Ui (val), Theme (val)
    local testSlots, text_2, v1
    local M = self.M
    local compact = M.compact
    local v2 = Ui.frame({
        Visible = false,
        BackgroundColor3 = Color3.fromRGB(15, 15, 15),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0, M.testBarH),
        Parent = self.column,
    })

    Ui.stroke(v2, Theme.accent, 1)

    self.testBar = v2
    local v3 = Ui.button(
        {
            Text = if not compact then "LAUNCH TEST" else "LAUNCH",
            TextSize = if not compact then 14 else 12,
            FontFace = Theme.heavy,
            TextColor3 = Theme.ink,
            BackgroundColor3 = Theme.accent,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, if not compact then -10 else -6, 0.5, 0),
            Size = UDim2.fromOffset(if not compact then 150 else 76, M.testBarH - (if not compact then 20 else 12)),
            Parent = v2,
        },
        Color3.fromRGB(205, 216, 255)
    )
    local v4 = Ui.button({
        Text = "Clear",
        TextSize = if not compact then 13 else 11,
        FontFace = Theme.heavy,
        BackgroundColor3 = Color3.fromRGB(26, 26, 26),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, if not compact then -170 else -88, 0.5, 0),
        Size = UDim2.fromOffset(if not compact then 76 else 48, M.testBarH - (if not compact then 20 else 12)),
        Parent = v2,
    })
    self.launchButton = v3

    self.maid:give(
        (v3.Activated:Connect(function() -- Line: 638; upvalues: self (val)
            self:launchTest()
        end))
    )

    self.maid:give(
        (v4.Activated:Connect(function() -- Line: 641; upvalues: self (val)
            self.testBuild = {}
            self:renderTestBar()
        end))
    )

    v4 = Ui.frame({
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(if not compact then 14 else 8, 0),
        Size = UDim2.new(1, if not compact then -274 else -156, 1, 0),
        Parent = v2,
    })
    Ui.list(v4, Enum.FillDirection.Horizontal, if not compact then 12 else 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    self.testSlots = {}

    for i, v in ipairs({"hull", "turret", "gun"}) do
        v3 = Ui.frame({
            BackgroundTransparency = 1,
            Size = UDim2.new(0.3333333333333333, if not compact then -8 else -4, 1, 0),
            LayoutOrder = i,
            Parent = v4,
        })
        Ui.text({
            TextSize = 9,
            Text = string.upper(v),
            FontFace = Theme.heavy,
            TextColor3 = Theme.accent,
            Position = UDim2.fromOffset(0, if not compact then 12 else 6),
            Size = UDim2.new(1, 0, 0, 12),
            Parent = v3,
        })

        testSlots = self.testSlots
        text_2 = Ui.text
        v1 = {
            Text = "",
            TextSize = if not compact then 13 else 11,
            FontFace = Theme.italic,
            Position = UDim2.fromOffset(0, if not compact then 28 else 20),
            Size = UDim2.new(1, 0, 0, 16),
            Parent = v3,
        }
        testSlots[v] = (text_2(v1))
    end
end

function u40:buildDetails() -- Line: 675; upvalues: Ui (val), Theme (val)
    local frame_6, new_5, v1, v2, v3, v4, v5
    local M = self.M
    local compact = M.compact
    local v6 = Ui.frame({
        ClipsDescendants = true,
        BackgroundColor3 = Color3.fromRGB(15, 15, 15),
        Parent = self.root,
    })

    Ui.stroke(v6, Theme.line, 1)

    self.details = v6
    self.dBar = Ui.frame({
        ZIndex = 2,
        BackgroundColor3 = Theme.accent,
        Size = UDim2.new(1, 0, 0, 3),
        Parent = v6,
    })
    local v7 = M.mainH + 8 + M.subH
    local v8 = v7 + (if not compact then 18 else 10)
    v7 = Ui.new(
        "ScrollingFrame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            Position = UDim2.fromOffset(0, 3),
            Size = UDim2.new(1, 0, 1, -(3 + v8)),
            CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarImageColor3 = Theme.lineHeavy,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            Parent = v6,
        }
    )
    local v9 = if not compact then 18 else 12
    local v10 = if not compact then 16 else 10
    local v11 = if not compact then 18 else 12

    Ui.pad(v7, v9, v10, v11, 10)

    v10 = if not compact then 10 else 6
    Ui.list(v7, Enum.FillDirection.Vertical, v10)

    self.dScroll = v7
    local v12 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = v7,
    })
    local v13 = Ui.list(v12, Enum.FillDirection.Horizontal, 6)
    v13.Wraps = true
    self.dChips = v12
    self.dName = Ui.text({
        Text = "",
        TextWrapped = true,
        LayoutOrder = 2,
        TextSize = if not compact then 30 else 18,
        FontFace = Theme.heavy,
        TextTruncate = Enum.TextTruncate.None,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, if not compact then 32 else 20),
        Parent = v7,
    })
    self.dOrigin = Ui.text({
        Text = "",
        RichText = true,
        LayoutOrder = 3,
        TextSize = if not compact then 13 else 11,
        TextColor3 = Theme.textDim,
        Size = UDim2.new(1, 0, 0, if not compact then 16 else 14),
        Parent = v7,
    })
    self.dDesc = Ui.text({
        Text = "",
        TextWrapped = true,
        LayoutOrder = 4,
        TextSize = if not compact then 13 else 11,
        FontFace = Font.new(Theme.gotham, Enum.FontWeight.Medium, Enum.FontStyle.Italic),
        TextColor3 = Theme.textMute,
        TextTruncate = Enum.TextTruncate.None,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 14),
        Parent = v7,
    })

    if not compact then
        v13 = Ui.frame({
            LayoutOrder = 5,
            BackgroundColor3 = Color3.fromRGB(20, 23, 20),
            Size = UDim2.new(1, 0, 0, 150),
            Parent = v7,
        })
        self.dImage = Ui.image({
            Image = "",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(1, -16, 1, -16),
            Parent = v13,
        })
        self.dArt = v13
    end

    v12 = Ui.frame({
        LayoutOrder = 6,
        BackgroundColor3 = Theme.line,
        Size = UDim2.new(1, 0, 0, if not compact then 58 else 44),
        Parent = v7,
    })
    self.dKeysFrame = v12
    self.dKeys = {}

    for i = 1, 3 do
        frame_6 = Ui.frame
        v2 = {BackgroundColor3 = Color3.fromRGB(15, 15, 15)}
        new_5 = UDim2.new
        v5 = if i ~= 1 then 1 else 1
        v2.Position = new_5((i - 1) / 3, v5, 0, 1)
        v2.Size = UDim2.new(0.3333333333333333, if i ~= 3 then -1 else -2, 1, -2)
        v2.Parent = v12
        v1 = frame_6(v2)
        v4 = if not compact then 10 else 7
        v5 = if not compact then 8 else 5

        Ui.pad(v1, v4, v5, 4, 4)

        v2 = Ui.text({
            Text = "-",
            RichText = true,
            TextSize = if not compact then 20 else 15,
            FontFace = Theme.number,
            Size = UDim2.new(1, 0, 0, if not compact then 22 else 17),
            Parent = v1,
        })
        v3 = Ui.text({
            Text = "",
            TextSize = 9,
            FontFace = Theme.heavy,
            TextColor3 = Theme.textMute,
            Position = UDim2.fromOffset(0, if not compact then 25 else 19),
            Size = UDim2.new(1, 0, 0, 12),
            Parent = v1,
        })
        self.dKeys[i] = {value = v2, caption = v3}
    end

    v12 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 7,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = v7,
    })
    v1 = if not compact then 7 else 5

    Ui.list(v12, Enum.FillDirection.Vertical, v1)

    self.dRows = v12
    v12 = Ui.frame({
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0, v8),
        Parent = v6,
    })
    v11 = if not compact then 18 else 12
    v2 = if not compact then 18 else 12
    v3 = if not compact then 18 else 10

    Ui.pad(v12, v11, 0, v2, v3)

    v7 = Ui.button(
        {
            BackgroundColor3 = Theme.accent,
            Size = UDim2.new(1, 0, 0, M.mainH),
            Parent = v12,
        },
        Color3.fromRGB(205, 216, 255)
    )
    self.mainTitle = Ui.text({
        Text = "",
        TextSize = if not compact then 20 else 15,
        FontFace = Theme.heavy,
        TextColor3 = Theme.ink,
        Position = UDim2.fromOffset(if not compact then 20 else 12, if not compact then 12 else 6),
        Size = UDim2.new(1, -70, 0, if not compact then 24 else 18),
        Parent = v7,
    })
    self.mainSub = Ui.text({
        Text = "",
        TextSize = if not compact then 15 else 11,
        FontFace = Theme.number,
        TextColor3 = Theme.ink,
        Position = UDim2.fromOffset(if not compact then 20 else 12, if not compact then 37 else 25),
        Size = UDim2.new(1, -70, 0, if not compact then 18 else 14),
        Parent = v7,
    })

    Ui.text({
        Text = "//",
        TextSize = if not compact then 30 else 22,
        FontFace = Theme.number,
        TextColor3 = Theme.ink,
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -14, 0.5, 0),
        Size = UDim2.fromOffset(50, 40),
        Parent = v7,
    })

    self.mainButton = v7
    self.maid:give(
        (v7.Activated:Connect(function() -- Line: 812; upvalues: self (val)
            if self.mainAction and not self.buying then
                self.mainAction()
            end
        end))
    )

    v7 = Ui.frame({
        Visible = false,
        BackgroundColor3 = Color3.fromRGB(21, 21, 21),
        Size = UDim2.new(1, 0, 0, M.mainH),
        Parent = v12,
    })
    self.infoStroke = Ui.stroke(v7, Color3.fromRGB(58, 58, 58), 1)
    self.infoTitle = Ui.text({
        Text = "",
        TextSize = if not compact then 15 else 13,
        FontFace = Theme.heavy,
        Position = UDim2.fromOffset(if not compact then 18 else 12, if not compact then 13 else 6),
        Size = UDim2.new(1, -24, 0, if not compact then 20 else 16),
        Parent = v7,
    })
    self.infoSub = Ui.text({
        Text = "",
        TextWrapped = true,
        TextSize = if not compact then 12 else 10,
        TextColor3 = Theme.textMute,
        TextTruncate = Enum.TextTruncate.None,
        TextYAlignment = Enum.TextYAlignment.Top,
        Position = UDim2.fromOffset(if not compact then 18 else 12, if not compact then 35 else 23),
        Size = UDim2.new(1, -24, 0, if not compact then 24 else 22),
        Parent = v7,
    })
    self.infoBox = v7
    local u950 = (Ui.frame({
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, M.mainH + 8),
        Size = UDim2.new(1, 0, 0, M.subH),
        Parent = v12,
    }))

    local function secondary(a1, a2) -- Line: 840; upvalues: Ui (upval), compact (val), Theme (upval), u950 (val)
        local v1 = Ui.button({
            Text = a1,
            TextSize = if not compact then 13 else 12,
            FontFace = Theme.heavy,
            BackgroundColor3 = Color3.fromRGB(21, 21, 21),
            Position = UDim2.new(a2, if a2 ~= 0 then 4 else 0, 0, 0),
            Size = UDim2.new(0.5, -4, 1, 0),
            Parent = u950,
        })
        Ui.stroke(v1, Color3.fromRGB(58, 58, 58), 1)

        return v1
    end

    self.testDriveButton = secondary("Test drive", 0)
    self.inspectButton = secondary("Inspect", 0.5)

    self.maid:give(
        (self.testDriveButton.Activated:Connect(function() -- Line: 855; upvalues: self (val)
            local selection = self.selection

            if selection and selection.entry then
                self:quickTest(selection.entry)
            end
        end))
    )

    self.maid:give(
        (self.inspectButton.Activated:Connect(function() -- Line: 861; upvalues: self (val)
            local selection = self.selection

            if selection then
                self:inspect(selection)
            end
        end))
    )

    self.placeholder = Ui.text({
        Text = "Pick a module to see its stats.",
        TextWrapped = true,
        Visible = false,
        ZIndex = 3,
        BackgroundTransparency = 0,
        TextSize = if not compact then 14 else 12,
        TextColor3 = Theme.textMute,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextTruncate = Enum.TextTruncate.None,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(15, 15, 15),
        Parent = v6,
    })
end

function u40:buildFolderSheet() -- Line: 883; upvalues: Ui (val), Theme (val)
    local compact = self.M.compact
    local u14 = Ui.button(
        {
            BackgroundTransparency = 0.35,
            Visible = false,
            ZIndex = 20,
            BackgroundColor3 = Theme.dim,
            Size = UDim2.fromScale(1, 1),
            Parent = self.root,
        },
        false
    )

    self.maid:give(
        (u14.Activated:Connect(function() -- Line: 893; upvalues: u14 (val)
            u14.Visible = false
        end))
    )

    local v1 = Ui.frame({
        Active = true,
        BackgroundColor3 = Theme.panelDeep,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(if not compact then 560 else 440, if not compact then 520 else 300),
        Parent = u14,
    })
    self.folderPanel = v1

    Ui.stroke(v1, Theme.lineStrong, 1)
    Ui.frame({BackgroundColor3 = Theme.accent, Size = UDim2.new(1, 0, 0, 3), Parent = v1})

    self.folderTitle = Ui.text({
        Text = "",
        RichText = true,
        TextSize = if not compact then 15 else 13,
        FontFace = Theme.heavy,
        Position = UDim2.fromOffset(if not compact then 18 else 12, 3),
        Size = UDim2.new(1, -80, 0, if not compact then 52 else 40),
        Parent = v1,
    })
    self.maid:give(
        ((Ui.button({
            Text = "X",
            TextSize = 14,
            FontFace = Theme.heavy,
            BackgroundColor3 = Color3.fromRGB(26, 26, 26),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -8, 0, if not compact then 10 else 6),
            Size = UDim2.fromOffset(if not compact then 40 else 34, if not compact then 40 else 34),
            Parent = v1,
        })).Activated:Connect(function() -- Line: 926; upvalues: u14 (val)
            u14.Visible = false
        end))
    )

    local v2 = Ui.new(
        "ScrollingFrame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            Position = UDim2.fromOffset(0, if not compact then 58 else 44),
            Size = UDim2.new(1, 0, 1, -(if not compact then 58 else 44)),
            CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarImageColor3 = Theme.lineHeavy,
            Parent = v1,
        }
    )
    Ui.pad(v2, if not compact then 18 else 12, 0, if not compact then 18 else 12, 12)
    Ui.list(v2, Enum.FillDirection.Vertical, 6)

    self.folderBlocker = u14
    self.folderList = v2
end

function u40:layout() -- Line: 946
    local v1, v2
    local M = self.M
    local Size = self.stage.root.Size
    local Offset = Size.X.Offset
    local Offset_2 = Size.Y.Offset
    local topHeight = self.stage.topHeight or (if not M.compact then 56 else 44)
    local v3 = topHeight + M.filterTop
    self.filter.Position = UDim2.fromOffset(M.side, v3)
    self.filter.Size = UDim2.new(0, Offset - M.side * 2, 0, M.filterH)

    if not M.compact then
        v1 = v3 + M.filterH + 16
        self.rail.Position = UDim2.fromOffset(M.side, v1)
        v2 = M.side + M.railW + M.gap
        local v4 = Offset - v2 - M.gap - M.detailW - M.side
        self.column.Position = UDim2.fromOffset(v2, v1)
        self.column.Size = UDim2.fromOffset(v4, Offset_2 - v1 - M.side)
        self.details.Position = UDim2.fromOffset(Offset - M.side - M.detailW, v1)
        self.details.Size = UDim2.fromOffset(M.detailW, Offset_2 - v1 - M.side)
    else
        local v5 = v3 + M.filterH + 6
        v1 = Offset - M.side * 2 - M.detailW - M.gap
        self.rail.Position = UDim2.fromOffset(M.side, v5)
        self.rail.Size = UDim2.fromOffset(v1, M.stripH)
        self.searchRow.Position = UDim2.fromOffset(M.side, v5)
        self.searchRow.Size = UDim2.fromOffset(v1, M.stripH)
        v2 = v5 + M.stripH + 8
        self.column.Position = UDim2.fromOffset(M.side, v2)
        self.column.Size = UDim2.fromOffset(v1, Offset_2 - v2 - M.side)
        self.details.Position = UDim2.fromOffset(Offset - M.side - M.detailW, v5)
        self.details.Size = UDim2.fromOffset(M.detailW, Offset_2 - v5 - M.side)
    end

    self:layoutScroll()
end

function u40:layoutScroll() -- Line: 979
    local M = self.M
    local v1 = if not M.compact then 36 else 0
    local v2 = self.testMode and M.testBarH + 8 or 0
    self.scroll.Position = UDim2.fromOffset(0, v1)
    self.scroll.Size = UDim2.new(1, 0, 1, -(v1 + v2))
end

function u40.originOptions(a1, a2)
    -- Line: 987
    -- upvalues: Bridge (val), u66 (val), u45 (val), u79 (val), ReplicatedStorage (val)
    local _pairs, attributes, err_2, err_3, success_2, success_3, v1, v2
    local dealer = Bridge.state.dealer
    local v3 = {}
    local v4 = {}
    local v5 = a2

    for k in pairs(u66) do
        _pairs = pairs

        for k2, v in _pairs(
            dealer and dealer.data and dealer.data[k] or {}
        ) do
            if u45[v.dealer] then
                attributes = v.attributes and v.attributes[v5]

                if u79.ModuleOrigin == nil then
                    local u139 = "ModuleOrigin"
                    success_2, err_2 = pcall(function() -- Line: 73; upvalues: ReplicatedStorage (upval), u139 (val)
                        return require(ReplicatedStorage:WaitForChild(u139, 5))
                    end)
                    u79.ModuleOrigin = success_2 and err_2 or false
                end

                v2 = u79.ModuleOrigin or nil

                if not v2 or not v2.canon then
                    v1 = if attributes == nil then
                        "Unspecified"
                    else
                        if attributes ~= "" then tostring(attributes) else "Unspecified"
                else
                    success_3, err_3 = pcall(v2.canon, v5, attributes)
                    v1 = if not success_3 then
                        if attributes == nil then
                            "Unspecified"
                        else
                            if attributes ~= "" then tostring(attributes) else "Unspecified"
                    else
                        if not err_3 then
                            if attributes == nil then
                                "Unspecified"
                            else
                                if attributes ~= "" then tostring(attributes) else "Unspecified"
                        else
                            err_3
                end

                if not v3[v1] then
                    v3[v1] = true
                    table.insert(v4, v1)
                end
            end
        end
    end

    if v5 ~= "Era" then
        table.sort(v4)
    else
        if u79.ModuleOrigin == nil then
            local u21 = "ModuleOrigin"
            local success, err = pcall(function() -- Line: 73; upvalues: ReplicatedStorage (upval), u21 (val)
                return require(ReplicatedStorage:WaitForChild(u21, 5))
            end)
            u79.ModuleOrigin = success and err or false
        end

        v3 = u79.ModuleOrigin or nil
        local u35 = {}
        local _ipairs = ipairs

        for i, i2 in _ipairs(
            v3 and v3.ERAS or {}
        ) do
            u35[i2] = i
        end

        table.sort(
            v4,
            function(a1, a2) -- Line: 1007; upvalues: u35 (val)
                local v1 = u35[a1] or 99
                local v2 = u35[a2] or 99

                if v1 == v2 then
                    return a1 < a2
                end

                return v1 < v2
            end
        )
    end

    local v6 = {{"", if v5 ~= "Era" then "All nations" else "All eras"}}

    for i3, j in ipairs(v4) do
        table.insert(
            v6,
            {j, j}
        )
    end

    return v6
end

function u40:passesOrigin(a2) -- Line: 1024; upvalues: u79 (val), ReplicatedStorage (val)
    local v1, v2
    local attributes = a2.attributes or {}

    if self.nation then
        local Nation = attributes.Nation

        if u79.ModuleOrigin == nil then
            local u10 = "ModuleOrigin"
            local success, err = pcall(function() -- Line: 73; upvalues: ReplicatedStorage (upval), u10 (val)
                return require(ReplicatedStorage:WaitForChild(u10, 5))
            end)
            u79.ModuleOrigin = success and err or false
        end

        v2 = u79.ModuleOrigin or nil

        if not v2 or not v2.canon then
            v1 = if Nation == nil then
                "Unspecified"
            else
                if Nation ~= "" then tostring(Nation) else "Unspecified"
        else
            local success_2, err_2 = pcall(v2.canon, "Nation", Nation)
            v1 = if not success_2 then
                if Nation == nil then
                    "Unspecified"
                else
                    if Nation ~= "" then tostring(Nation) else "Unspecified"
            else
                if not err_2 then
                    if Nation == nil then
                        "Unspecified"
                    else
                        if Nation ~= "" then tostring(Nation) else "Unspecified"
                else
                    err_2
        end

        if v1 ~= self.nation then
            return false
        end
    end

    if self.era then
        local Era = attributes.Era

        if u79.ModuleOrigin == nil then
            local u62 = "ModuleOrigin"
            local success_3, err_3 = pcall(function() -- Line: 73; upvalues: ReplicatedStorage (upval), u62 (val)
                return require(ReplicatedStorage:WaitForChild(u62, 5))
            end)
            u79.ModuleOrigin = success_3 and err_3 or false
        end

        v2 = u79.ModuleOrigin or nil

        if not v2 or not v2.canon then
            v1 = if Era == nil then
                "Unspecified"
            else
                if Era ~= "" then tostring(Era) else "Unspecified"
        else
            local success_4, err_4 = pcall(v2.canon, "Era", Era)
            v1 = if not success_4 then
                if Era == nil then "Unspecified" else if Era ~= "" then tostring(Era) else "Unspecified"
            else
                if not err_4 then
                    if Era == nil then
                        "Unspecified"
                    else
                        if Era ~= "" then tostring(Era) else "Unspecified"
                else
                    err_4
        end

        if v1 ~= self.era then
            return false
        end
    end

    return true
end

function u40.counts(a1) -- Line: 1035; upvalues: Bridge (val)
    local _pairs, dealer_2, dealer_3, nameactual, nameactual_2, owned, v1, v2, v3, v4, v5, v6, v7, v8
    local dealer = Bridge.state.dealer
    local v9 = {}
    local v10 = {}

    for k, v in pairs({h = "hulls", t = "turrets", g = "guns", s = "hulls"}) do
        _pairs = pairs

        for k2, i in _pairs(
            dealer.data and dealer.data[k] or {}
        ) do
            v1 = tonumber(i.tier)

            if v1 and i.dealer then
                dealer_2 = i.dealer
                v3 = v9[i.dealer] or {}
                v9[dealer_2] = v3
                dealer_3 = i.dealer
                v3 = v10[i.dealer] or {}
                v10[dealer_3] = v3
                v2 = v9[i.dealer]
                v2[v1] = (v9[i.dealer][v1] or 0) + 1
                v2 = v10[i.dealer]
                v4 = v10[i.dealer][v1] or 0
                owned = dealer.owned

                if i.dealer ~= "Crafting" then
                    nameactual_2 = i.nameactual
                    v7 = false

                    if type(owned) == "table" then
                        v7 = false

                        if type(owned.normal) == "table" then
                            v7 = owned.normal[v]
                        end
                    end

                    v5 = false

                    if type(v7) == "table" then
                        v5 = table.find(v7, nameactual_2) ~= nil
                    end
                else
                    nameactual = i.nameactual
                    v8 = false

                    if type(owned) == "table" then
                        v8 = false

                        if type(owned.blueprints) == "table" then
                            v8 = owned.blueprints[v]
                        end
                    end

                    v6 = false

                    if type(v8) == "table" then
                        v6 = table.find(v8, nameactual) ~= nil
                    end

                    if not v6 then
                        nameactual_2 = i.nameactual
                        v7 = false

                        if type(owned) == "table" then
                            v7 = false

                            if type(owned.normal) == "table" then
                                v7 = owned.normal[v]
                            end
                        end

                        v5 = false

                        if type(v7) == "table" then
                            v5 = table.find(v7, nameactual_2) ~= nil
                        end
                    else
                        v5 = true
                    end
                end

                v2[v1] = v4 + (if not v5 then 0 else 1)
            end
        end
    end

    return v9, v10
end

function u40:tierLock(a2, a3, a4, a5) -- Line: 1052; upvalues: RunService (val)
    if not RunService:IsStudio() and not self.testMode then
        if not (a3 <= 1) and a2 ~= "Crafting" then
            local v1 = if a2 ~= "Support" then a2 else "Joe's Shack"
            local v2 = a5[v1] and a5[v1][a3 - 1]
            local v3 = a4[v1] and a4[v1][a3 - 1]

            if v2 ~= nil and v3 ~= nil then
                v1 = math.clamp(math.floor(v3 * 0.15), 2, 5)

                if v2 < v1 then
                    return true, v1 - v2
                end

                return false
            end

            return false
        end

        return false
    end

    return false
end

function u40:compute() -- Line: 1072; upvalues: Bridge (val), u65 (val)
    local _pairs, cat, category, collectors, dealer, dealer_2, folders, marked, nameactual, nameactual_2, owned, tier,
        v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21
    local dispatch = 0

    while true do
        if dispatch < 15 then
            if dispatch < 7 then
                if dispatch < 3 then
                    if dispatch < 1 then
                        dealer_2 = Bridge.state.dealer
                        dispatch = if not dealer_2 then 2 else 1
                    else
                        if not (dispatch < 2) then
                            return nil
                        end

                        dispatch = if type(dealer_2.data) == "table" then 3 else 2
                    end
                elseif dispatch < 5 then
                    if dispatch < 4 then
                        cat = self.cat
                        tier = self.tier
                        dealer = self.dealer
                        dispatch = if cat == "ground" then 5 else 4
                    else
                        dispatch = if cat ~= "air" then 6 else 5
                    end
                else
                    v18 = if dispatch < 6 then "hulls" else cat
                    dispatch = 7
                end
            elseif dispatch < 11 then
                if dispatch < 9 then
                    if dispatch < 8 then
                        v19, v20 = self:counts()
                        v21 = dealer_2.data[u65[cat]]
                        dispatch = if v21 then 9 else 8
                    else
                        v21 = {}
                        dispatch = 9
                    end
                elseif dispatch < 10 then
                    collectors = dealer_2.collectors
                    dispatch = if collectors then 11 else 10
                else
                    collectors = {}
                    dispatch = 11
                end
            elseif dispatch < 13 then
                if dispatch < 12 then
                    folders = dealer_2.folders
                    dispatch = if type(folders) == "table" then 13 else 12
                else
                    v1 = nil
                    dispatch = 16
                end
            elseif dispatch < 14 then
                v3 = folders[cat]
                dispatch = if v3 ~= nil then 15 else 14
            else
                v3 = folders[tostring(cat)]
                dispatch = 15
            end
        elseif dispatch < 33 then
            if dispatch < 29 then
                if dispatch < 17 then
                    if dispatch < 16 then
                        v1 = v3
                        dispatch = 16
                    else
                        dispatch = if v1 then 18 else 17
                    end
                elseif dispatch < 18 then
                    v1 = {}
                    dispatch = 18
                else
                    v2 = {}
                    local dispatchExit = nil

                    for k9, i7 in pairs(v1) do
                        local dispatch2 = 19

                        while true do
                            if not (dispatch2 < 20) then
                                local dispatchExit2 = nil

                                for k10, i8 in pairs(i7) do
                                    local dispatch3 = 21

                                    while true do
                                        if not (dispatch3 < 22) then
                                            local dispatchExit3 = nil

                                            for k11, i9 in pairs(i8) do
                                                local dispatch4 = 23

                                                while true do
                                                    if not (dispatch4 < 24) then
                                                        if not (dispatch4 < 25) then
                                                            v2[i9[1]] = true
                                                            break
                                                        end

                                                        if not i9[1] then
                                                            break
                                                        else
                                                            dispatch4 = 25
                                                        end
                                                    elseif type(i9) ~= "table" then
                                                        break
                                                    else
                                                        dispatch4 = 24
                                                    end
                                                end

                                                if dispatchExit3 then
                                                    break
                                                end
                                            end

                                            if not dispatchExit3 then end

                                            break
                                        end

                                        if type(i8) ~= "table" then
                                            break
                                        else
                                            dispatch3 = 22
                                        end
                                    end

                                    if dispatchExit2 then
                                        break
                                    end
                                end

                                if not dispatchExit2 then end

                                break
                            end

                            if type(i7) ~= "table" then
                                break
                            else
                                dispatch2 = 20
                            end
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    dispatch = 29
                end
            elseif dispatch < 31 then
                if dispatch < 30 then
                    v3 = {}
                    _pairs = pairs
                    dispatch = if type(v1) == "table" then 31 else 30
                else
                    v5 = nil
                    dispatch = 34
                end
            elseif dispatch < 32 then
                v7 = v1[tier]
                dispatch = if v7 ~= nil then 33 else 32
            else
                v7 = v1[tostring(tier)]
                dispatch = 33
            end
        elseif dispatch < 47 then
            if dispatch < 35 then
                if dispatch < 34 then
                    v5 = v7
                    dispatch = 34
                else
                    dispatch = if v5 then 36 else 35
                end
            elseif dispatch < 36 then
                v5 = {}
                dispatch = 36
            else
                local dispatchExit4 = nil

                for k12, i10 in _pairs(v5) do
                    local dispatch5 = 37

                    while true do
                        if not (dispatch5 < 45) then
                            table.sort(
                                v8,
                                function(a1, a2) -- Line: 1111
                                    return a1.pos < a2.pos
                                end
                            )

                            v3[k12] = v8
                            break
                        end

                        v8 = {}
                        local dispatchExit5 = nil

                        for k13, i11 in pairs(i10) do
                            local dispatch6 = 38

                            while true do
                                if not (dispatch6 < 39) then
                                    local dispatchExit6 = nil

                                    for k14, i12 in pairs(v21) do
                                        local dispatch7 = 40

                                        while true do
                                            if dispatch7 < 41 then
                                                dispatch7 = if i12.nameactual == i11[1] then 42 else 41
                                            else
                                                if not (dispatch7 < 42) then
                                                    table.insert(
                                                        v8,
                                                        {entry = i12, requires = i11[2], pos = tonumber(k13) or 0}
                                                    )

                                                    dispatchExit6 = 44
                                                    break
                                                end

                                                if i12.name ~= i11[1] then
                                                    break
                                                else
                                                    dispatch7 = 42
                                                end
                                            end
                                        end

                                        if dispatchExit6 then
                                            break
                                        end
                                    end

                                    if not dispatchExit6 then end

                                    break
                                end

                                if type(i11) ~= "table" then
                                    break
                                else
                                    dispatch6 = 39
                                end
                            end

                            if dispatchExit5 then
                                break
                            end
                        end

                        dispatch5 = 45
                    end

                    if dispatchExit4 then
                        break
                    end
                end

                dispatch = 47
            end
        elseif not (dispatch < 101) then
            if not (dispatch < 125) then
                table.sort(
                    v7,
                    function(a1, a2) -- Line: 1195
                        return a1.name < a2.name
                    end
                )
                return {
                    groups = v6,
                    packs = v7,
                    total = v19,
                    owned = v20,
                    tierLocked = v4,
                }
            end

            v7 = {}
            local dispatchExit9 = nil

            for k16, i15 in pairs(collectors) do
                local dispatch10 = 102

                while true do
                    if dispatch10 < 113 then
                        if dispatch10 < 107 then
                            if dispatch10 < 104 then
                                if dispatch10 < 103 then
                                    if type(i15) ~= "table" then
                                        break
                                    else
                                        dispatch10 = 103
                                    end
                                elseif tonumber(i15.tier) ~= tier then
                                    break
                                else
                                    dispatch10 = 104
                                end
                            elseif dispatch10 < 105 then
                                v5 = true
                                dispatch10 = if not i15.support then 111 else 105
                            elseif dispatch10 < 106 then
                                v9 = true
                                dispatch10 = if cat == "ground" then 109 else 106
                            else
                                dispatch10 = if cat == "air" then 108 else 107
                            end
                        elseif dispatch10 < 110 then
                            if dispatch10 < 108 then
                                v9 = false
                                dispatch10 = 109
                            elseif dispatch10 < 109 then
                                v9 = true
                                dispatch10 = 109
                            else
                                dispatch10 = if v9 then 111 else 110
                            end
                        elseif dispatch10 < 111 then
                            v5 = false
                            dispatch10 = 119
                        elseif dispatch10 < 112 then
                            v9 = true
                            dispatch10 = if cat == "ground" then 115 else 112
                        else
                            dispatch10 = if cat == "air" then 114 else 113
                        end
                    elseif dispatch10 < 118 then
                        if not (dispatch10 < 115) then
                            dispatch10 = if dispatch10 < 116 then
                                if not v9 then 119 else 116
                            else
                                if dispatch10 < 117 then
                                    if i15.support then 119 else 117
                                else
                                    if i15.showinevery then 119 else 118
                        else
                            v9 = not (dispatch10 < 114)
                            dispatch10 = 115
                        end
                    elseif dispatch10 < 121 then
                        if dispatch10 < 119 then
                            v5 = false
                            dispatch10 = 119
                        else
                            dispatch10 = if dispatch10 < 120 then
                                if dealer ~= "Crafting" then 122 else 120
                            else
                                if i15.showinevery then 122 else 121
                        end
                    elseif dispatch10 < 122 then
                        v5 = false
                        dispatch10 = 122
                    else
                        if not (dispatch10 < 123) then
                            table.insert(v7, (self:packState(k16, i15, v19, v20)))
                            break
                        end

                        if not v5 then
                            break
                        else
                            dispatch10 = 123
                        end
                    end
                end

                if dispatchExit9 then
                    break
                end
            end

            dispatch = 125
        elseif dispatch < 50 then
            v1 = {}
            local dispatchExit7 = nil

            for k15, i13 in pairs(v21) do
                local dispatch8 = 48

                while true do
                    table.insert(v1, i13)
                    break
                end

                if dispatchExit7 then
                    break
                end
            end

            dispatch = 50
        else
            table.sort(
                v1,
                function(a1, a2) -- Line: 1121
                    local v1 = tonumber(a1.set) or 1
                    local v2 = tonumber(a2.set) or 1

                    if v1 == v2 then
                        return (a1.name or "") < (a2.name or "")
                    end

                    return v1 < v2
                end
            )

            v4, v5 = self:tierLock(dealer, tier, v19, v20)
            v6 = {}
            v7 = {}
            local dispatchExit8 = nil

            for i3, i14 in ipairs(v1) do
                local dispatch9 = 51

                while true do
                    if dispatch9 < 75 then
                        if dispatch9 < 63 then
                            if dispatch9 < 57 then
                                if dispatch9 < 54 then
                                    if dispatch9 < 52 then
                                        if i14.dealer ~= dealer then
                                            break
                                        else
                                            dispatch9 = 52
                                        end
                                    elseif not (dispatch9 < 53) then
                                        dispatch9 = if not i14.category then 61 else 54
                                    elseif tonumber(i14.tier) ~= tier then
                                        break
                                    else
                                        dispatch9 = 53
                                    end
                                elseif dispatch9 < 55 then
                                    category = i14.category
                                    v9 = true
                                    dispatch9 = if category == "ground" then 58 else 55
                                elseif dispatch9 < 56 then
                                    dispatch9 = if category == "air" then 57 else 56
                                else
                                    v9 = false
                                    dispatch9 = 58
                                end
                            elseif dispatch9 < 60 then
                                if dispatch9 < 58 then
                                    v9 = true
                                    dispatch9 = 58
                                else
                                    dispatch9 = if dispatch9 < 59 then
                                        if not v9 then 61 else 59
                                    else
                                        if not i14.attributes then 61 else 60
                                end
                            elseif dispatch9 < 61 then
                                if i14.attributes.supporttype ~= cat then
                                    break
                                else
                                    dispatch9 = 61
                                end
                            elseif dispatch9 < 62 then
                                if collectors[i14.nameactual] then
                                    break
                                else
                                    dispatch9 = 62
                                end
                            elseif v2[i14.nameactual] then
                                break
                            else
                                dispatch9 = 63
                            end
                        elseif dispatch9 < 69 then
                            if dispatch9 < 66 then
                                if dispatch9 < 64 then
                                    v21 = tonumber(i14.set) or 1
                                    v9 = v7[v21]
                                    dispatch9 = if v9 then 80 else 64
                                elseif dispatch9 < 65 then
                                    v9 = {
                                        owned = 0,
                                        total = 0,
                                        marked = false,
                                        set = v21,
                                        cards = {},
                                    }
                                    v10 = #v6 + 1
                                    v11 = v6[v10 - 1]
                                    v12 = v6[v10 - 2]
                                    dispatch9 = if not v4 then 69 else 65
                                else
                                    v9.locked = true
                                    v9.lockTitle = "TIER " .. tier .. " LOCKED"
                                    v16 = tier - 1
                                    dispatch9 = if v5 ~= 1 then 67 else 66
                                end
                            elseif dispatch9 < 67 then
                                v17 = " module"
                                dispatch9 = 68
                            elseif dispatch9 < 68 then
                                v17 = " modules"
                                dispatch9 = 68
                            else
                                v9.lockText = "Buy " .. v5 .. " more Tier " .. v16 .. v17 .. " first"
                                dispatch9 = 79
                            end
                        elseif dispatch9 < 72 then
                            if dispatch9 < 70 then
                                dispatch9 = if not v11 then 79 else 70
                            elseif dispatch9 < 71 then
                                dispatch9 = if not v12 then 72 else 71
                            else
                                marked = v12.marked
                                dispatch9 = if marked then 73 else 72
                            end
                        elseif dispatch9 < 73 then
                            marked = false
                            dispatch9 = 73
                        elseif dispatch9 < 74 then
                            v14 = math.floor(v11.total / 2)
                            dispatch9 = if not (v11.owned < v14) then 77 else 74
                        else
                            dispatch9 = if marked then 77 else 75
                        end
                    elseif dispatch9 < 87 then
                        if dispatch9 < 81 then
                            if dispatch9 < 78 then
                                if dispatch9 < 76 then
                                    dispatch9 = if self.testMode then 77 else 76
                                elseif dispatch9 < 77 then
                                    v15 = v14 - v11.owned
                                    v9.locked = true
                                    v9.lockTitle = "SET " .. v21 .. " LOCKED"
                                    v9.lockText = "Buy "
                                        .. v15 .. " more from Set " .. v11.set .. " first"
                                    v11.marked = true
                                    dispatch9 = 79
                                else
                                    dispatch9 = if not marked then 79 else 78
                                end
                            elseif dispatch9 < 79 then
                                v9.locked = true
                                v9.lockTitle = "SET " .. v21 .. " LOCKED"
                                v9.lockText = "Unlock Set " .. v11.set .. " first"
                                dispatch9 = 79
                            elseif dispatch9 < 80 then
                                v6[v10] = v9
                                v7[v21] = v9
                                dispatch9 = 80
                            else
                                owned = dealer_2.owned
                                dispatch9 = if i14.dealer ~= "Crafting" then 90 else 81
                            end
                        elseif dispatch9 < 84 then
                            if dispatch9 < 82 then
                                nameactual = i14.nameactual
                                v13 = false
                                dispatch9 = if type(owned) ~= "table" then 84 else 82
                            elseif dispatch9 < 83 then
                                v13 = false
                                dispatch9 = if type(owned.blueprints) ~= "table" then 84 else 83
                            else
                                v13 = owned.blueprints[v18]
                                dispatch9 = 84
                            end
                        elseif dispatch9 < 85 then
                            v11 = false
                            dispatch9 = if type(v13) ~= "table" then 88 else 85
                        elseif dispatch9 < 86 then
                            dispatch9 = if table.find(v13, nameactual) ~= nil then 87 else 86
                        else
                            v11 = false
                            dispatch9 = 88
                        end
                    elseif dispatch9 < 93 then
                        if dispatch9 < 90 then
                            if dispatch9 < 88 then
                                v11 = true
                                dispatch9 = 88
                            elseif dispatch9 < 89 then
                                dispatch9 = if not v11 then 90 else 89
                            else
                                v21 = true
                                dispatch9 = 97
                            end
                        elseif dispatch9 < 91 then
                            nameactual_2 = i14.nameactual
                            v12 = false
                            dispatch9 = if type(owned) ~= "table" then 93 else 91
                        elseif dispatch9 < 92 then
                            v12 = false
                            dispatch9 = if type(owned.normal) ~= "table" then 93 else 92
                        else
                            v12 = owned.normal[v18]
                            dispatch9 = 93
                        end
                    elseif dispatch9 < 96 then
                        if dispatch9 < 94 then
                            v21 = false
                            dispatch9 = if type(v12) ~= "table" then 97 else 94
                        elseif dispatch9 < 95 then
                            dispatch9 = if table.find(v12, nameactual_2) ~= nil then 96 else 95
                        else
                            v21 = false
                            dispatch9 = 97
                        end
                    elseif not (dispatch9 < 98) then
                        if not (dispatch9 < 99) then
                            table.insert(
                                v9.cards,
                                {
                                    entry = i14,
                                    owns = v21,
                                    kids = v3[i14.nameactual],
                                    group = v9,
                                }
                            )
                            break
                        end

                        v9.owned = v9.owned + 1
                        dispatch9 = 99
                    elseif dispatch9 < 97 then
                        v21 = true
                        dispatch9 = 97
                    else
                        v9.total = v9.total + 1
                        dispatch9 = if not v21 then 99 else 98
                    end
                end

                if dispatchExit8 then
                    break
                end
            end

            dispatch = 101
        end
    end
end

function u40:packState(a2, a3, a4, a5) -- Line: 1202; upvalues: Bridge (val), countdown (val)
    local v1, v2, v3
    local dealer = Bridge.state.dealer
    local v4 = {can = true, name = a2, pack = a3}
    local find = table.find
    local ownedCollectors = dealer.ownedCollectors or {}
    v4.owned = find(ownedCollectors, a2) ~= nil

    if not a3.quid then
        v1 = a4[self.dealer] and a4[self.dealer][self.tier] or 0
        v2 = a5[self.dealer] and a5[self.dealer][self.tier] or 0
        v3 = math.floor(v1 * 0.3)

        if v2 < v3 then
            v4.can = false
            v4.reason = "Own " .. v3 - v2 .. " more Tier " .. self.tier .. " modules first"
        end
    end

    local v5 = os.time()
    local v6 = tonumber(a3.windowstart)
    local v7 = tonumber(a3.window)

    if not v6 then
        if not v7 then
            if v6 then
                v1 = true
                v2 = "during"
                v3 = v7
            elseif not v7 then
                v1 = true
                v2 = "none"
                v3 = nil
            else
                v1 = true
                v2 = "during"
                v3 = v7
            end
        elseif v7 <= v5 then
            v1 = false
            v2 = "after"
            v3 = nil
        elseif v6 then
            v1 = true
            v2 = "during"
            v3 = v7
        elseif not v7 then
            v1 = true
            v2 = "none"
            v3 = nil
        else
            v1 = true
            v2 = "during"
            v3 = v7
        end
    elseif v5 < v6 then
        v1 = false
        v2 = "before"
        v3 = v6
    elseif not v7 then
        if v6 then
            v1 = true
            v2 = "during"
            v3 = v7
        elseif not v7 then
            v1 = true
            v2 = "none"
            v3 = nil
        else
            v1 = true
            v2 = "during"
            v3 = v7
        end
    elseif v7 <= v5 then
        v1 = false
        v2 = "after"
        v3 = nil
    elseif v6 then
        v1 = true
        v2 = "during"
        v3 = v7
    elseif not v7 then
        v1 = true
        v2 = "none"
        v3 = nil
    else
        v1 = true
        v2 = "during"
        v3 = v7
    end

    if not v1 then
        v4.can = false
        v4.reason = not (v2 ~= "before") and "Opens in " .. countdown(v3 - os.time())
            or "No longer available"
    elseif v2 == "during" and v3 then
        v4.window = "Leaves in " .. countdown(v3 - os.time())
    end

    if type(a3.prereq) == "table" then
        local module, owned, type_2, v8

        for k, v in pairs(a3.prereq) do
            if type(v) == "table" then
                owned = dealer.owned
                type_2 = v.type
                module = v.module
                v3 = false

                if type(owned) == "table" then
                    v3 = false

                    if type(owned[type_2]) == "table" then
                        v3 = owned[type_2][k]
                    end
                end

                v8 = false

                if type(v3) == "table" then
                    v8 = table.find(v3, module) ~= nil
                end

                if not v8 then
                    v4.can = false
                    v4.reason = "Needs "
                        .. (self:displayName(v.module))
                            .. (if v.type ~= "blueprints" then "" else " blueprint")
                end
            end
        end
    end

    return v4
end

function u40.displayName(a1, a2) -- Line: 1232; upvalues: Bridge (val)
    local dealer = Bridge.state.dealer
    local _pairs = pairs

    for k, v in _pairs(
        dealer and dealer.data or {}
    ) do
        for k2, i in pairs(v) do
            if i.nameactual ~= a2 and i.name ~= a2 then
                continue
            end

            return i.name or i.nameactual
        end
    end

    return (tostring(a2))
end

function u40:onData() -- Line: 1244; upvalues: ReplicatedStorage (val)
    if not self.isOpen then
        return
    end

    self:render()

    task.spawn(function() -- Line: 1249; upvalues: ReplicatedStorage (upval), self (val)
        local folderdatarequest = ReplicatedStorage:FindFirstChild("folderdatarequest")

        if folderdatarequest then
            local success, err = pcall(function() -- Line: 1252; upvalues: folderdatarequest (val)
                return folderdatarequest:InvokeServer()
            end)

            if success and type(err) == "table" then
                self.kills = err

                if self.isOpen then
                    self:renderDetails()
                end
            end
        end
    end)
end

function u40.requestData(a1) -- Line: 1265; upvalues: ReplicatedStorage (val)
    task.spawn(function() -- Line: 1266; upvalues: ReplicatedStorage (upval)
        local datarequest = ReplicatedStorage:FindFirstChild("datarequest")

        if datarequest then
            pcall(function() -- Line: 1269; upvalues: datarequest (val)
                datarequest:InvokeServer()
            end)
        end
    end)
end

function u40:fixCat() -- Line: 1276
    local v1

    if self.dealer ~= "Support" then
        local cat_2 = self.cat
        v1 = true

        if cat_2 ~= "ground" then
            v1 = cat_2 == "air"
        end

        if v1 then
            self.cat = "hulls"
        end

        return
    end

    local cat = self.cat
    v1 = true

    if cat ~= "ground" then
        v1 = cat == "air"
    end

    if v1 then
        return
    end

    self.cat = "ground"
end

function u40:setDealer(a2) -- Line: 1286
    if self.dealer == a2 then
        return
    end

    self.dealer = a2
    self:fixCat()

    self.selection = nil
    local u8 = a2 == "Crafting"
    shared.joeopen = not u8
    shared.phoameopen = u8
    local __G = _G
    __G.lastscreen = if not u8 then "joe" else "blueprint"

    pcall(function() -- Line: 225; upvalues: u8 (val)
        local v1
        local v2 = u8 and workspace.yaarhoonk.blueprrr.bp["Meshes/Desk_Plane.003"]
            or workspace.yaarhoonk.Desk.Screen["Meshes/OldPc_Circle.002"]
        local CFrame_2 = v2.CFrame
        local v3 = u8 and CFrame.new(0, 1.4, -7) or CFrame.new(0, 0.5, -7)
        local v4 = CFrame_2 * v3
        v1, v3 = CFrame.new(v4.Position, v2.Position):ToOrientation()
        shared.xPos = v4.Position.X
        shared.yPos = v4.Position.Y
        shared.zPos = v4.Position.Z
        shared.xAngle = math.deg(v3)
        shared.yAngle = math.deg(v1)
    end)

    self:render()
end

function u40:setCat(a2) -- Line: 1301
    if self.cat == a2 then
        return
    end

    self.cat = a2
    _G.page = a2
    self.selection = nil

    self:render()
end

function u40:setTier(a2) -- Line: 1311
    if self.searchOpen then
        self:setSearchOpen(false)
    end

    self.tier = a2
    self.selection = nil

    self:render()

    self.scroll.CanvasPosition = Vector2.zero
end

function u40:setTestMode(a2) -- Line: 1321; upvalues: Bridge (val), Theme (val)
    self.testMode = not not a2
    self.testBar.Visible = self.testMode

    self:layoutScroll()

    if self.testMode then
        Bridge.notify("Test mode: pick a hull, turret and gun, then launch.", Theme.accent, 6)
    end

    self:render()
end

function u40:renderTabs() -- Line: 1331; upvalues: Theme (val), u62 (val), u58 (val), Ui (val), u67 (val)
    local accent_4, button_2, button_3, button_4, button_5, ink, text_2, tileActive, v1
    local compact = self.M.compact

    for k, v in pairs(self.dealerTabs) do
        v1 = k == self.dealer
        button_4 = v.button
        tileActive = v1 and Theme.tileActive or Color3.fromRGB(20, 20, 20)
        button_4.BackgroundColor3 = tileActive
        button_5 = v.button
        text_2 = v1 and Theme.text or Theme.textDim
        button_5.TextColor3 = text_2

        v.button:SetAttribute("locked", v1)

        v.line.Visible = v1
    end

    local v2 = not (self.dealer ~= "Support") and u62 or u58
    local v3 = table.concat(v2, ",")

    if self.catKey ~= v3 then
        local v4, v5
        self.catKey = v3

        Ui.clear(self.catTabs)

        self.catButtons = {}

        for i, i2 in ipairs(v2) do
            v5 = Ui.button({
                Text = u67[i2],
                TextSize = if not compact then 13 else 12,
                FontFace = Theme.heavy,
                BackgroundColor3 = Color3.fromRGB(20, 20, 20),
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.fromOffset(0, self.M.filterH),
                LayoutOrder = i,
                Parent = self.catTabs,
            })
            Ui.pad(v5, if not compact then 16 else 10, 0, if not compact then 16 else 10, 0)

            v4 = Ui.stroke(v5, Theme.line, 1)
            self.catButtons[i2] = {button = v5, stroke = v4}

            v5.Activated:Connect(function() -- Line: 1360; upvalues: self (val), i2 (val)
                self:setCat(i2)
            end)
        end
    end

    for k2, j in pairs(self.catButtons) do
        v3 = k2 == self.cat
        button_2 = j.button
        accent_4 = v3 and Theme.accent or Color3.fromRGB(20, 20, 20)
        button_2.BackgroundColor3 = accent_4
        button_3 = j.button
        ink = v3 and Theme.ink or Theme.textDim
        button_3.TextColor3 = ink

        j.button:SetAttribute("locked", v3)

        j.stroke.Enabled = not v3
    end

    local nationLabel = self.nationLabel
    local nation = self.nation or (if not compact then "All nations" else "Nation")
    nationLabel.Text = nation
    local eraLabel = self.eraLabel
    local era = self.era or (if not compact then "All eras" else "Era")
    eraLabel.Text = era
    local nationLabel_2 = self.nationLabel
    local accent = self.nation and Theme.accent or Theme.text
    nationLabel_2.TextColor3 = accent
    local eraLabel_2 = self.eraLabel
    local accent_2 = self.era and Theme.accent or Theme.text
    eraLabel_2.TextColor3 = accent_2
    local testToggle = self.testToggle
    local stroke = testToggle.stroke
    local accent_3 = self.testMode and Theme.accent or Color3.fromRGB(46, 46, 46)
    stroke.Color = accent_3
    testToggle.stroke.Thickness = if not self.testMode then 1 else 2
    local label = testToggle.label
    local text = self.testMode and Theme.text or Theme.textDim
    label.TextColor3 = text
end

function u40:renderRail(a2) -- Line: 1382; upvalues: Theme (val)
    local accent, button, button_2, dealer, ink, owned, total, v1, v2, v3, v4
    local v5 = self

    for k, v in pairs(self.tierButtons) do
        v3 = k == v5.tier

        if not v1 then
            v4 = false
        else
            dealer = v5.dealer
            total = v1.total
            owned = v1.owned
            v4 = v5:tierLock(dealer, k, total, owned) or false
        end

        button = v.button
        accent = v3 and Theme.accent or Color3.fromRGB(20, 20, 20)
        button.BackgroundColor3 = accent
        button_2 = v.button
        ink = v3 and Theme.ink or v4 and Theme.textMute or Theme.textDim
        button_2.TextColor3 = ink
        v2 = if not v4 then 0 else if v3 then 0 else 0.35
        v.button.TextTransparency = v2

        v.button:SetAttribute("locked", v3)

        v.stroke.Enabled = not v3
    end
end

function u40:divider(a2, a3, a4, a5) -- Line: 1394; upvalues: Ui (val), Theme (val)
    local compact = self.M.compact
    local frame = Ui.frame
    local v1 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, if not compact then 22 else 18),
        LayoutOrder = a2,
        Parent = self.scroll,
    }
    local v2 = frame(v1)

    Ui.list(v2, Enum.FillDirection.Horizontal, if not compact then 12 else 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    if a5 then
        v1 = Ui.frame({
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.fromOffset(10, 12),
            Parent = v2,
        })
        Ui.frame({
            BackgroundColor3 = Theme.textMute,
            Position = UDim2.fromOffset(0, 5),
            Size = UDim2.fromOffset(10, 7),
            Parent = v1,
        })

        Ui.stroke(
            Ui.frame({
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(2, 0),
                Size = UDim2.fromOffset(6, 7),
                Parent = v1,
            }),
            Theme.textMute,
            1.5
        )
    end

    v1 = Ui.text({
        LayoutOrder = 1,
        Text = a3,
        TextSize = if not compact then 12 else 11,
        FontFace = Theme.heavy,
        TextColor3 = Theme.textDim,
        AutomaticSize = Enum.AutomaticSize.X,
        TextTruncate = Enum.TextTruncate.None,
        Size = UDim2.fromOffset(0, if not compact then 22 else 18),
        Parent = v2,
    })
    v1.RichText = true

    if a4 and a4 ~= "" then
        Ui.text({
            LayoutOrder = 2,
            Text = a4,
            TextSize = if not compact then 12 else 11,
            TextColor3 = Theme.textMute,
            AutomaticSize = Enum.AutomaticSize.X,
            TextTruncate = Enum.TextTruncate.None,
            Size = UDim2.fromOffset(0, if not compact then 22 else 18),
            Parent = v2,
        })
    end

    Ui.new(
        "UIFlexItem",
        {
            FlexMode = Enum.UIFlexMode.Fill,
            Parent = Ui.frame({
                LayoutOrder = 3,
                BackgroundColor3 = Theme.line,
                Size = UDim2.fromOffset(10, 1),
                Parent = v2,
            }),
        }
    )

    return v2
end

function u40:gridFrame(a2) -- Line: 1433; upvalues: Ui (val)
    local M = self.M
    local v1 = Ui.frame({
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a2,
        Parent = self.scroll,
    })

    Ui.new(
        "UIGridLayout",
        {
            CellSize = UDim2.new(1 / M.cols, -math.ceil(M.cardGap * (M.cols - 1) / M.cols), 0, M.cardH),
            CellPadding = UDim2.fromOffset(M.cardGap, M.cardGap),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = v1,
        }
    )

    return v1
end

function u40:card(a2, a3) -- Line: 1445; upvalues: Theme (val), Ui (val)
    local compact = self.M.compact
    local locked = a3.locked
    local Common = Theme.rarity[a3.rarity] or Theme.rarity.Common
    local button = Ui.button
    local v1 = {ClipsDescendants = true}
    local v2 = locked and Color3.fromRGB(16, 16, 16) or Color3.fromRGB(18, 18, 18)
    v1.BackgroundColor3 = v2
    v1.LayoutOrder = a3.order or 0
    v1.Parent = a2
    local v3 = button(v1, Color3.fromRGB(24, 25, 30))
    v1 = Ui.stroke(v3, a3.selected and Theme.accent or Theme.line, if not a3.selected then 1 else 2)
    local frame = Ui.frame
    local v4 = {}
    local barColor = a3.barColor or Common.bar
    v4.BackgroundColor3 = barColor
    v4.BackgroundTransparency = if not locked then 0 else 0.55
    v4.Size = UDim2.new(1, 0, 0, 3)
    v4.Parent = v3

    frame(v4)

    local text = Ui.text
    v4 = {Text = a3.name or ""}
    v4.TextSize = if not compact then 15 else 12
    v4.FontFace = Theme.heavy
    local text_2 = locked and Color3.fromRGB(180, 180, 180) or Theme.text
    v4.TextColor3 = text_2
    v4.Position = UDim2.fromOffset(if not compact then 12 else 8, if not compact then 10 else 6)
    v4.Size = UDim2.new(1, if not compact then -72 else -44, 0, if not compact then 18 else 15)
    v4.Parent = v3

    text(v4)

    local text_3 = Ui.text
    v4 = {}
    local rarityText = a3.rarityText or string.upper((tostring(a3.rarity or "")))
    v4.Text = rarityText
    v4.TextSize = if not compact then 11 else 9
    v4.FontFace = Theme.heavy
    local textMute = locked and Theme.textMute or a3.rarityColor or Common.text
    v4.TextColor3 = textMute
    v4.Position = UDim2.fromOffset(if not compact then 12 else 8, if not compact then 29 else 21)
    v4.Size = UDim2.new(1, if not compact then -24 else -16, 0, 12)
    v4.Parent = v3

    text_3(v4)

    Ui.text({
        Text = a3.corner or "",
        TextSize = if not compact then 12 else 10,
        FontFace = Theme.number,
        TextColor3 = Color3.fromRGB(138, 138, 138),
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, if not compact then -12 else -8, 0, if not compact then 10 else 6),
        Size = UDim2.fromOffset(if not compact then 60 else 36, if not compact then 18 else 14),
        Parent = v3,
    })

    local frame_2 = Ui.frame
    v4 = {}
    local v5 = locked and Color3.fromRGB(18, 19, 18) or Color3.fromRGB(20, 23, 20)
    v4.BackgroundColor3 = v5
    v4.Position = UDim2.fromOffset(if not compact then 12 else 8, if not compact then 50 else 36)
    v4.Size = UDim2.new(1, if not compact then -24 else -16, 1, if not compact then -84 else -60)
    v4.Parent = v3
    local v6 = frame_2(v4)
    local image = Ui.image
    v4 = {Image = a3.image or ""}
    v5 = locked and Color3.fromRGB(110, 110, 110) or Color3.new(1, 1, 1)
    v4.ImageColor3 = v5
    v4.ImageTransparency = if not locked then 0 else 0.35
    v4.AnchorPoint = Vector2.new(0.5, 0.5)
    v4.Position = UDim2.fromScale(0.5, 0.5)
    v4.Size = UDim2.new(1, -8, 1, -6)
    v4.Parent = v6

    image(v4)

    local text_5 = Ui.text
    v4 = {RichText = true, Text = a3.foot or "", TextSize = if not compact then 14 else 11}
    local footFont = a3.footFont or Theme.number
    v4.FontFace = footFont
    local footColor = a3.footColor or Theme.text
    v4.TextColor3 = footColor
    v4.AnchorPoint = Vector2.new(0, 1)
    v4.Position = UDim2.new(0, if not compact then 12 else 8, 1, if not compact then -9 else -4)
    v4.Size = UDim2.new(1, if not compact then -24 else -16, 0, if not compact then 18 else 15)
    v4.Parent = v3

    text_5(v4)

    if a3.badge then
        Ui.pad(
            Ui.text({
                BackgroundTransparency = 0,
                Text = a3.badge,
                TextSize = if not compact then 10 else 9,
                FontFace = Theme.heavy,
                TextColor3 = Theme.ink,
                BackgroundColor3 = Theme.accent,
                TextXAlignment = Enum.TextXAlignment.Center,
                AutomaticSize = Enum.AutomaticSize.X,
                TextTruncate = Enum.TextTruncate.None,
                AnchorPoint = Vector2.new(1, 1),
                Position = UDim2.new(1, if not compact then -12 else -8, 1, if not compact then -10 else -5),
                Size = UDim2.fromOffset(0, if not compact then 16 else 13),
                Parent = v3,
            }),
            5,
            0,
            5,
            0
        )
    end

    v3.Activated:Connect(a3.onClick)

    return v3, v1
end

function u40:moduleCardSpec(a2, a3) -- Line: 1539; upvalues: Bridge (val), Theme (val), Ui (val)
    local v1, v2
    local entry = a2.entry
    local selection = self.selection
    local v3 = selection and selection.key == "m:" .. entry.nameactual
    local dealer = Bridge.state.dealer
    local cat = self.cat
    local v4 = if cat == "ground" then "hulls" else if cat ~= "air" then cat else "hulls"
    local accent = nil
    local heavy = nil
    local v5 = entry.dealer == "Crafting"

    if self.testMode then
        v2 = "TAP TO PICK"
        accent = Theme.accent
        heavy = Theme.heavy
    elseif a2.owns then
        if not v5 then
            v2 = if not v5 then "OWNED" else "CRAFTED"
            accent = Theme.good
        else
            local owned = dealer.owned
            local nameactual = entry.nameactual
            local v6 = false

            if type(owned) == "table" then
                v6 = false

                if type(owned.normal) == "table" then
                    v6 = owned.normal[v4]
                end
            end

            v1 = false

            if type(v6) == "table" then
                v1 = table.find(v6, nameactual) ~= nil
            end

            if v1 then
                v2 = if not v5 then "OWNED" else "CRAFTED"
                accent = Theme.good
            else
                v2 = "BLUEPRINT"
                accent = Theme.accent
            end
        end

        heavy = Theme.heavy
    elseif not a2.group.locked then
        v2 = "💴 " .. Ui.commas(entry.yen)
    else
        v2 = "LOCKED"
        accent = Theme.textMute
        heavy = Theme.heavy
    end

    v1 = {}
    v1.order = a3
    v1.name = entry.name
    v1.rarity = entry.rarity
    local v7 = self.M.compact and "S" .. (entry.set or 1)
        or "SET " .. (entry.set or 1)
    v1.corner = v7
    local image = entry.image
    v1.image = if type(image) == "number" then
        "rbxthumb://type=Asset&id=" .. (tostring(image)) .. "&w=420&h=420"
    else
        if type(image) ~= "string" or not image:match("^%d+$") then
            not (type(image) ~= "string") and image or ""
        else
            "rbxthumb://type=Asset&id=" .. (tostring(image)) .. "&w=420&h=420"
    local locked = a2.group.locked and not a2.owns and not self.testMode
    v1.locked = locked
    v1.selected = v3
    v1.foot = v2
    v1.footColor = accent
    v1.footFont = heavy
    v1.badge = a2.kids and #a2.kids > 0 and "FOLDER " .. #a2.kids or nil

    function v1.onClick() -- Line: 1575; upvalues: self (val), entry (val), a2 (val)
        self:select({kind = "module", key = "m:" .. entry.nameactual, entry = entry, card = a2})

        if a2.kids and #a2.kids > 0 then
            self:openFolder(a2)
        end
    end

    return v1
end

function u40:renderGrid(a2) -- Line: 1584; upvalues: Ui (val), Theme (val), u77 (val)
    local v1, v2, v3
    Ui.clear(self.scroll)

    self.cardRefs = {}

    if not a2 then
        self.empty.Text = "Loading the dealer"
        self.empty.Visible = true

        return
    end

    local v4 = 0
    local v5 = 0
    local v6 = a2

    for i, v in ipairs(a2.groups) do
        v3 = {}

        for i2, i3 in ipairs(v.cards) do
            if self:passesOrigin(i3.entry) then
                table.insert(v3, i3)
            end
        end

        if #v3 ~= 0 then
            if i > 1 or v.locked then
                v4 = v4 + 1
                self:divider(v4, "SET " .. v.set, v.locked and v.lockText or nil, v.locked)
            end

            v4 = v4 + 1
            v1 = self:gridFrame(v4)

            for i4, j in ipairs(v3) do
                _, v2 = self:card(v1, (self:moduleCardSpec(j, i4)))
                self.cardRefs["m:" .. j.entry.nameactual] = v2
                v5 = v5 + 1
            end
        end
    end

    local v7 = #v6.packs

    if v7 > 0 and not self.testMode then
        local good, image, pack, price, selection, v8, v9, v10
        v4 = v4 + 1

        self:divider(v4, "COLLECTOR PACKS", nil, false)

        v4 = v4 + 1
        v7 = self:gridFrame(v4)

        for i5, k in ipairs(v6.packs) do
            pack = k.pack
            local u60 = "p:" .. k.name
            good = nil

            if k.owned then
                v8 = "OWNED"
                good = Theme.good
            elseif k.can then
                v9 = if not pack.quid then "robux" else "quid"
                price = pack.price
                v8 = (if v9 ~= "quid" then
                    if v9 ~= "tokens" then if v9 ~= "robux" then "💴 " else "R$ " else "⭐ "
                else
                    "💷 ")
                    .. Ui.commas(price)
            else
                v8 = "LOCKED"
                good = Theme.textMute
            end

            v2 = {
                rarityText = "COLLECTOR",
                corner = "",
                order = i5,
                name = k.name,
                rarityColor = u77,
                barColor = u77,
            }
            image = pack.image
            v2.image = if type(image) == "number" then
                "rbxthumb://type=Asset&id=" .. (tostring(image)) .. "&w=420&h=420"
            else
                if type(image) ~= "string" or not image:match("^%d+$") then
                    not (type(image) ~= "string") and image or ""
                else
                    "rbxthumb://type=Asset&id=" .. (tostring(image)) .. "&w=420&h=420"
            v2.locked = not k.owned and not k.can
            selection = self.selection and self.selection.key == u60
            v2.selected = selection
            v2.foot = v8
            v2.footColor = good
            v2.footFont = if k.owned then
                Theme.heavy or nil
            else
                not k.can and Theme.heavy or nil

            function v2.onClick() -- Line: 1646; upvalues: self (val), u60 (val), k (val)
                self:select({kind = "pack", key = u60, pack = k})
            end

            _, v10 = self:card(v7, v2)
            self.cardRefs[u60] = v10
            v5 = v5 + 1
        end
    end

    self.empty.Text = if self.nation then
        "Nothing here matches your filters."
    else
        if not self.era then "Nothing is sold here at this tier." else "Nothing here matches your filters."
    self.empty.Visible = v5 == 0
end

local function tokenize(a1) -- Line: 1658
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = {}

    for i in string.gmatch(a1, "[^,]+") do
        v3 = (i:gsub("^%s+", "")):gsub("%s+$", "")

        if v3 ~= "" then
            v4, v1 = v3:match("^([^=]+)=(.*)$")

            if not v4 then
                v2 = v3:lower():gsub("[^%w]", "")

                if v2 ~= "" then
                    table.insert(v5, v2)
                end
            else
                table.insert(
                    v6,
                    {
                        v4:lower():gsub("[%s_]", ""),
                        ((v1:gsub("^%s+", "")):gsub("%s+$", ""):lower()),
                    }
                )
            end
        end
    end

    return v5, v6
end

local u143 = {armor = "armour", caliber = "calibre", color = "colour"}

local function attrValue(a1, a2) -- Line: 1679; upvalues: u143 (val)
    local v1
    local v2 = u143[a2] or a2

    for k, v in pairs(a1) do
        if type(k) == "string" and k:lower():gsub("[%s_]", "") == v2 and type(v) ~= "table" then
            return v
        end
    end

    local _pairs = pairs
    local attributes = a1.attributes or {}

    for k2, i in _pairs(attributes) do
        v1 = false

        if type(k2) == "string" then
            v1 = k2:lower():gsub("[%s_]", "")
        end

        if v1 then
            if v1 ~= v2 and u143[v1] ~= v2 then
                continue
            end

            return i
        end
    end

    return nil
end

local function valueMatches(a1, a2) -- Line: 1695
    if a1 == nil then
        return false
    end

    local v1 = {["true"] = true, ["1"] = true, yes = true}
    local v2 = {["false"] = true, ["0"] = true, no = true}

    if type(a1) == "boolean" then
        return a1 and v1[a2] or not a1 and v2[a2] or false
    end

    local v3 = tonumber(a1)
    local v4 = tonumber(a2)

    if v3 and v4 then
        return v3 == v4
    end

    return tostring(a1):lower() == a2
end

function u40:searchResults()
    -- Line: 1711
    -- upvalues: Bridge (val), tokenize (val), u66 (val), u45 (val), valueMatches (val), attrValue (val)
    local dealer = Bridge.state.dealer
    local v1, v2 = tokenize(self.search)
    local v3 = {}

    if dealer and dealer.data then
        local _pairs, v4, v5, v6, v7, v8

        for k, v in pairs(u66) do
            _pairs = pairs
            v5 = dealer.data[k] or {}

            for k2, i in _pairs(v5) do
                if u45[i.dealer] and i.name and v4:passesOrigin(i) then
                    v6 = true

                    for i2, j in ipairs(v1) do
                        v7 = tostring(i.name)
                        v8 = tostring(i.nameactual)

                        if not ((v7 .. " " .. v8 .. " " .. tostring(i.attributes and i.attributes.SecondaryAlias or "")):lower():gsub("[^%w]", "")):find(j, 1, true) then
                            v6 = false
                            break
                        end
                    end

                    if v6 then
                        for i3, k3 in ipairs(v2) do
                            if not valueMatches(attrValue(i, k3[1]), k3[2]) then
                                v6 = false
                                break
                            end
                        end
                    end

                    if v6 then
                        table.insert(
                            v3,
                            {entry = i, bucket = k, order = v}
                        )
                    end
                end
            end
        end

        table.sort(
            v3,
            function(a1, a2) -- Line: 1744
                local v1 = if a1.entry.dealer ~= "Crafting" then 0 else 1
                local v2 = if a2.entry.dealer ~= "Crafting" then 0 else 1

                if v1 ~= v2 then
                    return v1 < v2
                end

                if a1.order ~= a2.order then
                    return a1.order < a2.order
                end

                local v3 = tonumber(a1.entry.tier) or 0
                local v4 = tonumber(a2.entry.tier) or 0

                if v3 ~= v4 then
                    return v3 < v4
                end

                return (tostring(a1.entry.name)) < tostring(a2.entry.name)
            end
        )

        return v3
    end

    return v3
end

function u40:renderSearch() -- Line: 1761; upvalues: Ui (val), u45 (val), Theme (val)
    Ui.clear(self.scroll)

    self.cardRefs = {}
    local v1 = self:searchResults()
    local v2 = math.min(#v1, 60)

    if v2 > 0 then
        local image, label, v3
        local v4 = self:gridFrame(1)

        for i = 1, v2 do
            local entry = v1[i].entry
            label = u45[entry.dealer] and u45[entry.dealer].label
                or tostring(entry.dealer)
            v3 = {order = i, name = entry.name, rarity = entry.rarity}
            v3.corner = "T" .. tostring(entry.tier)
            image = entry.image
            v3.image = if type(image) == "number" then
                "rbxthumb://type=Asset&id=" .. (tostring(image)) .. "&w=420&h=420"
            else
                if type(image) ~= "string" or not image:match("^%d+$") then
                    not (type(image) ~= "string") and image or ""
                else
                    "rbxthumb://type=Asset&id=" .. (tostring(image)) .. "&w=420&h=420"
            v3.foot = label
            v3.footColor = Theme.textDim
            v3.footFont = Theme.heavy

            function v3.onClick() -- Line: 1781; upvalues: self (val), entry (val)
                self:jumpTo(entry)
            end

            self:card(v4, v3)
        end
    end

    self.empty.Text = "No modules match that search."
    self.empty.Visible = v2 == 0
    self.resultCount = #v1
end

function u40:jumpTo(a2) -- Line: 1792; upvalues: u65 (val)
    self.dealer = a2.dealer
    local category = a2.category

    if not u65[category] then
        category = "hulls"
    end

    self.cat = category
    self:fixCat()

    self.tier = math.clamp(tonumber(a2.tier) or 1, 1, 13)
    self.pendingSelect = "m:" .. a2.nameactual
    self.search = ""

    if self.searchBox then
        self.searchBox.Text = ""
    end

    if self.searchOpen then
        self.searchOpen = false
        self.searchRow.Visible = false
        self.rail.Visible = true
    end

    local v1 = self.dealer == "Crafting"
    shared.joeopen = not v1
    shared.phoameopen = v1
    local __G = _G
    __G.lastscreen = if not v1 then "joe" else "blueprint"

    self:render()
end

function u40:renderHeader(a2) -- Line: 1818; upvalues: Ui (val), Theme (val), u67 (val), u45 (val)
    if self.M.compact then
        return
    end

    local v1 = Ui.hex(Theme.accent)

    if self.search ~= "" then
        self.headerTitle.Text = "SEARCH  <font color=\""
            .. v1 .. "\">//</font>  " .. string.upper(self.search)
        self.headerSub.Text = (tostring(self.resultCount or 0)) .. " results across every dealer"

        return
    end

    self.headerTitle.Text = "TIER "
        .. self.tier
            .. "  <font color=\""
                .. v1 .. "\">//</font>  " .. string.upper(u67[self.cat] or "")
    self.headerSub.Text = if not self.testMode then
        u45[self.dealer] and u45[self.dealer].sub or ""
    else
        "Test mode, locks are lifted"
end

function u40.findSelection(a1, a2, a3) -- Line: 1832
    if a2 and a3 then
        local _ipairs, kids
        local v1, v2 = a2, a3

        for i, v in ipairs(a2.groups) do
            for i2, i3 in ipairs(v.cards) do
                if v2 == "m:" .. i3.entry.nameactual then
                    return {kind = "module", key = v2, entry = i3.entry, card = i3}
                end

                _ipairs = ipairs
                kids = i3.kids or {}

                for i4, j in _ipairs(kids) do
                    if v2 ~= "c:" .. j.entry.nameactual
                        and v2 ~= "m:" .. j.entry.nameactual then
                        continue
                    end

                    return {
                        kind = "child",
                        key = "c:" .. j.entry.nameactual,
                        entry = j.entry,
                        parentCard = i3,
                        requires = j.requires,
                    }
                end
            end
        end

        for i5, k in ipairs(v1.packs) do
            if v2 == "p:" .. k.name then
                return {kind = "pack", key = v2, pack = k}
            end
        end

        return nil
    end

    return nil
end

function u40:ensureSelection(a2) -- Line: 1856
    local v1
    local pendingSelect = self.pendingSelect or self.selection and self.selection.key
    self.pendingSelect = nil
    local v2 = self:findSelection(a2, pendingSelect)

    if v2 or not a2 then
        v1 = self
    else
        local v3
        v1, v3 = self, a2

        for i, v in ipairs(a2.groups) do
            for i2, i3 in ipairs(v.cards) do
                if v1:passesOrigin(i3.entry) then
                    v2 = {
                        kind = "module",
                        key = "m:" .. i3.entry.nameactual,
                        entry = i3.entry,
                        card = i3,
                    }
                    break
                end
            end

            if v2 then
                break
            end
        end

        if not v2 and v3.packs[1] then
            v2 = {kind = "pack", key = "p:" .. v3.packs[1].name, pack = v3.packs[1]}
        end
    end

    v1.selection = v2
end

function u40:select(a2) -- Line: 1879; upvalues: Theme (val)
    local accent, parentCard
    self.selection = a2
    local _pairs = pairs
    local cardRefs = self.cardRefs or {}
    local v1, v2 = self, a2

    for k, v in _pairs(cardRefs) do
        parentCard = true

        if k ~= v2.key then
            parentCard = false

            if v2.kind == "child" then
                parentCard = v2.parentCard
                    and k == "m:" .. v2.parentCard.entry.nameactual
            end
        end

        accent = parentCard and Theme.accent or Theme.line
        v.Color = accent
        v.Thickness = if not parentCard then 1 else 2
    end

    v1:renderDetails()
end

function u40:render() -- Line: 1889; upvalues: Theme (val)
    local v1

    if not self.isOpen then
        return
    end

    local v2 = self:compute()
    self.view = v2

    self:renderTabs()
    self:renderRail(v2)

    if self.search == "" then
        self:renderGrid(v2)
    else
        self:renderSearch()
    end

    self:renderHeader(v2)
    self:ensureSelection(v2)

    if not self.selection then
        v1 = self
    else
        local accent, parentCard, selection
        local _pairs = pairs
        local cardRefs = self.cardRefs or {}

        for k, v in _pairs(cardRefs) do
            selection = self.selection
            parentCard = true

            if k ~= selection.key then
                parentCard = false

                if selection.kind == "child" then
                    parentCard = selection.parentCard
                        and k == "m:" .. selection.parentCard.entry.nameactual
                end
            end

            accent = parentCard and Theme.accent or Theme.line
            v.Color = accent
            v.Thickness = if not parentCard then 1 else 2
        end
    end

    v1:renderDetails()
    v1:renderTestBar()
end

function u40:openFolder(a2) -- Line: 1916; upvalues: Bridge (val), Ui (val), Theme (val)
    local Common, image, image_2, nameactual_3, nameactual_4, new_2, owned_3, text, v1, v2, v3, v4, v5, v6, v7
    local compact = self.M.compact
    local entry_2 = a2.entry
    local dealer = Bridge.state.dealer
    local cat = self.cat
    local v8 = if cat == "ground" then "hulls" else if cat ~= "air" then cat else "hulls"
    self.folderTitle.Text = "FOLDER  <font color=\""
        .. (Ui.hex(Theme.accent)) .. "\">//</font>  " .. tostring(entry_2.name)

    Ui.clear(self.folderList)

    local owned = dealer.owned
    local nameactual = entry_2.nameactual
    local v9 = false

    if type(owned) == "table" then
        v9 = false

        if type(owned.normal) == "table" then
            v9 = owned.normal[v8]
        end
    end

    local v10 = false

    if type(v9) == "table" then
        v10 = table.find(v9, nameactual) ~= nil
    end

    if not v10 then
        local owned_2 = dealer.owned
        local nameactual_2 = entry_2.nameactual
        v9 = false

        if type(owned_2) == "table" then
            v9 = false

            if type(owned_2.blueprints) == "table" then
                v9 = owned_2.blueprints[v8]
            end
        end

        v10 = false

        if type(v9) == "table" then
            v10 = table.find(v9, nameactual_2) ~= nil
        end
    end

    local _ipairs = ipairs
    local kids = a2.kids or {}

    for i, v in _ipairs(kids) do
        local entry = v.entry
        owned_3 = dealer.owned

        if entry.dealer ~= "Crafting" then
            nameactual_4 = entry.nameactual
            v4 = false

            if type(owned_3) == "table" then
                v4 = false

                if type(owned_3.normal) == "table" then
                    v4 = owned_3.normal[v8]
                end
            end

            v1 = false

            if type(v4) == "table" then
                v1 = table.find(v4, nameactual_4) ~= nil
            end
        else
            nameactual_3 = entry.nameactual
            v5 = false

            if type(owned_3) == "table" then
                v5 = false

                if type(owned_3.blueprints) == "table" then
                    v5 = owned_3.blueprints[v8]
                end
            end

            v3 = false

            if type(v5) == "table" then
                v3 = table.find(v5, nameactual_3) ~= nil
            end

            if not v3 then
                nameactual_4 = entry.nameactual
                v4 = false

                if type(owned_3) == "table" then
                    v4 = false

                    if type(owned_3.normal) == "table" then
                        v4 = owned_3.normal[v8]
                    end
                end

                v1 = false

                if type(v4) == "table" then
                    v1 = table.find(v4, nameactual_4) ~= nil
                end
            else
                v1 = true
            end
        end

        v2, v3 = self:childStatus(v, a2, v10, v1)
        Common = Theme.rarity[entry.rarity] or Theme.rarity.Common
        v4 = Ui.button({
            BackgroundColor3 = Color3.fromRGB(20, 20, 20),
            Size = UDim2.new(1, 0, 0, if not compact then 58 else 46),
            LayoutOrder = i,
            Parent = self.folderList,
        })

        Ui.stroke(v4, Theme.line, 1)
        Ui.frame({BackgroundColor3 = Common.bar, Size = UDim2.new(0, 3, 1, 0), Parent = v4})

        image = Ui.image
        v6 = {}
        image_2 = entry.image
        v6.Image = if type(image_2) == "number" then
            "rbxthumb://type=Asset&id=" .. (tostring(image_2)) .. "&w=420&h=420"
        else
            if type(image_2) ~= "string" or not image_2:match("^%d+$") then
                not (type(image_2) ~= "string") and image_2 or ""
            else
                "rbxthumb://type=Asset&id=" .. (tostring(image_2)) .. "&w=420&h=420"
        v6.Position = UDim2.fromOffset(10, 4)
        v6.Size = UDim2.fromOffset(if not compact then 80 else 60, (if not compact then 58 else 46) - 8)
        v6.Parent = v4

        image(v6)

        v1 = (if not compact then 80 else 60) + 20
        text = Ui.text
        v6 = {
            Text = entry.name,
            TextSize = if not compact then 14 else 12,
            FontFace = Theme.heavy,
            Position = UDim2.fromOffset(v1, if not compact then 9 else 6),
        }
        new_2 = UDim2.new
        v7 = if not compact then 18 else 16
        v6.Size = new_2(1, -(v1 + 10), 0, v7)
        v6.Parent = v4

        text(v6)

        Ui.text({
            RichText = true,
            Text = v2,
            TextSize = if not compact then 12 else 11,
            TextColor3 = v3,
            Position = UDim2.fromOffset(v1, if not compact then 31 else 24),
            Size = UDim2.new(1, -(v1 + 10), 0, 16),
            Parent = v4,
        })

        v4.Activated:Connect(function() -- Line: 1961; upvalues: self (val), entry (val), a2 (val), v (val)
            self.folderBlocker.Visible = false
            self:select({
                kind = "child",
                key = "c:" .. entry.nameactual,
                entry = entry,
                parentCard = a2,
                requires = v.requires,
            })
        end)
    end

    v10 = (if not compact then 58 else 46) + 6
    local v11 = if not compact then 520 else 300
    local folderPanel = self.folderPanel
    local fromOffset = UDim2.fromOffset
    v1 = if not compact then 150 else 120
    folderPanel.Size = fromOffset(
        if not compact then 560 else 440,
        (math.clamp(
            (if not compact then 58 else 44) + #(a2.kids or {}) * v10 + 14,
            v1,
            v11
        ))
    )
    self.folderBlocker.Visible = true
end

function u40:killsWith(a2) -- Line: 1973
    local v1, v2, v3
    local cat = self.cat
    local v4 = if cat == "ground" then "hulls" else if cat ~= "air" then cat else "hulls"
    local kills = self.kills

    if type(kills) == "table" then
        v3 = kills[v4]

        if v3 == nil then
            v3 = kills[tostring(v4)]
        end

        v2 = v3
    else
        v2 = nil
    end

    local nameactual = a2.nameactual

    if type(v2) == "table" then
        v3 = v2[nameactual]

        if v3 == nil then
            v3 = v2[tostring(nameactual)]
        end

        v1 = v3
    else
        v1 = nil
    end

    return type(v1) == "table" and tonumber(v1.kills) or 0
end

function u40:childStatus(a2, a3, a4, a5) -- Line: 1979; upvalues: Theme (val), Ui (val)
    local v1 = tostring(a2.requires or "yen")

    if a5 then
        return if not v1:find("kills") then "OWNED" else "CLAIMED", Theme.good
    end

    if a3.group and a3.group.locked and not self.testMode then
        return a3.group.lockText or "Locked", Theme.textMute
    end

    if not a4 and not self.testMode then
        return "Unlock " .. (tostring(a3.entry.name)) .. " first", Theme.textMute
    end

    if v1 == "yen" then
        return "💴 " .. Ui.commas(a2.entry.yen), Theme.text
    end

    if v1:find("kills") then
        local v2 = (tonumber((v1:split("|"))[2]) or 0) - self:killsWith(a3.entry)

        if v2 <= 0 then
            return "FREE, claim it now", Theme.good
        end

        return v2
            .. (if v2 ~= 1 then " more kills" else " more kill")
                .. " with " .. tostring(a3.entry.name), Theme.yen
    end

    if v1:find("quid") then
        return "💷 " .. Ui.commas(v1:split("|")[2]), Theme.quid
    end

    if v1:find("tokens") then
        return "⭐ " .. Ui.commas(v1:split("|")[2]), Theme.token
    end

    return v1, Theme.textDim
end

function u40:stats(a2) -- Line: 2006; upvalues: ReplicatedStorage (val)
    local u9 = (tostring(a2.nameactual)) .. "|" .. tostring(a2.category)
    local v1 = self.statCache[u9]

    if v1 ~= nil then
        return v1
    end

    if not self.statPending[u9] then
        self.statPending[u9] = true
        task.spawn(function() -- Line: 2014; upvalues: ReplicatedStorage (upval), a2 (val), self (val), u9 (val)
            local statrequest = ReplicatedStorage:FindFirstChild("statrequest")
            local success, err, v1 = pcall(function() -- Line: 2016; upvalues: statrequest (val), a2 (upval)
                return statrequest:InvokeServer(a2.nameactual, a2.category)
            end)
            self.statPending[u9] = nil

            if not success or type(err) ~= "table" or type(err[1]) ~= "table" then
                self.statCache[u9] = false
            else
                self.statCache[u9] = {v = err[1], cat = v1}
            end

            local selection = self.selection

            if self.isOpen and selection and selection.entry == a2 then
                self:renderDetails()
            end
        end)
    end

    return nil
end

function u40.recipe(a1, a2, a3) -- Line: 2034; upvalues: u79 (val), ReplicatedStorage (val)
    local v1

    if u79.material_imgs == nil then
        local u5 = "material_imgs"
        local success, err = pcall(function() -- Line: 73; upvalues: ReplicatedStorage (upval), u5 (val)
            return require(ReplicatedStorage:WaitForChild(u5, 5))
        end)
        u79.material_imgs = success and err or false
    end

    local v2 = u79.material_imgs or nil or {}
    local attributes = a3 or a2.attributes or {}
    local v3 = {}

    for k, v in pairs(v2) do
        v1 = tonumber(attributes[k])

        if v1 and v1 > 0 then
            table.insert(
                v3,
                {name = k, need = v1, icon = v}
            )
        end
    end

    table.sort(
        v3,
        function(a1, a2) -- Line: 2044
            return a1.name < a2.name
        end
    )

    return #v3 > 0 and v3 or nil
end

function u40.hasMaterials(a1, a2) -- Line: 2050; upvalues: Bridge (val)
    if not a2 then
        return false
    end

    local materials = Bridge.state.dealer and Bridge.state.dealer.materials or {}

    for i, v in ipairs(a2) do
        if (tonumber(materials[v.name]) or 0) < v.need then
            return false
        end
    end

    return true
end

function u40:statModel(a2, a3) -- Line: 2063; upvalues: Ui (val), Theme (val), gs (val), u69 (val)
    local HzLimits, SightZoom, VtLimits, cat, cat_2, category, header, key, row, u1786, u1812, v, v1, v2, v3, v4, v5,
        v6, v7, v8, v9, v10, v11, v12
    local dispatch = 0

    while true do
        if dispatch < 145 then
            if dispatch < 73 then
                if dispatch < 37 then
                    if dispatch < 17 then
                        if dispatch < 8 then
                            if dispatch < 4 then
                                if dispatch < 2 then
                                    if dispatch < 1 then
                                        u1812 = {}
                                        u1786 = {}

                                        function key(a1, a2, a3)
                                            -- Line: 2065
                                            -- upvalues: self (val), Ui (upval), Theme (upval), u1812 (val)
                                            if a1 == nil then
                                                return
                                            end

                                            local v1 = tostring(a1)

                                            if a2 and a2 ~= "" then
                                                v1 = v1
                                                    .. "<font size=\""
                                                        .. (if not self.M.compact then 12 else 10)
                                                            .. "\" color=\""
                                                                .. (Ui.hex(Theme.textMute))
                                                                    .. "\"> " .. a2 .. "</font>"
                                            end

                                            table.insert(
                                                u1812,
                                                {v1, a3}
                                            )
                                        end

                                        function row(a1, a2) -- Line: 2075; upvalues: u1786 (val)
                                            if a2 ~= nil and a2 ~= "" then
                                                table.insert(
                                                    u1786,
                                                    {a1, (tostring(a2))}
                                                )
                                            end
                                        end

                                        function header(a1) -- Line: 2080; upvalues: u1786 (val)
                                            table.insert(
                                                u1786,
                                                {header = a1}
                                            )
                                        end

                                        v = a3.v
                                        cat = a3.cat
                                        dispatch = if cat then 7 else 1
                                    else
                                        category = a2.category
                                        dispatch = if category then 3 else 2
                                    end
                                elseif dispatch < 3 then
                                    category = self.cat
                                    dispatch = 3
                                else
                                    dispatch = if category == "ground" then 5 else 4
                                end
                            elseif dispatch < 6 then
                                if dispatch < 5 then
                                    dispatch = if category ~= "air" then 6 else 5
                                else
                                    cat = "hulls"
                                    dispatch = 7
                                end
                            elseif dispatch < 7 then
                                cat = category
                                dispatch = 7
                            else
                                dispatch = if cat == "hulls" then 14 else 8
                            end
                        elseif dispatch < 12 then
                            if dispatch < 10 then
                                dispatch = if dispatch < 9 then
                                    if cat == "turrets" then 14 else 9
                                else
                                    if cat == "guns" then 14 else 10
                            elseif dispatch < 11 then
                                cat_2 = self.cat
                                dispatch = if cat_2 == "ground" then 12 else 11
                            else
                                dispatch = if cat_2 ~= "air" then 13 else 12
                            end
                        elseif dispatch < 14 then
                            cat = if dispatch < 13 then "hulls" else cat_2
                            dispatch = 14
                        elseif dispatch < 15 then
                            dispatch = if cat ~= "hulls" then 161 else 15
                        elseif dispatch < 16 then
                            dispatch = if type(v[2]) ~= "table" then 17 else 16
                        else
                            v1 = v[2]
                            dispatch = if v1 then 18 else 17
                        end
                    elseif dispatch < 28 then
                        if dispatch < 21 then
                            if dispatch < 19 then
                                if dispatch < 18 then
                                    v1 = {}
                                    dispatch = 18
                                else
                                    dispatch = if type(v[8]) ~= "table" then 20 else 19
                                end
                            elseif dispatch < 20 then
                                v2 = v[8]
                                dispatch = if v2 then 21 else 20
                            else
                                v2 = {}
                                dispatch = 21
                            end
                        elseif dispatch < 23 then
                            if dispatch < 22 then
                                dispatch = if type(v[6]) ~= "table" then 23 else 22
                            else
                                v3 = v[6]
                                dispatch = if v3 then 24 else 23
                            end
                        elseif dispatch < 24 then
                            v3 = {}
                            dispatch = 24
                        elseif dispatch < 27 then
                            v4 = 0
                            local dispatchExit = nil

                            for k2 in pairs(v3) do
                                local dispatch2 = 25

                                while true do
                                    v4 = v4 + 1
                                    break
                                end

                                if dispatchExit then
                                    break
                                end
                            end

                            dispatch = 27
                        else
                            v3 = tonumber(v2.Horsepower)
                            dispatch = if not v3 then 30 else 28
                        end
                    elseif dispatch < 32 then
                        if dispatch < 30 then
                            if dispatch < 29 then
                                dispatch = if not (v3 > 0) then 30 else 29
                            else
                                v5 = v3
                                dispatch = if v5 then 33 else 30
                            end
                        elseif dispatch < 31 then
                            dispatch = if v2.Horsepower == nil then 32 else 31
                        else
                            v5 = "?"
                            dispatch = 33
                        end
                    elseif dispatch < 34 then
                        if dispatch < 33 then
                            v5 = nil
                            dispatch = 33
                        else
                            dispatch = if v5 ~= nil then 35 else 34
                        end
                    elseif dispatch < 35 then
                        dispatch = 36
                    elseif dispatch < 36 then
                        table.insert(
                            u1812,
                            {tostring(v5), "HORSEPOWER"}
                        )

                        dispatch = 36
                    else
                        v5 = key
                        dispatch = if not tonumber(v2.HullWeight) then 38 else 37
                    end
                elseif dispatch < 55 then
                    if dispatch < 46 then
                        if dispatch < 41 then
                            if dispatch < 39 then
                                if dispatch < 38 then
                                    v6 = string.format("%.1f", v2.HullWeight)
                                    dispatch = if v6 then 39 else 38
                                else
                                    v6 = nil
                                    dispatch = 39
                                end
                            elseif dispatch < 40 then
                                v5(v6, "t", "HULL WEIGHT")

                                v5 = key
                                dispatch = if not v2.ForwardGears then 41 else 40
                            else
                                v6 = gs("maxGear", v2.ForwardGears)
                                dispatch = if v6 then 42 else 41
                            end
                        elseif dispatch < 43 then
                            if dispatch < 42 then
                                v6 = nil
                                dispatch = 42
                            else
                                v5(v6, "km/h", "TOP SPEED")

                                dispatch = if not (#u1812 < 3) then 46 else 43
                            end
                        elseif dispatch < 44 then
                            dispatch = if v4 ~= nil then 45 else 44
                        else
                            if not (dispatch < 45) then
                                table.insert(
                                    u1812,
                                    {tostring(v4), "CREW SEATS"}
                                )
                            end

                            dispatch = 46
                        end
                    elseif dispatch < 50 then
                        if dispatch < 48 then
                            if dispatch < 47 then
                                dispatch = if type(v1.Armour) ~= "string" then 48 else 47
                            else
                                v5 = ((v1.Armour:gsub("%s", "")):gsub("/", " / ")) .. " mm"
                                dispatch = if v5 then 49 else 48
                            end
                        elseif dispatch < 49 then
                            v5 = nil
                            dispatch = 49
                        else
                            dispatch = if v5 == nil then 52 else 50
                        end
                    elseif dispatch < 52 then
                        if dispatch < 51 then
                            dispatch = if v5 == "" then 52 else 51
                        else
                            table.insert(
                                u1786,
                                {"Armour", (tostring(v5))}
                            )

                            dispatch = 52
                        end
                    elseif dispatch < 53 then
                        dispatch = if not v2.ReverseGears then 59 else 53
                    elseif dispatch < 54 then
                        v5 = gs("maxGear", v2.ReverseGears)
                        dispatch = if not v5 then 55 else 54
                    else
                        v6 = "-" .. (tostring(v5)) .. " km/h"
                        dispatch = if v6 then 56 else 55
                    end
                elseif dispatch < 64 then
                    if dispatch < 59 then
                        if dispatch < 57 then
                            if dispatch < 56 then
                                v6 = nil
                                dispatch = 56
                            else
                                dispatch = if v6 == nil then 59 else 57
                            end
                        elseif dispatch < 58 then
                            dispatch = if v6 == "" then 59 else 58
                        else
                            table.insert(
                                u1786,
                                {"Reverse", (tostring(v6))}
                            )

                            dispatch = 59
                        end
                    elseif dispatch < 61 then
                        dispatch = if dispatch < 60 then
                            if not v1.Wheeled then 64 else 60
                        else
                            if not tonumber(v2.TurnRadius) then 64 else 61
                    elseif dispatch < 62 then
                        v5 = (tostring((math.floor(v2.TurnRadius / 3.57 * 100 + 0.5)) / 100))
                            .. " m"
                        dispatch = if v5 == nil then 68 else 62
                    elseif dispatch < 63 then
                        dispatch = if v5 == "" then 68 else 63
                    else
                        table.insert(
                            u1786,
                            {"Turning radius", (tostring(v5))}
                        )

                        dispatch = 68
                    end
                elseif dispatch < 68 then
                    if dispatch < 66 then
                        if dispatch < 65 then
                            dispatch = if not v2.TurnSpeed then 68 else 65
                        else
                            v5 = (tostring(v2.TurnSpeed)) .. " °/s"
                            dispatch = if v5 == nil then 68 else 66
                        end
                    elseif dispatch < 67 then
                        dispatch = if v5 == "" then 68 else 67
                    else
                        table.insert(
                            u1786,
                            {"Turn speed", (tostring(v5))}
                        )

                        dispatch = 68
                    end
                elseif dispatch < 70 then
                    if dispatch < 69 then
                        dispatch = if not tonumber(v2.Torque) then 77 else 69
                    else
                        v7 = tonumber(v2.Torque / 1000)
                        dispatch = if v7 then 71 else 70
                    end
                elseif dispatch < 71 then
                    v6 = nil
                    dispatch = 74
                elseif dispatch < 72 then
                    dispatch = if v7 ~= math.floor(v7) then 73 else 72
                else
                    v6 = tostring(v7)
                    dispatch = 74
                end
            elseif dispatch < 109 then
                if dispatch < 91 then
                    if dispatch < 82 then
                        if dispatch < 77 then
                            if dispatch < 75 then
                                if dispatch < 74 then
                                    v6 = tostring((math.floor(v7 * 100 + 0.5)) / 100)
                                    dispatch = 74
                                else
                                    v5 = v6 .. " units"
                                    dispatch = if v5 == nil then 77 else 75
                                end
                            elseif dispatch < 76 then
                                dispatch = if v5 == "" then 77 else 76
                            else
                                table.insert(
                                    u1786,
                                    {"Torque", (tostring(v5))}
                                )

                                dispatch = 77
                            end
                        elseif dispatch < 79 then
                            dispatch = if dispatch < 78 then
                                if v1.heli then 95 else 78
                            else
                                if v1.plane then 95 else 79
                        elseif dispatch < 80 then
                            dispatch = if v1.HullAim then 81 else 80
                        elseif dispatch < 81 then
                            v5 = "No"
                            dispatch = 84
                        else
                            dispatch = if not v1.TD then 83 else 82
                        end
                    elseif dispatch < 86 then
                        if not (dispatch < 84) then
                            dispatch = if dispatch < 85 then
                                if v5 == nil then 87 else 85
                            else
                                if v5 == "" then 87 else 86
                        else
                            v5 = if dispatch < 83 then "Yes" else "Suspension only"
                            dispatch = 84
                        end
                    elseif dispatch < 88 then
                        if dispatch < 87 then
                            table.insert(
                                u1786,
                                {"Hull aim", (tostring(v5))}
                            )

                            dispatch = 87
                        else
                            v6 = tonumber(v[7])
                            dispatch = if v6 then 89 else 88
                        end
                    elseif dispatch < 89 then
                        v5 = nil
                        dispatch = 92
                    elseif dispatch < 90 then
                        dispatch = if not (v6 > 0) then 91 else 90
                    else
                        v5 = (tostring((math.floor(v6 * 1000 + 0.5)) / 10)) .. " units"
                        dispatch = if v5 then 92 else 91
                    end
                elseif dispatch < 100 then
                    if dispatch < 95 then
                        if dispatch < 93 then
                            if dispatch < 92 then
                                v5 = "None"
                                dispatch = 92
                            else
                                dispatch = if v5 == nil then 95 else 93
                            end
                        elseif dispatch < 94 then
                            dispatch = if v5 == "" then 95 else 94
                        else
                            table.insert(
                                u1786,
                                {"Ammo storage", (tostring(v5))}
                            )

                            dispatch = 95
                        end
                    elseif dispatch < 97 then
                        if dispatch < 96 then
                            dispatch = if not (v4 > 0) then 97 else 96
                        else
                            v5 = tostring(v4)
                            dispatch = if v5 then 98 else 97
                        end
                    elseif dispatch < 98 then
                        v5 = nil
                        dispatch = 98
                    else
                        dispatch = if dispatch < 99 then
                            if v5 == nil then 101 else 99
                        else
                            if v5 == "" then 101 else 100
                    end
                elseif dispatch < 104 then
                    if dispatch < 102 then
                        if dispatch < 101 then
                            table.insert(
                                u1786,
                                {"Crew seats", (tostring(v5))}
                            )

                            dispatch = 101
                        else
                            dispatch = if not v1.TD then 350 else 102
                        end
                    elseif dispatch < 103 then
                        table.insert(
                            u1786,
                            {header = "TURRET"}
                        )

                        dispatch = if not v[4] then 104 else 103
                    else
                        v5 = (tostring(v[4])) .. "x"
                        dispatch = if v5 then 105 else 104
                    end
                elseif dispatch < 106 then
                    if dispatch < 105 then
                        v5 = nil
                        dispatch = 105
                    else
                        dispatch = if v5 == nil then 108 else 106
                    end
                elseif dispatch < 107 then
                    dispatch = if v5 == "" then 108 else 107
                elseif dispatch < 108 then
                    table.insert(
                        u1786,
                        {"Reload multiplier", (tostring(v5))}
                    )

                    dispatch = 108
                else
                    HzLimits = v2.HzLimits
                    dispatch = if type(HzLimits) == "string" then 110 else 109
                end
            elseif dispatch < 127 then
                if dispatch < 118 then
                    if dispatch < 113 then
                        if not (dispatch < 111) then
                            dispatch = if dispatch < 112 then
                                if v5 == nil then 114 else 112
                            else
                                if v5 == "" then 114 else 113
                        else
                            v5 = if dispatch < 110 then
                                nil
                            else
                                ((HzLimits:gsub("%s", "")):gsub(",", " / ")) .. "°"
                            dispatch = 111
                        end
                    elseif dispatch < 115 then
                        if dispatch < 114 then
                            table.insert(
                                u1786,
                                {"Horizontal limits", (tostring(v5))}
                            )

                            dispatch = 114
                        else
                            v6 = v[5]
                            dispatch = if type(v6) == "string" then 116 else 115
                        end
                    elseif dispatch < 116 then
                        v5 = nil
                        dispatch = 117
                    elseif dispatch < 117 then
                        v5 = ((v6:gsub("%s", "")):gsub(",", " / ")) .. "°"
                        dispatch = 117
                    else
                        dispatch = if v5 == nil then 120 else 118
                    end
                elseif dispatch < 122 then
                    if dispatch < 120 then
                        if dispatch < 119 then
                            dispatch = if v5 == "" then 120 else 119
                        else
                            table.insert(
                                u1786,
                                {"Vertical limits", (tostring(v5))}
                            )

                            dispatch = 120
                        end
                    elseif dispatch < 121 then
                        v6 = v[10]
                        dispatch = if typeof(v6) ~= "Vector2" then 130 else 121
                    else
                        v9 = tonumber(v6.X)
                        dispatch = if v9 then 123 else 122
                    end
                elseif dispatch < 124 then
                    if dispatch < 123 then
                        v8 = nil
                        dispatch = 125
                    else
                        v8 = gs("round1", v9)
                        dispatch = if v8 then 125 else 124
                    end
                elseif dispatch < 125 then
                    v8 = math.floor(v9 * 10 + 0.5) / 10
                    dispatch = 125
                elseif dispatch < 126 then
                    v7 = tostring(v8)
                    v11 = tonumber(v6.Y)
                    dispatch = if v11 then 127 else 126
                else
                    v10 = nil
                    dispatch = 129
                end
            elseif dispatch < 136 then
                if dispatch < 131 then
                    if dispatch < 129 then
                        if dispatch < 128 then
                            v10 = gs("round1", v11)
                            dispatch = if v10 then 129 else 128
                        else
                            v10 = math.floor(v11 * 10 + 0.5) / 10
                            dispatch = 129
                        end
                    else
                        v5 = if dispatch < 130 then v7 .. "x to " .. (tostring(v10)) .. "x" else nil
                        dispatch = 131
                    end
                elseif dispatch < 133 then
                    dispatch = if dispatch < 132 then
                        if v5 == nil then 134 else 132
                    else
                        if v5 == "" then 134 else 133
                elseif dispatch < 134 then
                    table.insert(
                        u1786,
                        {"Sight zoom", (tostring(v5))}
                    )

                    dispatch = 134
                elseif dispatch < 135 then
                    dispatch = if not v[12] then 136 else 135
                else
                    v5 = "Yes"
                    dispatch = 137
                end
            elseif dispatch < 140 then
                if dispatch < 138 then
                    if dispatch < 137 then
                        v5 = "No"
                        dispatch = 137
                    else
                        dispatch = if v5 == nil then 140 else 138
                    end
                elseif dispatch < 139 then
                    dispatch = if v5 == "" then 140 else 139
                else
                    table.insert(
                        u1786,
                        {"Stabiliser", (tostring(v5))}
                    )

                    dispatch = 140
                end
            elseif dispatch < 142 then
                if dispatch < 141 then
                    dispatch = if not v[11] then 147 else 141
                else
                    v8 = tonumber(v[11] / 1000)
                    dispatch = if v8 then 143 else 142
                end
            elseif dispatch < 143 then
                v7 = nil
                dispatch = 146
            elseif dispatch < 144 then
                dispatch = if v8 ~= math.floor(v8) then 145 else 144
            else
                v7 = tostring(v8)
                dispatch = 146
            end
        elseif dispatch < 219 then
            if dispatch < 183 then
                if dispatch < 163 then
                    if dispatch < 154 then
                        if dispatch < 149 then
                            if dispatch < 147 then
                                if dispatch < 146 then
                                    v7 = tostring((math.floor(v8 * 100 + 0.5)) / 100)
                                    dispatch = 146
                                else
                                    v5 = "Up to " .. v7 .. " km"
                                    dispatch = if v5 then 148 else 147
                                end
                            elseif dispatch < 148 then
                                v5 = "No"
                                dispatch = 148
                            else
                                dispatch = if v5 == nil then 151 else 149
                            end
                        elseif dispatch < 151 then
                            if dispatch < 150 then
                                dispatch = if v5 == "" then 151 else 150
                            else
                                table.insert(
                                    u1786,
                                    {"Fire control", (tostring(v5))}
                                )

                                dispatch = 151
                            end
                        elseif dispatch < 152 then
                            dispatch = if not v[13] then 153 else 152
                        elseif dispatch < 153 then
                            v5 = "Gen " .. tostring(v[13])
                            dispatch = if v5 then 154 else 153
                        else
                            v5 = "No"
                            dispatch = 154
                        end
                    elseif dispatch < 158 then
                        if dispatch < 156 then
                            dispatch = if dispatch < 155 then
                                if v5 == nil then 157 else 155
                            else
                                if v5 == "" then 157 else 156
                        elseif dispatch < 157 then
                            table.insert(
                                u1786,
                                {"Thermals", (tostring(v5))}
                            )

                            dispatch = 157
                        else
                            dispatch = if v[14] == nil then 350 else 158
                        end
                    elseif dispatch < 160 then
                        if dispatch < 159 then
                            v5 = u69[(tonumber(v[14]) or 0) + 1] or "Unknown"
                            dispatch = if v5 == nil then 350 else 159
                        else
                            dispatch = if v5 == "" then 350 else 160
                        end
                    elseif dispatch < 161 then
                        table.insert(
                            u1786,
                            {"Rangefinder", (tostring(v5))}
                        )
                        return u1812, u1786
                    else
                        dispatch = if dispatch < 162 then
                            if cat ~= "turrets" then 260 else 162
                        else
                            if type(v[2]) ~= "table" then 164 else 163
                    end
                elseif dispatch < 174 then
                    if dispatch < 167 then
                        if dispatch < 165 then
                            if dispatch < 164 then
                                v1 = v[2]
                                dispatch = if v1 then 165 else 164
                            else
                                v1 = {}
                                dispatch = 165
                            end
                        elseif dispatch < 166 then
                            dispatch = if type(v[6]) ~= "table" then 167 else 166
                        else
                            v2 = v[6]
                            dispatch = if v2 then 168 else 167
                        end
                    elseif dispatch < 169 then
                        if dispatch < 168 then
                            v2 = {}
                            dispatch = 168
                        else
                            dispatch = if type(v[4]) ~= "table" then 170 else 169
                        end
                    elseif dispatch < 170 then
                        v3 = v[4]
                        dispatch = if v3 then 171 else 170
                    elseif dispatch < 171 then
                        v3 = {}
                        dispatch = 171
                    else
                        v4 = 0
                        local dispatchExit2 = nil

                        for k3 in pairs(v3) do
                            local dispatch3 = 172

                            while true do
                                v4 = v4 + 1
                                break
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        dispatch = 174
                    end
                elseif dispatch < 178 then
                    if dispatch < 176 then
                        if dispatch < 175 then
                            v5 = key
                            dispatch = if not tonumber(v2.HzTraverse) then 180 else 175
                        else
                            v7 = tonumber((math.deg(v2.HzTraverse)))
                            dispatch = if v7 then 177 else 176
                        end
                    elseif dispatch < 177 then
                        v6 = nil
                        dispatch = 179
                    else
                        v6 = gs("round1", v7)
                        dispatch = if v6 then 179 else 178
                    end
                elseif dispatch < 180 then
                    if dispatch < 179 then
                        v6 = math.floor(v7 * 10 + 0.5) / 10
                        dispatch = 179
                    else
                        dispatch = if v6 then 181 else 180
                    end
                elseif dispatch < 181 then
                    v6 = nil
                    dispatch = 181
                elseif dispatch < 182 then
                    v5(v6, "°/s", "TRAVERSE")

                    v5 = key
                    dispatch = if not tonumber(v2.VtTraverse) then 187 else 182
                else
                    v7 = tonumber((math.deg(v2.VtTraverse)))
                    dispatch = if v7 then 184 else 183
                end
            elseif dispatch < 201 then
                if dispatch < 192 then
                    if dispatch < 187 then
                        if dispatch < 185 then
                            if dispatch < 184 then
                                v6 = nil
                                dispatch = 186
                            else
                                v6 = gs("round1", v7)
                                dispatch = if v6 then 186 else 185
                            end
                        elseif dispatch < 186 then
                            v6 = math.floor(v7 * 10 + 0.5) / 10
                            dispatch = 186
                        else
                            dispatch = if v6 then 188 else 187
                        end
                    elseif dispatch < 189 then
                        if dispatch < 188 then
                            v6 = nil
                            dispatch = 188
                        else
                            v5(v6, "°/s", "ELEVATION")
                            key(v1.ReloadMultiplier, "x", "RELOAD MULT")

                            SightZoom = v1.SightZoom
                            dispatch = if typeof(SightZoom) ~= "Vector2" then 198 else 189
                        end
                    elseif dispatch < 190 then
                        v9 = tonumber(SightZoom.X)
                        dispatch = if v9 then 191 else 190
                    elseif dispatch < 191 then
                        v8 = nil
                        dispatch = 193
                    else
                        v8 = gs("round1", v9)
                        dispatch = if v8 then 193 else 192
                    end
                elseif dispatch < 196 then
                    if dispatch < 194 then
                        if dispatch < 193 then
                            v8 = math.floor(v9 * 10 + 0.5) / 10
                            dispatch = 193
                        else
                            v7 = tostring(v8)
                            v11 = tonumber(SightZoom.Y)
                            dispatch = if v11 then 195 else 194
                        end
                    elseif dispatch < 195 then
                        v10 = nil
                        dispatch = 197
                    else
                        v10 = gs("round1", v11)
                        dispatch = if v10 then 197 else 196
                    end
                elseif dispatch < 198 then
                    if dispatch < 197 then
                        v10 = math.floor(v11 * 10 + 0.5) / 10
                        dispatch = 197
                    else
                        v5 = v7 .. "x to " .. (tostring(v10)) .. "x"
                        dispatch = 199
                    end
                elseif dispatch < 199 then
                    v5 = nil
                    dispatch = 199
                else
                    dispatch = if dispatch < 200 then
                        if v5 == nil then 202 else 200
                    else
                        if v5 == "" then 202 else 201
                end
            elseif dispatch < 210 then
                if dispatch < 205 then
                    if dispatch < 203 then
                        if dispatch < 202 then
                            table.insert(
                                u1786,
                                {"Sight zoom", (tostring(v5))}
                            )

                            dispatch = 202
                        else
                            dispatch = if not v2.Stabiliser then 204 else 203
                        end
                    else
                        v5 = if dispatch < 204 then "Yes" else "No"
                        dispatch = 205
                    end
                elseif dispatch < 207 then
                    dispatch = if dispatch < 206 then
                        if v5 == nil then 208 else 206
                    else
                        if v5 == "" then 208 else 207
                elseif dispatch < 208 then
                    table.insert(
                        u1786,
                        {"Stabiliser", (tostring(v5))}
                    )

                    dispatch = 208
                elseif dispatch < 209 then
                    dispatch = if not v1.Range then 215 else 209
                else
                    v8 = tonumber(v1.Range / 1000)
                    dispatch = if v8 then 211 else 210
                end
            elseif dispatch < 214 then
                if dispatch < 212 then
                    if dispatch < 211 then
                        v7 = nil
                        dispatch = 214
                    else
                        dispatch = if v8 ~= math.floor(v8) then 213 else 212
                    end
                else
                    v7 = if dispatch < 213 then
                        tostring(v8)
                    else
                        tostring((math.floor(v8 * 100 + 0.5)) / 100)
                    dispatch = 214
                end
            elseif dispatch < 216 then
                if dispatch < 215 then
                    v5 = "Up to " .. v7 .. " km"
                    dispatch = if v5 then 216 else 215
                else
                    v5 = "No"
                    dispatch = 216
                end
            elseif dispatch < 217 then
                dispatch = if v5 == nil then 219 else 217
            elseif dispatch < 218 then
                dispatch = if v5 == "" then 219 else 218
            else
                table.insert(
                    u1786,
                    {"Fire control", (tostring(v5))}
                )

                dispatch = 219
            end
        elseif dispatch < 255 then
            if dispatch < 237 then
                if dispatch < 228 then
                    if dispatch < 223 then
                        if dispatch < 221 then
                            if dispatch < 220 then
                                dispatch = if not v1.Thermals then 221 else 220
                            else
                                v5 = "Gen " .. tostring(v1.Thermals)
                                dispatch = if v5 then 222 else 221
                            end
                        elseif dispatch < 222 then
                            v5 = "No"
                            dispatch = 222
                        else
                            dispatch = if v5 == nil then 225 else 223
                        end
                    elseif dispatch < 225 then
                        if dispatch < 224 then
                            dispatch = if v5 == "" then 225 else 224
                        else
                            table.insert(
                                u1786,
                                {"Thermals", (tostring(v5))}
                            )

                            dispatch = 225
                        end
                    elseif dispatch < 226 then
                        v5 = u69[(tonumber(v1.RangefinderType) or 0) + 1] or "Eyeball Mk.1"
                        dispatch = if v5 == nil then 228 else 226
                    elseif dispatch < 227 then
                        dispatch = if v5 == "" then 228 else 227
                    else
                        table.insert(
                            u1786,
                            {"Rangefinder", (tostring(v5))}
                        )

                        dispatch = 228
                    end
                elseif dispatch < 232 then
                    if dispatch < 230 then
                        if dispatch < 229 then
                            VtLimits = v2.VtLimits
                            dispatch = if type(VtLimits) == "string" then 230 else 229
                        else
                            v5 = nil
                            dispatch = 231
                        end
                    elseif dispatch < 231 then
                        v5 = ((VtLimits:gsub("%s", "")):gsub(",", " / ")) .. "°"
                        dispatch = 231
                    else
                        dispatch = if v5 == nil then 234 else 232
                    end
                elseif dispatch < 234 then
                    if dispatch < 233 then
                        dispatch = if v5 == "" then 234 else 233
                    else
                        table.insert(
                            u1786,
                            {"Vertical guidance", (tostring(v5))}
                        )

                        dispatch = 234
                    end
                elseif dispatch < 235 then
                    dispatch = if type(v1.Armour) ~= "string" then 236 else 235
                elseif dispatch < 236 then
                    v5 = ((v1.Armour:gsub("%s", "")):gsub("/", " / ")) .. " mm"
                    dispatch = if v5 then 237 else 236
                else
                    v5 = nil
                    dispatch = 237
                end
            elseif dispatch < 246 then
                if dispatch < 241 then
                    if dispatch < 239 then
                        dispatch = if dispatch < 238 then
                            if v5 == nil then 240 else 238
                        else
                            if v5 == "" then 240 else 239
                    elseif dispatch < 240 then
                        table.insert(
                            u1786,
                            {"Armour", (tostring(v5))}
                        )

                        dispatch = 240
                    else
                        v6 = tonumber(v[5])
                        dispatch = if v6 then 242 else 241
                    end
                elseif dispatch < 243 then
                    if dispatch < 242 then
                        v5 = nil
                        dispatch = 245
                    else
                        dispatch = if not (v6 > 0) then 244 else 243
                    end
                elseif dispatch < 244 then
                    v5 = (tostring((math.floor(v6 * 1000 + 0.5)) / 10)) .. " units"
                    dispatch = if v5 then 245 else 244
                elseif dispatch < 245 then
                    v5 = "None"
                    dispatch = 245
                else
                    dispatch = if v5 == nil then 248 else 246
                end
            elseif dispatch < 250 then
                if dispatch < 248 then
                    if dispatch < 247 then
                        dispatch = if v5 == "" then 248 else 247
                    else
                        table.insert(
                            u1786,
                            {"Ammo storage", (tostring(v5))}
                        )

                        dispatch = 248
                    end
                elseif dispatch < 249 then
                    dispatch = if not tonumber(v2.TurretWeight) then 250 else 249
                else
                    v5 = gs("weightLabel", v2.TurretWeight)
                    dispatch = if v5 then 251 else 250
                end
            elseif dispatch < 252 then
                if dispatch < 251 then
                    v5 = nil
                    dispatch = 251
                else
                    dispatch = if v5 == nil then 254 else 252
                end
            elseif dispatch < 253 then
                dispatch = if v5 == "" then 254 else 253
            elseif dispatch < 254 then
                table.insert(
                    u1786,
                    {"Weight", (tostring(v5))}
                )

                dispatch = 254
            else
                dispatch = if not (v4 > 0) then 256 else 255
            end
        elseif dispatch < 273 then
            if dispatch < 264 then
                if dispatch < 259 then
                    if not (dispatch < 257) then
                        dispatch = if dispatch < 258 then
                            if v5 == nil then 350 else 258
                        else
                            if v5 == "" then 350 else 259
                    elseif dispatch < 256 then
                        v5 = tostring(v4)
                        dispatch = if v5 then 257 else 256
                    else
                        v5 = nil
                        dispatch = 257
                    end
                elseif dispatch < 261 then
                    if dispatch < 260 then
                        table.insert(
                            u1786,
                            {"Crew seats", (tostring(v5))}
                        )
                        return u1812, u1786
                    else
                        dispatch = if type(v[4]) ~= "table" then 262 else 261
                    end
                elseif dispatch < 262 then
                    v1 = v[4]
                    dispatch = if v1 then 263 else 262
                elseif dispatch < 263 then
                    v1 = {}
                    dispatch = 263
                else
                    dispatch = if type(v[5]) ~= "table" then 265 else 264
                end
            elseif dispatch < 268 then
                if dispatch < 266 then
                    if dispatch < 265 then
                        v2 = v[5]
                        dispatch = if v2 then 266 else 265
                    else
                        v2 = {}
                        dispatch = 266
                    end
                elseif dispatch < 267 then
                    key(tonumber(v1.GunCaliber), "mm", "CALIBER")

                    v3 = key
                    dispatch = if not tonumber(v1.ReloadTime) then 268 else 267
                else
                    v4 = string.format("%.2f", v1.ReloadTime)
                    dispatch = if v4 then 269 else 268
                end
            elseif dispatch < 270 then
                if dispatch < 269 then
                    v4 = nil
                    dispatch = 269
                else
                    v3(v4, "s", "RELOAD")

                    dispatch = if not tonumber(v1.GunWeight) then 271 else 270
                end
            elseif dispatch < 271 then
                v3 = gs("weightLabel", v1.GunWeight)
                dispatch = if v3 then 272 else 271
            elseif dispatch < 272 then
                v3 = nil
                dispatch = 272
            else
                dispatch = if v3 ~= nil then 274 else 273
            end
        elseif dispatch < 282 then
            if dispatch < 277 then
                if dispatch < 275 then
                    if not (dispatch < 274) then
                        table.insert(
                            u1812,
                            {tostring(v3), "WEIGHT"}
                        )
                    end

                    dispatch = 275
                elseif dispatch < 276 then
                    dispatch = if not tonumber(v1.Accuracy) then 277 else 276
                else
                    v3 = (tostring(v1.Accuracy)) .. " units"
                    dispatch = if v3 then 278 else 277
                end
            elseif dispatch < 279 then
                if dispatch < 278 then
                    v3 = nil
                    dispatch = 278
                else
                    dispatch = if v3 == nil then 281 else 279
                end
            elseif dispatch < 280 then
                dispatch = if v3 == "" then 281 else 280
            elseif dispatch < 281 then
                table.insert(
                    u1786,
                    {"Accuracy", (tostring(v3))}
                )

                dispatch = 281
            else
                dispatch = if not tonumber(v1.GunCaliber) then 284 else 282
            end
        elseif dispatch < 286 then
            if dispatch < 284 then
                if dispatch < 283 then
                    dispatch = if not gs("ammoVolume", v1.GunCaliber) then 284 else 283
                else
                    v3 = (tostring((gs("ammoVolume", v1.GunCaliber)))) .. " units"
                    dispatch = if v3 then 285 else 284
                end
            elseif dispatch < 285 then
                v3 = nil
                dispatch = 285
            else
                dispatch = if v3 == nil then 288 else 286
            end
        elseif dispatch < 288 then
            if dispatch < 287 then
                dispatch = if v3 == "" then 288 else 287
            else
                table.insert(
                    u1786,
                    {"Ammo volume", (tostring(v3))}
                )

                dispatch = 288
            end
        elseif dispatch < 291 then
            v3 = {}
            local dispatchExit3 = nil

            for k4 in pairs(v2) do
                local dispatch4 = 289

                while true do
                    table.insert(v3, k4)
                    break
                end

                if dispatchExit3 then
                    break
                end
            end

            dispatch = 291
        else
            if not (dispatch < 350) then
                return u1812, u1786
            end

            table.sort(v3)

            local dispatchExit4 = nil

            for i3, j in ipairs(v3) do
                local dispatch5 = 292

                while true do
                    if dispatch5 < 320 then
                        if dispatch5 < 306 then
                            if dispatch5 < 299 then
                                if dispatch5 < 295 then
                                    if dispatch5 < 293 then
                                        v9 = v2[j]

                                        if type(v9) ~= "table" then
                                            break
                                        else
                                            dispatch5 = 293
                                        end
                                    elseif dispatch5 < 294 then
                                        v10 = tostring(j)
                                        dispatch5 = if not v9.ShellName then 295 else 294
                                    else
                                        v10 = v10 .. "  " .. tostring(v9.ShellName)
                                        dispatch5 = 295
                                    end
                                elseif dispatch5 < 297 then
                                    if dispatch5 < 296 then
                                        dispatch5 = if v9.Tandem ~= true then 297 else 296
                                    else
                                        v10 = v10 .. ", tandem"
                                        dispatch5 = 297
                                    end
                                elseif dispatch5 < 298 then
                                    table.insert(
                                        u1786,
                                        {header = string.upper(v10)}
                                    )

                                    dispatch5 = if not tonumber(v9.Penetration) then 313 else 298
                                else
                                    v11 = (tostring(v9.Penetration)) .. " mm"
                                    dispatch5 = if v11 == nil then 301 else 299
                                end
                            elseif dispatch5 < 302 then
                                if dispatch5 < 300 then
                                    dispatch5 = if v11 == "" then 301 else 300
                                elseif dispatch5 < 301 then
                                    table.insert(
                                        u1786,
                                        {"Penetration", (tostring(v11))}
                                    )

                                    dispatch5 = 301
                                else
                                    v10 = gs("penAtAngle", j, v9, 30)
                                    v11 = gs("penAtAngle", j, v9, 60)
                                    dispatch5 = if not v10 then 303 else 302
                                end
                            elseif not (dispatch5 < 304) then
                                dispatch5 = if dispatch5 < 305 then
                                    if v12 == nil then 307 else 305
                                else
                                    if v12 == "" then 307 else 306
                            elseif dispatch5 < 303 then
                                v12 = (tostring(v10)) .. " mm"
                                dispatch5 = if v12 then 304 else 303
                            else
                                v12 = nil
                                dispatch5 = 304
                            end
                        elseif dispatch5 < 313 then
                            if dispatch5 < 309 then
                                if dispatch5 < 307 then
                                    table.insert(
                                        u1786,
                                        {"Pen at 30°", (tostring(v12))}
                                    )

                                    dispatch5 = 307
                                elseif dispatch5 < 308 then
                                    dispatch5 = if not v11 then 309 else 308
                                else
                                    v12 = (tostring(v11)) .. " mm"
                                    dispatch5 = if v12 then 310 else 309
                                end
                            elseif dispatch5 < 311 then
                                if dispatch5 < 310 then
                                    v12 = nil
                                    dispatch5 = 310
                                else
                                    dispatch5 = if v12 == nil then 313 else 311
                                end
                            elseif dispatch5 < 312 then
                                dispatch5 = if v12 == "" then 313 else 312
                            else
                                table.insert(
                                    u1786,
                                    {"Pen at 60°", (tostring(v12))}
                                )

                                dispatch5 = 313
                            end
                        elseif dispatch5 < 316 then
                            if dispatch5 < 314 then
                                dispatch5 = if not tonumber(v9.ShellSpeed) then 315 else 314
                            elseif dispatch5 < 315 then
                                v11 = (tostring(v9.ShellSpeed)) .. " m/s"
                                dispatch5 = if v11 then 316 else 315
                            else
                                v11 = nil
                                dispatch5 = 316
                            end
                        elseif dispatch5 < 318 then
                            dispatch5 = if dispatch5 < 317 then
                                if v11 == nil then 319 else 317
                            else
                                if v11 == "" then 319 else 318
                        elseif dispatch5 < 319 then
                            table.insert(
                                u1786,
                                {"Velocity", (tostring(v11))}
                            )

                            dispatch5 = 319
                        else
                            dispatch5 = if not tonumber(v9.RicochetAngle) then 321 else 320
                        end
                    elseif dispatch5 < 334 then
                        if dispatch5 < 327 then
                            if dispatch5 < 323 then
                                if dispatch5 < 321 then
                                    v11 = (tostring(v9.RicochetAngle)) .. "°"
                                    dispatch5 = if v11 then 322 else 321
                                elseif dispatch5 < 322 then
                                    v11 = nil
                                    dispatch5 = 322
                                else
                                    dispatch5 = if v11 == nil then 325 else 323
                                end
                            elseif dispatch5 < 325 then
                                if dispatch5 < 324 then
                                    dispatch5 = if v11 == "" then 325 else 324
                                else
                                    table.insert(
                                        u1786,
                                        {"Ricochet angle", (tostring(v11))}
                                    )

                                    dispatch5 = 325
                                end
                            else
                                dispatch5 = if dispatch5 < 326 then
                                    if j ~= "ATGM" then 330 else 326
                                else
                                    if not tonumber(v9.MaxRange) then 330 else 327
                            end
                        elseif dispatch5 < 330 then
                            if dispatch5 < 328 then
                                v11 = (tostring(v9.MaxRange)) .. " km"
                                dispatch5 = if v11 == nil then 330 else 328
                            elseif dispatch5 < 329 then
                                dispatch5 = if v11 == "" then 330 else 329
                            else
                                table.insert(
                                    u1786,
                                    {"Range", (tostring(v11))}
                                )

                                dispatch5 = 330
                            end
                        elseif dispatch5 < 332 then
                            dispatch5 = if dispatch5 < 331 then
                                if j == "HE" then 333 else 331
                            else
                                if j == "HESH" then 333 else 332
                        elseif not (dispatch5 < 333) then
                            v11 = gs("explosiveMass", j, v1, v9)
                            dispatch5 = if v11 == nil then 336 else 334
                        elseif j ~= "APHE" then
                            break
                        else
                            dispatch5 = 333
                        end
                    elseif dispatch5 < 341 then
                        if dispatch5 < 337 then
                            if dispatch5 < 335 then
                                dispatch5 = if v11 == "" then 336 else 335
                            elseif dispatch5 < 336 then
                                table.insert(
                                    u1786,
                                    {"Explosive mass", (tostring(v11))}
                                )

                                dispatch5 = 336
                            elseif j ~= "APHE" then
                                break
                            else
                                dispatch5 = 337
                            end
                        elseif dispatch5 < 339 then
                            if dispatch5 < 338 then
                                dispatch5 = if not tonumber(v9.FuseSensitivity) then 339 else 338
                            else
                                v11 = (tostring(v9.FuseSensitivity)) .. " mm"
                                dispatch5 = if v11 then 340 else 339
                            end
                        elseif dispatch5 < 340 then
                            v11 = nil
                            dispatch5 = 340
                        else
                            dispatch5 = if v11 == nil then 343 else 341
                        end
                    elseif dispatch5 < 345 then
                        if dispatch5 < 343 then
                            if dispatch5 < 342 then
                                dispatch5 = if v11 == "" then 343 else 342
                            else
                                table.insert(
                                    u1786,
                                    {"Fuse sensitivity", (tostring(v11))}
                                )

                                dispatch5 = 343
                            end
                        elseif dispatch5 < 344 then
                            dispatch5 = if not tonumber(v9.FuseDelay) then 345 else 344
                        else
                            v11 = (tostring(v9.FuseDelay)) .. " m"
                            dispatch5 = if v11 then 346 else 345
                        end
                    elseif not (dispatch5 < 347) then
                        if not (dispatch5 < 348) then
                            table.insert(
                                u1786,
                                {"Fuse delay", (tostring(v11))}
                            )
                            break
                        end

                        if v11 == "" then
                            break
                        else
                            dispatch5 = 348
                        end
                    elseif dispatch5 < 346 then
                        v11 = nil
                        dispatch5 = 346
                    elseif v11 == nil then
                        break
                    else
                        dispatch5 = 347
                    end
                end

                if dispatchExit4 then
                    break
                end
            end

            if not dispatchExit4 then end

            dispatch = 350
        end
    end
end

function u40:chip(a2, a3, a4) -- Line: 2204; upvalues: Ui (val), Theme (val)
    local compact = self.M.compact
    local v1 = Ui.text({
        Text = a2,
        TextSize = if not compact then 11 else 9,
        FontFace = Theme.heavy,
        TextColor3 = a3 or Theme.textDim,
        BackgroundColor3 = Color3.fromRGB(28, 28, 28),
        BackgroundTransparency = if not a4 then 0 else 1,
        AutomaticSize = Enum.AutomaticSize.X,
        TextTruncate = Enum.TextTruncate.None,
        Size = UDim2.fromOffset(0, if not compact then 24 else 18),
        Parent = self.dChips,
    })
    v1.LayoutOrder = #self.dChips:GetChildren()

    Ui.pad(v1, if not compact then 9 else 6, 0, if not compact then 9 else 6, 0)

    if a4 then
        Ui.stroke(v1, a3 or Theme.line, 1)
    end

    return v1
end

function u40:detailRow(a2, a3, a4, a5) -- Line: 2226; upvalues: Ui (val), Theme (val)
    local compact = self.M.compact
    local v1 = Ui.frame({
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, if not compact then 18 else 15),
        Parent = self.dRows,
    })
    v1.LayoutOrder = #self.dRows:GetChildren()
    local v2 = 0

    if a5 then
        Ui.image({
            Image = a5,
            Size = UDim2.fromOffset(if not compact then 18 else 14, if not compact then 18 else 14),
            Parent = v1,
        })

        v2 = if not compact then 26 else 20
    end

    Ui.text({
        Text = a2,
        TextSize = if not compact then 12 else 11,
        FontFace = Theme.medium,
        TextColor3 = Theme.textDim,
        Position = UDim2.fromOffset(v2, 0),
        Size = UDim2.new(0.5, -v2, 1, 0),
        Parent = v1,
    })

    Ui.text({
        Text = a3,
        TextSize = if not compact then 13 else 12,
        FontFace = Theme.number,
        TextColor3 = a4 or Theme.text,
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0.5, 0, 1, 0),
        Parent = v1,
    })
end

function u40:detailHeader(a2) -- Line: 2257; upvalues: Ui (val), Theme (val)
    local compact = self.M.compact
    local v1 = Ui.text({
        RichText = true,
        Text = Ui.headingText(a2),
        TextSize = if not compact then 11 else 10,
        FontFace = Theme.heavy,
        TextColor3 = Theme.textDim,
        Size = UDim2.new(1, 0, 0, if not compact then 22 else 18),
        Parent = self.dRows,
    })
    v1.LayoutOrder = #self.dRows:GetChildren()
end

function u40:setMain(a2, a3, a4, a5, a6) -- Line: 2271; upvalues: Theme (val)
    if a2 ~= "button" then
        self.mainButton.Visible = false
        self.infoBox.Visible = true
        self.mainAction = nil
        self.infoTitle.Text = a3
        self.infoSub.Text = a4 or ""
        local good = not (a2 ~= "owned") and Theme.good or Color3.fromRGB(58, 58, 58)
        self.infoStroke.Color = good
        self.infoStroke.Thickness = if a2 ~= "owned" then 1 else 2
        local infoTitle = self.infoTitle
        local good_2 = not (a2 ~= "owned") and Theme.good or Theme.text
        infoTitle.TextColor3 = good_2

        return
    end

    self.mainButton.Visible = true
    self.infoBox.Visible = false
    self.mainTitle.Text = a3
    self.mainSub.Text = a4 or ""
    self.mainAction = not (a6 == false) and a5 or nil
    local v1 = a6 ~= false
    local mainButton = self.mainButton
    local accent = v1 and Theme.accent or Color3.fromRGB(40, 42, 50)
    mainButton.BackgroundColor3 = accent
    local mainTitle = self.mainTitle
    local ink = v1 and Theme.ink or Theme.textMute
    mainTitle.TextColor3 = ink
    local mainSub = self.mainSub
    local ink_2 = v1 and Theme.ink or Theme.textMute
    mainSub.TextColor3 = ink_2

    self.mainButton:SetAttribute("locked", not v1)
end

function u40:renderDetails()
    -- Line: 2296
    -- upvalues: Ui (val), Theme (val), u68 (val), u79 (val), ReplicatedStorage (val), Bridge (val)
    local v1, v2

    if not self.isOpen then
        return
    end

    local selection = self.selection
    self.placeholder.Visible = selection == nil

    if not selection then
        return
    end

    Ui.clear(self.dChips)
    Ui.clear(self.dRows)

    if selection.kind == "pack" then
        self:renderPackDetails(selection.pack)
        return
    end

    local entry = selection.entry
    local Common = Theme.rarity[entry.rarity] or Theme.rarity.Common
    local cat = self.cat
    local v3 = if cat == "ground" then "hulls" else if cat ~= "air" then cat else "hulls"
    local attributes = entry.attributes or {}
    self.dBar.BackgroundColor3 = Common.bar

    self:chip(string.upper((tostring(entry.rarity or "Common"))), Common.text, true)
    self:chip(u68[self.cat] or "MODULE")
    self:chip("TIER " .. (tostring(entry.tier)))

    if selection.kind ~= "child" then
        self:chip("SET " .. (tostring(entry.set or 1)))
    else
        self:chip("FOLDER")
    end

    if entry.dealer == "Crafting" then
        self:chip("BLUEPRINT", Theme.accent)
    end

    self.dName.Text = tostring(entry.name)
    local v4 = {}
    local Nation = attributes.Nation

    if u79.ModuleOrigin == nil then
        local u116 = "ModuleOrigin"
        local success, err = pcall(function() -- Line: 73; upvalues: ReplicatedStorage (upval), u116 (val)
            return require(ReplicatedStorage:WaitForChild(u116, 5))
        end)
        u79.ModuleOrigin = success and err or false
    end

    local v5 = u79.ModuleOrigin or nil

    if not v5 or not v5.canon then
        v1 = if Nation == nil then
            "Unspecified"
        else
            if Nation ~= "" then tostring(Nation) else "Unspecified"
    else
        local success_2, err_2 = pcall(v5.canon, "Nation", Nation)
        v1 = if not success_2 then
            if Nation == nil then
                "Unspecified"
            else
                if Nation ~= "" then tostring(Nation) else "Unspecified"
        else
            if not err_2 then
                if Nation == nil then
                    "Unspecified"
                else
                    if Nation ~= "" then tostring(Nation) else "Unspecified"
            else
                err_2
    end

    local Era = attributes.Era

    if u79.ModuleOrigin == nil then
        local u156 = "ModuleOrigin"
        local success_3, err_3 = pcall(function() -- Line: 73; upvalues: ReplicatedStorage (upval), u156 (val)
            return require(ReplicatedStorage:WaitForChild(u156, 5))
        end)
        u79.ModuleOrigin = success_3 and err_3 or false
    end

    local v6 = u79.ModuleOrigin or nil

    if not v6 or not v6.canon then
        v2 = if Era == nil then "Unspecified" else if Era ~= "" then tostring(Era) else "Unspecified"
    else
        local success_4, err_4 = pcall(v6.canon, "Era", Era)
        v2 = if not success_4 then
            if Era == nil then "Unspecified" else if Era ~= "" then tostring(Era) else "Unspecified"
        else
            if not err_4 then
                if Era == nil then "Unspecified" else if Era ~= "" then tostring(Era) else "Unspecified"
            else
                err_4
    end

    v4[1] = v1
    v4[2] = v2

    if v3 == "hulls" then
        table.insert(v4, if not attributes.heli then if not attributes.plane then if not attributes.Wheeled then "Tracked" else "Wheeled" else "Aircraft" else "Helicopter")
    end

    self.dOrigin.Text = table.concat(v4, "  <font color=\"" .. (Ui.hex(Theme.lineHeavy)) .. "\">/</font>  ")
    local Desc = attributes.Desc
    self.dDesc.Text = not (type(Desc) ~= "string") and not (Desc == "") and "\"" .. Desc .. "\""
        or ""
    self.dDesc.Visible = self.dDesc.Text ~= ""

    if self.dImage then
        local dImage = self.dImage
        local image = entry.image
        dImage.Image = if type(image) == "number" then
            "rbxthumb://type=Asset&id=" .. (tostring(image)) .. "&w=420&h=420"
        else
            if type(image) ~= "string" or not image:match("^%d+$") then
                not (type(image) ~= "string") and image or ""
            else
                "rbxthumb://type=Asset&id=" .. (tostring(image)) .. "&w=420&h=420"
        self.dArt.Visible = true
    end

    local v7 = self:stats(entry)

    if not v7 then
        self.dKeysFrame.Visible = true
        self.dKeys[1].value.Text = "-"
        self.dKeys[1].caption.Text = ""
        self.dKeys[2].value.Text = "-"
        self.dKeys[2].caption.Text = ""
        self.dKeys[3].value.Text = "-"
        self.dKeys[3].caption.Text = ""

        self:detailRow(if v7 ~= false then "Loading stats" else "Stats unavailable", "")
    else
        local caption, value
        v1, v2 = self:statModel(entry, v7)
        self.dKeysFrame.Visible = #v1 > 0

        for i = 1, 3 do
            v4 = v1[i]
            value = self.dKeys[i].value
            value.Text = v4 and v4[1] or "-"
            caption = self.dKeys[i].caption
            caption.Text = v4 and v4[2] or ""
        end

        for i2, j in ipairs(v2) do
            if not j.header then
                self:detailRow(j[1], j[2])
            else
                self:detailHeader(j.header)
            end
        end
    end

    local dealer = Bridge.state.dealer or {}
    local owned = dealer.owned
    local nameactual = entry.nameactual
    local v8 = false

    if type(owned) == "table" then
        v8 = false

        if type(owned.normal) == "table" then
            v8 = owned.normal[v3]
        end
    end

    v2 = false

    if type(v8) == "table" then
        v2 = table.find(v8, nameactual) ~= nil
    end

    local owned_2 = dealer.owned
    local nameactual_2 = entry.nameactual
    local v9 = false

    if type(owned_2) == "table" then
        v9 = false

        if type(owned_2.blueprints) == "table" then
            v9 = owned_2.blueprints[v3]
        end
    end

    v5 = false

    if type(v9) == "table" then
        v5 = table.find(v9, nameactual_2) ~= nil
    end

    local u881 = nil

    if entry.dealer == "Crafting" then
        u881 = self:recipe(entry, v7 and v7.v and not (type(v7.v[2]) ~= "table") and v7.v[2] or nil)

        if u881 then
            local good, icon, v10, v11
            self:detailHeader("RECIPE")

            local materials = dealer.materials or {}

            for i3, k in ipairs(u881) do
                v10 = tonumber(materials[k.name]) or 0
                v11 = k.name:gsub("_", " ")
                good = k.need <= v10 and Theme.good or Theme.due
                icon = k.icon

                self:detailRow(v11, (Ui.compact(v10)) .. " / " .. Ui.compact(k.need), good, icon)
            end
        end
    end

    self.testDriveButton.Visible = true
    self.inspectButton.Visible = true
    self.testDriveButton.Size = UDim2.new(0.5, -4, 1, 0)
    self.inspectButton.Position = UDim2.new(0.5, 4, 0, 0)
    self.inspectButton.Size = UDim2.new(0.5, -4, 1, 0)

    if self.testMode then
        self:setMain(
            "button",
            "USE AS " .. string.upper(if v3 ~= "hulls" then if v3 ~= "turrets" then "gun" else "turret" else "hull"),
            "ADD TO YOUR TEST BUILD",
            function() -- Line: 2390; upvalues: self (val), entry (val)
                self:commitTest(entry)
            end
        )
        return
    end

    if selection.kind == "child" then
        self:renderChildAction(selection)
        return
    end

    local card = selection.card
        and selection.card.group and selection.card.group.locked
    local lockTitle = selection.card
        and selection.card.group and selection.card.group.lockTitle
        or "LOCKED"
    local lockText = selection.card
        and selection.card.group and selection.card.group.lockText
        or ""

    if entry.dealer ~= "Crafting" then
        if v2 then
            self:setMain("owned", "OWNED", "This module is in your inventory.")
        elseif not card then
            self:buyAction(entry, "yen", tonumber(entry.yen) or 0, nil, "BUY")
        else
            self:setMain("info", lockTitle, lockText)
        end
    elseif v2 then
        self:setMain("owned", "CRAFTED", "This module is in your inventory.")
    elseif not v5 then
        if not card then
            self:buyAction(entry, "yen", tonumber(entry.yen) or 0, nil, "BUY BLUEPRINT")
        else
            self:setMain("info", lockTitle, lockText)
        end
    elseif not u881 then
        self:setMain("info", "BLUEPRINT OWNED", "Gather the recipe materials to craft it.")
    else
        local v12 = u881

        if not self:hasMaterials(v12) then
            self:setMain("info", "BLUEPRINT OWNED", "Gather the recipe materials to craft it.")
        else
            self:setMain(
                "button",
                "CRAFT",
                "USES THE RECIPE MATERIALS",
                function() -- Line: 2409; upvalues: self (val), entry (val), u881 (ref)
                    self:craft(entry, u881)
                end
            )
        end
    end
end

function u40:buyAction(a2, a3, a4, a5, a6) -- Line: 2431; upvalues: Bridge (val), Ui (val)
    local upper, v1, v2
    local state = Bridge.state

    if not (a4
        <= (if a3 == "quid" then
            tonumber(state.quid) or 0
        else
            if a3 ~= "tokens" then
                tonumber(state.yen) or 0
            else
                tonumber(state.tokens) or 0)) then
        upper = string.upper
        v1 = "NOT ENOUGH "
            .. upper(if a3 ~= "quid" then if a3 ~= "tokens" then "Yen" else "Tokens" else "Quid")
    else
        v1 = (if a3 ~= "quid" then
            if a3 ~= "tokens" then if a3 ~= "robux" then "💴 " else "R$ " else "⭐ "
        else
            "💷 ")
            .. Ui.commas(a4)

        if not v1 then
            upper = string.upper
            v1 = "NOT ENOUGH "
                .. upper(if a3 ~= "quid" then if a3 ~= "tokens" then "Yen" else "Tokens" else "Quid")
        end
    end

    self:setMain(
        "button",
        a6,
        v1,
        function() -- Line: 2433; upvalues: self (val), a2 (val), a3 (val), a4 (val), a5 (val)
            self:confirmBuy(a2, a3, a4, a5)
        end,
        v2
    )
end

function u40:renderChildAction(a2) -- Line: 2438; upvalues: Bridge (val)
    local nameactual_2, v1, v2, v3
    local entry = a2.entry
    local parentCard = a2.parentCard
    local entry_2 = parentCard.entry
    local cat = self.cat
    local v4 = if cat == "ground" then "hulls" else if cat ~= "air" then cat else "hulls"
    local dealer = Bridge.state.dealer or {}
    local owned = dealer.owned

    if entry.dealer ~= "Crafting" then
        nameactual_2 = entry.nameactual
        v1 = false

        if type(owned) == "table" then
            v1 = false

            if type(owned.normal) == "table" then
                v1 = owned.normal[v4]
            end
        end

        v3 = false

        if type(v1) == "table" then
            v3 = table.find(v1, nameactual_2) ~= nil
        end
    else
        local nameactual = entry.nameactual
        v2 = false

        if type(owned) == "table" then
            v2 = false

            if type(owned.blueprints) == "table" then
                v2 = owned.blueprints[v4]
            end
        end

        local v5 = false

        if type(v2) == "table" then
            v5 = table.find(v2, nameactual) ~= nil
        end

        if not v5 then
            nameactual_2 = entry.nameactual
            v1 = false

            if type(owned) == "table" then
                v1 = false

                if type(owned.normal) == "table" then
                    v1 = owned.normal[v4]
                end
            end

            v3 = false

            if type(v1) == "table" then
                v3 = table.find(v1, nameactual_2) ~= nil
            end
        else
            v3 = true
        end
    end

    local owned_2 = dealer.owned
    local nameactual_3 = entry_2.nameactual
    v2 = false

    if type(owned_2) == "table" then
        v2 = false

        if type(owned_2.normal) == "table" then
            v2 = owned_2.normal[v4]
        end
    end

    local v6 = false

    if type(v2) == "table" then
        v6 = table.find(v2, nameactual_3) ~= nil
    end

    if not v6 then
        local owned_3 = dealer.owned
        local nameactual_4 = entry_2.nameactual
        v2 = false

        if type(owned_3) == "table" then
            v2 = false

            if type(owned_3.blueprints) == "table" then
                v2 = owned_3.blueprints[v4]
            end
        end

        v6 = false

        if type(v2) == "table" then
            v6 = table.find(v2, nameactual_4) ~= nil
        end
    end

    local v7 = tostring(a2.requires or "yen")

    if v3 then
        self:setMain("owned", if not v7:find("kills") then "OWNED" else "CLAIMED", "This module is in your inventory.")
        return
    end

    if parentCard.group and parentCard.group.locked then
        self:setMain("info", parentCard.group.lockTitle or "LOCKED", parentCard.group.lockText or "")
        return
    end

    if not v6 then
        self:setMain("info", "LOCKED", "Unlock " .. (tostring(entry_2.name)) .. " first.")
        return
    end

    if v7 == "yen" then
        self:buyAction(entry, "yen", tonumber(entry.yen) or 0, entry_2, "BUY")
        return
    end

    if v7:find("kills") then
        v4 = (tonumber((v7:split("|"))[2]) or 0) - self:killsWith(entry_2)

        if v4 <= 0 then
            self:setMain(
                "button",
                "CLAIM",
                "FREE WITH YOUR KILLS",
                function() -- Line: 2458; upvalues: self (val), entry (val), entry_2 (val)
                    self:confirmBuy(entry, "free", 0, entry_2)
                end
            )
            return
        end

        self:setMain("info", "LOCKED", v4 .. (if v4 ~= 1 then " more kills" else " more kill") .. " with " .. (tostring(entry_2.name)) .. ".")

        return
    end

    if v7:find("quid") then
        self:buyAction(entry, "quid", tonumber((v7:split("|"))[2]) or 0, entry_2, "BUY")
        return
    end

    if v7:find("tokens") then
        self:buyAction(entry, "tokens", tonumber((v7:split("|"))[2]) or 0, entry_2, "BUY")
        return
    end

    self:setMain("info", "UNAVAILABLE", "")
end

function u40:renderPackDetails(a2)
    -- Line: 2473
    -- upvalues: u77 (val), Theme (val), Bridge (val), Ui (val), ReplicatedStorage (val)
    local _pairs
    local pack = a2.pack
    self.dBar.BackgroundColor3 = u77

    self:chip("COLLECTOR", u77, true)
    self:chip("TIER " .. (tostring(pack.tier)))

    if pack.quid then
        self:chip("QUID PACK", Theme.quid)
    end

    self.dName.Text = a2.name
    self.dOrigin.Text = a2.window or "Collector pack"
    self.dDesc.Text = ""
    self.dDesc.Visible = false

    if self.dImage then
        local dImage = self.dImage
        local image = pack.image
        dImage.Image = if type(image) == "number" then
            "rbxthumb://type=Asset&id=" .. (tostring(image)) .. "&w=420&h=420"
        else
            if type(image) ~= "string" or not image:match("^%d+$") then
                not (type(image) ~= "string") and image or ""
            else
                "rbxthumb://type=Asset&id=" .. (tostring(image)) .. "&w=420&h=420"
    end

    self.dKeysFrame.Visible = false
    self:detailHeader("CONTENTS")

    local give_2 = not (type(pack.give) ~= "table") and pack.give or {}
    local _ipairs = ipairs
    local v1 = {"hull", "turret", "gun"}

    for i, v in _ipairs(v1) do
        _pairs = pairs

        for k, i2 in _pairs(
            not (type(give_2[v]) ~= "table") and give_2[v] or {}
        ) do
            self:detailRow(self:displayName(i2), (string.upper(v)))
        end
    end

    if type(pack.prereq) == "table" and next(pack.prereq) then
        local module, owned, type_2, v2, v3
        self:detailHeader("REQUIRES")

        local dealer = Bridge.state.dealer or {}

        for k2, j in pairs(pack.prereq) do
            if type(j) == "table" then
                owned = dealer.owned
                type_2 = j.type
                module = j.module
                v2 = false

                if type(owned) == "table" then
                    v2 = false

                    if type(owned[type_2]) == "table" then
                        v2 = owned[type_2][k2]
                    end
                end

                v3 = false

                if type(v2) == "table" then
                    v3 = table.find(v2, module) ~= nil
                end

                self:detailRow((self:displayName(j.module)) .. (if j.type ~= "blueprints" then "" else " blueprint"), if not v3 then "MISSING" else "OWNED", v3 and Theme.good or Theme.due)
            end
        end
    end

    self.testDriveButton.Visible = false
    self.inspectButton.Visible = true
    self.inspectButton.Position = UDim2.fromOffset(0, 0)
    self.inspectButton.Size = UDim2.fromScale(1, 1)

    if a2.owned then
        self:setMain("owned", "OWNED", "Everything in this pack is yours.")
        return
    end

    if not a2.can then
        self:setMain("info", "LOCKED", a2.reason or "")
        return
    end

    if not pack.quid then
        self:setMain(
            "button",
            "BUY PACK",
            "R$ " .. (Ui.commas(pack.price)),
            function() -- Line: 2521; upvalues: ReplicatedStorage (upval), pack (val)
                task.spawn(function() -- Line: 2522; upvalues: ReplicatedStorage (upval), pack (upval)
                    local attemptpurchase = ReplicatedStorage:FindFirstChild("attemptpurchase")
                    pcall(function() -- Line: 2524; upvalues: attemptpurchase (val), pack (upval)
                        attemptpurchase:InvokeServer("promptpurchase", pack.product)
                    end)
                end)
            end
        )
        return
    end

    local u279 = tonumber(pack.price) or 0
    self:setMain(
        "button",
        "BUY PACK",
        u279 <= (tonumber(Bridge.state.quid) or 0) and "💷 " .. Ui.commas(u279) or "NOT ENOUGH QUID",
        function() -- Line: 2517; upvalues: self (val), a2 (val), u279 (val)
            self:confirmQuidPack(a2.name, u279)
        end,
        v1
    )
end

function u40:confirmBuy(a2, a3, a4, a5) -- Line: 2532; upvalues: u68 (val), Theme (val), Ui (val), Bridge (val)
    local v1

    if self.buying then
        return
    end

    local v2 = u68[self.cat] or "MODULE"
    local v3 = a2.dealer == "Crafting"
    local v4 = {}

    if a3 ~= "free" then
        local quid = not (a3 ~= "quid") and Theme.quid
            or not (a3 ~= "tokens") and Theme.token or Theme.yen
        table.insert(
            v4,
            {
                "Price",
                (if a3 ~= "quid" then
                    if a3 ~= "tokens" then if a3 ~= "robux" then "💴 " else "R$ " else "⭐ "
                else
                    "💷 ")
                    .. Ui.commas(a4),
                quid,
            }
        )

        v1 = {}
        local state = Bridge.state
        local v5 = (if a3 == "quid" then
            tonumber(state.quid) or 0
        else
            if a3 ~= "tokens" then
                tonumber(state.yen) or 0
            else
                tonumber(state.tokens) or 0)
            - a4
        local v6 = if a3 ~= "quid" then
            if a3 ~= "tokens" then if a3 ~= "robux" then "💴 " else "R$ " else "⭐ "
        else
            "💷 "
        v1[1] = "After purchase"
        v1[2] = v6 .. Ui.commas(v5)

        table.insert(v4, v1)
    end

    local dialog = self.dialog
    local v7 = {
        kicker = (if a3 ~= "free" then "BUY " else "CLAIM ") .. v2 .. (if not v3 then "" else " BLUEPRINT"),
    }
    v7.title = tostring(a2.name)
    v1 = a5 and "Unlocked through " .. (tostring(a5.name)) .. "."
        or (if not v3 then nil else "You can craft it once you have the materials.")
    v7.message = v1
    v7.rows = v4
    v7.confirm = if a3 ~= "free" then "Buy" else "Claim"

    dialog:open(
        v7,
        function(a1) -- Line: 2550; upvalues: self (val), a2 (val), a5 (val)
            if not a1 then
                return
            end

            self:purchase(a2, a5)
        end
    )
end

function u40:purchase(a2, a3) -- Line: 2558; upvalues: ReplicatedStorage (val), Bridge (val)
    self.buying = true
    _G.dealerPromptShowing = false
    local cat = self.cat

    task.spawn(function()
        -- Line: 2562
        -- upvalues: a2 (val), cat (val), a3 (val), ReplicatedStorage (upval), self (val), Bridge (upval)
        local u0 = {}
        u0.name = a2.nameactual
        u0.type = a2.dealer
        u0.category = cat

        if a3 then
            u0.parenttype = a3.dealer
            u0.parentcategory = a3.category
            u0.parentname = a3.nameactual
        end

        local attemptpurchase = ReplicatedStorage:FindFirstChild("attemptpurchase")
        local success, err, v1 = pcall(function() -- Line: 2570; upvalues: attemptpurchase (val), u0 (val)
            return attemptpurchase:InvokeServer(u0)
        end)
        self.buying = false

        if not success or not err then
            local notify_2 = Bridge.notify
            local v2 = Color3.fromRGB(255, 119, 78)

            notify_2(if v1 ~= 1 then if v1 ~= 2 then if v1 ~= 3 then "Purchase failed. Try again later." else "Unlock the previous module in this folder first." else "You don't have enough to buy this." else "Couldn't find that module. Try again later.", v2, 8)
        else
            Bridge.notify("Purchase successful!", Color3.fromRGB(137, 255, 94), 8)

            if a2.dealer == "Crafting" then
                task.spawn(function() -- Line: 2577; upvalues: self (upval), a2 (upval)
                    task.wait(0.5)

                    local v1 = self:stats(a2)
                    local v2 = self
                    local v3 = v1
                        and v1.v and not (type(v1.v[2]) ~= "table") and v1.v[2]
                        or nil
                    v2 = v2:recipe(a2, v3)

                    if v2 and self:hasMaterials(v2) and self.isOpen then
                        self:craft(a2, v2, true)
                    end
                end)
            end
        end

        self:requestData()
    end)
end

function u40:craft(a2, a3, a4)
    -- Line: 2597
    -- upvalues: Bridge (val), Ui (val), Theme (val), u68 (val), ReplicatedStorage (val)
    local v1
    local v2 = {}
    local materials = Bridge.state.dealer and Bridge.state.dealer.materials or {}

    for i, v in ipairs(a3) do
        v1 = tonumber(materials[v.name]) or 0
        table.insert(
            v2,
            {
                v.name:gsub("_", " "),
                (Ui.compact(v.need)) .. " of " .. Ui.compact(v1),
                v.need <= v1 and Theme.good or Theme.due,
                v.icon,
            }
        )
    end

    self.dialog:open(
        {
            confirm = "Craft",
            kicker = "CRAFT " .. (u68[self.cat] or "MODULE"),
            title = tostring(a2.name),
            message = if not a4 then
                "These materials are used up."
            else
                "You have the materials to craft this now. They are used up.",
            rows = v2,
        },
        function(a1) -- Line: 2610; upvalues: self (val), ReplicatedStorage (upval), a2 (val), Bridge (upval)
            local v1

            if not a1 then
                return
            end

            local cat = self.cat
            local u18 = ((if cat == "ground" then "hulls" else if cat ~= "air" then cat else "hulls"):sub(1, 1):upper())
                .. v1:sub(2)

            task.spawn(function()
                -- Line: 2616
                -- upvalues: ReplicatedStorage (upval), u18 (ref), a2 (upval), Bridge (upval), self (upval)
                local CraftHandler = ReplicatedStorage:FindFirstChild("CraftHandler")
                local success, err = pcall(function()
                    -- Line: 2618
                    -- upvalues: CraftHandler (val), u18 (upval), a2 (upval)
                    return CraftHandler:InvokeServer(math.random(), u18, a2.nameactual)
                end)
                local v1 = success and err

                Bridge.notify(v1 and "Crafted " .. (tostring(a2.name)) .. "!" or "Crafting failed. Try again later.", v1 and Color3.fromRGB(137, 255, 94) or Color3.fromRGB(255, 119, 78), 8)
                self:requestData()
            end)
        end
    )
end

function u40:confirmQuidPack(a2, a3)
    -- Line: 2628
    -- upvalues: Ui (val), Theme (val), Bridge (val), ReplicatedStorage (val)
    self.dialog:open(
        {
            kicker = "BUY COLLECTOR PACK",
            confirm = "Buy",
            title = a2,
            rows = {
                {"Price", "💷 " .. Ui.commas(a3), Theme.quid},
                {
                    "After purchase",
                    "💷 " .. Ui.commas((tonumber(Bridge.state.quid) or 0) - a3),
                },
            },
        },
        function(a1) -- Line: 2634; upvalues: ReplicatedStorage (upval), a2 (val), Bridge (upval), self (val)
            if not a1 then
                return
            end

            task.spawn(function()
                -- Line: 2638
                -- upvalues: ReplicatedStorage (upval), a2 (upval), Bridge (upval), self (upval)
                local attemptpurchase = ReplicatedStorage:FindFirstChild("attemptpurchase")
                local success, err, v1 = pcall(function() -- Line: 2640; upvalues: attemptpurchase (val), a2 (upval)
                    return attemptpurchase:InvokeServer("purchasequidcollector", a2)
                end)

                if not success or not err then
                    local notify_2 = Bridge.notify
                    local v2 = Color3.fromRGB(255, 119, 78)

                    notify_2(if v1 ~= 2 then if v1 ~= 3 then if v1 ~= 4 then "Purchase failed. Try again later." else "This pack isn't available right now." else "You don't meet the requirements for this pack." else "You don't have enough Quid for this.", v2, 8)
                else
                    Bridge.notify("Purchase successful!", Color3.fromRGB(137, 255, 94), 8)
                end

                self:requestData()
            end)
        end
    )
end

function u40.findEntry(a1, a2, a3) -- Line: 2657; upvalues: Bridge (val)
    local dealer = Bridge.state.dealer
    local _pairs = pairs

    for k, v in _pairs(
        dealer and dealer.data and dealer.data[a2] or {}
    ) do
        if v.nameactual == a3 then
            return v
        end
    end

    return nil
end

local function isSupportEntry(a1) -- Line: 2667
    local attributes = a1 and a1.attributes

    if not attributes then
        return false
    end

    if not attributes.support
        and not attributes.heli
        and not attributes.plane
        and not attributes.supporttype
        and attributes.Dealer ~= "Support" then
        return false
    end

    return true
end

function u40:commitTest(a2) -- Line: 2672; upvalues: Bridge (val), Theme (val)
    local v1
    local testBuild = self.testBuild
    local cat = self.cat
    local v2 = if cat == "ground" then "hulls" else if cat ~= "air" then cat else "hulls"
    local v3 = {name = a2.nameactual, display = a2.name}

    if v2 == "hulls" then
        testBuild.hull = v3

        if testBuild.turret and testBuild.turret.forced then
            testBuild.turret = nil
        end

        if testBuild.gun and testBuild.gun.forced then
            testBuild.gun = nil
        end

        local attributes = a2 and a2.attributes
        local v4 = if not attributes then
            false
        else
            if attributes.support then
                true
            else
                if attributes.heli then
                    true
                else
                    if attributes.plane then
                        true
                    else
                        if attributes.supporttype then true else not (attributes.Dealer ~= "Support")

        if v4 then
            testBuild.turret = {forced = true, name = a2.nameactual, display = a2.name}
            testBuild.gun = {forced = true, display = a2.name .. " armament"}
        elseif a2.attributes and a2.attributes.TD then
            testBuild.turret = {forced = true, name = a2.nameactual, display = a2.name}
            v4 = self:findEntry("t", a2.nameactual)
            local Weapon = v4 and v4.attributes and v4.attributes.Weapon
                or a2.attributes.Weapon

            if Weapon then
                v4 = self:findEntry("g", Weapon)
                v1 = {forced = true, name = Weapon}
                v1.display = v4 and v4.name or Weapon
                testBuild.gun = v1
            end
        end

        self:renderTestBar()

        return
    end

    if v2 ~= "turrets" then
        if testBuild.gun
            and testBuild.gun.forced
            and testBuild.turret
            and testBuild.turret.forced then
            Bridge.notify("This build already has a fixed weapon.", Theme.due, 5)
            return
        end

        testBuild.gun = v3
        self:renderTestBar()

        return
    end

    if testBuild.hull
        and testBuild.turret
        and testBuild.turret.forced
        and testBuild.turret.name == testBuild.hull.name then
        testBuild.hull = nil
    end

    testBuild.turret = v3

    if testBuild.gun and testBuild.gun.forced then
        testBuild.gun = nil
    end

    local attributes_2 = a2.attributes and a2.attributes.Weapon

    if attributes_2 then
        local v5 = self:findEntry("g", attributes_2)
        v1 = {forced = true, name = attributes_2}
        v1.display = v5 and v5.name or attributes_2
        testBuild.gun = v1
    end

    self:renderTestBar()
end

function u40.canLaunch(a1, a2) -- Line: 2719
    local v1 = false

    if a2.hull ~= nil then
        v1 = false

        if a2.turret ~= nil then
            v1 = a2.gun ~= nil
        end
    end

    return v1
end

function u40:renderTestBar() -- Line: 2723; upvalues: Theme (val)
    local display, testBuild, text, v1, v2

    if not self.testMode then
        return
    end

    local v3 = self

    for k, v in pairs(self.testSlots) do
        v1 = self.testBuild[k]

        if not v1 then
            v2 = "Pick a " .. k
        else
            display = v1.display or v1.name
            v2 = tostring(display) or "Pick a " .. k
        end

        v.Text = v2
        text = v1 and Theme.text or Theme.textMute
        v.TextColor3 = text
    end

    local v4 = v3:canLaunch(testBuild)
    local launchButton = v3.launchButton
    local accent = v4 and Theme.accent or Color3.fromRGB(40, 42, 50)
    launchButton.BackgroundColor3 = accent
    local launchButton_2 = v3.launchButton
    local ink = v4 and Theme.ink or Theme.textMute
    launchButton_2.TextColor3 = ink
end

function u40:launchTest() -- Line: 2738; upvalues: Bridge (val), Theme (val)
    local testBuild = self.testBuild

    if not self:canLaunch(testBuild) then
        Bridge.notify("Pick a hull, turret and gun to test.", Theme.due, 5)
        return
    end

    self:launch({
        hullstr = testBuild.hull.name,
        turretstr = testBuild.turret.name,
        gunstr = testBuild.gun.name,
    })
end

function u40:quickTest(a2) -- Line: 2747; upvalues: Bridge (val), Theme (val)
    if self.testMode then
        self:commitTest(a2)
        return
    end

    local cat = self.cat
    local v1 = if cat == "ground" then "hulls" else if cat ~= "air" then cat else "hulls"
    local v2 = Bridge.slotData(Bridge.selectedSlot()) or {}
    local v3 = Bridge.storageModel("Hulls", v2.hullstr)
    local v4 = false

    if v3 ~= nil then
        local Attribute = v3:GetAttribute("heli")
            or v3:GetAttribute("plane") or v3:GetAttribute("TD") or v3:GetAttribute("supporttype")
        v4 = not Attribute

        if v4 then
            v4 = false

            if Bridge.storageModel("Turrets", v2.turretstr) ~= nil then
                v4 = Bridge.storageModel("Guns", v2.gunstr) ~= nil
            end
        end
    end

    self.testBuild = {}

    if v1 == "hulls" then
        self:commitTest(a2)

        local testBuild = self.testBuild

        if not testBuild.turret and v4 then
            testBuild.turret = {name = v2.turretstr, display = v2.turretstr}
        end

        if not testBuild.gun and v4 then
            testBuild.gun = {name = v2.gunstr, display = v2.gunstr}
        end
    elseif v1 ~= "turrets" then
        if v4 then
            self.testBuild.hull = {name = v2.hullstr, display = v2.hullstr}
            self.testBuild.turret = {name = v2.turretstr, display = v2.turretstr}
        end

        self:commitTest(a2)
    else
        if v4 then
            self.testBuild.hull = {name = v2.hullstr, display = v2.hullstr}
        end

        self:commitTest(a2)

        if not self.testBuild.gun and v4 then
            self.testBuild.gun = {name = v2.gunstr, display = v2.gunstr}
        end
    end

    if self:canLaunch(self.testBuild) then
        local testBuild_7 = self.testBuild
        self:launch({
            hullstr = testBuild_7.hull.name,
            turretstr = testBuild_7.turret.name,
            gunstr = testBuild_7.gun.name,
        })

        return
    end

    self.testMode = true
    self.testBar.Visible = true

    self:layoutScroll()
    Bridge.notify("Pick the rest of the build, then launch the test.", Theme.accent, 6)
    self:render()
end

function u40:launch(a2) -- Line: 2796; upvalues: Bridge (val), TweenService (val), ReplicatedStorage (val)
    local transition_2 = Bridge.gui:FindFirstChild("transition")
    local transition = transition_2

    if transition then
        transition = transition_2:FindFirstChild("transition")
    end

    if transition then
        transition.Visible = true
        TweenService:Create(
            transition,
            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
            {BackgroundTransparency = 0}
        ):Play()
    end

    local __G = _G
    __G.dealertestreturn = {dealer = self.dealer, cat = self.cat}
    self.testMode = false
    self.testBar.Visible = false

    self:layoutScroll()

    task.spawn(function()
        -- Line: 2807
        -- upvalues: ReplicatedStorage (upval), a2 (val), transition (val), TweenService (upval), Bridge (upval)
        -- upvalues: self (val)
        local testdrive = ReplicatedStorage:FindFirstChild("testdrive")
        local success, err = pcall(function() -- Line: 2809; upvalues: testdrive (val), a2 (upval)
            return testdrive:InvokeServer(nil, nil, a2)
        end)

        if not success or err == 1 then
            _G.dealertestreturn = nil

            if transition then
                local v1 = TweenService:Create(
                    transition,
                    TweenInfo.new(0.4),
                    {BackgroundTransparency = 1}
                )
                v1:Play()
                v1.Completed:Wait()

                transition.Visible = false
            end

            Bridge.notify("Couldn't start that test drive.", Color3.fromRGB(255, 119, 78), 6)

            if self.handlers.request then
                self.handlers.request("dealer", self.dealer, self.cat)
            end
        end
    end)

    self:close("test")
end

function u40:inspect(a2) -- Line: 2829; upvalues: ReplicatedStorage (val), setDesks (val)
    local SpawnNode2 = workspace:FindFirstChild("SpawnNode2")

    if not SpawnNode2 then
        return
    end

    if shared.closeBtnClicked then
        pcall(shared.closeBtnClicked)
    end

    local Position = (SpawnNode2.CFrame * CFrame.Angles(0.5235987755982988, 3.6651914291880923, 0) * CFrame.new(0, 0, 35)).Position
    local v1, v2 = CFrame.new(Position, SpawnNode2.Position):ToOrientation()
    shared.xPos = Position.X
    shared.yPos = Position.Y
    shared.zPos = Position.Z
    shared.xAngle = math.deg(v2)
    shared.yAngle = math.deg(v1)
    workspace.CurrentCamera.FieldOfView = 48
    local CloneModules = ReplicatedStorage:FindFirstChild("CloneModules")

    if a2.kind ~= "pack" then
        local cat = self.cat
        _G.inspectmodel = a2.entry.nameactual

        if CloneModules then
            CloneModules:FireServer(a2.entry.nameactual, (cat:sub(1, 1):upper()) .. (cat:sub(2, -2)))
        end
    else
        _G.inspectmodel = a2.pack.name

        if CloneModules then
            CloneModules:FireServer(a2.pack.name, nil, true)
        end
    end

    self:close("inspect")

    _G.showing5 = false
    _G.wasindealer = true

    setDesks(32)
end

function u40:open(a2, a3) -- Line: 2864; upvalues: u45 (val), u65 (val), Bridge (val), setDesks (val)
    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.testing then
        if a2 and u45[a2] then
            if a2 ~= self.dealer then
                self.selection = nil
            end

            self.dealer = a2
        end

        if a3 and u65[a3] then
            self.cat = a3
        end

        self:fixCat()

        if not self.tierPicked then
            self.tierPicked = true
            self.tier = math.clamp(tonumber(Bridge.state.tier) or 1, 1, 13)
        end

        local u37 = self.dealer == "Crafting"
        self.isOpen = true
        self.root.Visible = self.visible
        _G.showing5 = true
        _G.wasindealer = false
        local __G = _G
        __G.lastscreen = if not u37 then "joe" else "blueprint"
        _G.page = self.cat

        pcall(function() -- Line: 2889
            if shared.closeCus then
                shared.closeCus()
            end
        end)

        if shared.selected and shared.selected.Value ~= "Dealership" then
            shared.selected.Value = "Dealership"
        end

        task.defer(function() -- Line: 2897; upvalues: self (val), setDesks (upval)
            if not self.isOpen then
                return
            end

            local v1 = self.dealer == "Crafting"
            shared.joeopen = not v1
            shared.phoameopen = v1

            setDesks(0)
        end)

        pcall(function() -- Line: 225; upvalues: u37 (val)
            local v1
            local v2 = u37 and workspace.yaarhoonk.blueprrr.bp["Meshes/Desk_Plane.003"]
                or workspace.yaarhoonk.Desk.Screen["Meshes/OldPc_Circle.002"]
            local CFrame_2 = v2.CFrame
            local v3 = u37 and CFrame.new(0, 1.4, -7) or CFrame.new(0, 0.5, -7)
            local v4 = CFrame_2 * v3
            v1, v3 = CFrame.new(v4.Position, v2.Position):ToOrientation()
            shared.xPos = v4.Position.X
            shared.yPos = v4.Position.Y
            shared.zPos = v4.Position.Z
            shared.xAngle = math.deg(v3)
            shared.yAngle = math.deg(v1)
        end)

        self:render()
        self:requestData()

        if self.handlers.opened then
            self.handlers.opened()
        end

        return true
    end

    return false
end

function u40:close(a2) -- Line: 2915; upvalues: setDesks (val)
    if not self.isOpen then
        return
    end

    self.isOpen = false
    self.root.Visible = false

    self.popup:close()

    self.folderBlocker.Visible = false

    if self.dialog:isOpen() then
        self.dialog:close()
    end

    if a2 == "inspect" then
        if a2 == "test" then
            setDesks(32)
        end
    elseif a2 ~= "test" then
        _G.showing5 = false
        _G.wasindealer = false
        _G.dealerPromptShowing = false
        shared.joeopen = false
        shared.phoameopen = false

        setDesks(32)
    elseif a2 == "test" then
        setDesks(32)
    end

    if self.handlers.closed then
        self.handlers.closed(a2)
    end
end

function u40.setVisible(a1, a2) -- Line: 2941
    a1.visible = a2
    a1.root.Visible = a2 and a1.isOpen

    if not a2 then
        a1.popup:close()
    end
end

function u40.destroy(a1) -- Line: 2949
    a1.active = false

    if a1.isOpen then
        a1:close("destroy")
    end

    a1.maid:clean()
    a1.root:Destroy()
end

return u40