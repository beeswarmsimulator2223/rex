-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.SlotTransfer.Overlay
-- Decompile time: 62.16 ms

local CollectionService = game:GetService("CollectionService")
local TweenService = game:GetService("TweenService")
local Cards = require(script.Parent.Cards)
local u15 = {}
u15.__index = u15
local u20 = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local u21 = {"A", "B", "C", "D", "E", "F"}
local u46 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.3, 0.08),
    NumberSequenceKeypoint.new(0.7, 0.08),
    (NumberSequenceKeypoint.new(1, 1)),
})
local u51 = Color3.fromRGB(52, 52, 52)
local u56 = Color3.fromRGB(208, 218, 255)

local function round(a1) -- Line: 30
    return (math.floor(a1 + 0.5))
end

local function make(a1, a2) -- Line: 34
    local v1 = Instance.new(a1)
    local Parent = a2.Parent
    a2.Parent = nil

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = Parent

    return v1
end

local function focus(a1) -- Line: 45
    a1:SetAttribute("tone", "keep")
    return a1
end

local function ring(a1, a2) -- Line: 50
    local UIStroke = Instance.new("UIStroke")
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Color = a2
    UIStroke.Thickness = 2

    pcall(function() -- Line: 55; upvalues: UIStroke (val)
        UIStroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    end)

    UIStroke.Parent = a1

    return UIStroke
end

local function shadow(a1, a2) -- Line: 63
    pcall(function() -- Line: 64; upvalues: a2 (val), a1 (val)
        local UIShadow = Instance.new("UIShadow")
        UIShadow.Color = a2.black
        UIShadow.Transparency = a2.shadowTransparency
        UIShadow.BlurRadius = a2.shadowBlur
        UIShadow.Offset = UDim2.fromOffset(0, 2)
        UIShadow.Spread = UDim2.new()
        UIShadow.Parent = a1
    end)
end

local function text(a1, a2, a3) -- Line: 75
    a2.FontFace = a3.bold
    a2.TextScaled = true
    a2.TextWrapped = false
    a2.TextStrokeTransparency = 1
    a2.BorderSizePixel = 0
    local v1 = Instance.new(a1)
    local Parent = a2.Parent
    a2.Parent = nil

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = Parent
    local v2 = {MinTextSize = 1, MaxTextSize = 14, Parent = v1}
    local v3 = Instance.new("UITextSizeConstraint")
    local Parent_2 = v2.Parent
    v2.Parent = nil

    for k, n in v2 do
        v3[k] = n
    end

    v3.Parent = Parent_2

    return v1, v3
end

local function box(a1, a2, a3, a4, a5) -- Line: 86
    a1.Position = UDim2.fromOffset(math.floor(a2 + 0.5), (math.floor(a3 + 0.5)))
    a1.Size = UDim2.fromOffset(math.max(0, (math.floor(a4 + 0.5))), (math.max(0, (math.floor(a5 + 0.5)))))
end

local function overlaps(a1, a2) -- Line: 91
    local v1 = false

    if a1.x < a2.x + a2.w then
        v1 = false

        if a2.x < a1.x + a1.w then
            v1 = false

            if a1.y < a2.y + a2.h then
                v1 = a2.y < a1.y + a1.h
            end
        end
    end

    return v1
end

local function trim(a1, a2) -- Line: 95
    local content = a1.content
    local v1 = false

    if a1.x < a2.x + a2.w then
        v1 = false

        if a2.x < a1.x + a1.w then
            v1 = false

            if a1.y < a2.y + a2.h then
                v1 = a2.y < a1.y + a1.h
            end
        end
    end

    if v1 then
        v1 = false

        if content.x < a2.x + a2.w then
            v1 = false

            if a2.x < content.x + content.w then
                v1 = false

                if content.y < a2.y + a2.h then
                    v1 = a2.y < content.y + content.h
                end
            end
        end

        if not v1 then
            v1 = a2.y + a2.h

            if v1 <= content.y then
                v1 = a2.y + a2.h - a1.y
                a1.y = a1.y + v1
                a1.h = a1.h - v1

                return
            end

            v1 = a2.x + a2.w

            if v1 <= content.x then
                v1 = a2.x + a2.w - a1.x
                a1.x = a1.x + v1
                a1.w = a1.w - v1

                return
            end

            local x = a2.x

            if content.x + content.w <= x then
                a1.w = a2.x - a1.x
            end
        end
    end
end

local function complement(a1, a2, a3) -- Line: 113
    local v1, v2, v3, v4, v5, v6
    local v7 = {0, a1}
    local v8 = {0, a2}

    for i, j in a3 do
        table.insert(v7, j.x)
        table.insert(v7, j.x + j.w)
        table.insert(v8, j.y)
        table.insert(v8, j.y + j.h)
    end

    local function uniq(a1, a2) -- Line: 121
        local v1
        table.sort(a1)

        local v2 = {}
        local v3 = nil
        local v4 = nil

        for i, j in a1, v3, v4 do
            v1 = math.clamp(math.floor(j + 0.5), 0, a2)

            if #v2 == 0 or v2[#v2] < v1 then
                table.insert(v2, v1)
            end
        end

        return v2
    end

    v7 = uniq(v7, a1)
    v8 = uniq(v8, a2)

    local function cut(a1, a2) -- Line: 133; upvalues: a3 (val)
        for i, j in a3 do
            if j.x < a1
                and a1 < j.x + j.w
                and j.y < a2
                and a2 < j.y + j.h then
                return true
            end
        end

        return false
    end

    local v9 = {}
    local v10 = #v8 - 1

    for k = 1, v10 do
        v1 = v8[k]
        v2 = v8[k + 1]
        v3 = nil
        v4 = #v7 - 1

        for n = 1, v4 do
            v5 = v7[n]
            v6 = v7[n + 1]

            if cut((v5 + v6) / 2, (v1 + v2) / 2) then
                v3 = nil
            elseif not v3 then
                table.insert(
                    v9,
                    {x = v5, y = v1, w = v6 - v5, h = v2 - v1}
                )
            else
                v3.w = v6 - v3.x
            end
        end
    end

    local v11 = {}
    local v12 = nil
    local v13 = nil

    for m, i5 in v9, v12, v13 do
        v8 = false

        for i6, i7 in v11 do
            if i7.x == i5.x
                and i7.w == i5.w
                and i7.y + i7.h == i5.y then
                i7.h = i7.h + i5.h
                v8 = true
                break
            end
        end

        if not v8 then
            table.insert(v11, i5)
        end
    end

    return v11
end

function u15.new(a1, a2) -- Line: 174; upvalues: u15 (val), CollectionService (val), u21 (val), text (val), u46 (val)
    local Parent_14, Parent_3, Parent_4, v1
    local u589 = setmetatable(
        {},
        u15
    )
    u589.theme = a2
    u589.handlers = {}
    u589.cards = {}
    u589.dims = {}
    u589.phase = nil
    local v2 = {
        Name = "SlotTransfer",
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        DisplayOrder = 280,
        Enabled = true,
        ScreenInsets = Enum.ScreenInsets.None,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        Parent = a1,
    }
    local v3 = Instance.new("ScreenGui")
    local Parent = v2.Parent
    v2.Parent = nil

    for i, j in v2 do
        v3[i] = j
    end

    v3.Parent = Parent
    CollectionService:AddTag(v3, "main_ui")

    u589.screen = v3
    local v4 = {
        Name = "Block",
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 1,
        Selectable = false,
        Visible = false,
        Size = UDim2.fromScale(1, 1),
        Parent = v3,
    }
    v2 = Instance.new("TextButton")
    local Parent_2 = v4.Parent
    v4.Parent = nil
    local v5 = v4
    local v6 = nil
    local v7 = nil

    for k, n in v5, v6, v7 do
        v2[k] = n
    end

    v2.Parent = Parent_2
    u589.block = v2
    u589.slots = {}

    for m = 1, 5 do
        v6 = {
            BackgroundTransparency = 0.5,
            BorderSizePixel = 0,
            ZIndex = 3,
            Visible = false,
            Name = "Veil" .. m,
            BackgroundColor3 = a2.black,
            Parent = v3,
        }
        v5 = Instance.new("Frame")
        Parent_3 = v6.Parent
        v6.Parent = nil

        for i5, i6 in v6 do
            v5[i5] = i6
        end

        v5.Parent = Parent_3
        v5:SetAttribute("tone", "keep")

        v7 = {
            Text = "",
            AutoButtonColor = false,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 4,
            Selectable = false,
            Visible = false,
            Name = "Slot" .. m,
            Parent = v3,
        }
        v6 = Instance.new("TextButton")
        Parent_4 = v7.Parent
        v7.Parent = nil

        for i7, i8 in v7 do
            v6[i7] = i8
        end

        v6.Parent = Parent_4
        v6.Activated:Connect(function() -- Line: 230; upvalues: u589 (val), m (val)
            u589:fire("slot", m)
        end)

        v6.MouseEnter:Connect(function() -- Line: 233; upvalues: u589 (val), m (val)
            u589:fire("hoverSlot", m)
        end)

        v6.MouseLeave:Connect(function() -- Line: 236; upvalues: u589 (val), m (val)
            u589:fire("leaveSlot", m)
        end)

        u589.slots[m] = {veil = v5, hit = v6}
    end

    u589.letters = {}
    v4 = nil
    local v8 = nil

    for i9, i10 in u21, v4, v8 do
        v1 = {
            Text = "",
            AutoButtonColor = false,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 4,
            Selectable = false,
            Visible = false,
            Name = "Letter" .. i10,
            Parent = v3,
        }
        v7 = Instance.new("TextButton")
        Parent_14 = v1.Parent
        v1.Parent = nil

        for i11, i12 in v1 do
            v7[i11] = i12
        end

        v7.Parent = Parent_14
        v7.Activated:Connect(function() -- Line: 255; upvalues: u589 (val), i10 (val)
            u589:fire("letter", i10)
        end)

        u589.letters[i10] = v7
    end

    v4 = {
        Name = "SourceRing",
        BackgroundTransparency = 1,
        ZIndex = 5,
        Visible = false,
        Parent = v3,
    }
    v2 = Instance.new("Frame")
    local Parent_5 = v4.Parent
    v4.Parent = nil

    for i13, i14 in v4 do
        v2[i13] = i14
    end

    v2.Parent = Parent_5
    u589.sourceRing = v2
    local sourceRing = u589.sourceRing
    local accent = a2.accent
    local UIStroke = Instance.new("UIStroke")
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Color = accent
    UIStroke.Thickness = 2

    pcall(function() -- Line: 55; upvalues: UIStroke (val)
        UIStroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    end)

    UIStroke.Parent = sourceRing
    v4 = {
        Name = "TargetRing",
        BackgroundTransparency = 1,
        ZIndex = 5,
        Visible = false,
        Parent = v3,
    }
    v2 = Instance.new("Frame")
    local Parent_6 = v4.Parent
    v4.Parent = nil

    for i15, i16 in v4 do
        v2[i15] = i16
    end

    v2.Parent = Parent_6
    u589.targetRing = v2
    local targetRing = u589.targetRing
    local accent_2 = a2.accent
    local UIStroke_2 = Instance.new("UIStroke")
    UIStroke_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke_2.Color = accent_2
    UIStroke_2.Thickness = 2

    pcall(function() -- Line: 55; upvalues: UIStroke_2 (val)
        UIStroke_2.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        UIStroke_2.LineJoinMode = Enum.LineJoinMode.Miter
    end)

    UIStroke_2.Parent = targetRing
    v4 = {
        Name = "LetterRing",
        BackgroundTransparency = 1,
        ZIndex = 5,
        Visible = false,
        Parent = v3,
    }
    v2 = Instance.new("Frame")
    local Parent_7 = v4.Parent
    v4.Parent = nil

    for i17, i18 in v4 do
        v2[i17] = i18
    end

    v2.Parent = Parent_7
    u589.letterRing = v2
    local letterRing = u589.letterRing
    local accent_3 = a2.accent
    local UIStroke_3 = Instance.new("UIStroke")
    UIStroke_3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke_3.Color = accent_3
    UIStroke_3.Thickness = 2

    pcall(function() -- Line: 55; upvalues: UIStroke_3 (val)
        UIStroke_3.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        UIStroke_3.LineJoinMode = Enum.LineJoinMode.Miter
    end)

    UIStroke_3.Parent = letterRing
    v4 = {
        Name = "Bar",
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 6,
        Visible = false,
        BackgroundColor3 = a2.base,
        Parent = v3,
    }
    v2 = Instance.new("Frame")
    local Parent_8 = v4.Parent
    v4.Parent = nil

    for i19, i20 in v4 do
        v2[i19] = i20
    end

    v2.Parent = Parent_8
    u589.bar = v2
    v2 = {Name = "Sheen", Color = a2.sheen, Rotation = a2.sheenAngle, Parent = u589.bar}
    local UIGradient = Instance.new("UIGradient")
    local Parent_9 = v2.Parent
    v2.Parent = nil
    v7 = nil

    for i21, i22 in v2, nil, v7 do
        UIGradient[i21] = i22
    end

    UIGradient.Parent = Parent_9
    local bar = u589.bar

    pcall(function() -- Line: 64; upvalues: a2 (val), bar (val)
        local UIShadow = Instance.new("UIShadow")
        UIShadow.Color = a2.black
        UIShadow.Transparency = a2.shadowTransparency
        UIShadow.BlurRadius = a2.shadowBlur
        UIShadow.Offset = UDim2.fromOffset(0, 2)
        UIShadow.Spread = UDim2.new()
        UIShadow.Parent = bar
    end)

    u589.modes = {}
    v2 = {"copy", "swap"}
    v4 = nil
    v8 = nil

    for i23, i24 in v2, v4, v8 do
        v7, v1 = text(
            "TextButton",
            {
                AutoButtonColor = false,
                BackgroundTransparency = 1,
                ZIndex = 7,
                Selectable = false,
                Name = if i24 ~= "copy" then "Swap" else "Copy",
                Text = if i24 ~= "copy" then "Swap" else "Copy",
                BackgroundColor3 = a2.accent,
                TextColor3 = a2.text2,
                Parent = u589.bar,
            },
            a2
        )
        v7.Activated:Connect(function() -- Line: 292; upvalues: u589 (val), i24 (val)
            u589:fire("mode", i24)
        end)

        v7.MouseEnter:Connect(function() -- Line: 295; upvalues: u589 (val), i24 (val)
            u589.hoverMode = i24
            u589:fire("repaint")
        end)

        v7.MouseLeave:Connect(function() -- Line: 299; upvalues: u589 (val), i24 (val)
            if u589.hoverMode == i24 then
                u589.hoverMode = nil
            end

            u589:fire("repaint")
        end)

        u589.modes[i24] = {button = v7, cap = v1}
    end

    v4 = {
        Name = "Title",
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 6,
        Visible = false,
        BackgroundColor3 = a2.panel,
        Parent = v3,
    }
    v2 = Instance.new("Frame")
    local Parent_10 = v4.Parent
    v4.Parent = nil

    for i25, i26 in v4 do
        v2[i25] = i26
    end

    v2.Parent = Parent_10
    v2:SetAttribute("tone", "keep")

    u589.title = v2
    v2 = {Name = "Fade", Transparency = u46, Parent = u589.title}
    local UIGradient_2 = Instance.new("UIGradient")
    local Parent_11 = v2.Parent
    v2.Parent = nil

    for i27, i28 in v2 do
        UIGradient_2[i27] = i28
    end

    UIGradient_2.Parent = Parent_11
    v2, v4 = text(
        "TextLabel",
        {
            Name = "Label",
            Text = "",
            BackgroundTransparency = 1,
            ZIndex = 7,
            TextColor3 = a2.text,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Parent = u589.title,
        },
        a2
    )
    u589.titleLabel = v2
    u589.titleCap = v4
    v4 = {
        Name = "Row",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 6,
        Visible = false,
        Parent = v3,
    }
    v2 = Instance.new("Frame")
    local Parent_12 = v4.Parent
    v4.Parent = nil

    for i29, i30 in v4 do
        v2[i29] = i30
    end

    v2.Parent = Parent_12
    u589.row = v2
    v2, v4 = text(
        "TextButton",
        {
            Name = "Confirm",
            Text = "Confirm",
            AutoButtonColor = false,
            BackgroundTransparency = 0,
            ZIndex = 6,
            Selectable = false,
            Visible = false,
            BackgroundColor3 = a2.accent,
            TextColor3 = a2.ink,
            Parent = v3,
        },
        a2
    )
    u589.confirm = v2
    u589.confirmCap = v4
    local confirm = u589.confirm

    pcall(function() -- Line: 64; upvalues: a2 (val), confirm (val)
        local UIShadow = Instance.new("UIShadow")
        UIShadow.Color = a2.black
        UIShadow.Transparency = a2.shadowTransparency
        UIShadow.BlurRadius = a2.shadowBlur
        UIShadow.Offset = UDim2.fromOffset(0, 2)
        UIShadow.Spread = UDim2.new()
        UIShadow.Parent = confirm
    end)

    u589.confirm.Activated:Connect(function() -- Line: 353; upvalues: u589 (val)
        u589:fire("confirm")
    end)

    v2, v4 = text(
        "TextButton",
        {
            Name = "Nvm",
            Text = "nvm",
            AutoButtonColor = false,
            BackgroundTransparency = 0,
            ZIndex = 6,
            Selectable = false,
            Visible = false,
            BackgroundColor3 = a2.line,
            TextColor3 = a2.text,
            Parent = v3,
        },
        a2
    )
    u589.cancel = v2
    u589.cancelCap = v4
    local cancel = u589.cancel

    pcall(function() -- Line: 64; upvalues: a2 (val), cancel (val)
        local UIShadow = Instance.new("UIShadow")
        UIShadow.Color = a2.black
        UIShadow.Transparency = a2.shadowTransparency
        UIShadow.BlurRadius = a2.shadowBlur
        UIShadow.Offset = UDim2.fromOffset(0, 2)
        UIShadow.Spread = UDim2.new()
        UIShadow.Parent = cancel
    end)

    u589.cancel.Activated:Connect(function() -- Line: 370; upvalues: u589 (val)
        u589:fire("cancel")
    end)

    for i31, i32 in {{u589.confirm, "confirm"}, {u589.cancel, "cancel"}} do
        i32[1].MouseEnter:Connect(function() -- Line: 375; upvalues: u589 (val), i32 (val)
            u589.hoverButton = i32[2]
            u589:fire("repaint")
        end)

        i32[1].MouseLeave:Connect(function() -- Line: 379; upvalues: u589 (val), i32 (val)
            if u589.hoverButton == i32[2] then
                u589.hoverButton = nil
            end

            u589:fire("repaint")
        end)
    end

    v4 = {
        Name = "Ghost",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 8,
        Visible = false,
        Parent = v3,
    }
    v2 = Instance.new("Frame")
    local Parent_13 = v4.Parent
    v4.Parent = nil

    for i33, i34 in v4 do
        v2[i33] = i34
    end

    v2.Parent = Parent_13
    u589.ghost = v2

    return u589
end

function u15.on(a1, a2, a3) -- Line: 399
    a1.handlers[a2] = a3
end

function u15:fire(a2, ...) -- Line: 403
    local v1 = self.handlers[a2]

    if v1 then
        v1(...)
    end
end

function u15:setDims(a2) -- Line: 410; upvalues: box (val)
    local Parent, v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6, v7 = a2, self

    for i, j in a2, v4, v5 do
        v2 = v7.dims[i]

        if not v2 then
            v3 = {
                Name = "Dim",
                BorderSizePixel = 0,
                ZIndex = 2,
                BackgroundColor3 = v7.theme.black,
                BackgroundTransparency = v7.dimTarget or 0.15,
                Parent = v7.screen,
            }
            v2 = Instance.new("Frame")
            Parent = v3.Parent
            v3.Parent = nil

            for k, n in v3 do
                v2[k] = n
            end

            v2.Parent = Parent
            v2:SetAttribute("tone", "keep")

            v7.dims[i] = v2
        end

        v2.Visible = true
        box(v2, j.x, j.y, j.w, j.h)
    end

    v5 = #v6 + 1
    local v8 = #v7.dims

    for m = v5, v8 do
        v1 = v7.dims[m]
        v1.Visible = false
    end
end

function u15:fadeDims(a2) -- Line: 432; upvalues: TweenService (val), u20 (val)
    self.dimTarget = a2

    for i, j in self.dims do
        TweenService:Create(
            j,
            u20,
            {BackgroundTransparency = a2}
        ):Play()
    end
end

function u15.setPhase(a1, a2) -- Line: 439
    local phase = a1.phase
    a1.phase = a2
    local v1 = a2 ~= nil
    local v2 = a2 == "open"
    a1.block.Visible = v1
    a1.bar.Visible = v1
    a1.title.Visible = v2
    a1.row.Visible = v2
    a1.confirm.Visible = v2
    a1.cancel.Visible = v2
    a1.ghost.Visible = a2 == "drag"

    for i, j in a1.slots do
        j.hit.Visible = v1
    end

    for k, n in a1.letters do
        n.Visible = v2
    end

    if v1 then
        if not phase then
            a1.dimTarget = 1

            for m, i5 in a1.dims do
                i5.BackgroundTransparency = 1
            end

            a1.fadePending = true
        end

        return
    end

    a1.key = nil
    a1.hoverMode = nil
    a1.hoverButton = nil

    for i6, i7 in a1.dims do
        i7.Visible = false
    end

    for i8, i9 in a1.slots do
        i9.veil.Visible = false
    end

    a1.sourceRing.Visible = false
    a1.targetRing.Visible = false
    a1.letterRing.Visible = false

    a1:setGhost(nil)
end

function u15:setGhost(a2, a3) -- Line: 480; upvalues: box (val)
    if self.ghostCard then
        self.ghostCard:Destroy()

        self.ghostCard = nil
    end

    if not a2 then
        return
    end

    self.ghostCard = a2
    a2.Parent = self.ghost
    local ViewportFrame = a2:FindFirstChildOfClass("ViewportFrame")

    if ViewportFrame then
        ViewportFrame.ImageTransparency = 0.2
    end

    if a2:IsA("GuiObject") then
        a2.BackgroundTransparency = math.max(a2.BackgroundTransparency, 0.35)
    end

    self.ghostSize = Vector2.new(math.floor(a3.X * 0.75 + 0.5), (math.floor(a3.Y * 0.75 + 0.5)))
    box(self.ghost, 0, 0, self.ghostSize.X, self.ghostSize.Y)
end

function u15.moveGhost(a1, a2) -- Line: 501
    local ghostSize = a1.ghostSize or Vector2.zero
    a1.ghost.Position = UDim2.fromOffset(math.floor(a2.X - ghostSize.X / 2 + 0.5), (math.floor(a2.Y - ghostSize.Y - 10 + 0.5)))
end

function u15.setCards(a1, a2) -- Line: 506
    for i, j in a1.cards do
        if j.card.Parent == a1.row then
            j.card.Parent = nil
        end
    end

    a1.cards = a2

    for k, n in a2 do
        n.card.Parent = a1.row
    end

    a1.key = nil
end

function u15.decorate(a1, a2) -- Line: 519; upvalues: Cards (val)
    if a2.BackgroundTransparency < 1 then
        a2.BackgroundTransparency = math.min(a2.BackgroundTransparency, a1.theme.glass)
    end

    local v1 = Cards.topZ(a2) + 1
    local v2 = {
        Name = "TransferVeil",
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
        Visible = false,
        BackgroundColor3 = a1.theme.black,
        Size = UDim2.fromScale(1, 1),
        ZIndex = v1,
        Parent = a2,
    }
    local v3 = Instance.new("Frame")
    local Parent = v2.Parent
    v2.Parent = nil

    for i, j in v2 do
        v3[i] = j
    end

    v3.Parent = Parent
    v3:SetAttribute("tone", "keep")

    local v4 = {
        Name = "TransferRing",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        ZIndex = v1 + 1,
        Parent = a2,
    }
    v2 = Instance.new("Frame")
    local Parent_2 = v4.Parent
    v4.Parent = nil

    for k, n in v4 do
        v2[k] = n
    end

    v2.Parent = Parent_2
    local accent = a1.theme.accent
    local u78 = Instance.new("UIStroke")
    u78.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    u78.Color = accent
    u78.Thickness = 2

    pcall(function() -- Line: 55; upvalues: u78 (val)
        u78.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        u78.LineJoinMode = Enum.LineJoinMode.Miter
    end)

    u78.Parent = v2
    u78.Enabled = false

    return {veil = v3, stroke = u78}
end

local function keyOf(a1) -- Line: 547; upvalues: u21 (val)
    local u1 = {
        a1.w,
        a1.h,
        a1.top,
        a1.bar.x,
        a1.bar.y,
        a1.bar.w,
        a1.bar.h,
    }

    local function add(a1) -- Line: 549; upvalues: u1 (val)
        if not a1 then
            table.insert(u1, "-")
            return
        end

        table.insert(u1, (math.floor(a1.x + 0.5)))
        table.insert(u1, (math.floor(a1.y + 0.5)))
        table.insert(u1, (math.floor(a1.w + 0.5)))
        table.insert(u1, (math.floor(a1.h + 0.5)))
    end

    add(a1.slots[1])
    add(a1.slots[2])
    add(a1.slots[3])
    add(a1.slots[4])
    add(a1.slots[5])
    add(a1.picker)

    for i, j in u21 do
        add(a1.letters[j])
    end

    for k, n in a1.avoid do
        add(n)
    end

    return table.concat(u1, ",")
end

function u15.layout(a1, a2) -- Line: 572; upvalues: keyOf (val), trim (val), complement (val), box (val)
    local v1, v2, v3
    local v4 = keyOf(a2)

    if v4 == a1.key then
        return
    end

    a1.key = v4
    a1.geo = a2
    local row = a2.row
    local bar = a2.bar
    v4 = math.clamp(math.floor(row.h * 0.26 + 0.5), 24, 40)
    local v5 = math.clamp(math.floor(v4 * 0.2 + 0.5), 4, 8)
    local v6 = math.clamp(math.floor(v4 * 0.33 + 0.5), 8, 14)
    local margin = a1.theme.margin
    local v7 = math.min(bar.y, row.y)
    local v8 = {x = math.min(bar.x, row.x) - v5, y = v7 - v5}
    v8.w = math.max(bar.x + bar.w, row.x + row.w) + v5 - v8.x
    v8.h = row.y + row.h + v5 - v8.y
    local v9 = {
        x = v8.x + v5,
        y = v7,
        w = v8.w - v5 * 2,
        h = row.y + row.h - v7,
    }
    v8.content = v9
    v7 = {v8}

    if a2.picker then
        local picker = a2.picker
        v1 = {
            x = picker.x - v5,
            y = picker.y - v5,
            w = picker.w + v5 * 2,
            h = picker.h + v5 * 2,
            content = picker,
        }
        v9 = v8.x + v8.w

        if v9 < v1.x and v1.x - v9 < v5 * 3 then
            v1.w = v1.w + (v1.x - v9)
            v1.x = v9
        end

        table.insert(v7, v1)
    end

    v1 = nil
    local v10 = nil

    for i, j in v7, v1, v10 do
        for k, n in a2.avoid do
            trim(j, n)
        end

        v2 = j.y + j.h

        if a2.h - v5 * 2 < v2 then
            j.h = a2.h - j.y
        end

        v2 = j.x + j.w

        if a2.w - v5 * 2 < v2 then
            j.w = a2.w - j.x
        end

        if j.x < v5 * 2 then
            j.w = j.w + j.x
            j.x = 0
        end
    end

    a1:setDims((complement(a2.w, a2.h, v7)))

    if a1.fadePending then
        a1.fadePending = false
        a1:fadeDims(0.15)
    end

    v7 = a2.top + v6
    v8 = v8.y - v6 - v7
    v5 = math.clamp(120 / row.h, 1, 1.5)

    local function unit(a1) -- Line: 627; upvalues: row (val)
        return (math.clamp(math.floor(row.h * a1 * 0.26 + 0.5), 24, 40))
    end

    v1 = v5

    for m = 1, 2 do
        v2 = math.clamp(math.floor(row.h * v1 * 0.26 + 0.5), 24, 40)
        v3 = (v8 - math.floor(v2 * 1.1 + 0.5) - v2 - v6 * 2) / row.h
        v1 = math.clamp(math.min(v5, (a2.w - margin * 2) / row.w, v3), 0.2, v5)
    end

    v5 = math.clamp(math.floor(row.h * v1 * 0.26 + 0.5), 24, 40)
    v10 = math.floor(v5 * 1.1 + 0.5)
    local v11 = v5
    v9 = math.max(8, (math.floor(v10 * 0.5 + 0.5)))

    box(a1.bar, bar.x, bar.y, bar.w, bar.h)

    local v12 = math.clamp(math.floor(bar.h * 0.12 + 0.5), 3, 5)
    v2 = math.max(1, bar.h - v12 * 2)
    v3 = (bar.w - v12 * 3) / 2
    local copy = a1.modes.copy
    local swap = a1.modes.swap

    box(copy.button, v12, v12, v3, v2)
    box(swap.button, v12 * 2 + v3, v12, v3, v2)

    v3 = math.max(8, (math.min(math.floor(v2 * 0.55 + 0.5), v9)))
    copy.cap.MaxTextSize = v3
    swap.cap.MaxTextSize = v3
    local v13 = row.w * v1
    local v14 = row.h * v1
    local v15 = v7
        + math.max(0, (math.floor((v8 - (v10 + v6 + v14 + v6 + v11)) / 2)))

    box(a1.title, 0, v15, a2.w, v10)

    local v16 = math.min(a2.w - margin * 2, (math.max(v13, a2.w * 0.5)))
    a1.titleLabel.Size = UDim2.fromOffset(math.floor(v16 + 0.5), (math.floor(v10 * 0.6 + 0.5)))
    a1.titleCap.MaxTextSize = v9
    v16 = math.floor((a2.w - v13) / 2 + 0.5)
    v3 = v15 + v10 + v6

    box(a1.row, v16, v3, v13, v14)

    local v17 = 0
    local v18 = 0
    local v19 = nil
    local v20 = nil

    for i5 = 1, 5 do
        v13 = a2.slots[i5]

        if v13 then
            v17 = v17 + v13.w
            v18 = v18 + 1

            if v20 then
                v16 = v13.x - (v20.x + v20.w)
                v19 = v19 and math.min(v19, v16) or v16
            end

            v20 = v13
        end
    end

    for i6, i7 in a1.cards do
        v20 = a2.slots[i6]

        if not v20 then
            i7.card.Visible = false
        else
            i7.card.Visible = true
            box(i7.card, (v20.x - row.x) * v1, (v20.y - row.y) * v1, v20.w * v1, v20.h * v1)
        end
    end

    local v21 = v5 * 3
    local v22 = v5 * 6
    v18 = math.clamp(v18 > 0 and v17 / v18 * v1 or v5 * 4, v21, v22)
    v17 = math.max(10, (math.floor((v19 or v6) * v1 + 0.5)))
    v19 = v18 * 2 + v17
    v15 = v3 + v14 + v6
    v14 = math.floor((a2.w - v19) / 2 + 0.5)

    box(a1.confirm, v14, v15, v18, v11)
    box(a1.cancel, v14 + v18 + v17, v15, v18, v11)

    v19 = math.max(8, (math.floor(v11 * 0.5 + 0.5)))
    a1.confirmCap.MaxTextSize = v19
    a1.cancelCap.MaxTextSize = v19

    for i8, i9 in a1.slots do
        v19 = a2.slots[i8]

        if v19 then
            box(i9.veil, v19.x, v19.y, v19.w, v19.h)
            box(i9.hit, v19.x, v19.y, v19.w, v19.h)
        end
    end

    for i10, i11 in a1.letters do
        v18 = a2.letters[i10]

        if v18 then
            box(i11, v18.x, v18.y, v18.w, v18.h)
        end
    end
end

function u15.paint(a1, a2) -- Line: 715; upvalues: box (val), u56 (val), u51 (val)
    local accent_2, button_2, ink_2, selected, shown, stroke, stroke_2, v1, v2, v3, v4
    local theme = a1.theme
    local geo = a1.geo

    if not geo then
        return
    end

    local v5 = a2.phase == "open"
    local modes = a1.modes
    local v6 = nil
    local v7 = nil
    local v8, v9 = a1, a2

    for i, j in modes, v6, v7 do
        v3 = if not (v9.mode == i) then 1 else 0
        j.button.BackgroundTransparency = v3
        button_2 = j.button
        ink_2 = v1 and theme.ink
            or not (v8.hoverMode ~= i) and theme.text or theme.text2
        button_2.TextColor3 = ink_2
    end

    v6 = nil
    v7 = nil

    for k, n in v8.slots, v6, v7 do
        v2 = geo.slots[k] ~= nil
        n.hit.Visible = v2 and v9.phase ~= nil
        v1 = true

        if k ~= v9.source then
            v1 = false

            if v9.phase == "drag" then
                v1 = false

                if v9.hoverSlot == k then
                    v1 = v9.droppable(k)
                end
            end
        end

        v4 = v2 and not v1
        n.veil.Visible = v4
        n.veil.BackgroundTransparency = if not v5 then 0.5 else if v9.hoverSlot ~= k then 0.5 else 0.25
    end

    local v10 = geo.slots[v9.source]
    v8.sourceRing.Visible = v10 ~= nil

    if v10 then
        box(v8.sourceRing, v10.x, v10.y, v10.w, v10.h)
    end

    local hoverSlot = false

    if v9.phase == "drag" then
        hoverSlot = v9.hoverSlot
            and v9.droppable(v9.hoverSlot) and geo.slots[v9.hoverSlot]
    end

    v7 = not not hoverSlot
    v8.targetRing.Visible = v7

    if hoverSlot then
        box(v8.targetRing, hoverSlot.x, hoverSlot.y, hoverSlot.w, hoverSlot.h)
    end

    if not v5 then
        shown = false

        if v9.phase == "drag" then
            shown = v9.hoverLetter
        end
    else
        shown = v9.shown

        if not shown then
            shown = false

            if v9.phase == "drag" then
                shown = v9.hoverLetter
            end
        end
    end

    v5 = shown and geo.letters[shown]
    v7 = not not v5
    v8.letterRing.Visible = v7

    if v5 then
        box(v8.letterRing, v5.x, v5.y, v5.w, v5.h)
    end

    v8.titleLabel.Text = v9.title
    local canConfirm = v9.canConfirm and not v9.busy
    v8.confirm.Active = canConfirm
    v8.confirm.BackgroundColor3 = if not canConfirm then
        theme.tile
    else
        not (v8.hoverButton ~= "confirm") and u56 or theme.accent or theme.tile
    local confirm_2 = v8.confirm
    local ink = canConfirm and theme.ink or theme.hint
    confirm_2.TextColor3 = ink
    v8.cancel.BackgroundColor3 = not (v8.hoverButton ~= "cancel") and u51 or theme.line
    v7 = nil
    local v11 = nil

    for m, i5 in v8.cards, v7, v11 do
        v10 = v9.card(m)
        i5.deco.veil.Visible = v10.disabled
        stroke = i5.deco.stroke
        selected = v10.selected or v10.hover and not v10.disabled
        stroke.Enabled = selected
        stroke_2 = i5.deco.stroke
        accent_2 = v10.selected and theme.accent or theme.second
        stroke_2.Color = accent_2
    end
end

return u15