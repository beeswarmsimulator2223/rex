-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.BattleSkin.Options
-- Decompile time: 124.98 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local UserInputService = game:GetService("UserInputService")
local Theme = require(script.Parent.Theme)
local Skin = require(script.Parent.Skin)
local Spawn = require(script.Parent.Spawn)
local Dock = require(script.Parent.Dock)
local u40 = {}
local u45 = Color3.fromRGB(15, 15, 15)
local u50 = Color3.fromRGB(8, 8, 8)
local u55 = Color3.fromRGB(12, 12, 12)
local u59 = setmetatable(
    {},
    {__mode = "k"}
)

local function api() -- Line: 31
    local slotoptions = shared.slotoptions
    return type(slotoptions) == "table"
        and not (type(slotoptions.ammo) ~= "function") and slotoptions
        or nil
end

local function round(a1) -- Line: 36
    return (math.floor(a1 + 0.5))
end

local function themeColor() -- Line: 40; upvalues: ReplicatedStorage (val), Theme (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
end

local function themeAlt() -- Line: 45; upvalues: ReplicatedStorage (val), Theme (val)
    local THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
    return THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value or Theme.second
end

local function luma(a1) -- Line: 50
    return 0.299 * a1.R + 0.587 * a1.G + 0.114 * a1.B
end

local function room() -- Line: 54
    local customiseroom = shared.customiseroom

    if type(customiseroom) == "table" and type(customiseroom.open) == "function" then
        local success, err = pcall(customiseroom.available)
        return success and err and customiseroom or nil
    end

    return nil
end

local function textWidth(a1, a2) -- Line: 63; upvalues: TextService (val)
    local success, err = pcall(TextService.GetTextSize, TextService, a1, a2, Enum.Font.GothamBold, (Vector2.new(1000, 1000)))
    return success and err.X or #a1 * a2 * 0.6
end

local function pointer(a1) -- Line: 68
    local UserInputType = a1.UserInputType
    local v1 = true

    if UserInputType ~= Enum.UserInputType.MouseButton1 then
        v1 = UserInputType == Enum.UserInputType.Touch
    end

    return v1
end

local function sections() -- Line: 73
    local v1 = 0
    local v2 = false
    local slotoptions = shared.slotoptions
    local v3 = type(slotoptions) == "table"
        and not (type(slotoptions.ammo) ~= "function") and slotoptions
        or nil

    if v3 then
        local success, err = pcall(v3.ammo)

        if success and err ~= nil then
            v1 = v1 + 1
        end

        local success_2, err_2 = pcall(v3.colours)

        if success_2 and type(err_2) == "table" then
            if #err_2 > 1 or #err_2 == 1 and err_2[1].name ~= "camo" then
                v1 = v1 + 1
            end
        end
    end

    local loadoutpresets = shared.loadoutpresets

    if type(loadoutpresets) == "table" and type(loadoutpresets.state) == "function" then
        local success_3, err_3 = pcall(loadoutpresets.state)
        v2 = success_3 and err_3 == true
    end

    return v1, v2
end

function u40.rowHeight(a1) -- Line: 94; upvalues: Skin (val), Dock (val), u59 (val), sections (val)
    local v1 = Skin.scaleOf(a1)
    local v2 = math.clamp(math.floor(a1.AbsoluteSize.Y / v1 * 0.075 + 0.5), 28, 40)
    local Parent = a1.Parent and a1.Parent:FindFirstChild("bottom")

    if Parent and Dock.column(a1) then
        local camo = a1:FindFirstChild("camo")

        if camo and camo:IsA("GuiObject") and camo.Visible and u59[a1] then
            return u59[a1]
        end

        local v3, v4 = sections()
        local v5 = v3 + (if not v4 then 0 else 1)

        if v5 == 0 then
            return v2
        end

        local v6 = Dock.gap(a1)
        local v7 = (Parent.AbsolutePosition.Y - Dock.slotsBottom(a1)
            + Dock.lift(a1))
            / v1
            - Dock.EDGE
            - v6
        local v8 = v4 and 10 + (v3 > 0 and v6 or 0) or 0
        v8 = math.floor((v7 - ((v3 > 0 and 10 + (v3 - 1) * 5 or 0) + v8)) / v5)
        v6 = math.clamp(v8, math.min(22, v2), v2)
        u59[a1] = v6

        return v6
    end

    return v2
end

function u40.roots() -- Line: 119
    return {}
end

function u40.apply(a1, a2)
    -- Line: 123
    -- upvalues: u45 (val), Theme (val), Spawn (val), u50 (val), ReplicatedStorage (val), u55 (val), u40 (val)
    -- upvalues: Dock (val), Skin (val), TextService (val), UserInputService (val), RunService (val), sections (val)
    local u326, v1, v2
    local spawn = a2.spawn
    local sel = spawn.sel

    a1:kids(
        sel,
        function(a1_2) -- Line: 127; upvalues: a1 (val)
            if a1_2:IsA("GuiButton") and a1_2.Name:match("^slot%d$") then
                local SliderContainer = a1_2:FindFirstChild("SliderContainer")

                if SliderContainer then
                    a1:set(SliderContainer, "Visible", false)
                end

                local opened = a1_2:FindFirstChild("opened")
                local colors = opened and opened:FindFirstChild("colors")

                if colors then
                    a1:set(colors, "Visible", false)
                end
            end
        end
    )

    local loadout = sel:FindFirstChild("loadout")

    if loadout then
        a1:set(loadout, "LayoutOrder", 9)
    end

    local u32 = a1:make(
        "Frame",
        {
            Name = "SkinOptions",
            BackgroundTransparency = 0.1,
            BorderSizePixel = 0,
            LayoutOrder = 6,
            Visible = false,
            BackgroundColor3 = u45,
            Size = UDim2.new(0.5, 0, 0, 0),
            Parent = sel,
        }
    )
    a1:make(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, 5),
            PaddingRight = UDim.new(0, 5),
            PaddingTop = UDim.new(0, 5),
            PaddingBottom = UDim.new(0, 5),
            Parent = u32,
        }
    )

    a1:make(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 5),
            Parent = u32,
        }
    )

    local function label(a1_2, a2) -- Line: 170; upvalues: a1 (val), Theme (upval)
        return a1:make(
            "TextLabel",
            {
                Name = "label",
                BackgroundTransparency = 1,
                Text = a2,
                FontFace = Theme.bold,
                TextColor3 = Theme.text2,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Size = UDim2.fromScale(0, 1),
                Parent = a1_2,
            }
        )
    end

    local function button(a1_2, a2, a3) -- Line: 184; upvalues: a1 (val), Theme (upval), Spawn (upval)
        local v1 = a1:make(
            "TextButton",
            {
                AutoButtonColor = false,
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                Name = a2,
                Text = a3,
                FontFace = Theme.bold,
                TextColor3 = Theme.text,
                BackgroundColor3 = Theme.tile,
                Parent = a1_2,
            }
        )
        Spawn.tile(a1, v1)

        return v1
    end

    local u70 = a1:make(
        "Frame",
        {Name = "ammo", BackgroundTransparency = 1, LayoutOrder = 1, Parent = u32}
    )
    local u74 = label(u70, "Ammo")
    local u79 = button(u70, "subtract", "-")
    local u84 = button(u70, "add", "+")
    u84.AnchorPoint = Vector2.new(1, 0)
    u84.Position = UDim2.fromScale(1, 0)
    local u99 = a1:make(
        "Frame",
        {
            Name = "bar",
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            Active = true,
            BackgroundColor3 = u50,
            Parent = u70,
        }
    )
    local u114 = a1:make(
        "TextLabel",
        {
            Name = "value",
            BackgroundTransparency = 1,
            TextStrokeTransparency = 0.7,
            FontFace = Theme.bold,
            TextColor3 = Theme.text,
            TextStrokeColor3 = Theme.black,
            Size = UDim2.fromScale(1, 1),
            Parent = u99,
        }
    )
    local v3 = {Name = "fill", BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 2}
    local THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
    local Value = THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value
        or Theme.second
    v3.BackgroundColor3 = Value
    v3.Size = UDim2.fromScale(1, 1)
    v3.Parent = u99
    local u144 = a1:make("Frame", v3)

    u144:SetAttribute("tone", "keep")

    local u161 = a1:make(
        "TextLabel",
        {
            Name = "ink",
            BackgroundTransparency = 1,
            FontFace = Theme.bold,
            TextColor3 = u55,
            Size = UDim2.fromScale(1, 1),
            Parent = u144,
        }
    )
    u161:SetAttribute("tone", "keep")

    _, v3 = a1:recess(u99)

    if v3 then
        v3.ZIndex = 3
    end

    local u181 = a1:make(
        "Frame",
        {Name = "colour", BackgroundTransparency = 1, LayoutOrder = 2, Parent = u32}
    )
    local u189 = label(u181, "Colour")
    local u199 = a1:make(
        "Frame",
        {
            Name = "swatches",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Parent = u181,
        }
    )

    a1:make(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 5),
            Parent = u199,
        }
    )

    local u226 = a1:make(
        "TextButton",
        {
            Name = "customise",
            Text = "Customise",
            AutoButtonColor = false,
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            Visible = false,
            FontFace = Theme.bold,
            TextColor3 = Theme.text,
            BackgroundColor3 = Theme.tile,
            AnchorPoint = Vector2.new(1, 0),
            Parent = u181,
        }
    )
    Spawn.tile(a1, u226)

    a1:connect(
        u226.Activated,
        function() -- Line: 288
            local v1
            local customiseroom = shared.customiseroom

            if type(customiseroom) ~= "table" then
                v1 = nil
            elseif type(customiseroom.open) == "function" then
                local success, err = pcall(customiseroom.available)
                v1 = success and err and customiseroom or nil
            else
                v1 = nil
            end

            if v1 then
                v1.open()
            end
        end
    )

    local u237 = {}
    local u238 = false

    local function outline(a1_2) -- Line: 298; upvalues: a1 (val), Theme (upval)
        a1_2:SetAttribute("tone", "keep")

        local u14 = a1:make(
            "UIStroke",
            {
                Name = "SkinOutline",
                Transparency = 0.55,
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Color = Theme.black,
                Parent = a1_2,
            }
        )
        u14:SetAttribute("tone", "keep")

        pcall(function() -- Line: 309; upvalues: u14 (val)
            u14.BorderStrokePosition = Enum.BorderStrokePosition.Inner
            u14.LineJoinMode = Enum.LineJoinMode.Miter
        end)

        return u14
    end

    local function mark(a1, a2) -- Line: 316; upvalues: ReplicatedStorage (upval), Theme (upval)
        local Value

        if not a2 then
            Value = Theme.black
        else
            local THEME = ReplicatedStorage:FindFirstChild("THEME")
            Value = THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
                or Theme.black
        end

        a1.Color = Value
        a1.Thickness = if not a2 then 1 else 2
        a1.Transparency = if not a2 then 0.55 else 0
    end

    local function swatch(a1_2) -- Line: 322; upvalues: u237 (val), a1 (val), u199 (val), outline (val), u238 (ref)
        local v1 = u237[a1_2]

        if v1 then
            return v1
        end

        local v2 = a1:make(
            "ImageButton",
            {
                AutoButtonColor = false,
                BorderSizePixel = 0,
                BackgroundTransparency = 0,
                Name = "swatch" .. a1_2,
                ScaleType = Enum.ScaleType.Crop,
                LayoutOrder = a1_2,
                Parent = u199,
            }
        )
        local u18 = {button = v2, ring = outline(v2)}

        a1:connect(
            v2.Activated,
            function() -- Line: 337; upvalues: u18 (ref), u238 (upval)
                local u9
                local slotoptions = shared.slotoptions

                if type(slotoptions) ~= "table" or type(slotoptions.ammo) ~= "function" then
                    u9 = nil
                else
                    u9 = slotoptions

                    if not u9 then
                        u9 = nil
                    end
                end

                if u9 and u18.name and not u238 then
                    u238 = true
                    task.spawn(function() -- Line: 343; upvalues: u9 (val), u18 (upval), u238 (upval)
                        pcall(u9.setcolour, u18.name)

                        u238 = false
                    end)
                end
            end
        )

        u237[a1_2] = u18

        return u18
    end

    local u242 = {rowh = 0, ammo = false, colour = false, custom = false}

    local function paintAmmo()
        -- Line: 354
        -- upvalues: u242 (val), ReplicatedStorage (upval), Theme (upval), u144 (val), u161 (val), u55 (upval)
        -- upvalues: u114 (val)
        local value = u242.value
        local total = u242.total

        if value and total then
            local v1 = math.clamp(total > 0 and value / total or 0, 0, 1)
            local THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
            local Value = THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value
                or Theme.second
            u144.Size = UDim2.fromScale(v1, 1)
            u144.BackgroundColor3 = Value
            u161.Size = UDim2.fromScale(v1 > 0 and 1 / v1 or 1, 1)
            u161.TextColor3 = 0.5 < 0.299 * Value.R + 0.587 * Value.G + 0.114 * Value.B
                and u55
                or Theme.text
            u114.Text = tostring(value)
            u161.Text = u114.Text
        end
    end

    local function setLocal(a1) -- Line: 369; upvalues: u242 (val), paintAmmo (val)
        local slotoptions = shared.slotoptions
        local v1 = type(slotoptions) == "table"
            and not (type(slotoptions.ammo) ~= "function") and slotoptions
            or nil

        if v1 and u242.total then
            local v2 = math.clamp(math.floor(a1 + 0.5), 1, u242.total)

            if v2 == u242.value then
                return
            end

            u242.value = v2
            paintAmmo()
            pcall(v1.setammo, v2, false)
        end
    end

    local function send() -- Line: 383; upvalues: u242 (val)
        local slotoptions = shared.slotoptions
        local v1 = type(slotoptions) == "table"
            and not (type(slotoptions.ammo) ~= "function") and slotoptions
            or nil

        if v1 and u242.value then
            pcall(v1.setammo, u242.value, true)
        end
    end

    local function layout()
        -- Line: 390
        -- upvalues: u40 (upval), sel (val), u242 (val), Dock (upval), Skin (upval), u32 (val), u70 (val), u181 (val)
        -- upvalues: u74 (val), TextService (upval), u189 (val), u237 (val), u226 (val), u114 (val), u161 (val)
        -- upvalues: u79 (val), u84 (val), u99 (val), u199 (val)
        local u492, v1, v2
        local v3 = u40.rowHeight(sel)
        u242.rowh = v3
        local v4 = Dock.compact(sel)
        local v5 = Dock.span(sel)
        local v6 = Skin.scaleOf(u32)
        local v7 = math.max(10, (math.floor(v3 * 0.42 + 0.5)))
        u70.Visible = u242.ammo
        u181.Visible = u242.colour
        local u483 = math.max(0, sel.AbsoluteSize.X * v5 / v6 - 10)
        local Text = u74.Text
        local success, err = pcall(TextService.GetTextSize, TextService, Text, v7, Enum.Font.GothamBold, (Vector2.new(1000, 1000)))
        local X_2 = success and err.X or #Text * v7 * 0.6
        local Text_2 = u189.Text
        local success_2, err_2 = pcall(TextService.GetTextSize, TextService, Text_2, v7, Enum.Font.GothamBold, (Vector2.new(1000, 1000)))
        v6 = math.min(math.ceil((math.max(X_2, success_2 and err_2.X or #Text_2 * v7 * 0.6))) + 10, (math.floor(u483 * 0.3 + 0.5)))
        local u486 = 0
        local v8 = u237

        for i, j in v8 do
            if j.name then
                u486 = u486 + 1
            end
        end

        if not u242.custom then
            v8 = 0
        else
            local Text_3 = u226.Text
            local success_3, err_3 = pcall(TextService.GetTextSize, TextService, Text_3, v7, Enum.Font.GothamBold, (Vector2.new(1000, 1000)))
            local X_4 = success_3 and err_3.X or #Text_3 * v7 * 0.6
            v8 = math.ceil(X_4) + 24 or 0
        end

        if not u242.custom then
            u492 = 0
        else
            u492 = v8 + 5

            if not u492 then
                u492 = 0
            end
        end

        local function fits(a1) -- Line: 409; upvalues: u483 (val), u492 (val), u486 (ref)
            return (math.floor((u483 - a1 - u492 - (u486 - 1) * 5) / (math.max(u486, 1))))
        end

        local v9 = true

        if not (u483 - (v6 + v3 * 2 + 10) < v3 * 2) then
            v9 = false

            if u486 > 0 then
                v9 = (math.floor((u483 - v6 - u492 - (u486 - 1) * 5) / (math.max(u486, 1))))
                    < v3 * 0.75
            end
        end

        local v10 = v9 and not v4
        local v11 = v9 and v4
        v9 = v10 and v7 + 5 or 0
        local v12 = 0
        local v13 = 0

        for k, n in {u70, u181} do
            v1 = v9 + v3
            n.Size = UDim2.new(1, 0, 0, v1)

            if n.Visible then
                v12 = v12 + 1
                v13 = v13 + v1
            end
        end

        local v14 = {u74, u189}
        local v15 = nil
        local v16 = nil

        for m, i5 in v14, v15, v16 do
            i5.Visible = not v11
            i5.TextSize = v7
            v1 = v10 and UDim2.new(1, 0, 0, v7) or UDim2.new(0, v6, 0, v3)
            i5.Size = v1
        end

        u226.Visible = u242.custom
        u226.TextSize = v7
        u226.Position = UDim2.new(1, 0, 0, v9)
        u226.Size = UDim2.fromOffset(v8, v3)
        u114.TextSize = math.max(10, (math.floor(v3 * 0.45 + 0.5)))
        u161.TextSize = u114.TextSize

        for i6, i7 in {u79, u84} do
            i7.Size = UDim2.fromOffset(v3, v3)
            v2 = math.floor(v3 * 0.6 + 0.5)
            i7.TextSize = math.max(12, v2)
        end

        u79.Position = UDim2.fromOffset(if v11 then 0 else if not v10 then v6 else 0, v9)
        u84.Position = UDim2.new(1, 0, 0, v9)
        u99.Position = UDim2.fromOffset(v4 + v3 + 5, v9)
        u99.Size = UDim2.new(1, -(v4 + v3 * 2 + 10), 0, v3)
        u199.Position = UDim2.fromOffset(v4, v9)
        u199.Size = UDim2.new(1, -(v4 + u492), 0, v3)
        v11 = u486 > 0
            and math.max(16, (math.min(v3, (math.floor((u483 - v4 - u492 - (u486 - 1) * 5) / (math.max(u486, 1)))))))
            or v3

        for i8, i9 in u237 do
            i9.button.Size = UDim2.fromOffset(v11, v11)
        end

        u32.Size = UDim2.new(v5, 0, 0, v12 > 0 and v13 + 10 + (v12 - 1) * 5 or 0)
        u32.Visible = v12 > 0
    end

    local function render()
        -- Line: 456
        -- upvalues: u32 (val), u242 (val), paintAmmo (val), swatch (val), Theme (upval), ReplicatedStorage (upval)
        -- upvalues: u237 (val), sel (val), layout (val)
        local Value, button, colour_2, ring, v1, v2, v3, v4
        local slotoptions = shared.slotoptions
        local v5 = type(slotoptions) == "table"
            and not (type(slotoptions.ammo) ~= "function") and slotoptions
            or nil

        if not v5 then
            u32.Visible = false
            return
        end

        local success, err, v6 = pcall(v5.ammo)

        if not success then
            err = nil
            v6 = nil
        end

        u242.ammo = err ~= nil
        u242.total = v6

        if not u242.hold and not u242.drag then
            u242.value = err
        end

        paintAmmo()

        local success_2, err_2 = pcall(v5.colours)
        v6 = {}
        local v7 = success_2 and not (type(err_2) ~= "table") and err_2 or {}
        local v8 = nil

        for i, j in v7, nil, v8 do
            if j.name ~= "camo" then
                table.insert(v6, j)
            end
        end

        u242.colour = #v6 > 0
        local colour = u242.colour

        if colour then
            local customiseroom = shared.customiseroom

            if type(customiseroom) ~= "table" then
                v8 = nil
            elseif type(customiseroom.open) == "function" then
                local success_3, err_3 = pcall(customiseroom.available)
                v8 = success_3 and err_3 and customiseroom or nil
            else
                v8 = nil
            end

            colour = v8 ~= nil
        end

        u242.custom = colour
        local v9 = nil
        v8 = nil

        for k, n in v6, v9, v8 do
            v3 = swatch(k)
            v3.name = n.name
            v3.button.Visible = true
            v3.button.Image = ""
            v3.button.ImageTransparency = 0
            button = v3.button
            colour_2 = n.colour or Theme.tile
            button.BackgroundColor3 = colour_2
            ring = v3.ring

            if not (n.selected == true) then
                Value = Theme.black
            else
                v2 = ReplicatedStorage:FindFirstChild("THEME")
                Value = v2 and v2:IsA("Color3Value") and v2.Value or Theme.accent
                    or Theme.black
            end

            ring.Color = Value
            ring.Thickness = if not v1 then 1 else 2
            ring.Transparency = if not v1 then 0.55 else 0
        end

        v8 = #v6 + 1
        v7 = #u237

        for m = v8, v7 do
            u237[m].button.Visible = false
            v4 = u237[m]
            v4.name = nil
        end

        v6 = sel:FindFirstChild("camo")

        if v6 and v6:IsA("GuiObject") and v6.Visible and v5.closecamo then
            task.defer(pcall, v5.closecamo)
        end

        layout()
    end

    local function step(a1) -- Line: 501; upvalues: u242 (val), setLocal (val)
        if u242.value then
            setLocal(u242.value + a1)
        end
    end

    for i, j in {{u79, -1}, {u84, 1}} do
        v1 = j[1]
        local u411 = j[2]

        a1:connect(
            v1.InputBegan,
            function(a1) -- Line: 509; upvalues: u411 (val), u242 (val), setLocal (val)
                local UserInputType = a1.UserInputType
                local v1 = true

                if UserInputType ~= Enum.UserInputType.MouseButton1 then
                    v1 = UserInputType == Enum.UserInputType.Touch
                end

                if not v1 then
                    return
                end

                if u242.value then
                    setLocal(u242.value + u411)
                end

                u242.hold = {dir = u411, input = a1, at = os.clock() + 0.35}
            end
        )

        a1:connect(
            v1.Activated,
            function(a1, a2) -- Line: 516; upvalues: u242 (val), u411 (val), setLocal (val)
                if u242.hold == nil
                    and a1
                    and a1.UserInputType ~= Enum.UserInputType.MouseButton1
                    and a1.UserInputType ~= Enum.UserInputType.Touch then
                    if u242.value then
                        setLocal(u242.value + u411)
                    end

                    local slotoptions = shared.slotoptions
                    local v1 = type(slotoptions) == "table"
                        and not (type(slotoptions.ammo) ~= "function") and slotoptions
                        or nil

                    if v1 and u242.value then
                        pcall(v1.setammo, u242.value, true)
                    end
                end
            end
        )
    end

    local function dragTo(a1) -- Line: 524; upvalues: u242 (val), u99 (val), setLocal (val)
        if not u242.total then
            return
        end

        local X = u99.AbsoluteSize.X

        if X <= 0 then
            return
        end

        setLocal((math.max(1, (math.clamp((a1 - u99.AbsolutePosition.X) / X, 0, 1)) * u242.total)))
    end

    a1:connect(
        u99.InputBegan,
        function(a1) -- Line: 536; upvalues: u242 (val), u99 (val), setLocal (val)
            local UserInputType = a1.UserInputType
            local v1 = true

            if UserInputType ~= Enum.UserInputType.MouseButton1 then
                v1 = UserInputType == Enum.UserInputType.Touch
            end

            if not v1 then
                return
            end

            u242.drag = a1
            local X = a1.Position.X

            if not u242.total then
                return
            end

            local X_2 = u99.AbsoluteSize.X

            if X_2 <= 0 then
                return
            end

            setLocal((math.max(1, (math.clamp((X - u99.AbsolutePosition.X) / X_2, 0, 1)) * u242.total)))
        end
    )

    a1:connect(
        UserInputService.InputChanged,
        function(a1) -- Line: 544; upvalues: u242 (val), u99 (val), setLocal (val)
            local drag = u242.drag

            if not drag then
                return
            end

            if a1.UserInputType == Enum.UserInputType.MouseMovement
                and drag.UserInputType == Enum.UserInputType.MouseButton1 then
                local X = a1.Position.X

                if not u242.total then
                    return
                end

                local X_2 = u99.AbsoluteSize.X

                if X_2 <= 0 then
                    return
                end

                setLocal((math.max(1, (math.clamp((X - u99.AbsolutePosition.X) / X_2, 0, 1)) * u242.total)))

                return
            end

            if a1 == drag then
                local X_3 = a1.Position.X

                if not u242.total then
                    return
                end

                local X_4 = u99.AbsoluteSize.X

                if X_4 <= 0 then
                    return
                end

                setLocal((math.max(1, (math.clamp((X_3 - u99.AbsolutePosition.X) / X_4, 0, 1)) * u242.total)))
            end
        end
    )

    a1:connect(
        UserInputService.InputEnded,
        function(a1) -- Line: 556; upvalues: u242 (val)
            local v1

            if u242.drag then
                if a1 == u242.drag
                    or a1.UserInputType == Enum.UserInputType.MouseButton1
                        and u242.drag.UserInputType == Enum.UserInputType.MouseButton1 then
                    u242.drag = nil
                    local slotoptions = shared.slotoptions
                    v1 = type(slotoptions) == "table"
                        and not (type(slotoptions.ammo) ~= "function") and slotoptions
                        or nil

                    if v1 and u242.value then
                        pcall(v1.setammo, u242.value, true)
                    end
                end
            end

            if u242.hold then
                if a1 == u242.hold.input
                    or a1.UserInputType == Enum.UserInputType.MouseButton1
                        and u242.hold.input.UserInputType
                            == Enum.UserInputType.MouseButton1 then
                    u242.hold = nil
                    local slotoptions_2 = shared.slotoptions
                    v1 = type(slotoptions_2) == "table"
                        and not (type(slotoptions_2.ammo) ~= "function") and slotoptions_2
                        or nil

                    if v1 and u242.value then
                        pcall(v1.setammo, u242.value, true)
                    end
                end
            end
        end
    )

    a1:connect(
        RunService.Heartbeat,
        function() -- Line: 567; upvalues: u242 (val), setLocal (val)
            local hold = u242.hold

            if hold and hold.at <= (os.clock()) then
                hold.at = os.clock() + 0.06
                local dir = hold.dir

                if u242.value then
                    setLocal(u242.value + dir)
                end
            end
        end
    )

    local u314 = false

    local function queue() -- Line: 576; upvalues: u314 (ref), a1 (val), render (val)
        if u314 then
            return
        end

        u314 = true
        task.defer(function() -- Line: 581; upvalues: u314 (upval), a1 (upval), render (upval)
            u314 = false

            if a1.on then
                render()
            end
        end)
    end

    local slotoptions = shared.slotoptions

    if type(slotoptions) ~= "table" or type(slotoptions.ammo) ~= "function" then
        u326 = nil
    else
        u326 = slotoptions

        if not u326 then
            u326 = nil
        end
    end

    if u326 and u326.changed then
        a1:connect(u326.changed, queue)
    end

    a1:connect(sel:GetPropertyChangedSignal("AbsoluteSize"), queue)

    local function fitState() -- Line: 594; upvalues: sections (upval), spawn (val), Dock (upval), sel (val)
        local v1
        _, v1 = sections()
        local v2 = spawn:FindFirstChild("bottom")

        return table.concat(
            {
                tostring((Dock.compact(sel))),
                tostring((Dock.column(sel))),
                tostring(v1),
                math.floor((Dock.slotsBottom(sel)) + 0.5),
                v2 and math.floor(v2.AbsolutePosition.Y + 0.5) or 0,
            },
            "|"
        )
    end

    local u359 = (fitState())
    local u360 = 0

    a1:connect(
        RunService.Heartbeat,
        function(a1_2)
            -- Line: 606
            -- upvalues: u360 (ref), spawn (val), fitState (val), u359 (ref), u314 (ref), a1 (val), render (val)
            u360 = u360 + a1_2

            if not (u360 < 0.25) and spawn.Enabled then
                u360 = 0
                local v1 = fitState()

                if v1 ~= u359 then
                    u359 = v1

                    if u314 then
                        return
                    end

                    u314 = true
                    task.defer(function() -- Line: 581; upvalues: u314 (upval), a1 (upval), render (upval)
                        u314 = false

                        if a1.on then
                            render()
                        end
                    end)
                end
            end
        end
    )

    for k, n in {"THEME", "THEME_ALT"} do
        v2 = ReplicatedStorage:FindFirstChild(n)

        if v2 and v2:IsA("Color3Value") then
            a1:connect(v2.Changed, queue)
        end
    end

    task.spawn(function() -- Line: 624; upvalues: a1 (val), u326 (val), queue (val), u314 (ref), render (val)
        local customiseroom, err, slotoptions, success, v1

        while a1.on do
            slotoptions = shared.slotoptions

            if type(slotoptions) == "table"
                    and not (type(slotoptions.ammo) ~= "function") and slotoptions
                or nil then
                break
            end

            task.wait(0.5)
        end

        local slotoptions_2 = shared.slotoptions
        local v2 = type(slotoptions_2) == "table"
            and not (type(slotoptions_2.ammo) ~= "function") and slotoptions_2
            or nil

        if a1.on and v2 and v2.changed and not u326 then
            a1:connect(v2.changed, queue)
        end

        if not u314 then
            u314 = true
            task.defer(function() -- Line: 581; upvalues: u314 (upval), a1 (upval), render (upval)
                u314 = false

                if a1.on then
                    render()
                end
            end)
        end

        v2 = 0

        while a1.on do
            customiseroom = shared.customiseroom

            if type(customiseroom) ~= "table" then
                v1 = nil
            elseif type(customiseroom.open) == "function" then
                success, err = pcall(customiseroom.available)
                v1 = success and err and customiseroom or nil
            else
                v1 = nil
            end

            if v1 or not (v2 < 30) then
                break
            end

            v2 = v2 + 0.5
            task.wait(0.5)
        end

        if u314 then
            return
        end

        u314 = true
        task.defer(function() -- Line: 581; upvalues: u314 (upval), a1 (upval), render (upval)
            u314 = false

            if a1.on then
                render()
            end
        end)
    end)

    render()
end

return u40