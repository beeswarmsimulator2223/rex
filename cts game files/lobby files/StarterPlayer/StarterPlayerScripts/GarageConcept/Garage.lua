-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageConcept.Garage
-- Decompile time: 144.89 ms

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Theme = require(script.Parent.Theme)
local Ui = require(script.Parent.Ui)
local Bridge = require(script.Parent.Bridge)
local Legacy = require(script.Parent.Legacy)
local Silhouette = require(script.Parent.Silhouette)
local u40 = {}
u40.__index = u40

local function metrics(a1) -- Line: 14
    if a1 then
        return {
            compact = true,
            pad = 4,
            top = 52,
            colW = 200,
            rowH = 36,
            selH = 58,
            pageH = 30,
            dockH = 44,
            playW = 200,
            playH = 64,
        }
    end

    return {
        compact = false,
        pad = 16,
        top = 74,
        colW = 372,
        rowH = 48,
        selH = 126,
        pageH = 32,
        dockH = 48,
        playW = 372,
        playH = 104,
    }
end

local function stripRich(a1) -- Line: 43
    return (tostring(a1 or ""):gsub("<[^>]->", ""))
end

local function unitText(a1) -- Line: 47
    return ((tostring(a1 or ""):gsub("<[^>]->", ""):gsub("%s*%((.-)%)", " %1"):gsub("%s*/%s*", " / "):gsub("%s+", " "):gsub("^%s+", "")):gsub("%s+$", ""))
end

local function splitUnit(a1) -- Line: 55
    local v1 = tostring(a1 or ""):gsub("<[^>]->", "")
    local v2, v3 = v1:match("^%s*([%-%d%.,~%?]+)%s*(.-)%s*$")

    if not v2 then
        return v1, ""
    end

    return v2, ((v3:gsub("^%(", "")):gsub("%)$", ""))
end

local function label(a1, a2) -- Line: 65; upvalues: Ui (val)
    a2.Parent = a1
    return Ui.text(a2)
end

local function slashText(a1) -- Line: 70; upvalues: Ui (val), Theme (val)
    return a1 .. "  <font color=\"" .. (Ui.hex(Theme.accent)) .. "\">//</font>"
end

local function legacyStat(a1, a2) -- Line: 74; upvalues: Bridge (val)
    local success, err = pcall(function() -- Line: 75; upvalues: Bridge (upval), a1 (val), a2 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(a1)
        local v2 = v1 and v1:FindFirstChild(a2 or a1)

        return v2 and v2.Text
    end)

    if success and err and err ~= "" then
        return (tostring(err or ""):gsub("<[^>]->", ""))
    end

    return nil
end

local function keyValue(a1, a2, a3) -- Line: 87; upvalues: Ui (val), Theme (val)
    local v1, v2

    if not a1 then
        return "-"
    end

    local v3 = tostring(a1 or ""):gsub("<[^>]->", "")
    local v4, v5 = v3:match("^%s*([%-%d%.,~%?]+)%s*(.-)%s*$")

    if v4 then
        v1 = v4
        v2 = (v5:gsub("^%(", "")):gsub("%)$", "")
    else
        v1 = v3
        v2 = ""
    end

    v3 = a2 or v2

    if v3 and v3 ~= "" then
        return v1
            .. "<font size=\""
                .. (a3 or 13)
                    .. "\" color=\"" .. (Ui.hex(Theme.textMute)) .. "\"> " .. v3 .. "</font>"
    end

    return v1
end

local function legacyXrayList() -- Line: 99; upvalues: Bridge (val)
    local success, err = pcall(function() -- Line: 100; upvalues: Bridge (upval)
        return Bridge.gui.TopBar.statcard.xray
    end)
    return success and err or nil
end

function u40.new(a1, a2) -- Line: 106; upvalues: u40 (val), Ui (val), metrics (val), Bridge (val), RunService (val)
    local u5 = setmetatable(
        {},
        u40
    )
    u5.stage = a1
    u5.handlers = a2
    u5.maid = Ui.maid()
    u5.M = metrics(a1.compact)
    u5.cards = {}
    u5.ammoWidgets = {}
    u5.visible = true
    u5.statsTab = "overview"
    u5.mode = "garage"
    u5.sheet = nil
    u5.root = Ui.frame({
        Name = "GarageHud",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Parent = a1.root,
    })

    u5:buildSlots()
    u5:buildDock()
    u5:buildRight()
    u5:buildPlay()
    u5:buildShield()

    u5.maid:give(
        (Bridge.changed:Connect(function(a1) -- Line: 132; upvalues: u5 (val)
            if a1 == "slots" then
                u5:refreshSlots()
                return
            end

            if a1 == "servers" or a1 == "tier" then
                u5:refreshPlay()
            end
        end))
    )

    task.spawn(function() -- Line: 139; upvalues: u5 (val)
        local v1 = os.clock()

        while not shared.selectedslot do
            if not (os.clock() - v1 < 30) then
                break
            end

            task.wait(0.25)
        end

        if shared.selectedslot then
            u5.maid:give(
                (shared.selectedslot.Changed:Connect(function() -- Line: 145; upvalues: u5 (upval)
                    u5:refreshSlots()
                end))
            )
        end

        u5:refreshSlots()
    end)

    local u55 = 0
    u5.maid:give(
        (RunService.Heartbeat:Connect(function(a1) -- Line: 153; upvalues: u5 (val), u55 (ref)
            if u5.visible and u5.root.Visible then
                u5:tickMusic()

                u55 = u55 + a1

                if u55 < 0.25 then
                    return
                end

                u55 = 0
                u5:tickStats()
                u5:tickMissions()
                u5:tickDock()
                u5:tickShield()
                u5:tickAmmo()
            end
        end))
    )

    u5:refreshSlots()
    u5:refreshPlay()

    return u5
end

function u40:ammoWidget(a2, a3) -- Line: 175; upvalues: Ui (val), Theme (val), UserInputService (val), Bridge (val)
    local v1 = Ui.frame({BackgroundTransparency = 1, Position = a3.position, Size = a3.size, Parent = a2})
    Ui.text({
        Text = "AMMO",
        TextSize = 10,
        FontFace = Theme.heavy,
        TextColor3 = Theme.textMute,
        Size = UDim2.new(0, 44, 1, 0),
        Parent = v1,
    })

    local u54 = Ui.button(
        {
            BackgroundColor3 = Color3.fromRGB(36, 38, 46),
            Position = UDim2.new(0, 48, 0, 0),
            Size = UDim2.new(1, -48 - (if not a3.swatch then 0 else 40), 1, 0),
            Parent = v1,
        },
        false
    )
    local v2 = Ui.frame({
        BackgroundTransparency = 0.78,
        BackgroundColor3 = Theme.accent,
        Size = UDim2.fromScale(1, 1),
        Parent = u54,
    })
    local v3 = Ui.frame({
        BackgroundColor3 = Theme.accent,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0, 3, 1, 0),
        Parent = v2,
    })
    local v4 = Ui.text({
        Text = "",
        TextSize = 12,
        ZIndex = 2,
        FontFace = Theme.number,
        TextXAlignment = Enum.TextXAlignment.Center,
        Size = UDim2.fromScale(1, 1),
        Parent = u54,
    })

    if a3.swatch then
        Ui.stroke(
            Ui.frame({
                BackgroundColor3 = Color3.fromRGB(111, 138, 106),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.fromScale(1, 0.5),
                Size = UDim2.fromOffset(32, 14),
                Parent = v1,
            }),
            Theme.lineHeavy,
            1
        )
    end

    local u130 = {
        dragging = false,
        enabled = true,
        row = v1,
        track = u54,
        fill = v2,
        edge = v3,
        text = v4,
        swatch = nil,
    }

    local function valueAt(a1) -- Line: 224; upvalues: u54 (val)
        local v1 = tonumber(shared.ammocount) or 0

        if v1 <= 0 then
            return nil
        end

        return (math.floor((math.clamp((a1 - u54.AbsolutePosition.X) / math.max(1, u54.AbsoluteSize.X), 0, 1)) * v1 + 0.5))
    end

    self.maid:give(
        (u54.InputBegan:Connect(function(a1) -- Line: 232; upvalues: u130 (val), u54 (val), self (val)
            if not u130.enabled then
                return
            end

            if a1.UserInputType ~= Enum.UserInputType.MouseButton1
                and a1.UserInputType ~= Enum.UserInputType.Touch then
                return
            end

            u130.dragging = true
            local X = a1.Position.X
            local v1 = tonumber(shared.ammocount) or 0
            local v2 = if not (v1 <= 0) then
                math.floor((math.clamp((X - u54.AbsolutePosition.X) / math.max(1, u54.AbsoluteSize.X), 0, 1)) * v1 + 0.5)
            else
                nil

            if v2 then
                u130.value = v2
                self:paintAmmo(u130, v2, (tonumber(shared.ammocount)))
            end
        end))
    )

    self.maid:give(
        (UserInputService.InputChanged:Connect(function(a1) -- Line: 246; upvalues: u130 (val), u54 (val), self (val)
            if not u130.dragging then
                return
            end

            if a1.UserInputType == Enum.UserInputType.MouseMovement
                or a1.UserInputType == Enum.UserInputType.Touch then
                local X = a1.Position.X
                local v1 = tonumber(shared.ammocount) or 0
                local v2 = if not (v1 <= 0) then
                    math.floor((math.clamp((X - u54.AbsolutePosition.X) / math.max(1, u54.AbsoluteSize.X), 0, 1)) * v1 + 0.5)
                else
                    nil

                if v2 then
                    u130.value = v2
                    self:paintAmmo(u130, v2, (tonumber(shared.ammocount)))
                end
            end
        end))
    )

    self.maid:give(
        (UserInputService.InputEnded:Connect(function(a1) -- Line: 258; upvalues: u130 (val), Bridge (upval)
            if not u130.dragging then
                return
            end

            if a1.UserInputType == Enum.UserInputType.MouseButton1
                or a1.UserInputType == Enum.UserInputType.Touch then
                local value = u130.value
                u130.value = nil

                task.delay(
                    0.05,
                    function() -- Line: 265; upvalues: u130 (upval)
                        u130.dragging = false
                    end
                )

                if value then
                    Bridge.setAmmo(value)
                end
            end
        end))
    )

    table.insert(self.ammoWidgets, u130)

    return u130
end

function u40.paintAmmo(a1, a2, a3, a4) -- Line: 277
    local v1 = tonumber(a4) or 0

    if v1 <= 0 then
        a2.fill.Size = UDim2.fromScale(0, 1)
        a2.text.Text = "-"

        return
    end

    local v2 = math.clamp(math.floor((tonumber(a3)) or v1), 0, v1)
    a2.fill.Size = UDim2.fromScale(v2 / v1, 1)
    a2.edge.Visible = v2 > 0
    a2.text.Text = (tostring(v2)) .. " / " .. tostring(v1)
end

function u40:tickAmmo() -- Line: 290; upvalues: Bridge (val)
    local compactAmmo
    local v1 = Bridge.selectedSlot()
    local v2 = tonumber(shared.ammocount)
    local v3 = Bridge.slotData(v1)
    local v4 = v3 and tonumber(v3.ammocount)

    if not self.M.compact then
        v3 = self.cards[tonumber(v1) or 1]
        compactAmmo = v3 and v3.ammo
    else
        compactAmmo = self.compactAmmo
    end

    if compactAmmo and not compactAmmo.dragging then
        if v2 and v2 > 0 then
            self:paintAmmo(compactAmmo, v4 and math.min(v4, v2) or v2, v2)
            return
        end

        self:paintAmmo(compactAmmo, 0, 0)
    end
end

function u40:buildSlots() -- Line: 312; upvalues: Ui (val), Theme (val), Bridge (val)
    local button, v1, v2, v3
    local M = self.M
    local v4 = Ui.frame({
        Name = "Slots",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(M.pad, M.top),
        Size = UDim2.fromOffset(M.colW, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = self.root,
    })

    Ui.list(v4, Enum.FillDirection.Vertical, 4)

    self.slotCol = v4
    local v5 = Ui.frame({
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, if not M.compact then 22 else 16),
        Parent = v4,
    })

    Ui.text({
        Text = "SLOTS",
        TextSize = if not M.compact then 12 else 11,
        FontFace = Theme.heavy,
        TextColor3 = Theme.textDim,
        Size = UDim2.new(1, -24, 1, 0),
        Parent = v5,
    })

    Ui.slashes({
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        TextSize = if not M.compact then 15 else 13,
        Parent = v5,
    })

    for i = 1, 5 do
        self.cards[i] = (self:slotCard(i))
    end

    v5 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 20,
        Size = UDim2.new(1, 0, 0, M.pageH + (if not M.compact then 4 else 4)),
        Parent = v4,
    })
    local v6 = Ui.list(v5, Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Bottom)

    if not M.compact then
        Ui.text({
            Text = "LOADOUT",
            TextSize = 10,
            LayoutOrder = 0,
            FontFace = Theme.heavy,
            TextColor3 = Theme.textMute,
            Size = UDim2.fromOffset(92, M.pageH),
            Parent = v5,
        })
    end

    self.pageButtons = {}
    local _ipairs = ipairs
    local v7 = self

    for i2, v in _ipairs({"A", "B", "C", "D", "E", "F"}) do
        button = Ui.button
        v2 = {Text = v}
        v2.TextSize = if not M.compact then 13 else 12
        v2.FontFace = Theme.heavy
        v2.BackgroundColor3 = Theme.panel
        v3 = M.compact and UDim2.new(0.16666666666666666, -4, 0, M.pageH)
            or UDim2.fromOffset(42, M.pageH)
        v2.Size = v3
        v2.LayoutOrder = i2
        v2.Parent = v5
        v1 = button(v2)
        v2 = Ui.stroke(v1, Theme.line, 1)
        v7.pageButtons[v] = {button = v1, stroke = v2}

        v7.maid:give(
            (v1.Activated:Connect(function() -- Line: 356; upvalues: Bridge (upval), v (val)
                if Bridge.state.page ~= v then
                    task.spawn(Bridge.selectPage, v)
                end
            end))
        )
    end

    v6.Padding = UDim.new(0, 4)

    if not M.compact then
        Ui.frame({
            BackgroundTransparency = 1,
            LayoutOrder = 25,
            Size = UDim2.new(1, 0, 0, 8),
            Parent = v4,
        })

        v7.missionPanel = v7:buildMissions(v4, UDim2.new(1, 0, 0, 0), 30)
        v7.musicTile = v7:buildMusic(
            v7.root,
            {
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.new(0, M.pad, 1, -M.pad),
                Size = UDim2.fromOffset(M.colW, 48),
            }
        )
    end
end

function u40:slotCard(a2) -- Line: 375; upvalues: Ui (val), Theme (val), Silhouette (val), Bridge (val)
    local v1
    local M = self.M
    local v2 = Ui.button(
        {
            BackgroundTransparency = 0.05,
            Name = "Slot" .. a2,
            BackgroundColor3 = Theme.panel,
            Size = UDim2.new(1, 0, 0, M.rowH),
            LayoutOrder = a2,
            Parent = self.slotCol,
        },
        Color3.fromRGB(20, 21, 26)
    )
    local v3 = Ui.stroke(v2, Theme.line, 1)
    local v4 = Ui.frame({
        BackgroundTransparency = 0.45,
        Visible = false,
        ZIndex = 3,
        BackgroundColor3 = Theme.text,
        Position = UDim2.fromOffset(if not M.compact then 48 else 30, if not M.compact then -3 else -2),
        Size = UDim2.fromOffset(if not M.compact then 150 else 90, if not M.compact then 3 else 2),
        Parent = v2,
    })
    local v5 = Ui.hex(Theme.accent)
    local u83 = {selected = false, card = v2, stroke = v3, glow = v4}
    v4 = Ui.frame({BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = v2})
    local frame_3 = Ui.frame
    local v6 = {BackgroundTransparency = 1, Visible = false, Size = UDim2.fromScale(1, 1), Parent = v2}
    v3 = frame_3(v6)
    u83.compact = v4
    u83.expanded = v3

    if not M.compact then
        v6 = {RichText = true, TextSize = 12}
        local v7 = not (a2 ~= 5) and "SLOT 5  " .. "<font color=\"" .. v5 .. "\">//</font>  SUPPORT"
            or "SLOT " .. a2
        v6.Text = v7
        v6.FontFace = Theme.heavy
        v6.Position = UDim2.fromOffset(12, 7)
        v6.Size = UDim2.fromOffset(190, 16)
        v6.Parent = v4
        u83.cTitle = Ui.text(v6)
        u83.cHull = Ui.text({
            Text = "",
            TextSize = 12,
            FontFace = Theme.italic,
            TextColor3 = Theme.textDim,
            Position = UDim2.fromOffset(12, 24),
            Size = UDim2.fromOffset(if a2 ~= 5 then 112 else 190, 16),
            Parent = v4,
        })
        u83.cGun = Ui.text({
            Text = "",
            TextSize = 11,
            FontFace = Theme.italic,
            TextColor3 = Theme.textMute,
            Position = UDim2.fromOffset(134, 0),
            Size = UDim2.fromOffset(138, M.rowH),
            Visible = a2 ~= 5,
            Parent = v4,
        })
        u83.cTier = Ui.text({
            Text = "",
            TextSize = 12,
            FontFace = Theme.heavy,
            TextXAlignment = Enum.TextXAlignment.Right,
            Position = UDim2.fromOffset(250, 0),
            Size = UDim2.fromOffset(56, M.rowH),
            Parent = v4,
        })
        u83.cVp = Silhouette.viewport({
            Position = UDim2.fromOffset(314, 15),
            Size = UDim2.fromOffset(46, 18),
            Parent = v4,
        })
        v1 = {RichText = true, TextSize = 13}
        v6 = not (a2 ~= 5) and "SLOT 5  " .. "<font color=\"" .. v5 .. "\">//</font>  SUPPORT"
            or "SLOT " .. a2
        v1.Text = v6
        v1.FontFace = Theme.heavy
        v1.Position = UDim2.fromOffset(12, 8)
        v1.Size = UDim2.fromOffset(240, 18)
        v1.Parent = v3

        Ui.text(v1)

        Ui.slashes({
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -12, 0, 8),
            Size = UDim2.new(0, 0, 0, 18),
            Parent = v3,
        })

        u83.eVp = Silhouette.viewport({
            Position = UDim2.fromOffset(10, 34),
            Size = UDim2.fromOffset(90, 34),
            Parent = v3,
        })
        v1 = Ui.frame({
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(110, 30),
            Size = UDim2.fromOffset(176, 54),
            Parent = v3,
        })

        Ui.list(v1, Enum.FillDirection.Vertical, 1)

        u83.eHull = Ui.text({
            Text = "",
            TextSize = 13,
            LayoutOrder = 1,
            FontFace = Theme.italic,
            Size = UDim2.new(1, 0, 0, 17),
            Parent = v1,
        })
        u83.eTurret = Ui.text({
            Text = "",
            TextSize = 13,
            LayoutOrder = 2,
            FontFace = Theme.italic,
            Size = UDim2.new(1, 0, 0, 17),
            Parent = v1,
        })
        u83.eGun = Ui.text({
            Text = "",
            TextSize = 13,
            LayoutOrder = 3,
            FontFace = Theme.italic,
            TextColor3 = Theme.textDim,
            Size = UDim2.new(1, 0, 0, 17),
            Parent = v1,
        })
        u83.eTier = Ui.text({
            Text = "",
            TextSize = 13,
            FontFace = Theme.heavy,
            TextXAlignment = Enum.TextXAlignment.Right,
            Position = UDim2.fromOffset(286, 32),
            Size = UDim2.fromOffset(74, 18),
            Parent = v3,
        })
        v1 = Ui.frame({
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(286, 52),
            Size = UDim2.fromOffset(74, 18),
            Parent = v3,
        })

        Ui.list(v1, Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)

        u83.eCrew = Ui.text({
            Text = "",
            TextSize = 13,
            LayoutOrder = 1,
            FontFace = Theme.number,
            TextColor3 = Theme.textDim,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, 18),
            Parent = v1,
        })
        Ui.image({
            LayoutOrder = 2,
            Image = Theme.icons.crew,
            ImageColor3 = Theme.textDim,
            Size = UDim2.fromOffset(13, 13),
            Parent = v1,
        })

        u83.ammo = self:ammoWidget(
            v3,
            {
                swatch = true,
                position = UDim2.fromOffset(12, 94),
                size = UDim2.new(1, -24, 0, 18),
            }
        )
    else
        v1 = {TextSize = 13, Text = tostring(a2), FontFace = Theme.number}
        local accent = not (a2 ~= 5) and Theme.accent or Theme.textMute
        v1.TextColor3 = accent
        v1.Position = UDim2.fromOffset(10, 0)
        v1.Size = UDim2.fromOffset(14, M.rowH)
        v1.Parent = v4

        Ui.text(v1)

        u83.cHull = Ui.text({
            Text = "",
            TextSize = 12,
            FontFace = Theme.italic,
            TextColor3 = Theme.textDim,
            Position = UDim2.fromOffset(30, 0),
            Size = UDim2.new(1, -74, 0, M.rowH),
            Parent = v4,
        })
        u83.cTier = Ui.text({
            Text = "",
            TextSize = 11,
            FontFace = Theme.heavy,
            TextXAlignment = Enum.TextXAlignment.Right,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -10, 0, 0),
            Size = UDim2.fromOffset(40, M.rowH),
            Parent = v4,
        })
        v1 = {RichText = true, TextSize = 11}
        v6 = not (a2 ~= 5) and "SLOT 5  " .. "<font color=\"" .. v5 .. "\">//</font>  SUPPORT"
            or "SLOT " .. a2
        v1.Text = v6
        v1.FontFace = Theme.heavy
        v1.Position = UDim2.fromOffset(10, 6)
        v1.Size = UDim2.new(1, -60, 0, 14)
        v1.Parent = v3

        Ui.text(v1)

        u83.eTier = Ui.text({
            Text = "",
            TextSize = 11,
            FontFace = Theme.heavy,
            TextXAlignment = Enum.TextXAlignment.Right,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -10, 0, 6),
            Size = UDim2.fromOffset(48, 14),
            Parent = v3,
        })
        u83.eVp = Silhouette.viewport({
            Position = UDim2.fromOffset(8, 25),
            Size = UDim2.fromOffset(60, 24),
            Parent = v3,
        })
        u83.eHull = Ui.text({
            Text = "",
            TextSize = 12,
            FontFace = Theme.italic,
            Position = UDim2.fromOffset(74, 26),
            Size = UDim2.new(1, -84, 0, 22),
            Parent = v3,
        })
    end

    self.maid:give(
        (v2.Activated:Connect(function() -- Line: 530; upvalues: u83 (val), Bridge (upval), a2 (val)
            if u83.ammo and u83.ammo.dragging then
                return
            end

            Bridge.selectSlot(a2)
        end))
    )

    return u83
end

function u40:refreshSlots() -- Line: 539; upvalues: Bridge (val), Theme (val), Silhouette (val)
    local accent, accent_2, button, button_2, colour, eCrew, ink, stroke, v1, v2, v3
    local M = self.M
    local v4 = tonumber((Bridge.selectedSlot())) or 1
    local v5 = self

    for i, v in ipairs(self.cards) do
        local u99 = Bridge.slotInfo(i)
        v3 = i == v4
        v.selected = v3
        v.compact.Visible = not v3
        v.expanded.Visible = v3
        v.glow.Visible = v3
        v.card.Size = UDim2.new(1, 0, 0, v3 and M.selH or M.rowH)
        stroke = v.stroke
        accent_2 = v3 and Theme.accent or Theme.line
        stroke.Color = accent_2
        v.stroke.Thickness = if not v3 then 1 else if not M.compact then 3 else 2

        if v.ammo then
            v.ammo.enabled = v3
        end

        if u99 then
            v3 = u99.tier and (if not M.compact then "Tier " else "T") .. u99.tier or ""
            v.cHull.Text = u99.hull or ""
            v.cTier.Text = v3
            v.eTier.Text = v3

            if not M.compact then
                v.cGun.Text = u99.gun or ""
                v.eHull.Text = u99.hull or ""
                v.eTurret.Text = u99.turret or ""
                v.eTurret.Visible = u99.turret ~= nil
                v.eGun.Text = u99.gun or ""
                v.eGun.Visible = u99.gun ~= nil
                eCrew = v.eCrew
                v2 = u99.crew and tostring(u99.crew) or ""
                eCrew.Text = v2
                colour = u99.colour

                if v.ammo.swatch and type(colour) == "table" and tonumber(colour[1]) then
                    v.ammo.swatch.BackgroundColor3 = Color3.new(colour[1], colour[2], colour[3])
                end
            else
                v3 = u99.turret
                    and not (u99.turret == u99.hull) and "  " .. u99.turret
                    or ""
                v.eHull.Text = (u99.hull or "") .. v3
            end

            v1 = Silhouette.key(u99.data)

            if v1 ~= v.key then
                v.key = v1
                task.spawn(function() -- Line: 579; upvalues: v (val), Silhouette (upval), u99 (val)
                    if v.cVp then
                        Silhouette.fill(v.cVp, u99.data, Color3.fromRGB(220, 220, 220))
                    end

                    Silhouette.fill(v.eVp, u99.data, Color3.new(1, 1, 1))
                end)
            end
        end
    end

    for k, i2 in pairs(v5.pageButtons) do
        v4 = Bridge.state.page == k
        button = i2.button
        accent = v4 and Theme.accent or Theme.panel
        button.BackgroundColor3 = accent
        button_2 = i2.button
        ink = v4 and Theme.ink or Theme.textDim
        button_2.TextColor3 = ink

        i2.button:SetAttribute("locked", v4)

        i2.stroke.Enabled = not v4
    end

    v5:tickAmmo()
end

function u40:buildMissions(a2, a3, a4) -- Line: 598; upvalues: Ui (val), Theme (val), ReplicatedStorage (val)
    local v1, v2, v3
    local M = self.M
    local v4 = Ui.frame({
        Name = "Missions",
        BackgroundTransparency = 0.08,
        BackgroundColor3 = Theme.panel,
        Size = a3,
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a4 or 0,
        Parent = a2,
    })

    Ui.stroke(v4, Theme.line, 1)
    Ui.pad(v4, if not M.compact then 14 else 12, if not M.compact then 12 else 10, if not M.compact then 14 else 12, if not M.compact then 12 else 10)
    Ui.list(v4, Enum.FillDirection.Vertical, 8)

    local v5 = Ui.frame({BackgroundTransparency = 1, LayoutOrder = 0, Size = UDim2.new(1, 0, 0, 26), Parent = v4})
    Ui.text({
        RichText = true,
        TextSize = 12,
        Text = "DAILY MISSIONS" .. "  <font color=\"" .. (Ui.hex(Theme.accent)) .. "\">//</font>",
        FontFace = Theme.heavy,
        TextColor3 = Theme.textDim,
        Size = UDim2.new(1, -90, 1, 0),
        Parent = v5,
    })

    local v6 = Ui.button({
        Text = "Reroll",
        TextSize = 11,
        Visible = false,
        BackgroundColor3 = Theme.panel,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.fromOffset(72, 26),
        Parent = v5,
    })
    Ui.stroke(v6, Theme.lineHeavy, 1)

    self.maid:give(
        (v6.Activated:Connect(function() -- Line: 632; upvalues: ReplicatedStorage (upval)
            local DQReroll = ReplicatedStorage:FindFirstChild("DQReroll")

            if DQReroll then
                DQReroll:FireServer("Query")
            end
        end))
    )

    self.reroll = v6
    self.missionRows = {}

    for i = 1, 4 do
        v6 = Ui.frame({
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = i,
            Parent = v4,
        })
        Ui.list(v6, Enum.FillDirection.Vertical, 4)

        v5 = Ui.frame({
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = v6,
        })
        v1 = Ui.text({
            Text = "",
            TextSize = 12,
            TextWrapped = true,
            TextTruncate = Enum.TextTruncate.None,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, -56, 0, 15),
            Parent = v5,
        })
        v2 = Ui.text({
            Text = "",
            TextSize = 13,
            FontFace = Theme.number,
            TextColor3 = Theme.due,
            TextXAlignment = Enum.TextXAlignment.Right,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.fromOffset(56, 15),
            Parent = v5,
        })
        v5 = Ui.frame({
            LayoutOrder = 2,
            BackgroundColor3 = Color3.fromRGB(42, 42, 42),
            Size = UDim2.new(1, 0, 0, 3),
            Parent = v6,
        })
        v3 = Ui.frame({BackgroundColor3 = Theme.good, Size = UDim2.fromScale(0, 1), Parent = v5})
        self.missionRows[i] = {row = v6, text = v1, status = v2, fill = v3}
    end

    self.missionFooter = Ui.text({
        Text = "",
        TextSize = 11,
        LayoutOrder = 10,
        TextColor3 = Theme.textMute,
        Size = UDim2.new(1, 0, 0, 14),
        Parent = v4,
    })

    return v4
end

function u40:tickMissions() -- Line: 676; upvalues: Bridge (val), Theme (val)
    if not self.missionRows then
        return
    end

    local success, err = pcall(function() -- Line: 680; upvalues: Bridge (upval)
        return Bridge.gui.TopBar.FrameBar.DailyQuest
    end)

    if success and err then
        local Status, good_2, status_2, v1, v2, v3, v4, v5
        local v6 = err:FindFirstChild("Header")
        local RerollButton = v6 and v6:FindFirstChild("RerollButton")
        local reroll = self.reroll
        local Visible = false

        if RerollButton ~= nil then
            Visible = RerollButton.Visible
        end

        reroll.Visible = Visible
        local v7 = 0
        local v8 = 0
        local v9 = self

        for i, v in ipairs(self.missionRows) do
            v5 = err:FindFirstChild("Mission" .. i)
            v6 = v5 and v5:FindFirstChild("Mission")
            Status = v5 and v5:FindFirstChild("Status")
            v5 = v6 and tostring(v6.Text or ""):gsub("<[^>]->", "") or ""
            v.row.Visible = v5 ~= ""
            v.text.Text = v5

            if v5 ~= "" then
                v8 = v8 + 1
            end

            v5 = (Status and tostring(Status.Text or ""):gsub("<[^>]->", "") or ""):gsub("[%s,]+", "")
            v2, v3 = v5:match("([%d%.]+)/([%d%.]+)")

            if not v2 or not v3 then
                if v5 ~= "" then
                    v7 = v7 + 1
                end

                v4 = if not v6 then "" else "Done"
                v.status.Text = v4
                v.status.TextColor3 = Theme.good
                v.fill.Size = UDim2.fromScale(if not v6 then 0 else 1, 1)
            else
                v2 = tonumber(v2)
                v3 = tonumber(v3)
                v.status.Text = (tostring(v2)) .. "/" .. tostring(v3)
                v1 = v3

                if v1 then
                    v1 = false

                    if v3 > 0 then
                        v1 = v3 <= v2
                    end
                end

                if v1 then
                    v7 = v7 + 1
                end

                status_2 = v.status
                good_2 = v1 and Theme.good or Theme.due
                status_2.TextColor3 = good_2
                v.fill.Size = UDim2.fromScale(v3 and v3 > 0 and math.clamp(v2 / v3, 0, 1) or 0, 1)
            end
        end

        local Footer = err:FindFirstChild("Footer")
        local v10 = Footer
            and (Footer:IsA("TextLabel") and Footer or Footer:FindFirstChildWhichIsA("TextLabel", true))
        v9.missionFooter.Text = v10 and tostring(v10.Text or ""):gsub("<[^>]->", "") or ""

        if v9.missionBadge then
            v9.missionBadge.Text = (tostring(v7)) .. "/" .. tostring(v8)
            local missionBadge_2 = v9.missionBadge
            local good = v8 > 0 and v8 <= v7 and Theme.good or Theme.due
            missionBadge_2.BackgroundColor3 = good
        end
    end
end

function u40:buildMusic(a2, a3) -- Line: 731; upvalues: Ui (val), Theme (val), Bridge (val)
    local frame_3, musicBars, v1
    local v2 = Ui.frame({
        Name = "Music",
        BackgroundTransparency = 0.08,
        BackgroundColor3 = Theme.panel,
        AnchorPoint = a3.AnchorPoint,
        Position = a3.Position,
        Size = a3.Size,
        Visible = a3.Visible ~= false,
        ZIndex = a3.ZIndex or 1,
        Parent = a2,
    })

    Ui.stroke(v2, Theme.line, 1)

    local v3 = Ui.frame({
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(12, 10),
        Size = UDim2.fromOffset(34, 28),
        Parent = v2,
    })
    self.musicBars = {}

    for i = 1, 7 do
        musicBars = self.musicBars
        frame_3 = Ui.frame
        v1 = {
            BackgroundColor3 = Theme.accent,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, (i - 1) * 5, 1, 0),
            Size = UDim2.new(0, 3, 0.1, 0),
            Parent = v3,
        }
        musicBars[i] = (frame_3(v1))
    end

    Ui.text({
        Text = "NOW PLAYING",
        TextSize = 10,
        FontFace = Theme.heavy,
        TextColor3 = Theme.textMute,
        Position = UDim2.fromOffset(56, 8),
        Size = UDim2.new(1, -150, 0, 12),
        Parent = v2,
    })

    self.musicTitle = Ui.text({
        Text = "",
        TextSize = 13,
        Position = UDim2.fromOffset(56, 22),
        Size = UDim2.new(1, -150, 0, 18),
        Parent = v2,
    })
    v3 = Ui.button({
        Text = ">>",
        TextSize = 14,
        FontFace = Theme.heavy,
        BackgroundColor3 = Color3.fromRGB(28, 28, 28),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -48, 0.5, 0),
        Size = UDim2.fromOffset(38, 38),
        Parent = v2,
    })
    local v4 = Ui.button({
        Text = "",
        BackgroundColor3 = Color3.fromRGB(28, 28, 28),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -6, 0.5, 0),
        Size = UDim2.fromOffset(38, 38),
        Parent = v2,
    })
    self.muteGlyph = Ui.text({
        Text = "ON",
        TextSize = 11,
        FontFace = Theme.heavy,
        TextXAlignment = Enum.TextXAlignment.Center,
        Size = UDim2.fromScale(1, 1),
        Parent = v4,
    })

    self.maid:give(
        (v3.Activated:Connect(function() -- Line: 794; upvalues: Bridge (upval)
            local v1 = Bridge.music()

            if v1 and v1.skip then
                v1.skip()
            end
        end))
    )

    self.maid:give(
        (v4.Activated:Connect(function() -- Line: 800; upvalues: Bridge (upval)
            local v1 = Bridge.music()

            if v1 and v1.toggleMute then
                v1.toggleMute()
            end
        end))
    )

    return v2
end

function u40:tickMusic() -- Line: 809; upvalues: Bridge (val), Theme (val)
    local Scale, new, v1, v2, v3

    if not self.musicBars then
        return
    end

    local v4 = Bridge.legacyMusicHandler()

    if not v4 then
        return
    end

    local Parent = v4.Parent
    local v5 = self

    for i, v in ipairs(self.musicBars) do
        v3 = Parent and Parent:FindFirstChild("Level" .. i)
        Scale = v3 and v3.Size.Y.Scale or 0
        new = UDim2.new
        v1 = math.clamp(Scale, 0.08, 1)
        v.Size = new(0, 3, v1, 0)
    end

    local success, err = pcall(function() -- Line: 823; upvalues: Bridge (upval)
        return Bridge.gui.Garage.Frame.Left.MusicTitle
    end)

    if success and err then
        v5.musicTitle.Text = err.Text
        v5.musicTitle.MaxVisibleGraphemes = err.MaxVisibleGraphemes
    end

    local v6 = Bridge.music()

    if not v6 or not v6.isMuted then
        local v7 = v4:FindFirstChild("CalmPlayer")
        v2 = v7 and v7.PlaybackSpeed == 0
    else
        v2 = v6.isMuted()
    end

    local v8 = if not v2 then "ON" else "OFF"
    v5.muteGlyph.Text = v8
    local muteGlyph_2 = v5.muteGlyph
    local due = v2 and Theme.due or Theme.text
    muteGlyph_2.TextColor3 = due
end

function u40:buildDock() -- Line: 842; upvalues: Ui (val), Theme (val), Bridge (val), Legacy (val)
    local button_8, text, v1, v2, v3
    local M = self.M
    local v4 = M.pad + M.colW
    local v5 = v4 + (if not M.compact then 16 else 8)
    v4 = Ui.frame({
        Name = "Dock",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, v5, 1, -M.pad),
        Size = UDim2.new(1, -2 * v5, 0, M.dockH),
        Parent = self.root,
    })

    Ui.list(v4, Enum.FillDirection.Horizontal, if not M.compact then 8 else 4, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)

    self.dock = v4
    v5 = M.compact
        and {
            {"test", "TEST DRIVE", 1.4},
            {"pen", "PEN SIM", 1},
            {"xray", "X-RAY", 1},
            {"missions", "MISSIONS", 1.1},
            {"music", "MUSIC", 1},
        }
        or {
            {"test", "TEST DRIVE", 1},
            {"pen", "PEN SIM", 1},
            {"xray", "X-RAY", 1},
            {"log", "CHANGELOG", 1},
        }
    local v6 = 0

    for i, v in ipairs(v5) do
        v6 = v6 + v[3]
    end

    local v7 = if not M.compact then 8 else 4
    self.tools = {}

    for i2, i3 in ipairs(v5) do
        v1 = i3[3] / v6
        button_8 = Ui.button
        v3 = {BackgroundTransparency = 0.08, Text = i3[2]}
        v3.TextSize = if not M.compact then 13 else 11
        v3.FontFace = Theme.heavy
        text = not (i3[1] ~= "test") and Theme.text or Theme.textDim
        v3.TextColor3 = text
        v3.BackgroundColor3 = Theme.panel
        v3.Size = UDim2.new(v1, -v7 * (#v5 - 1) / #v5, 1, 0)
        v3.LayoutOrder = i2
        v3.Parent = v4
        v2 = button_8(v3)
        v1 = Ui.stroke(v2, not (i3[1] ~= "test") and Theme.accent or Theme.line, if i3[1] ~= "test" then 1 else 2)
        self.tools[i3[1]] = {button = v2, stroke = v1}
    end

    self.maid:give(
        (self.tools.test.button.Activated:Connect(function() -- Line: 889; upvalues: Bridge (upval)
            Bridge.testDrive()
        end))
    )

    self.maid:give(
        (self.tools.pen.button.Activated:Connect(function() -- Line: 892; upvalues: self (val), Legacy (upval)
            self:closeSheet()
            self:setPenSim(not (Legacy.penSimOpen()))
        end))
    )

    self.maid:give(
        (self.tools.xray.button.Activated:Connect(function()
            -- Line: 896
            -- upvalues: Legacy (upval), self (val), Bridge (upval), M (val)
            if Legacy.penSimOpen() then
                self:setPenSim(false)
            end

            local v1 = not shared.xRay
            Bridge.setXray(v1)
            self:setStatsTab(if not v1 then "overview" else "xray")

            if v1 and M.compact then
                self:openSheet("stats")
            end
        end))
    )

    if self.tools.log then
        self.maid:give(
            (self.tools.log.button.Activated:Connect(function() -- Line: 908; upvalues: Bridge (upval)
                Bridge.openChangelogs()
            end))
        )
    end

    if self.tools.missions then
        self.missionBadge = Ui.text({
            Text = "0/0",
            TextSize = 10,
            BackgroundTransparency = 0,
            ZIndex = 2,
            FontFace = Theme.number,
            TextColor3 = Theme.ink,
            BackgroundColor3 = Theme.due,
            TextXAlignment = Enum.TextXAlignment.Center,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -3, 0, 3),
            Size = UDim2.fromOffset(26, 12),
            Parent = self.tools.missions.button,
        })
        self.maid:give(
            (self.tools.missions.button.Activated:Connect(function() -- Line: 927; upvalues: self (val)
                self:toggleSheet("missions")
            end))
        )
    end

    if self.tools.music then
        self.maid:give(
            (self.tools.music.button.Activated:Connect(function() -- Line: 932; upvalues: self (val)
                self:toggleSheet("music")
            end))
        )
    end

    if M.compact then
        self:buildSheets()
    end
end

function u40:buildSheets() -- Line: 941; upvalues: Ui (val)
    local M = self.M
    self.sheets = {}
    local v1 = Ui.frame({
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 5,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -M.pad, 0, M.top),
        Size = UDim2.fromOffset(330, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = self.root,
    })
    local v2 = self:buildMissions(v1, UDim2.new(1, 0, 0, 0), 0)
    v2.BackgroundTransparency = 0
    self.sheets.missions = v1
    v2 = Ui.frame({
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 5,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -M.pad, 1, -(M.pad + M.playH + 8)),
        Size = UDim2.fromOffset(300, 48),
        Parent = self.root,
    })
    v1 = self:buildMusic(
        v2,
        {Position = UDim2.fromScale(0, 0), Size = UDim2.fromScale(1, 1)}
    )
    v1.BackgroundTransparency = 0
    self.sheets.music = v2
end

function u40:openSheet(a2) -- Line: 971; upvalues: Legacy (val)
    local v1

    if not self.sheets then
        return
    end

    if Legacy.penSimOpen() then
        self:setPenSim(false)
    end

    local v2, v3 = a2, self

    for k, v in pairs(self.sheets) do
        v1 = k == v2
        v.Visible = v1
    end

    v3.sheet = v2
end

function u40:closeSheet() -- Line: 984
    if not self.sheets then
        return
    end

    for k, v in pairs(self.sheets) do
        v.Visible = false
    end

    self.sheet = nil
end

function u40:toggleSheet(a2) -- Line: 994; upvalues: Legacy (val)
    if self.sheet == a2 then
        self:closeSheet()
        return
    end

    if Legacy.penSimOpen() then
        self:setPenSim(false)
    end

    self:openSheet(a2)
end

function u40:setPenSim(a2) -- Line: 1005; upvalues: Legacy (val)
    local v1 = self.stage.units or 1
    local root = self.stage.root
    local v2 = root.AbsolutePosition.X + root.AbsoluteSize.X
        - self.M.pad * v1
    local v3 = root.AbsolutePosition.Y + self.M.top * v1
    local v4 = Legacy.penSimParent()
    local AbsolutePosition = v4 and v4.AbsolutePosition or Vector2.zero

    Legacy.setPenSim(
        a2,
        {
            anchor = Vector2.new(1, 0),
            position = UDim2.fromOffset(v2 - AbsolutePosition.X, v3 - AbsolutePosition.Y),
        }
    )

    if a2 then
        self:closeSheet()
    end

    self:applyPanels()
end

function u40:applyPanels() -- Line: 1022; upvalues: Legacy (val)
    local v1 = self.mode == "customise"
    local v2 = Legacy.penSimOpen()

    for i, v in ipairs({self.dock, self.playRoot, self.musicTile, self.missionPanel}) do
        if v and v.Visible == v1 then
            v.Visible = not v1
        end
    end

    local v3 = not v1 and not v2

    if self.statsRoot and self.statsRoot.Visible ~= v3 then
        self.statsRoot.Visible = v3
    end
end

function u40:tickDock() -- Line: 1036; upvalues: Bridge (val), Legacy (val), Theme (val)
    local accent_3, button_4, stroke_6, text_3, v1
    local v2 = Bridge.canTestDrive()
    local test = self.tools.test
    local v3 = if not v2 then 0.55 else 0
    test.button.TextTransparency = v3
    v3 = if not v2 then 0.6 else 0
    test.stroke.Transparency = v3
    local v4 = Legacy.penSimOpen()
    local stroke_2 = self.tools.pen.stroke
    local accent = v4 and Theme.accent or Theme.line
    stroke_2.Color = accent
    v3 = if not v4 then 1 else 2
    self.tools.pen.stroke.Thickness = v3
    local button_2 = self.tools.pen.button
    local text = v4 and Theme.text or Theme.textDim
    button_2.TextColor3 = text
    v4 = not not shared.xRay
    local stroke_4 = self.tools.xray.stroke
    local accent_2 = v4 and Theme.accent or Theme.line
    stroke_4.Color = accent_2
    v3 = if not v4 then 1 else 2
    self.tools.xray.stroke.Thickness = v3
    local button_3 = self.tools.xray.button
    local text_2 = v4 and Theme.text or Theme.textDim
    button_3.TextColor3 = text_2

    self:applyPanels()

    if not v4 then
        if not v4 and self.statsTab == "xray" then
            self:setStatsTab("overview")
        end
    elseif self.statsTab ~= "xray" then
        self:setStatsTab("xray")
    elseif not v4 and self.statsTab == "xray" then
        self:setStatsTab("overview")
    end

    local _ipairs = ipairs
    local v5 = self

    for i, v in _ipairs({"missions", "music"}) do
        v4 = v5.tools[v]

        if v4 then
            v2 = v5.sheet == v
            stroke_6 = v4.stroke
            accent_3 = v2 and Theme.accent or Theme.line
            stroke_6.Color = accent_3
            v1 = if not v2 then 1 else 2
            v4.stroke.Thickness = v1
            button_4 = v4.button
            text_3 = v2 and Theme.text or Theme.textDim
            button_4.TextColor3 = text_3
        end
    end

    Legacy.updatePenSim(v5.visible)
end

function u40:buildRight() -- Line: 1067; upvalues: Ui (val), Theme (val)
    local M = self.M

    if not M.compact then
        self.statsRoot = self:buildStats(
            self.root,
            UDim2.fromOffset(M.colW, 0),
            {
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -M.pad, 0, M.top),
            }
        )
        return
    end

    self:buildCompactStats()

    local v1 = Ui.frame({
        Name = "StatsSheet",
        BackgroundTransparency = 0,
        Visible = false,
        ZIndex = 6,
        BackgroundColor3 = Theme.panel,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -M.pad, 0, M.top),
        Size = UDim2.new(0, 330, 1, -(M.top + M.pad)),
        Parent = self.root,
    })
    Ui.stroke(v1, Theme.lineStrong, 1)

    self.maid:give(
        ((Ui.button({
            Text = "Close",
            TextSize = 12,
            ZIndex = 8,
            FontFace = Theme.heavy,
            BackgroundColor3 = Theme.tile,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -8, 0, 8),
            Size = UDim2.fromOffset(64, 30),
            Parent = v1,
        })).Activated:Connect(function() -- Line: 1094; upvalues: self (val)
            self:closeSheet()
        end))
    )

    self:buildStats(
        Ui.new(
            "ScrollingFrame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 3,
                ZIndex = 7,
                Position = UDim2.fromOffset(0, 0),
                Size = UDim2.fromScale(1, 1),
                CanvasSize = UDim2.new(0, 0, 0, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollBarImageColor3 = Theme.lineHeavy,
                Parent = v1,
            }
        ),
        (UDim2.new(1, 0, 0, 0))
    )

    self.statsPanel.BackgroundTransparency = 1
    self.statsStroke.Enabled = false
    local sheets = self.sheets or {}
    self.sheets = sheets
    self.sheets.stats = v1
end

function u40:buildCompactStats() -- Line: 1122; upvalues: Ui (val), Theme (val)
    local compactKeys, frame_6, new_2, v1, v2, v3, v4, v5, v6
    local M = self.M
    local v7 = Ui.frame({
        Name = "StatsCard",
        BackgroundTransparency = 0.05,
        BackgroundColor3 = Theme.panel,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -M.pad, 0, M.top),
        Size = UDim2.fromOffset(M.colW, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = self.root,
    })

    Ui.stroke(v7, Theme.line, 1)
    Ui.list(v7, Enum.FillDirection.Vertical, 0)

    local v8 = Ui.frame({BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 30), Parent = v7})
    self.compactTitle = Ui.text({
        Text = "",
        RichText = true,
        TextSize = 14,
        FontFace = Theme.heavy,
        Position = UDim2.fromOffset(10, 0),
        Size = UDim2.new(1, -36, 1, 0),
        Parent = v8,
    })

    Ui.slashes({
        TextSize = 13,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -10, 0, 0),
        Size = UDim2.new(0, 0, 1, 0),
        Parent = v8,
    })

    v8 = Ui.frame({
        LayoutOrder = 2,
        BackgroundColor3 = Theme.line,
        Size = UDim2.new(1, 0, 0, 89),
        Parent = v7,
    })
    self.compactKeys = {}

    for i, v in ipairs({{"tier", "TIER"}, {"caliber", "CALIBER"}, {"reload", "RELOAD"}, {"speed", "TOP SPEED"}}) do
        v5 = (i - 1) % 2
        v6 = math.floor((i - 1) / 2)
        frame_6 = Ui.frame
        v2 = {BackgroundColor3 = Theme.panelDeep}
        new_2 = UDim2.new
        v4 = if v5 ~= 0 then 1 else 0
        v2.Position = new_2(v5 / 2, v4, 0, v6 * 44 + 1)
        v2.Size = UDim2.new(0.5, if v5 ~= 0 then -1 else 0, 0, 43)
        v2.Parent = v8
        v1 = frame_6(v2)

        Ui.pad(v1, 8, 6, 6, 4)

        compactKeys = self.compactKeys
        v3 = v[1]
        compactKeys[v3] = (Ui.text({
            Text = "-",
            RichText = true,
            TextSize = 18,
            FontFace = Theme.number,
            Size = UDim2.new(1, 0, 0, 20),
            Parent = v1,
        }))

        Ui.text({
            TextSize = 9,
            Text = v[2],
            FontFace = Theme.heavy,
            TextColor3 = Theme.textMute,
            Position = UDim2.fromOffset(0, 21),
            Size = UDim2.new(1, 0, 0, 11),
            Parent = v1,
        })
    end

    self.compactAmmo = self:ammoWidget(
        Ui.frame({
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.new(1, 0, 0, 34),
            Parent = v7,
        }),
        {
            swatch = false,
            position = UDim2.fromOffset(10, 8),
            size = UDim2.new(1, -20, 0, 18),
        }
    )
    v8 = Ui.button(
        {
            Text = "Full stats  >",
            TextSize = 12,
            BackgroundTransparency = 1,
            LayoutOrder = 4,
            FontFace = Theme.heavy,
            TextXAlignment = Enum.TextXAlignment.Left,
            BackgroundColor3 = Theme.panel,
            Size = UDim2.new(1, 0, 0, 34),
            Parent = v7,
        },
        false
    )

    Ui.pad(v8, 10, 0, 10, 0)
    Ui.frame({BackgroundColor3 = Theme.line, Size = UDim2.new(1, 0, 0, 1), Parent = v8})

    self.maid:give(
        (v8.Activated:Connect(function() -- Line: 1180; upvalues: self (val)
            self:toggleSheet("stats")
        end))
    )

    self.compactCard = v7
    self.statsRoot = v7
end

function u40:buildStats(a2, a3, a4) -- Line: 1187; upvalues: Ui (val), Theme (val), Bridge (val)
    local frame_14, keyCells, new_3, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local M = self.M
    local v10 = a4 or {}
    local frame = Ui.frame
    local v11 = {Name = "Stats", BackgroundTransparency = 0.05, BackgroundColor3 = Theme.panel}
    local AnchorPoint = v10.AnchorPoint or Vector2.new(0, 0)
    v11.AnchorPoint = AnchorPoint
    local Position = v10.Position or UDim2.fromOffset(0, 0)
    v11.Position = Position
    v11.Size = a3
    v11.AutomaticSize = Enum.AutomaticSize.Y
    v11.ZIndex = if not a2:IsA("ScrollingFrame") then 1 else 7
    v11.Parent = a2
    local v12 = frame(v11)
    self.statsStroke = Ui.stroke(v12, Theme.line, 1)

    Ui.list(v12, Enum.FillDirection.Vertical, 0)

    self.statsPanel = v12
    v11 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = v12,
    })

    Ui.pad(v11, 16, 14, if not M.compact then 16 else 80, 12)
    Ui.list(v11, Enum.FillDirection.Vertical, 8)

    local v13 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 16),
        Parent = v11,
    })
    local v14 = {
        Text = "SLOT 1",
        TextSize = 11,
        FontFace = Theme.heavy,
        TextColor3 = Theme.accent,
        Size = UDim2.new(1, -20, 1, 0),
        Parent = v13,
    }
    self.statsSlot = Ui.text(v14)

    if not M.compact then
        Ui.slashes({
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            Parent = v13,
        })
    end

    v14 = {
        Text = "",
        RichText = true,
        TextSize = 22,
        LayoutOrder = 2,
        FontFace = Theme.heavy,
        Size = UDim2.new(1, 0, 0, 26),
        Parent = v11,
    }
    self.statsTitle = Ui.text(v14)
    v13 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 0, 22),
        Parent = v11,
    })

    Ui.list(v13, Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    self.chips = {}

    for i = 1, 3 do
        v11 = Ui.text({
            Text = "",
            TextSize = 11,
            BackgroundTransparency = 0,
            TextColor3 = Theme.textDim,
            BackgroundColor3 = Color3.fromRGB(30, 30, 30),
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, 22),
            LayoutOrder = i,
            TextTruncate = Enum.TextTruncate.None,
            Parent = v13,
        })
        Ui.pad(v11, 8, 0, 8, 0)

        self.chips[i] = v11
    end

    Ui.frame({
        LayoutOrder = 2,
        BackgroundColor3 = Theme.line,
        Size = UDim2.new(1, 0, 0, 1),
        Parent = v12,
    })

    v13 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 0, if not M.compact then 36 else 40),
        Parent = v12,
    })
    self.tabs = {}

    for i2, v in ipairs({{"overview", "OVERVIEW"}, {"xray", "X-RAY"}}) do
        v1 = Ui.button(
            {
                TextSize = 12,
                BackgroundTransparency = 1,
                Text = v[2],
                FontFace = Theme.heavy,
                BackgroundColor3 = Color3.fromRGB(21, 22, 27),
                Position = UDim2.new((i2 - 1) * 0.5, 0, 0, 0),
                Size = UDim2.new(0.5, 0, 1, 0),
                Parent = v13,
            },
            false
        )
        v2 = Ui.frame({
            BackgroundColor3 = Theme.accent,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 3),
            Parent = v1,
        })
        self.tabs[v[1]] = {button = v1, line = v2}

        self.maid:give(
            (v1.Activated:Connect(function() -- Line: 1250; upvalues: Bridge (upval), v (val), self (val)
                Bridge.setXray(v[1] == "xray")
                self:setStatsTab(v[1])
            end))
        )
    end

    Ui.frame({
        LayoutOrder = 4,
        BackgroundColor3 = Theme.line,
        Size = UDim2.new(1, 0, 0, 1),
        Parent = v12,
    })

    v13 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 5,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = v12,
    })
    Ui.list(v13, Enum.FillDirection.Vertical, 0)

    self.overview = v13
    local v15 = Ui.frame({
        LayoutOrder = 1,
        BackgroundColor3 = Theme.line,
        Size = UDim2.new(1, 0, 0, 117),
        Parent = v13,
    })
    self.keyCells = {}

    for i3, j in ipairs({
        {"tier", "TIER"},
        {"caliber", "CALIBER"},
        {"reload", "RELOAD"},
        {"speed", "TOP SPEED"},
        {"hpt", "HP PER TON"},
        {"weight", "WEIGHT"},
    }) do
        v2 = (i3 - 1) % 3
        v3 = math.floor((i3 - 1) / 3)
        frame_14 = Ui.frame
        v5 = {BackgroundColor3 = Theme.panelDeep}
        new_3 = UDim2.new
        v7 = if v2 ~= 0 then 1 else 0
        v8 = v3 * 58
        v9 = if v3 ~= 0 then 1 else 0
        v5.Position = new_3(v2 / 3, v7, 0, v8 + v9)
        v5.Size = UDim2.new(0.3333333333333333, if v2 ~= 0 then -1 else 0, 0, 58)
        v5.Parent = v15
        v4 = frame_14(v5)

        Ui.pad(v4, 12, 10, 8, 8)

        keyCells = self.keyCells
        v6 = j[1]
        v7 = {
            Text = "-",
            RichText = true,
            TextSize = 24,
            FontFace = Theme.number,
            Size = UDim2.new(1, 0, 0, 24),
            Parent = v4,
        }
        keyCells[v6] = (Ui.text(v7))
        v5 = {
            TextSize = 10,
            Text = j[2],
            FontFace = Theme.heavy,
            TextColor3 = Theme.textMute,
            Position = UDim2.fromOffset(0, 26),
            Size = UDim2.new(1, 0, 0, 12),
            Parent = v4,
        }

        Ui.text(v5)
    end

    local u363 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = v13,
    })
    Ui.pad(u363, 16, 12, 16, 14)
    Ui.list(u363, Enum.FillDirection.Vertical, 6)

    self.statRows = {}
    local u380 = 0

    local function section(a1) -- Line: 1280; upvalues: u380 (ref), Ui (upval), u363 (val), Theme (upval)
        u380 = u380 + 1
        local v1 = Ui.frame({
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 20),
            LayoutOrder = u380,
            Parent = u363,
        })
        local v2 = {
            RichText = true,
            TextSize = 11,
            Text = a1 .. "  <font color=\"" .. (Ui.hex(Theme.accent)) .. "\">//</font>",
            FontFace = Theme.heavy,
            TextColor3 = Theme.textDim,
            Size = UDim2.fromScale(1, 1),
            Parent = v1,
        }

        Ui.text(v2)
    end

    local function row(a1, a2) -- Line: 1285; upvalues: u380 (ref), Ui (upval), u363 (val), Theme (upval), self (val)
        u380 = u380 + 1
        local v1 = Ui.frame({
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 18),
            LayoutOrder = u380,
            Parent = u363,
        })
        local v2 = {
            TextSize = 12,
            Text = a2,
            TextColor3 = Theme.textDim,
            Size = UDim2.new(0.45, 0, 1, 0),
            Parent = v1,
        }

        Ui.text(v2)

        local v3 = {
            Text = "-",
            TextSize = 13,
            FontFace = Theme.number,
            TextXAlignment = Enum.TextXAlignment.Right,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.new(0.55, 0, 1, 0),
            Parent = v1,
        }
        v2 = Ui.text(v3)
        self.statRows[a1] = {row = v1, value = v2}
    end

    section("FIREPOWER")
    row("ammoCap", "Ammo capacity")
    row("ammoVol", "Ammo volume")
    row("turretSpeed", "Turret speeds")
    row("vertical", "Vertical limits")
    row("horizontal", "Horizontal limits")
    section("PROTECTION")
    row("hullArmour", "Hull armour")
    row("turretArmour", "Turret armour")
    section("MOBILITY")
    row("drive", "Drive speeds")
    row("turn", "Turn speed")
    row("hp", "Horsepower")
    row("stab", "Stabiliser")

    local v16 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 6,
        Visible = false,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = v12,
    })
    Ui.pad(v16, 16, 12, 16, 14)
    Ui.list(v16, Enum.FillDirection.Vertical, 10)

    self.xrayView = v16
    local v17 = {
        Text = "Pick what the X-Ray shows on your vehicle.",
        TextSize = 12,
        TextWrapped = true,
        LayoutOrder = 1,
        TextColor3 = Theme.textDim,
        TextTruncate = Enum.TextTruncate.None,
        Size = UDim2.new(1, 0, 0, 30),
        Parent = v16,
    }

    Ui.text(v17)

    v13 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0, if not M.compact then 32 else 36),
        Parent = v16,
    })
    local v18 = Ui.button({
        Text = "Show all",
        TextSize = 12,
        BackgroundColor3 = Theme.tile,
        Size = UDim2.new(0.5, -4, 1, 0),
        Parent = v13,
    })
    v17 = Ui.button({
        Text = "Hide all",
        TextSize = 12,
        BackgroundColor3 = Theme.tile,
        Position = UDim2.new(0.5, 4, 0, 0),
        Size = UDim2.new(0.5, -4, 1, 0),
        Parent = v13,
    })

    Ui.stroke(v18, Theme.lineStrong, 1)
    Ui.stroke(v17, Theme.lineStrong, 1)

    self.maid:give(
        (v18.Activated:Connect(function() -- Line: 1333; upvalues: self (val)
            self:xraySetAll(true)
        end))
    )

    self.maid:give(
        (v17.Activated:Connect(function() -- Line: 1336; upvalues: self (val)
            self:xraySetAll(false)
        end))
    )

    v17 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = v16,
    })
    v16 = Ui.list(v17, Enum.FillDirection.Horizontal, 6)
    v16.Wraps = true
    self.xrayCats = v17
    self.xrayChips = {}

    self:setStatsTab("overview")

    return v12
end

function u40.xraySetAll(a1, a2) -- Line: 1348; upvalues: Bridge (val)
    local success, err = pcall(function() -- Line: 100; upvalues: Bridge (upval)
        return Bridge.gui.TopBar.statcard.xray
    end)
    local v1 = success and err or nil

    if not v1 then
        return
    end

    shared.xRay = true
    _G.xrayfilter = {}

    for i, v in ipairs(v1:GetChildren()) do
        if v:IsA("TextButton") and v.Name ~= "template" then
            v:SetAttribute("Enabled", a2)

            if a2 then
                table.insert(_G.xrayfilter, v.Name)
            end
        end
    end

    if _G.xrayTank then
        _G.xrayTank(true)
    end
end

function u40.xrayToggle(a1, a2) -- Line: 1368; upvalues: Bridge (val)
    local success, err = pcall(function() -- Line: 100; upvalues: Bridge (upval)
        return Bridge.gui.TopBar.statcard.xray
    end)
    local v1 = success and err or nil
    local v2 = v1 and v1:FindFirstChild(a2)
    local __G = _G
    local xrayfilter = _G.xrayfilter or {}
    __G.xrayfilter = xrayfilter
    v1 = table.find(_G.xrayfilter, a2)

    if not v1 then
        table.insert(_G.xrayfilter, a2)
    else
        table.remove(_G.xrayfilter, v1)
    end

    if v2 then
        v2:SetAttribute("Enabled", v1 == nil)
    end

    shared.xRay = true

    if _G.xrayTank then
        _G.xrayTank(true)
    end
end

function u40:tickXray() -- Line: 1387; upvalues: Bridge (val), Ui (val), Theme (val)
    local accent, ink, v1, xrayfilter
    local success, err = pcall(function() -- Line: 100; upvalues: Bridge (upval)
        return Bridge.gui.TopBar.statcard.xray
    end)
    local v2 = success and err or nil
    local v3 = {}

    if v2 then
        for i, v in ipairs(v2:GetChildren()) do
            if v:IsA("TextButton") and v.Name ~= "template" then
                table.insert(v3, v.Name)
            end
        end
    end

    table.sort(v3)

    v2 = {}

    for i2, i3 in ipairs(v3) do
        v2[i3] = true
        v1 = self.xrayChips[i3]

        if not v1 then
            v1 = Ui.button({
                TextSize = 11,
                Text = i3,
                BackgroundColor3 = Theme.tile,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.fromOffset(0, if not self.M.compact then 26 else 30),
                Parent = self.xrayCats,
            })
            Ui.pad(v1, 10, 0, 10, 0)
            Ui.stroke(v1, Theme.lineStrong, 1)

            self.xrayChips[i3] = v1
            v1.Activated:Connect(function() -- Line: 1414; upvalues: self (val), i3 (val)
                self:xrayToggle(i3)
            end)
        end

        v1.LayoutOrder = i2
        xrayfilter = _G.xrayfilter and table.find(_G.xrayfilter, i3) ~= nil
        ink = xrayfilter and Theme.ink or Theme.textDim
        v1.TextColor3 = ink
        accent = xrayfilter and Theme.accent or Theme.tile
        v1.BackgroundColor3 = accent
    end

    for k, j in pairs(self.xrayChips) do
        if not v2[k] then
            j:Destroy()

            self.xrayChips[k] = nil
        end
    end
end

function u40:setStatsTab(a2) -- Line: 1431; upvalues: Theme (val)
    local button, text, v1, v2
    self.statsTab = a2
    local v3, v4 = self, a2

    for k, v in pairs(self.tabs) do
        v1 = k == v4
        v.line.Visible = v1
        button = v.button
        text = v1 and Theme.text or Theme.textMute
        button.TextColor3 = text
        v2 = if not v1 then 1 else 0
        v.button.BackgroundTransparency = v2
    end

    v3.overview.Visible = v4 == "overview"
    v3.xrayView.Visible = v4 == "xray"
end

function u40:tickStats() -- Line: 1443; upvalues: Bridge (val), Ui (val), Theme (val), unitText (val)
    local turret, v1, v2, v3, v4, v5, v6
    local v7 = Bridge.selectedSlot()
    self.statsSlot.Text = if v7 ~= "5" then "SLOT " .. v7 else "SLOT 5, SUPPORT"
    local v8 = Bridge.slotInfo(v7)
    local u16 = "Hull"
    local u17 = "Module"
    local success, err = pcall(function() -- Line: 75; upvalues: Bridge (upval), u16 (val), u17 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u16)
        local v2 = v1 and v1:FindFirstChild(u17 or u16)

        return v2 and v2.Text
    end)
    local hull = (if not success then
        nil
    else
        if not err then nil else if err == "" then nil else tostring(err or ""):gsub("<[^>]->", ""))
        or v8 and v8.hull or ""

    if not v8 or not v8.turret then
        turret = nil
    else
        local u40 = "Turret"
        local u41 = "Module"
        local success_2, err_2 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u40 (val), u41 (val)
            local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u40)
            local v2 = v1 and v1:FindFirstChild(u41 or u40)

            return v2 and v2.Text
        end)
        turret = (if not success_2 then
            nil
        else
            if not err_2 then
                nil
            else
                if err_2 == "" then nil else tostring(err_2 or ""):gsub("<[^>]->", ""))
            or v8.turret or nil
    end

    local v9 = hull

    if turret and turret ~= hull then
        v9 = hull
            .. "  <i><font color=\""
                .. (Ui.hex(Theme.textDim)) .. "\">" .. turret .. "</font></i>"
    end

    self.statsTitle.Text = v9

    if self.compactTitle then
        self.compactTitle.Text = v9
    end

    local u93 = "Nation"
    local u94 = nil
    local success_3, err_3 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u93 (val), u94 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u93)
        local v2 = v1 and v1:FindFirstChild(u94 or u93)

        return v2 and v2.Text
    end)
    local v10 = if not success_3 then
        nil
    else
        if not err_3 then
            nil
        else
            if err_3 == "" then nil else tostring(err_3 or ""):gsub("<[^>]->", "")
    local u109 = "Era"
    local u110 = nil
    local success_4, err_4 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u109 (val), u110 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u109)
        local v2 = v1 and v1:FindFirstChild(u110 or u109)

        return v2 and v2.Text
    end)
    local v11 = if not success_4 then
        nil
    else
        if not err_4 then
            nil
        else
            if err_4 == "" then nil else tostring(err_4 or ""):gsub("<[^>]->", "")
    local u125 = "Crew"
    local u126 = nil
    local success_5, err_5 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u125 (val), u126 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u125)
        local v2 = v1 and v1:FindFirstChild(u126 or u125)

        return v2 and v2.Text
    end)
    local v12 = if not success_5 then
        nil
    else
        if not err_5 then
            nil
        else
            if err_5 == "" then nil else tostring(err_5 or ""):gsub("<[^>]->", "")
    self.chips[1].Text = v10 or ""
    self.chips[1].Visible = v10 ~= nil
    self.chips[2].Text = v11 or ""
    self.chips[2].Visible = v11 ~= nil
    self.chips[3].Text = v12 and "Crew " .. v12 or ""
    self.chips[3].Visible = v12 ~= nil
    local u199 = "DriveSpeed"
    local u200 = nil
    local success_6, err_6 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u199 (val), u200 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u199)
        local v2 = v1 and v1:FindFirstChild(u200 or u199)

        return v2 and v2.Text
    end)
    v12 = if not success_6 then
        nil
    else
        if not err_6 then
            nil
        else
            if err_6 == "" then nil else tostring(err_6 or ""):gsub("<[^>]->", "")
    v11 = v12 and v12:match("^%s*([%d%.]+)")
    v10 = {}
    local u223 = "Tier"
    local u224 = nil
    local success_7, err_7 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u223 (val), u224 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u223)
        local v2 = v1 and v1:FindFirstChild(u224 or u223)

        return v2 and v2.Text
    end)
    local v13 = (if not success_7 then
        nil
    else
        if not err_7 then
            nil
        else
            if err_7 == "" then nil else tostring(err_7 or ""):gsub("<[^>]->", ""))
        or v8 and v8.tier and tostring(v8.tier) or "-"
    v10.tier = v13
    local u270 = "GunCaliber"
    local u271 = "Cannon"
    local success_8, err_8 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u270 (val), u271 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u270)
        local v2 = v1 and v1:FindFirstChild(u271 or u270)

        return v2 and v2.Text
    end)
    local v14 = if not success_8 then
        nil
    else
        if not err_8 then
            nil
        else
            if err_8 == "" then nil else tostring(err_8 or ""):gsub("<[^>]->", "")

    if v14 then
        v3 = tostring(v14 or ""):gsub("<[^>]->", "")
        v4, v5 = v3:match("^%s*([%-%d%.,~%?]+)%s*(.-)%s*$")

        if v4 then
            v6 = (v5:gsub("^%(", "")):gsub("%)$", "")
            v1 = v4
        else
            v1 = v3
        end

        v13 = v1
            .. "<font size=\""
                .. 13 .. "\" color=\"" .. (Ui.hex(Theme.textMute)) .. "\"> mm</font>"
    else
        v13 = "-"
    end

    v10.caliber = v13
    local u338 = "ReloadTime"
    local u339 = nil
    local success_9, err_9 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u338 (val), u339 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u338)
        local v2 = v1 and v1:FindFirstChild(u339 or u338)

        return v2 and v2.Text
    end)
    v14 = if not success_9 then
        nil
    else
        if not err_9 then
            nil
        else
            if err_9 == "" then nil else tostring(err_9 or ""):gsub("<[^>]->", "")

    if v14 then
        v3 = tostring(v14 or ""):gsub("<[^>]->", "")
        v4, v5 = v3:match("^%s*([%-%d%.,~%?]+)%s*(.-)%s*$")

        if v4 then
            v6 = (v5:gsub("^%(", "")):gsub("%)$", "")
            v1 = v4
        else
            v1 = v3
        end

        v13 = v1
            .. "<font size=\""
                .. 13 .. "\" color=\"" .. (Ui.hex(Theme.textMute)) .. "\"> s</font>"
    else
        v13 = "-"
    end

    v10.reload = v13

    if not v11 then
        v13 = "-"
    else
        if v11 then
            v2 = tostring(v11 or ""):gsub("<[^>]->", "")
            v3, v4 = v2:match("^%s*([%-%d%.,~%?]+)%s*(.-)%s*$")

            if v3 then
                v5 = (v4:gsub("^%(", "")):gsub("%)$", "")
                v14 = v3
            else
                v14 = v2
            end

            v13 = v14
                .. "<font size=\""
                    .. 13 .. "\" color=\"" .. (Ui.hex(Theme.textMute)) .. "\"> km/h</font>"
        else
            v13 = "-"
        end

        if not v13 then
            v13 = "-"
        end
    end

    v10.speed = v13
    local u472 = "Torque"
    local u473 = nil
    local success_10, err_10 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u472 (val), u473 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u472)
        local v2 = v1 and v1:FindFirstChild(u473 or u472)

        return v2 and v2.Text
    end)
    v10.hpt = ((if not success_10 then nil else if not err_10 then nil else if err_10 == "" then nil else tostring(err_10 or ""):gsub("<[^>]->", "")) or ""):match("^%s*([%d%.%?]+)")
        or "-"
    local u497 = "Weight"
    local u498 = nil
    local success_11, err_11 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u497 (val), u498 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u497)
        local v2 = v1 and v1:FindFirstChild(u498 or u497)

        return v2 and v2.Text
    end)
    v14 = if not success_11 then
        nil
    else
        if not err_11 then
            nil
        else
            if err_11 == "" then nil else tostring(err_11 or ""):gsub("<[^>]->", "")

    if v14 then
        v3 = tostring(v14 or ""):gsub("<[^>]->", "")
        v4, v5 = v3:match("^%s*([%-%d%.,~%?]+)%s*(.-)%s*$")

        if v4 then
            v6 = (v5:gsub("^%(", "")):gsub("%)$", "")
            v1 = v4
        else
            v1 = v3
        end

        v13 = v1
            .. "<font size=\""
                .. 13 .. "\" color=\"" .. (Ui.hex(Theme.textMute)) .. "\"> t</font>"
    else
        v13 = "-"
    end

    v10.weight = v13

    for k, v in pairs(self.keyCells) do
        v.Text = v10[k]
    end

    if self.compactKeys then
        self.compactKeys.tier.Text = v10.tier
        local caliber = self.compactKeys.caliber
        local u611 = "GunCaliber"
        local u612 = "Cannon"
        local success_12, err_12 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u611 (val), u612 (val)
            local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u611)
            local v2 = v1 and v1:FindFirstChild(u612 or u611)

            return v2 and v2.Text
        end)
        v1 = if not success_12 then
            nil
        else
            if not err_12 then
                nil
            else
                if err_12 == "" then nil else tostring(err_12 or ""):gsub("<[^>]->", "")

        if v1 then
            v4 = tostring(v1 or ""):gsub("<[^>]->", "")
            v5, v6 = v4:match("^%s*([%-%d%.,~%?]+)%s*(.-)%s*$")

            if v5 then
                (v6:gsub("^%(", "")):gsub("%)$", "")

                v2 = v5
            else
                v2 = v4
            end

            v14 = v2
                .. "<font size=\""
                    .. 11 .. "\" color=\"" .. (Ui.hex(Theme.textMute)) .. "\"> mm</font>"
        else
            v14 = "-"
        end

        caliber.Text = v14
        local reload = self.compactKeys.reload
        local u685 = "ReloadTime"
        local u686 = nil
        local success_13, err_13 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u685 (val), u686 (val)
            local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u685)
            local v2 = v1 and v1:FindFirstChild(u686 or u685)

            return v2 and v2.Text
        end)
        v1 = if not success_13 then
            nil
        else
            if not err_13 then
                nil
            else
                if err_13 == "" then nil else tostring(err_13 or ""):gsub("<[^>]->", "")

        if v1 then
            v4 = tostring(v1 or ""):gsub("<[^>]->", "")
            v5, v6 = v4:match("^%s*([%-%d%.,~%?]+)%s*(.-)%s*$")

            if v5 then
                (v6:gsub("^%(", "")):gsub("%)$", "")

                v2 = v5
            else
                v2 = v4
            end

            v14 = v2
                .. "<font size=\""
                    .. 11 .. "\" color=\"" .. (Ui.hex(Theme.textMute)) .. "\"> s</font>"
        else
            v14 = "-"
        end

        reload.Text = v14
        local speed = self.compactKeys.speed

        if not v11 then
            v14 = "-"
        else
            if v11 then
                v3 = tostring(v11 or ""):gsub("<[^>]->", "")
                v4, v5 = v3:match("^%s*([%-%d%.,~%?]+)%s*(.-)%s*$")

                if v4 then
                    (v5:gsub("^%(", "")):gsub("%)$", "")

                    v1 = v4
                else
                    v1 = v3
                end

                v14 = v1
                    .. "<font size=\""
                        .. 11 .. "\" color=\"" .. (Ui.hex(Theme.textMute)) .. "\"> km/h</font>"
            else
                v14 = "-"
            end

            if not v14 then
                v14 = "-"
            end
        end

        speed.Text = v14
    end

    if self.statsTab == "xray" then
        self:tickXray()
    end

    local function set(a1, a2) -- Line: 1489; upvalues: self (val), unitText (upval)
        local v1 = self.statRows[a1]
        v1.row.Visible = a2 ~= nil
        v1.value.Text = a2 and unitText(a2) or "-"
    end

    local u832 = "AmmoCapacity"
    local u833 = nil
    local success_14, err_14 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u832 (val), u833 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u832)
        local v2 = v1 and v1:FindFirstChild(u833 or u832)

        return v2 and v2.Text
    end)
    v13 = if not success_14 then
        nil
    else
        if not err_14 then
            nil
        else
            if err_14 == "" then nil else tostring(err_14 or ""):gsub("<[^>]->", "")
    local ammoCap = self.statRows.ammoCap
    ammoCap.row.Visible = v13 ~= nil
    ammoCap.value.Text = v13 and unitText(v13) or "-"
    local u868 = "AmmoVolume"
    local u869 = nil
    local success_15, err_15 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u868 (val), u869 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u868)
        local v2 = v1 and v1:FindFirstChild(u869 or u868)

        return v2 and v2.Text
    end)
    v13 = if not success_15 then
        nil
    else
        if not err_15 then
            nil
        else
            if err_15 == "" then nil else tostring(err_15 or ""):gsub("<[^>]->", "")
    local ammoVol = self.statRows.ammoVol
    ammoVol.row.Visible = v13 ~= nil
    ammoVol.value.Text = v13 and unitText(v13) or "-"
    local u907 = "TurretSpeeds"
    local u908 = nil
    local success_16, err_16 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u907 (val), u908 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u907)
        local v2 = v1 and v1:FindFirstChild(u908 or u907)

        return v2 and v2.Text
    end)
    v13 = if not success_16 then
        nil
    else
        if not err_16 then
            nil
        else
            if err_16 == "" then nil else tostring(err_16 or ""):gsub("<[^>]->", "")
    local turretSpeed = self.statRows.turretSpeed
    turretSpeed.row.Visible = v13 ~= nil
    turretSpeed.value.Text = v13 and unitText(v13) or "-"
    local u946 = "VerticalLimits"
    local u947 = nil
    local success_17, err_17 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u946 (val), u947 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u946)
        local v2 = v1 and v1:FindFirstChild(u947 or u946)

        return v2 and v2.Text
    end)
    v13 = if not success_17 then
        nil
    else
        if not err_17 then
            nil
        else
            if err_17 == "" then nil else tostring(err_17 or ""):gsub("<[^>]->", "")
    local vertical = self.statRows.vertical
    vertical.row.Visible = v13 ~= nil
    vertical.value.Text = v13 and unitText(v13) or "-"
    local u985 = "HorizontalLimits"
    local u986 = "VerticalLimits"
    local success_18, err_18 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u985 (val), u986 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u985)
        local v2 = v1 and v1:FindFirstChild(u986 or u985)

        return v2 and v2.Text
    end)
    v13 = if not success_18 then
        nil
    else
        if not err_18 then
            nil
        else
            if err_18 == "" then nil else tostring(err_18 or ""):gsub("<[^>]->", "")
    local horizontal = self.statRows.horizontal
    horizontal.row.Visible = v13 ~= nil
    horizontal.value.Text = v13 and unitText(v13) or "-"
    local u1024 = "HullArmour"
    local u1025 = nil
    local success_19, err_19 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u1024 (val), u1025 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u1024)
        local v2 = v1 and v1:FindFirstChild(u1025 or u1024)

        return v2 and v2.Text
    end)
    v13 = if not success_19 then
        nil
    else
        if not err_19 then
            nil
        else
            if err_19 == "" then nil else tostring(err_19 or ""):gsub("<[^>]->", "")
    local hullArmour = self.statRows.hullArmour
    hullArmour.row.Visible = v13 ~= nil
    hullArmour.value.Text = v13 and unitText(v13) or "-"
    local u1063 = "TurretArmour"
    local u1064 = "VerticalLimits"
    local success_20, err_20 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u1063 (val), u1064 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u1063)
        local v2 = v1 and v1:FindFirstChild(u1064 or u1063)

        return v2 and v2.Text
    end)
    v13 = if not success_20 then
        nil
    else
        if not err_20 then
            nil
        else
            if err_20 == "" then nil else tostring(err_20 or ""):gsub("<[^>]->", "")
    local turretArmour = self.statRows.turretArmour
    turretArmour.row.Visible = v13 ~= nil
    turretArmour.value.Text = v13 and unitText(v13) or "-"
    v13 = v12 and v12:gsub("/%-", " / -") or nil
    local drive = self.statRows.drive
    drive.row.Visible = v13 ~= nil
    drive.value.Text = v13 and unitText(v13) or "-"
    local u1181 = "TraverseRate"
    local u1182 = nil
    local success_21, err_21 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u1181 (val), u1182 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u1181)
        local v2 = v1 and v1:FindFirstChild(u1182 or u1181)

        return v2 and v2.Text
    end)
    v13 = if not success_21 then
        nil
    else
        if not err_21 then
            nil
        else
            if err_21 == "" then nil else tostring(err_21 or ""):gsub("<[^>]->", "")
    local turn = self.statRows.turn
    turn.row.Visible = v13 ~= nil
    turn.value.Text = v13 and unitText(v13) or "-"
    local u1220 = "Acceleration"
    local u1221 = nil
    local success_22, err_22 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u1220 (val), u1221 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u1220)
        local v2 = v1 and v1:FindFirstChild(u1221 or u1220)

        return v2 and v2.Text
    end)
    v13 = if not success_22 then
        nil
    else
        if not err_22 then
            nil
        else
            if err_22 == "" then nil else tostring(err_22 or ""):gsub("<[^>]->", "")
    local hp = self.statRows.hp
    hp.row.Visible = v13 ~= nil
    hp.value.Text = v13 and unitText(v13) or "-"
    local u1259 = "StabiliserSpeed"
    local u1260 = "VerticalLimits"
    local success_23, err_23 = pcall(function() -- Line: 75; upvalues: Bridge (upval), u1259 (val), u1260 (val)
        local v1 = Bridge.gui.TopBar.statcard.stats:FindFirstChild(u1259)
        local v2 = v1 and v1:FindFirstChild(u1260 or u1259)

        return v2 and v2.Text
    end)
    v13 = if not success_23 then
        nil
    else
        if not err_23 then
            nil
        else
            if err_23 == "" then nil else tostring(err_23 or ""):gsub("<[^>]->", "")
    local stab = self.statRows.stab
    stab.row.Visible = v13 ~= nil
    stab.value.Text = v13 and unitText(v13) or "-"
end

function u40:buildPlay() -- Line: 1507; upvalues: Ui (val), Theme (val)
    local M = self.M
    local frame = Ui.frame
    local v1 = {Name = "Play", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 1)}
    v1.Position = UDim2.new(1, -M.pad, 1, -M.pad)
    v1.Size = UDim2.fromOffset(M.playW, M.compact and M.playH or M.playH + 48)
    v1.Parent = self.root
    local v2 = frame(v1)
    self.playRoot = v2
    v1 = Ui.button(
        {
            BackgroundColor3 = Theme.accent,
            Size = UDim2.fromOffset(M.playW, M.playH),
            Parent = v2,
        },
        Color3.fromRGB(205, 216, 255)
    )

    Ui.text({
        Text = "PLAY",
        TextSize = if not M.compact then 44 else 28,
        FontFace = Theme.heavy,
        TextColor3 = Theme.ink,
        Position = UDim2.fromOffset(if not M.compact then 22 else 14, if not M.compact then 18 else 10),
        Size = UDim2.fromOffset(160, if not M.compact then 46 else 30),
        Parent = v1,
    })

    self.playSub = Ui.text({
        Text = "PUBLIC SERVERS",
        TextSize = if not M.compact then 12 else 10,
        FontFace = Theme.heavy,
        TextColor3 = Theme.ink,
        Position = UDim2.fromOffset(if not M.compact then 22 else 14, if not M.compact then 68 else 42),
        Size = UDim2.fromOffset(if not M.compact then 280 else 140, 16),
        Parent = v1,
    })
    Ui.text({
        Text = "//",
        TextSize = if not M.compact then 48 else 30,
        FontFace = Theme.number,
        TextColor3 = Theme.ink,
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, if not M.compact then -22 else -12, 0.5, 0),
        Size = UDim2.fromOffset(60, 52),
        Parent = v1,
    })

    self.maid:give(
        (v1.Activated:Connect(function() -- Line: 1549; upvalues: self (val)
            self:closeSheet()
            self.handlers.play("public")
        end))
    )

    if M.compact then
        return
    end

    v1 = Ui.frame({
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, M.playH + 8),
        Size = UDim2.fromOffset(M.playW, 40),
        Parent = v2,
    })
    v2 = Ui.frame({
        BackgroundTransparency = 0.08,
        BackgroundColor3 = Theme.panel,
        Size = UDim2.new(0.5, -4, 1, 0),
        Parent = v1,
    })

    Ui.stroke(v2, Theme.line, 1)

    self.tierServersLabel = Ui.text({
        Text = "Servers",
        TextSize = 12,
        TextColor3 = Theme.textDim,
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.new(1, -60, 1, 0),
        Parent = v2,
    })
    self.tierServersCount = Ui.text({
        Text = "-",
        TextSize = 15,
        FontFace = Theme.number,
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 0),
        Size = UDim2.fromOffset(44, 40),
        Parent = v2,
    })
    v2 = Ui.button({
        Text = "CUSTOM SERVERS  >",
        TextSize = 12,
        BackgroundTransparency = 0.08,
        FontFace = Theme.heavy,
        BackgroundColor3 = Theme.panel,
        Position = UDim2.new(0.5, 4, 0, 0),
        Size = UDim2.new(0.5, -4, 1, 0),
        Parent = v1,
    })

    Ui.stroke(v2, Theme.line, 1)

    self.maid:give(
        (v2.Activated:Connect(function() -- Line: 1580; upvalues: self (val)
            self.handlers.play("custom")
        end))
    )
end

function u40:refreshPlay() -- Line: 1585; upvalues: Bridge (val)
    local tier = Bridge.state.tier
    local tierCounts = Bridge.state.tierCounts or {}
    local v1 = tier and tierCounts["tier" .. tier]

    if v1 == nil and Bridge.state.serversKnown and tier then
        v1 = 0
    end

    if not self.M.compact then
        self.playSub.Text = tier and "PUBLIC SERVERS, TIER " .. tier or "PUBLIC SERVERS"
        self.tierServersLabel.Text = tier and "Tier " .. tier .. " servers" or "Servers"
        self.tierServersCount.Text = not (v1 == nil) and tostring(v1) or "-"

        return
    end

    if tier then
        self.playSub.Text = "TIER " .. tier .. (not (v1 == nil) and ", " .. v1 .. " SERVERS" or "")
        return
    end

    self.playSub.Text = "PUBLIC SERVERS"
end

function u40:buildShield() -- Line: 1605; upvalues: Ui (val)
    self.shield = Ui.button(
        {
            Name = "Shield",
            BackgroundTransparency = 1,
            Text = "",
            ZIndex = 0,
            Size = UDim2.fromOffset(0, 0),
            Parent = self.root,
        },
        false
    )
end

function u40:tickShield() -- Line: 1616; upvalues: Legacy (val)
    local v1 = Legacy.customiseButton()

    if not v1 then
        self.shield.Visible = false
        return
    end

    local v2, v3 = self.stage:toDesign(v1.AbsolutePosition.X, v1.AbsolutePosition.Y)
    local v4 = self.stage.units or 1
    self.shield.Visible = true
    self.shield.Position = UDim2.fromOffset(v2, v3)
    self.shield.Size = UDim2.fromOffset(v1.AbsoluteSize.X / v4, v1.AbsoluteSize.Y / v4)
end

function u40.setVisible(a1, a2) -- Line: 1629; upvalues: Legacy (val)
    a1.visible = a2
    a1.root.Visible = a2

    if not a2 then
        a1:closeSheet()
    end

    Legacy.updatePenSim(a2 and a1.mode == "garage")
end

function u40.setMode(a1, a2) -- Line: 1638; upvalues: Legacy (val)
    if a1.mode == a2 then
        return
    end

    a1.mode = a2
    local M = a1.M
    local v1 = a2 == "customise"
    local slotCol = a1.slotCol
    local v2 = v1 and Vector2.new(1, 0) or Vector2.new(0, 0)
    slotCol.AnchorPoint = v2
    local slotCol_2 = a1.slotCol
    v2 = v1 and UDim2.new(1, -M.pad, 0, M.top)
        or UDim2.fromOffset(M.pad, M.top)
    slotCol_2.Position = v2

    a1:closeSheet()

    if v1 and Legacy.penSimOpen() then
        a1:setPenSim(false)
    end

    a1:applyPanels()
end

function u40.destroy(a1) -- Line: 1654; upvalues: Legacy (val)
    a1.maid:clean()
    Legacy.setPenSim(false)
    a1.root:Destroy()
end

return u40