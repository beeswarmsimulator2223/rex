-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.BattleSkin.Loadout
-- Decompile time: 25.11 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local Theme = require(script.Parent.Theme)
local Skin = require(script.Parent.Skin)
local Options = require(script.Parent.Options)
local Dock = require(script.Parent.Dock)
local v1 = {}
local u40 = Color3.fromRGB(15, 15, 15)
local u45 = Color3.fromRGB(255, 82, 47)

local function api() -- Line: 22
    local loadoutpresets = shared.loadoutpresets
    return type(loadoutpresets) == "table"
        and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
        or nil
end

local function round(a1) -- Line: 27
    return (math.floor(a1 + 0.5))
end

local function themeColor() -- Line: 31; upvalues: ReplicatedStorage (val), Theme (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
end

local function themeAlt() -- Line: 36; upvalues: ReplicatedStorage (val), Theme (val)
    local THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
    return THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value or Theme.second
end

local function textWidth(a1, a2) -- Line: 41; upvalues: TextService (val)
    local success, err = pcall(TextService.GetTextSize, TextService, a1, a2, Enum.Font.GothamBold, (Vector2.new(1000, 1000)))
    return success and err.X or #a1 * a2 * 0.6
end

function v1.roots(a1) -- Line: 46
    local spawn = a1:FindFirstChild("spawn")
    return {spawn and spawn:FindFirstChild("dock")}
end

function v1.apply(a1, a2)
    -- Line: 51
    -- upvalues: u40 (val), Theme (val), ReplicatedStorage (val), Skin (val), u45 (val), TextService (val), Dock (val)
    -- upvalues: Options (val), RunService (val)
    local spawn = a2.spawn
    local dock = spawn.dock
    local bottom = spawn:FindFirstChild("bottom")
    local u19 = a1:make(
        "Frame",
        {
            Name = "SkinLoadout",
            BackgroundTransparency = 0.1,
            BorderSizePixel = 0,
            LayoutOrder = 8,
            Visible = false,
            BackgroundColor3 = u40,
            Size = UDim2.new(0.5, 0, 0, 0),
            Parent = dock,
        }
    )

    a1:make(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, 5),
            PaddingRight = UDim.new(0, 5),
            PaddingTop = UDim.new(0, 5),
            PaddingBottom = UDim.new(0, 5),
            Parent = u19,
        }
    )

    local v1 = {Name = "title", BackgroundTransparency = 1, Text = "LOADOUT", FontFace = Theme.bold}
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    local Value = THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
    v1.TextColor3 = Value
    v1.TextXAlignment = Enum.TextXAlignment.Left
    v1.Parent = u19
    local u69 = a1:make("TextLabel", v1)
    local u81 = a1:make(
        "ScrollingFrame",
        {
            Name = "page",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = Theme.hint,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(),
            ElasticBehavior = Enum.ElasticBehavior.Never,
            Parent = u19,
        }
    )
    local u91 = a1:make(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4),
            Parent = u81,
        }
    )

    local function text(a1_2) -- Line: 100; upvalues: a1 (val)
        a1_2.BackgroundTransparency = a1_2.BackgroundTransparency or 1
        a1_2.BorderSizePixel = 0
        a1_2.TextStrokeTransparency = 1
        local TextTruncate = a1_2.TextTruncate or Enum.TextTruncate.AtEnd
        a1_2.TextTruncate = TextTruncate

        return a1:make("TextLabel", a1_2)
    end

    local function hover(a1_2, a2) -- Line: 108; upvalues: a1 (val), Theme (upval)
        a1:connect(
            a1_2.MouseEnter,
            function() -- Line: 109; upvalues: a2 (val), a1_2 (val), Theme (upval)
                if a2() then
                    a1_2.BackgroundColor3 = Theme.raised
                end
            end
        )

        a1:connect(
            a1_2.MouseLeave,
            function() -- Line: 114; upvalues: a2 (val), a1_2 (val), Theme (upval)
                if a2() then
                    a1_2.BackgroundColor3 = Theme.tile
                end
            end
        )
    end

    local v2 = {Name = "create", Text = "", AutoButtonColor = false, BorderSizePixel = 0}
    local THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
    local Value_2 = THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value
        or Theme.second
    v2.BackgroundColor3 = Value_2
    v2.Parent = u81
    local u119 = a1:make("TextButton", v2)
    local v3 = {
        Name = "glyph",
        Text = "+",
        FontFace = Theme.bold,
        TextColor3 = Theme.text,
        TextTruncate = Enum.TextTruncate.None,
        Size = UDim2.fromScale(1, 1),
        Parent = u119,
    }
    v3.BackgroundTransparency = v3.BackgroundTransparency or 1
    v3.BorderSizePixel = 0
    v3.TextStrokeTransparency = 1
    local TextTruncate = v3.TextTruncate or Enum.TextTruncate.AtEnd
    v3.TextTruncate = TextTruncate
    local u144 = a1:make("TextLabel", v3)

    a1:connect(
        u119.Activated,
        function() -- Line: 138
            local loadoutpresets = shared.loadoutpresets
            local v1 = type(loadoutpresets) == "table"
                and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
                or nil

            if v1 then
                v1.create()
            end
        end
    )

    local u151 = {}
    local u152 = {}
    local u153 = {
        selected = 0,
        size = 0,
        sig = "",
        gate = false,
        compact = false,
    }

    local function head(a1_2)
        -- Line: 148
        -- upvalues: u151 (val), a1 (val), Theme (upval), u81 (val), u153 (val), hover (val)
        local v1 = u151[a1_2]

        if v1 then
            return v1
        end

        local v2 = a1:make(
            "TextButton",
            {
                Text = "",
                AutoButtonColor = false,
                BorderSizePixel = 0,
                Name = "loadout" .. a1_2,
                BackgroundColor3 = Theme.tile,
                Parent = u81,
            }
        )
        local v3 = {
            Name = "id",
            BackgroundTransparency = 0,
            Text = tostring(a1_2),
            FontFace = Theme.bold,
            TextTruncate = Enum.TextTruncate.None,
            Parent = v2,
        }
        v3.BackgroundTransparency = v3.BackgroundTransparency or 1
        v3.BorderSizePixel = 0
        v3.TextStrokeTransparency = 1
        local TextTruncate = v3.TextTruncate or Enum.TextTruncate.AtEnd
        v3.TextTruncate = TextTruncate
        local v4 = a1:make("TextLabel", v3)
        v3 = a1:make(
            "Frame",
            {
                Name = "preview",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                Parent = v2,
            }
        )

        a1:make(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 4),
                Parent = v3,
            }
        )

        local v5 = a1:make(
            "TextButton",
            {
                Name = "remove",
                Text = "",
                AutoButtonColor = false,
                BorderSizePixel = 0,
                BackgroundColor3 = Theme.danger,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.fromScale(1, 0),
                Parent = v2,
            }
        )
        a1:make(
            "ImageLabel",
            {
                Name = "icon",
                BackgroundTransparency = 1,
                Image = "rbxassetid://4483361337",
                ImageColor3 = Theme.text,
                ScaleType = Enum.ScaleType.Fit,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.55, 0.55),
                Parent = v5,
            }
        )

        v1 = {
            button = v2,
            badge = v4,
            strip = v3,
            remove = v5,
            icons = {},
        }
        a1:connect(
            v2.Activated,
            function() -- Line: 205; upvalues: u153 (upval), a1_2 (val)
                local loadoutpresets = shared.loadoutpresets
                local v1 = type(loadoutpresets) == "table"
                    and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
                    or nil

                if v1 and u153.selected ~= a1_2 then
                    v1.select(a1_2)
                end
            end
        )

        a1:connect(
            v5.Activated,
            function() -- Line: 211
                local loadoutpresets = shared.loadoutpresets
                local v1 = type(loadoutpresets) == "table"
                    and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
                    or nil

                if v1 then
                    v1.remove()
                end
            end
        )

        hover(
            v2,
            function() -- Line: 217; upvalues: u153 (upval), a1_2 (val)
                return u153.selected ~= a1_2
            end
        )

        u151[a1_2] = v1

        return v1
    end

    local function row(a1_2)
        -- Line: 224
        -- upvalues: u152 (val), a1 (val), Theme (upval), u81 (val), ReplicatedStorage (upval), hover (val)
        local v1 = u152[a1_2]

        if v1 then
            return v1
        end

        local u14 = a1:make(
            "TextButton",
            {
                Text = "",
                AutoButtonColor = false,
                BorderSizePixel = 0,
                Name = "slot" .. a1_2,
                BackgroundColor3 = Theme.tile,
                Parent = u81,
            }
        )
        local v2 = a1:make(
            "Frame",
            {Name = "well", BorderSizePixel = 0, BackgroundColor3 = Theme.panel, Parent = u14}
        )
        local v3 = a1:make(
            "ImageLabel",
            {
                Name = "icon",
                BackgroundTransparency = 1,
                ScaleType = Enum.ScaleType.Fit,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.7, 0.7),
                Parent = v2,
            }
        )
        local v4 = {
            Name = "slot",
            FontFace = Theme.bold,
            TextColor3 = Theme.text,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = u14,
        }
        v4.BackgroundTransparency = v4.BackgroundTransparency or 1
        v4.BorderSizePixel = 0
        v4.TextStrokeTransparency = 1
        local TextTruncate = v4.TextTruncate or Enum.TextTruncate.AtEnd
        v4.TextTruncate = TextTruncate
        local v5 = a1:make("TextLabel", v4)
        local v6 = {
            Name = "item",
            FontFace = Theme.medium,
            TextColor3 = Theme.text2,
            TextXAlignment = Enum.TextXAlignment.Right,
            AnchorPoint = Vector2.new(1, 0),
            Parent = u14,
        }
        v6.BackgroundTransparency = v6.BackgroundTransparency or 1
        v6.BorderSizePixel = 0
        v6.TextStrokeTransparency = 1
        local TextTruncate_2 = v6.TextTruncate or Enum.TextTruncate.AtEnd
        v6.TextTruncate = TextTruncate_2
        v4 = a1:make("TextLabel", v6)
        local v7 = {Name = "mark", BorderSizePixel = 0, Visible = false, ZIndex = 3}
        local THEME = ReplicatedStorage:FindFirstChild("THEME")
        local Value = THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
        v7.BackgroundColor3 = Value
        v7.Size = UDim2.new(0, 2, 1, 0)
        v7.Parent = u14
        local u137 = {
            button = u14,
            well = v2,
            icon = v3,
            name = v5,
            item = v4,
            mark = a1:make("Frame", v7),
        }

        a1:connect(
            u14.Activated,
            function() -- Line: 277; upvalues: u137 (ref), u14 (val)
                local loadoutpresets = shared.loadoutpresets
                local v1 = type(loadoutpresets) == "table"
                    and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
                    or nil

                if v1 and u137.key and type(v1.edit) == "function" then
                    v1.edit(u137.key, u14)
                end
            end
        )

        hover(
            u14,
            function() -- Line: 283; upvalues: u137 (ref)
                return not u137.editing
            end
        )

        u152[a1_2] = u137

        return u137
    end

    local function draw(a1_2, a2)
        -- Line: 290
        -- upvalues: u153 (val), ReplicatedStorage (upval), Theme (upval), u81 (val), Skin (upval), u69 (val)
        -- upvalues: u119 (val), head (val), a1 (val), u45 (upval), row (val), TextService (upval), u151 (val)
        -- upvalues: u152 (val), u144 (val)
        local badge_2, button, button_2, err, label, new, raised, raised_2, strip, success, text2, v1, v2, v3, v4, v5,
            v6, v7, v8, v9, v10
        local loadoutpresets = shared.loadoutpresets
        local v11 = type(loadoutpresets) == "table"
            and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
            or nil
        u153.selected = a2
        local size = u153.size
        local v12 = math.max(10, (math.floor(size * 0.4 + 0.5)))
        local v13 = math.max(9, (math.floor(size * 0.36 + 0.5)))
        local v14 = v11 and not (type(v11.editing) ~= "function") and v11.editing() or nil
        local THEME = ReplicatedStorage:FindFirstChild("THEME")
        local Value = THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
        local v15 = 0
        local v16 = 0
        local v17 = u81.AbsoluteWindowSize.X / Skin.scaleOf(u81) - 4
        u69.TextColor3 = Value
        local THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
        local Value_2 = THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value
            or Theme.second
        u119.BackgroundColor3 = Value_2

        for i = 1, a1_2 do
            v1 = head(i)
            v2 = i == a2
            v15 = v15 + 1
            v1.button.LayoutOrder = v15
            v1.button.Visible = true
            v1.button.Size = UDim2.new(1, -4, 0, size)
            button = v1.button
            raised = v2 and Theme.raised or Theme.tile
            button.BackgroundColor3 = raised
            v1.badge.Size = UDim2.fromOffset(size, size)
            v1.badge.TextSize = v12
            v1.badge.BackgroundColor3 = v2 and Value or Theme.line
            badge_2 = v1.badge
            text2 = v2 and Skin.inkFor(Value) or Theme.text2
            badge_2.TextColor3 = text2
            v1.remove.Visible = v2
            v1.remove.Size = UDim2.fromOffset(size, size)
            v1.strip.Position = UDim2.fromOffset(size + 8, 0)
            strip = v1.strip
            new = UDim2.new
            v7 = -(size + 8)
            v8 = v2 and size + 4 or 4
            strip.Size = new(1, v7 - v8, 1, 0)
            v3 = v11 and not (type(v11.slots) ~= "function") and v11.slots(i) or {}
            v4 = 0

            if not v2 then
                v6 = nil
                v7 = nil

                for j, k in v3, v6, v7 do
                    if k.depth == 0 then
                        v4 = v4 + 1
                        v9 = v1.icons[v4]

                        if not v9 then
                            v9 = a1:make(
                                "ImageLabel",
                                {
                                    Name = "icon",
                                    BackgroundTransparency = 1,
                                    ScaleType = Enum.ScaleType.Fit,
                                    Parent = v1.strip,
                                }
                            )
                            v1.icons[v4] = v9
                        end

                        v9.LayoutOrder = v4
                        v9.Image = k.icon
                        v9.ImageColor3 = k.locked and u45 or Theme.text
                        v9.ImageTransparency = if not k.assigned then 0.5 else 0
                        v9.Size = UDim2.fromOffset(math.floor(size * 0.62 + 0.5), (math.floor(size * 0.62 + 0.5)))
                        v9.Visible = true
                    end
                end
            end

            v7 = v4 + 1
            v5 = #v1.icons

            for n = v7, v5 do
                v8 = v1.icons[n]
                v8.Visible = false
            end

            if v2 then
                v6 = nil
                v7 = nil

                for m, i5 in v3, v6, v7 do
                    v16 = v16 + 1
                    v15 = v15 + 1
                    v4 = row(v16)
                    v4.key = i5.key
                    v4.editing = v14 == i5.key
                    v1 = i5.depth * 12
                    v4.button.LayoutOrder = v15
                    v4.button.Visible = true
                    v4.button.Size = UDim2.new(1, -4, 0, size)
                    button_2 = v4.button
                    raised_2 = v4.editing and Theme.raised or Theme.tile
                    button_2.BackgroundColor3 = raised_2
                    v4.mark.Visible = v4.editing
                    v4.mark.BackgroundColor3 = Value
                    v4.well.Position = UDim2.fromOffset(v1, 0)
                    v4.well.Size = UDim2.fromOffset(size, size)
                    v4.icon.Image = i5.icon
                    v4.icon.ImageColor3 = i5.locked and u45 or Theme.text
                    v4.icon.ImageTransparency = if not i5.assigned then 0.5 else 0
                    v9 = v1 + size + 8
                    v4.name.Text = i5.label
                    v4.name.TextSize = v12
                    v4.name.Position = UDim2.fromOffset(v9, 0)
                    v4.item.Text = i5.assigned or "Empty"
                    v4.item.TextSize = v13
                    v4.item.TextColor3 = i5.locked and u45
                        or i5.assigned and Theme.text2 or Theme.hint
                    v4.item.Position = UDim2.new(1, -8, 0, 0)
                    v1 = v17 - v9 - 12

                    if not (v1 > 0) then
                        v4.name.Size = UDim2.new(0.5, -v9, 1, 0)
                        v4.item.Size = UDim2.new(0.5, -8, 1, 0)
                    else
                        label = i5.label
                        success, err = pcall(TextService.GetTextSize, TextService, label, v12, Enum.Font.GothamBold, (Vector2.new(1000, 1000)))
                        v10 = math.min(math.ceil(success and err.X or #label * v12 * 0.6) + 4, (math.floor(v1 * 0.6)))
                        v4.name.Size = UDim2.new(0, v10, 1, 0)
                        v4.item.Size = UDim2.new(0, math.max(0, v1 - v10), 1, 0)
                    end
                end
            end
        end

        local v18 = a1_2 + 1
        local v19 = #u151

        for i6 = v18, v19 do
            u151[i6].button.Visible = false
        end

        v18 = v16 + 1
        v19 = #u152

        for i7 = v18, v19 do
            u152[i7].button.Visible = false
            v1 = u152[i7]
            v1.key = nil
        end

        u119.LayoutOrder = v15 + 1
        u119.Visible = a1_2 < 9
        u119.Size = UDim2.new(1, -4, 0, size)
        u144.TextSize = math.floor(size * 0.6 + 0.5)
    end

    local function place()
        -- Line: 400
        -- upvalues: u153 (val), u69 (val), bottom (val), u19 (val), Skin (upval), u91 (val), Dock (upval), dock (val)
        -- upvalues: u81 (val)
        local size = u153.size
        local v1 = math.max(12, (math.floor(size * 0.6 + 0.5)))
        u69.Size = UDim2.new(1, 0, 0, v1)
        u69.TextSize = math.max(10, (math.floor(size * 0.42 + 0.5)))

        if u153.gate and bottom then
            local v2 = Skin.scaleOf(u19)
            local v3 = u91.AbsoluteContentSize.Y / v2
            local v4 = (bottom.AbsolutePosition.Y - Dock.top(dock, u19)
                + Dock.lift(dock))
                / v2
            local v5 = v4 - (u153.compact and Dock.EDGE or 8)
            v4 = v1 + 10 + 4 + 3 * (size + 4)
            local v6 = not u153.compact or v4 <= v5
            local v7 = v6 and v1 + 4 or 0
            u69.Visible = v6
            u81.Position = UDim2.fromOffset(0, v7)
            u81.Size = UDim2.new(1, 0, 1, -v7)
            v6 = 10 + v7 + v3

            u19:SetAttribute("least", (math.ceil((math.min(v6, v4)) * v2)))

            v3 = v4

            if u153.compact or v4 <= v5 then
                v3 = math.min(v6, v5)
            end

            u19.Size = UDim2.new(Dock.span(dock), 0, 0, (math.max(0, (math.floor(v3)))))
            u19.Visible = not u153.compact or 10 + v7 + size <= v3

            return
        end

        u19.Visible = false
    end

    local function refresh()
        -- Line: 428
        -- upvalues: u153 (val), Dock (upval), dock (val), Options (upval), u81 (val), ReplicatedStorage (upval)
        -- upvalues: Theme (upval), draw (val), place (val)
        local v1, v2, v3
        local loadoutpresets = shared.loadoutpresets
        local v4 = type(loadoutpresets) == "table"
            and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
            or nil
        local v5 = false
        local v6 = 0
        local v7 = 0
        local v8 = 0

        if v4 then
            v4.docked = true
            v1, v2, v3 = v4.state()
            v5 = v1
            v6 = v2
            v7 = v3

            if type(v4.revision) == "function" then
                v8 = v4.revision()
            end
        end

        v5 = v5 == true
        u153.compact = Dock.compact(dock)
        v4 = Options.rowHeight(dock)
        local concat = table.concat
        v2 = {}
        v3 = tostring(v5)
        local v9 = math.floor(u81.AbsoluteWindowSize.X + 0.5)
        local THEME = ReplicatedStorage:FindFirstChild("THEME")
        local v10 = (THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent):ToHex()
        local THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
        local v11 = (THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value or Theme.second):ToHex()
        local compact = u153.compact
        v2[1] = v3
        v2[2] = v6
        v2[3] = v7
        v2[4] = v8
        v2[5] = v4
        v2[6] = v9
        v2[7] = v10
        v2[8] = v11
        v2[9] = (tostring(compact))
        v1 = concat(v2, "|")

        if v1 ~= u153.sig then
            u153.sig = v1
            u153.gate = v5
            u153.size = v4

            if v5 then
                draw(v6, v7)
            end
        end

        place()
    end

    a1:onRevert(function() -- Line: 453
        local loadoutpresets = shared.loadoutpresets
        local v1 = type(loadoutpresets) == "table"
            and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
            or nil

        if v1 then
            v1.docked = false
        end
    end)

    local u186 = 0
    a1:connect(
        RunService.Heartbeat,
        function(a1) -- Line: 461; upvalues: u186 (ref), spawn (val), refresh (val)
            u186 = u186 + a1

            if not (u186 < 0.1) and spawn.Enabled then
                u186 = 0
                refresh()
            end
        end
    )

    a1:connect(u91:GetPropertyChangedSignal("AbsoluteContentSize"), place)
    refresh()
end

return v1