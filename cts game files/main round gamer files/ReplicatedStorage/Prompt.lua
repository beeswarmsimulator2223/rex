-- Script path: game:GetService("ReplicatedStorage").Prompt
-- Decompile time: 228.98 ms

local v1, v2
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local v3 = {}
local u36 = {"Button1", "Button2"}
local u39 = {"Notifications", "Notifications"}
local u42 = {
    {"TopBar", "FrameBar", "FrameBarBG"},
    {"TopBar", "FrameBar", "ViewServerButton"},
    {"gameplay", "top", "points"},
    {"gameplay", "top", "center", "timer", "status"},
    {"GameGui", "Caps", deep = true},
    {"Other", "compass", deep = true},
}
local u69 = {
    right = {{"gameplay", "top", "right", deep = true}, {"HitCam", "VP1"}, {"HitCam", "Labels", deep = true}},
    left = {{"gameplay", "top", "left", deep = true}},
}
local u89 = {"right", "left"}
local u92 = {ViewPort = true, ViewPort2 = true}
local u93 = {"GameGui", "moohonk"}
local u100 = Color3.fromRGB(10, 10, 10)
local u105 = Color3.fromRGB(35, 35, 35)
local u110 = Color3.fromRGB(189, 203, 255)
local u115 = Color3.fromRGB(255, 255, 255)
local u120 = Color3.fromRGB(200, 200, 200)
local u125 = Color3.fromRGB(10, 10, 10)
local u130 = Color3.new(0, 0, 0)
local u134 = UDim.new(0, 20)
local u146 = ColorSequence.new(Color3.fromRGB(98, 130, 170), Color3.fromRGB(255, 255, 255))
local u161 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.742105),
    NumberSequenceKeypoint.new(0.322222, 0.968421),
    (NumberSequenceKeypoint.new(1, 1)),
})
local u165 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u169 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
local u174 = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local u179 = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local u184 = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local u185 = {}
local u186 = nil
local u187 = nil
local u188 = nil
local u189 = nil
local u190 = nil
local u191 = nil
local u192 = 380
local u193 = 1
local u194 = 380
local u195 = 1
local u196 = false
local u197 = "right"
local u198 = nil
local u199 = nil
local u200 = false
local u201 = false
local u202 = false
local u203 = nil
local u207 = setmetatable(
    {},
    {__mode = "k"}
)
local u208 = {}
u208.__index = u208
local u212 = setmetatable(
    {},
    {__mode = "k"}
)
local Debris = game:GetService("Debris")
local BindableEvent = Instance.new("BindableEvent")

local function make(a1, a2, a3) -- Line: 116
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function themeColor(a1, a2) -- Line: 125; upvalues: ReplicatedStorage (val)
    local v1 = ReplicatedStorage:FindFirstChild(a1)

    if v1 and v1:IsA("Color3Value") then
        return v1.Value
    end

    return a2
end

local function brightness(a1) -- Line: 133
    return a1.R * 0.299 + a1.G * 0.587 + a1.B * 0.114
end

local function opacity() -- Line: 137
    local GarageUIOpacity = shared.GarageUIOpacity

    if type(GarageUIOpacity) ~= "number" then
        return 0.5
    end

    return (math.clamp(GarageUIOpacity, 0.2, 1))
end

local function faded(a1) -- Line: 145
    local v1 = 1 - a1
    local GarageUIOpacity = shared.GarageUIOpacity

    return 1
        - v1
            * (if type(GarageUIOpacity) == "number" then
                math.clamp(GarageUIOpacity, 0.2, 1)
            else
                0.5)
end

local function plain(a1) -- Line: 149
    return ((((((a1:gsub("<[^>]->", "")):gsub("&lt;", "<")):gsub("&gt;", ">")):gsub("&quot;", "\"")):gsub("&apos;", "'")):gsub("&amp;", "&"))
end

local function measure(a1, a2, a3, a4) -- Line: 155; upvalues: TextService (val)
    local success, err = pcall(TextService.GetTextSize, TextService, a1, a2, a3, (Vector2.new(math.max(a4, 1), 10000)))

    if success then
        return err
    end

    return Vector2.new(a4, a2)
end

local function textHeight(a1, a2, a3, a4, a5, a6)
    -- Line: 163
    -- upvalues: u189 (ref), u193 (ref), plain (val), TextService (val)
    if a1 == "" then
        return 0
    end

    if u189 and u189.Parent then
        u189.FontFace = a2
        u189.TextSize = a4
        u189.RichText = a5
        u189.Size = UDim2.fromOffset(math.max(a6, 1), 0)
        u189.Text = a1
        local v1 = u189.AbsoluteSize.Y / u193

        if v1 > 0 then
            return (math.ceil(v1))
        end
    end

    local GetTextSize = TextService.GetTextSize
    local v2 = Vector2.new(math.max(a6, 1), 10000)
    local success, err = pcall(GetTextSize, TextService, if not a5 then a1 else plain(a1), a4, a3, v2)

    return (if not success then Vector2.new(a6, a4) else err).Y
end

local function buttonHeight() -- Line: 181; upvalues: UserInputService (val)
    if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
        return 34
    end

    return 30
end

local function gamepadOnly() -- Line: 188; upvalues: UserInputService (val)
    return UserInputService.GamepadEnabled and not UserInputService.MouseEnabled
end

local function selected(a1) -- Line: 192; upvalues: GuiService (val)
    local SelectedObject = GuiService.SelectedObject
    local v1 = false

    if SelectedObject ~= nil then
        v1 = false

        if a1.buttonObjects ~= nil then
            v1 = table.find(a1.buttonObjects, SelectedObject) ~= nil
        end
    end

    return v1
end

local function focus(a1) -- Line: 197; upvalues: UserInputService (val), GuiService (val)
    if a1.focus then
        local GamepadEnabled = UserInputService.GamepadEnabled and not UserInputService.MouseEnabled

        if GamepadEnabled then
            local buttonObjects = a1.buttonObjects and a1.buttonObjects[1]

            if buttonObjects and buttonObjects.Parent and buttonObjects:IsDescendantOf(game) then
                GuiService.SelectedObject = buttonObjects
            end
        end
    end
end

local function release(a1) -- Line: 207; upvalues: GuiService (val)
    local SelectedObject = GuiService.SelectedObject
    local v1 = false

    if SelectedObject ~= nil then
        v1 = false

        if a1.buttonObjects ~= nil then
            v1 = table.find(a1.buttonObjects, SelectedObject) ~= nil
        end
    end

    if v1 then
        GuiService.SelectedObject = nil
    end
end

local function inlineWidth(a1) -- Line: 213; upvalues: TextService (val)
    local success, err = pcall(TextService.GetTextSize, TextService, a1, 14, Enum.Font.GothamBold, (Vector2.new(1000, 10000)))
    return (math.clamp((if not success then Vector2.new(1000, 14) else err).X + 24, 64, 120))
end

local function shortOf(a1) -- Line: 217
    if a1.shortText ~= "" then
        return a1.shortText
    end

    return a1.text
end

local function lineWidth(a1, a2, a3, a4) -- Line: 221; upvalues: plain (val), TextService (val)
    if a1 == "" then
        return 0
    end

    local GetTextSize = TextService.GetTextSize
    local v1 = Vector2.new(10000, 10000)
    local success, err = pcall(GetTextSize, TextService, if not a4 then a1 else plain(a1), a2, a3, v1)

    return math.ceil((if not success then Vector2.new(10000, a2) else err).X) + 4
end

local function slimLayout(a1, a2)
    -- Line: 228
    -- upvalues: UserInputService (val), TextService (val), plain (val), textHeight (val), u165 (val), u169 (val)
    -- upvalues: u189 (ref), u193 (ref)
    local GetTextSize_4, GothamBold_2, err_4, success_4, v1, v2, v3
    local v4 = #a1.buttons
    local v5 = if not (v4 > 0) then
        0
    else
        if not UserInputService.TouchEnabled then
            30
        else
            if UserInputService.MouseEnabled then 30 else 34
    local v6 = 0
    local v7 = nil
    local v8 = nil

    for i, j in a1.buttons, v7, v8 do
        GothamBold_2 = Enum.Font.GothamBold
        GetTextSize_4 = TextService.GetTextSize
        v2 = Vector2.new(1000, 10000)
        success_4, err_4 = pcall(GetTextSize_4, TextService, j, 14, GothamBold_2, v2)
        v6 = math.max(v6, (math.clamp((if not success_4 then Vector2.new(1000, 14) else err_4).X + 24, 64, 120)))
    end

    local v9 = if not (v4 > 0) then 0 else v6 * v4 + (v4 - 1) * 6
    local shortText = if a1.shortText == "" then a1.text else a1.shortText
    local title = a1.title
    local GothamBold = Enum.Font.GothamBold
    local rich = a1.rich

    if title ~= "" then
        local GetTextSize = TextService.GetTextSize
        v1 = Vector2.new(10000, 10000)
        local success, err = pcall(GetTextSize, TextService, if not rich then title else plain(title), 16, GothamBold, v1)
        v8 = math.ceil((if not success then Vector2.new(10000, 16) else err).X) + 4
    else
        v8 = 0
    end

    local GothamMedium = Enum.Font.GothamMedium
    local rich_2 = a1.rich

    if shortText ~= "" then
        local GetTextSize_2 = TextService.GetTextSize
        v1 = Vector2.new(10000, 10000)
        local success_2, err_2 = pcall(GetTextSize_2, TextService, if not rich_2 then shortText else plain(shortText), 14, GothamMedium, v1)
        v3 = math.ceil((if not success_2 then Vector2.new(10000, 14) else err_2).X) + 4
    else
        v3 = 0
    end

    v8 = math.min(a2, math.max(v8, v3) + 12 + (if not (v4 > 0) then 0 else v9 + 8))
    v3 = v8 - 12
    v7 = v3 - (if not (v4 > 0) then 0 else v9 + 8)
    v4 = textHeight(a1.title, u165, Enum.Font.GothamBold, 16, a1.rich, 10000)
    v3 = textHeight(shortText, u169, Enum.Font.GothamMedium, 14, a1.rich, v7)

    if shortText ~= "" then
        local Y, err_3, success_3
        local GothamMedium_2 = Enum.Font.GothamMedium

        if not u189 or not u189.Parent then
            success_3, err_3 = pcall(TextService.GetTextSize, TextService, "Ag", 14, GothamMedium_2, (Vector2.new(10000, 10000)))
            Y = (if not success_3 then Vector2.new(10000, 14) else err_3).Y
        else
            u189.FontFace = u169
            u189.TextSize = 14
            u189.RichText = false
            u189.Size = UDim2.fromOffset(10000, 0)
            u189.Text = "Ag"
            local v10 = u189.AbsoluteSize.Y / u193

            if not (v10 > 0) then
                success_3, err_3 = pcall(TextService.GetTextSize, TextService, "Ag", 14, GothamMedium_2, (Vector2.new(10000, 10000)))
                Y = (if not success_3 then Vector2.new(10000, 14) else err_3).Y
            else
                Y = math.ceil(v10)
            end
        end

        v3 = math.min(v3, Y * 2)
    end

    local v11 = v4 + v3
    v6 = v11 + (if not (v4 > 0) then 0 else if not (v3 > 0) then 0 else 3)
    v11 = math.max(v6, v5)

    return {
        slim = true,
        textX = 6,
        iconY = 0,
        cardW = v8,
        textW = v7,
        textY = math.floor((v11 - v6) / 2) + 6,
        titleH = v4,
        bodyH = v3,
        rowX = v8 - 6 - v9,
        rowY = math.floor((v11 - v5) / 2) + 6,
        rowW = v9,
        rowH = v5,
    }, v11 + 12
end

local function shape(a1)
    -- Line: 264
    -- upvalues: u194 (ref), u192 (ref), UserInputService (val), TextService (val), textHeight (val), u165 (val)
    -- upvalues: u169 (val), slimLayout (val), u196 (ref)
    local v1 = if a1.lane ~= "side" then u192 else u194
    local v2 = a1.icon ~= ""
    local v3 = #a1.buttons
    local v4 = if not (v3 > 0) then
        0
    else
        if not UserInputService.TouchEnabled then
            30
        else
            if UserInputService.MouseEnabled then 30 else 34
    local v5 = 0

    if v3 == 1 then
        local success, err = pcall(TextService.GetTextSize, TextService, a1.buttons[1], 14, Enum.Font.GothamBold, (Vector2.new(1000, 10000)))
        v5 = math.clamp((if not success then Vector2.new(1000, 14) else err).X + 24, 64, 120)
    end

    local v6 = (if not v2 then 0 else 48) + 8
    local v7 = v1 - v6 - 8
    local v8 = v7 - (if v3 ~= 1 then 0 else v5 + 8)
    v7 = textHeight(a1.title, u165, Enum.Font.GothamBold, 16, a1.rich, v8)
    local v9 = textHeight(a1.text, u169, Enum.Font.GothamMedium, 14, a1.rich, v8)
    local v10 = v7 + v9
    local v11 = v10 + (if not (v7 > 0) then 0 else if not (v9 > 0) then 0 else 3)
    v10 = math.max(if not v2 then 0 else 40, v11, if v3 ~= 1 then 0 else v4)
    v2 = {
        textX = v6,
        textW = v8,
        textY = math.floor((v10 - v11) / 2) + 8,
        titleH = v7,
        bodyH = v9,
        iconY = math.floor((v10 - 40) / 2) + 8,
        rowH = v4,
    }

    if v3 ~= 1 then
        v2.rowX = 8
        v2.rowY = v10 + 8 + 8
        v2.rowW = v1 - 16
    else
        v2.rowX = v1 - 8 - v5
        v2.rowY = math.floor((v10 - v4) / 2) + 8
        v2.rowW = v5
    end

    a1.layout = v2
    local v12 = v10 + 8
    a1.height = v12 + (if not (v3 > 1) then 0 else 8 + v4) + 8
    a1.fullHeight = a1.height

    if a1.lane == "side" then
        local v13, v14 = slimLayout(a1, v1)
        a1.slimHeight = v14

        if u196 then
            a1.layout = v13
            a1.height = v14
        end
    end
end

local function place(a1) -- Line: 309
    local layout = a1.layout
    local card = a1.card
    local v1 = if not layout.cardW then
        UDim2.new(1, 0, 0, a1.height)
    else
        UDim2.fromOffset(layout.cardW, a1.height)
    card.Size = v1

    if a1.iconLabel then
        a1.iconLabel.Position = UDim2.fromOffset(8, layout.iconY)
        a1.iconLabel.Visible = not layout.slim
    end

    local AtEnd = if not layout.slim then
        Enum.TextTruncate.None
    else
        Enum.TextTruncate.AtEnd
    a1.titleLabel.Text = a1.title
    a1.titleLabel.TextWrapped = not layout.slim
    a1.titleLabel.TextTruncate = AtEnd
    a1.titleLabel.Position = UDim2.fromOffset(layout.textX, layout.textY)
    a1.titleLabel.Size = UDim2.fromOffset(layout.textW, layout.titleH)
    a1.titleLabel.Visible = 0 < layout.titleH
    local textLabel = a1.textLabel
    local shortText = if not layout.slim then
        a1.text
    else
        if a1.shortText == "" then a1.text else a1.shortText
    textLabel.Text = shortText
    a1.textLabel.TextTruncate = AtEnd
    a1.textLabel.Position = UDim2.fromOffset(layout.textX, layout.textY + layout.titleH + (if not (0 < layout.titleH) then 0 else 3))
    a1.textLabel.Size = UDim2.fromOffset(layout.textW, layout.bodyH)
    a1.textLabel.Visible = 0 < layout.bodyH

    if a1.row then
        local fromOffset_2, fromOffset_3, v2
        local v3 = #a1.buttonObjects
        v1 = (layout.rowW - (v3 - 1) * 6) / v3
        a1.row.Position = UDim2.fromOffset(layout.rowX, layout.rowY)
        a1.row.Size = UDim2.fromOffset(layout.rowW, layout.rowH)

        for i, j in a1.buttonObjects do
            fromOffset_2 = UDim2.fromOffset
            v2 = math.floor((i - 1) * (v1 + 6))
            j.Position = fromOffset_2(v2, 0)
            fromOffset_3 = UDim2.fromOffset
            v2 = math.floor(v1)
            j.Size = fromOffset_3(v2, layout.rowH)
        end
    end
end

local function track(a1, a2, a3, a4, a5) -- Line: 340
    table.insert(
        a1.fades,
        {a2, a3, a4}
    )

    a2[a3] = if not a5 then 1 else a4
end

local function trackFaded(a1, a2, a3, a4) -- Line: 345
    local GarageUIOpacity = shared.GarageUIOpacity
    table.insert(
        a1.fades,
        {
            a2,
            a3,
            1
                - (1 - a4)
                    * (if type(GarageUIOpacity) == "number" then
                        math.clamp(GarageUIOpacity, 0.2, 1)
                    else
                        0.5),
        }
    )

    a2[a3] = 1
    a1.fades[#a1.fades][4] = a4
end

local u242 = nil

local function refade() -- Line: 352; upvalues: u242 (ref), u185 (val), TweenService (val), u184 (val)
    local GarageUIOpacity_2, v1, v2, v3, v4, v5, v6
    local GarageUIOpacity = shared.GarageUIOpacity

    if (if type(GarageUIOpacity) == "number" then math.clamp(GarageUIOpacity, 0.2, 1) else 0.5)
        == u242 then
        return
    end

    u242 = v1
    local v7 = nil
    local v8 = nil

    for i, j in u185, v7, v8 do
        if j.shown and j.card and not j.fresh then
            v5 = nil
            v6 = nil

            for k, n in j.fades, v5, v6 do
                if n[4] and n[1].Parent then
                    v3 = 1 - n[4]
                    GarageUIOpacity_2 = shared.GarageUIOpacity
                    v4 = if type(GarageUIOpacity_2) == "number" then
                        math.clamp(GarageUIOpacity_2, 0.2, 1)
                    else
                        0.5
                    n[3] = 1 - v3 * v4
                    v2 = n[1]
                    v4 = {}
                    v4[n[2]] = n[3]

                    TweenService:Create(v2, u184, v4):Play()
                end
            end
        end
    end
end

local function untrack(a1, a2) -- Line: 370
    local v1
    local v2, v3 = a1, a2

    for i = #a1.fades, 1, -1 do
        v1 = v2.fades[i][1]

        if v1 == v3 or v1:IsDescendantOf(v3) then
            table.remove(v2.fades, i)
        end
    end
end

local function fadeTo(a1, a2, a3) -- Line: 379; upvalues: TweenService (val)
    local v1, v2, v3
    local fades = a1.fades
    local v4 = nil
    local v5 = nil
    local v6, v7 = a3, a2

    for i, j in fades, v4, v5 do
        if j[1].Parent then
            v1 = j[1]
            v2 = {}
            v3 = j[2]
            v2[v3] = if not v7 then j[3] else 1

            TweenService:Create(v1, v6, v2):Play()
        end
    end
end

local function invoke(a1, a2) -- Line: 387
    if typeof(a1) == "Instance" and a1:IsA("BindableFunction") then
        task.spawn(pcall, a1.Invoke, a1, a2)
        return
    end

    if type(a1) == "function" then
        task.spawn(pcall, a1, a2)
    end
end

local u247 = nil

local function startTimer(a1, a2) -- Line: 397; upvalues: u247 (ref)
    if a1.timer then
        task.cancel(a1.timer)

        a1.timer = nil
    end

    if a2 < (1 / 0) then
        a1.timer = task.delay(
            a2,
            function() -- Line: 403; upvalues: a1 (val), u247 (upval)
                a1.timer = nil
                u247(a1)
            end
        )
    end
end

local function setIcon(a1, a2) -- Line: 410; upvalues: untrack (val)
    if a1.icon == "" then
        if a1.iconLabel then
            untrack(a1, a1.iconLabel)
            a1.iconLabel:Destroy()

            a1.iconLabel = nil
        end

        return
    end

    if a1.iconLabel then
        a1.iconLabel.Image = a1.icon
        return
    end

    local v1 = {
        Name = "Icon",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
        Image = a1.icon,
        ScaleType = Enum.ScaleType.Fit,
        Size = UDim2.fromOffset(40, 40),
    }
    local card = a1.card
    local v2 = Instance.new("ImageLabel")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = card
    a1.iconLabel = v2
    local iconLabel = a1.iconLabel

    table.insert(
        a1.fades,
        {iconLabel, "ImageTransparency", 0}
    )

    iconLabel.ImageTransparency = if not a2 then 1 else 0
end

local function makeButtons(a1, a2)
    -- Line: 435
    -- upvalues: untrack (val), u110 (val), ReplicatedStorage (val), u105 (val), u165 (val), u125 (val), u115 (val)
    -- upvalues: u247 (ref), invoke (val)
    local row, v1, v2, v3

    if a1.row then
        untrack(a1, a1.row)
        a1.row:Destroy()

        a1.row = nil
    end

    a1.buttonObjects = {}

    if #a1.buttons == 0 then
        return
    end

    local card = a1.card
    local v4 = Instance.new("Frame")

    for i, j in {Name = "Buttons", BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2} do
        v4[i] = j
    end

    v4.Parent = card
    a1.row = v4
    local v5 = u110
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    local Value = if not THEME then
        v5
    else
        if not THEME:IsA("Color3Value") then v5 else THEME.Value
    local v6 = nil
    local v7 = nil

    for k, n in a1.buttons, v6, v7 do
        v2 = k == 1
        v1 = {
            BorderSizePixel = 0,
            AutoButtonColor = true,
            TextSize = 14,
            ZIndex = 2,
            Name = "Button" .. k,
        }
        v1.BackgroundColor3 = if not v2 then u105 else Value
        v1.FontFace = u165
        v1.TextColor3 = if not v2 then
            u115
        else
            if not (0.55 < Value.R * 0.299 + Value.G * 0.587 + Value.B * 0.114) then
                u115
            else
                u125
        v1.TextTruncate = Enum.TextTruncate.AtEnd
        v1.Text = n
        row = a1.row
        v3 = Instance.new("TextButton")

        for m, i5 in v1 do
            v3[m] = i5
        end

        v3.Parent = row
        v1 = {PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6)}
        v2 = Instance.new("UIPadding")

        for i6, i7 in v1 do
            v2[i6] = i7
        end

        v2.Parent = v3
        table.insert(
            a1.fades,
            {v3, "BackgroundTransparency", 0}
        )

        v3.BackgroundTransparency = if not v8 then 1 else 0
        table.insert(
            a1.fades,
            {v3, "TextTransparency", 0}
        )

        v3.TextTransparency = if not v8 then 1 else 0
        v3.Activated:Connect(function() -- Line: 469; upvalues: a1 (val), u247 (upval), invoke (upval), n (val)
            if a1.closing then
                return
            end

            if not a1.keep then
                u247(a1)
            end

            invoke(a1.callback, n)
        end)

        table.insert(a1.buttonObjects, v3)
    end
end

local function build(a1)
    -- Line: 482
    -- upvalues: u100 (val), make (val), u130 (val), u134 (val), u146 (val), u161 (val), setIcon (val), u165 (val)
    -- upvalues: u110 (val), ReplicatedStorage (val), u169 (val), u120 (val), makeButtons (val)
    a1.fades = {}
    local v1 = Instance.new("Frame")
    local v2 = nil

    for i, j in {
        Name = "Prompt",
        BorderSizePixel = 0,
        Active = false,
        ZIndex = 1,
        BackgroundColor3 = u100,
    }, v2 do
        v1[i] = j
    end

    v1.Parent = nil
    a1.card = v1
    local GarageUIOpacity = shared.GarageUIOpacity

    table.insert(
        a1.fades,
        {
            v1,
            "BackgroundTransparency",
            1
                - 0.88
                    * (if type(GarageUIOpacity) == "number" then
                        math.clamp(GarageUIOpacity, 0.2, 1)
                    else
                        0.5),
        }
    )

    v1.BackgroundTransparency = 1
    local v3 = a1.fades[#a1.fades]
    v3[4] = 0.12
    local success, err = pcall(
        make,
        "UIShadow",
        {Color = u130, BlurRadius = u134},
        v1
    )

    if success and err then
        local GarageUIOpacity_2 = shared.GarageUIOpacity
        table.insert(
            a1.fades,
            {
                err,
                "Transparency",
                1
                    - 0.5
                        * (if type(GarageUIOpacity_2) == "number" then
                            math.clamp(GarageUIOpacity_2, 0.2, 1)
                        else
                            0.5),
            }
        )

        err.Transparency = 1
        v2 = a1.fades[#a1.fades]
        v2[4] = 0.5
    end

    v2 = {
        Name = "Dots",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Image = "rbxassetid://78091330615237",
        ZIndex = 1,
        ScaleType = Enum.ScaleType.Tile,
        TileSize = UDim2.fromOffset(200, 200),
        Size = UDim2.fromScale(1, 1),
    }
    local v4 = Instance.new("ImageLabel")

    for k, n in v2 do
        v4[k] = n
    end

    v4.Parent = v1
    v3 = Instance.new("UIGradient")

    for m, i5 in {Rotation = -90, Color = u146, Transparency = u161} do
        v3[m] = i5
    end

    v3.Parent = v4
    local GarageUIOpacity_3 = shared.GarageUIOpacity

    table.insert(
        a1.fades,
        {
            v4,
            "ImageTransparency",
            1
                - 0.16000000000000003
                    * (if type(GarageUIOpacity_3) == "number" then
                        math.clamp(GarageUIOpacity_3, 0.2, 1)
                    else
                        0.5),
        }
    )

    v4.ImageTransparency = 1
    v2 = a1.fades[#a1.fades]
    v2[4] = 0.84

    setIcon(a1, false)

    local v5 = {
        Name = "Title",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 16,
        TextWrapped = true,
        ZIndex = 2,
        FontFace = u165,
    }
    local v6 = u110
    v4 = ReplicatedStorage:FindFirstChild("THEME")
    v5.TextColor3 = if not v4 then v6 else if not v4:IsA("Color3Value") then v6 else v4.Value
    v5.TextXAlignment = Enum.TextXAlignment.Left
    v5.TextYAlignment = Enum.TextYAlignment.Top
    v5.RichText = a1.rich
    v5.Text = a1.title
    v2 = Instance.new("TextLabel")

    for i6, i7 in v5 do
        v2[i6] = i7
    end

    v2.Parent = v1
    a1.titleLabel = v2
    local titleLabel = a1.titleLabel

    table.insert(
        a1.fades,
        {titleLabel, "TextTransparency", 0}
    )

    titleLabel.TextTransparency = 1
    v5 = {
        Name = "Text",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 14,
        TextWrapped = true,
        ZIndex = 2,
        FontFace = u169,
        TextColor3 = u120,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        RichText = a1.rich,
        Text = a1.text,
    }
    v2 = Instance.new("TextLabel")

    for i8, i9 in v5 do
        v2[i8] = i9
    end

    v2.Parent = v1
    a1.textLabel = v2
    local textLabel = a1.textLabel

    table.insert(
        a1.fades,
        {textLabel, "TextTransparency", 0}
    )

    textLabel.TextTransparency = 1
    makeButtons(a1, false)
end

local function restack()
    -- Line: 546
    -- upvalues: u185 (val), u197 (ref), u190 (ref), u187 (ref), TweenService (val), u174 (val), fadeTo (val)
    -- upvalues: UserInputService (val), GuiService (val), u184 (val)
    local GamepadEnabled, buttonObjects, lane, v1, v2
    local v3 = {top = 0, side = 0}
    local v4 = nil
    local v5 = nil

    for i, j in u185, v4, v5 do
        if j.shown and j.card then
            lane = j.lane
            v1 = false

            if lane == "side" then
                v1 = u197 == "right"
            end

            v2 = if not v1 then
                UDim2.fromOffset(0, v3[lane])
            else
                UDim2.new(1, 0, 0, v3[lane])

            if j.fresh then
                j.fresh = false
                j.card.AnchorPoint = if not v1 then Vector2.zero else Vector2.new(1, 0)
                j.card.Position = v2 - UDim2.fromOffset(0, 8)
                j.card.Parent = if lane ~= "side" then u187 else u190

                TweenService:Create(
                    j.card,
                    u174,
                    {Position = v2}
                ):Play()

                fadeTo(j, false, u174)

                if j.focus then
                    GamepadEnabled = UserInputService.GamepadEnabled
                        and not UserInputService.MouseEnabled

                    if GamepadEnabled then
                        buttonObjects = j.buttonObjects and j.buttonObjects[1]

                        if buttonObjects and buttonObjects.Parent and buttonObjects:IsDescendantOf(game) then
                            GuiService.SelectedObject = buttonObjects
                        end
                    end
                end
            elseif j.card.Position ~= v2 then
                TweenService:Create(
                    j.card,
                    u184,
                    {Position = v2}
                ):Play()
            end

            v3[lane] = v3[lane] + (j.height + 8)
        end
    end
end

local function find(a1, a2) -- Line: 569
    local v1 = a1

    for i, v in ipairs(a2) do
        v1 = v1:FindFirstChild(v)

        if not v1 then
            return nil
        end
    end

    return v1
end

local function onScreen(a1) -- Line: 580
    local Parent = a1

    while Parent do
        if Parent:IsA("LayerCollector") then
            return Parent.Enabled
        end

        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        Parent = Parent.Parent
    end

    return false
end

local function draws(a1) -- Line: 593
    if not a1:IsA("TextLabel") and not a1:IsA("TextButton") then
        if not a1:IsA("ImageLabel") and not a1:IsA("ImageButton") then
            return a1.BackgroundTransparency < 1
        end

        if a1.Image ~= "" and a1.ImageTransparency < 1 then
            return true
        end

        return a1.BackgroundTransparency < 1
    end

    if a1.Text ~= "" and a1.TextTransparency < 1 then
        return true
    end

    return a1.BackgroundTransparency < 1
end

local function scan(a1, a2, a3) -- Line: 606; upvalues: find (val), onScreen (val), draws (val)
    local v1
    local v2 = nil
    local v3 = nil
    local v4, v5 = a1, a3

    for i, j in a2, v2, v3 do
        v1 = find(v4, j)

        if v1 and v1:IsA("GuiObject") and onScreen(v1) then
            if not j.deep then
                v5(v1)
            else
                for k, n in v1:GetDescendants() do
                    if n:IsA("GuiObject") and draws(n) and onScreen(n) then
                        v5(n)
                    end
                end
            end
        end
    end
end

local function anchor()
    -- Line: 623
    -- upvalues: u186 (ref), u192 (ref), u193 (ref), scan (val), u42 (val), u207 (val), onScreen (val), find (val)
    -- upvalues: u39 (val)
    local AbsolutePosition_2, AbsoluteSize
    local Parent = u186.Parent
    local AbsolutePosition = u186.AbsolutePosition
    local v1 = u192 * u193 / 2
    local u14 = AbsolutePosition.X + u186.AbsoluteSize.X / 2 - v1
    local u16 = u14 + v1 * 2
    local u127 = math.max(AbsolutePosition.Y, 0)

    scan(
        Parent,
        u42,
        function(a1) -- Line: 630; upvalues: u16 (val), u14 (val), u127 (ref)
            local AbsolutePosition = a1.AbsolutePosition
            local AbsoluteSize = a1.AbsoluteSize

            if 0 < AbsoluteSize.X
                and 0 < AbsoluteSize.Y
                and AbsolutePosition.X < u16
                and u14 < AbsolutePosition.X + AbsoluteSize.X then
                u127 = math.max(u127, AbsolutePosition.Y + AbsoluteSize.Y)
            end
        end
    )

    for i in u207 do
        if i.Parent and i:IsDescendantOf(Parent) and onScreen(i) then
            AbsolutePosition_2 = i.AbsolutePosition
            AbsoluteSize = i.AbsoluteSize

            if 0 < AbsoluteSize.X
                and 0 < AbsoluteSize.Y
                and AbsolutePosition_2.X < u16
                and u14 < AbsolutePosition_2.X + AbsoluteSize.X then
                u127 = math.max(u127, AbsolutePosition_2.Y + AbsoluteSize.Y)
            end
        end
    end

    v1 = u193 * 8
    local v2 = u127 + v1
    local v3 = find(Parent, u39)

    if v3 and v3:IsA("GuiObject") and onScreen(v3) then
        local Y_4
        local v4 = v3.AbsolutePosition.Y + v3.AbsoluteSize.Y + v1
        local UIListLayout = v3:FindFirstChildOfClass("UIListLayout")

        if not ((if not UIListLayout then 0 else UIListLayout.AbsoluteContentSize.Y) >= 1) then
            return v2, nil, nil, v4
        end

        local v5 = v3.AbsoluteSize.Y - Y_4
        local v6 = 0

        if UIListLayout.VerticalAlignment == Enum.VerticalAlignment.Bottom then
            v6 = v5
        elseif UIListLayout.VerticalAlignment == Enum.VerticalAlignment.Center then
            v6 = v5 / 2
        end

        v5 = v3.AbsolutePosition.Y + v6

        return v2, v5 - v1, v5 + Y_4 + v1, v4
    end

    return v2
end

local function stackHeight(a1) -- Line: 665; upvalues: u185 (val)
    local height
    local v1 = 0
    local v2 = 0
    local v3 = nil
    local v4 = nil

    for i, j in u185, v3, v4 do
        if j.shown and j.lane == a1 then
            height = j.height
            v1 = v1 + (height + (if not (v2 > 0) then 0 else 8))
            v2 = v2 + 1
        end
    end

    return v1
end

local function lift()
    -- Line: 676
    -- upvalues: u186 (ref), u187 (ref), u202 (ref), anchor (val), stackHeight (val), u193 (ref), u203 (ref)
    -- upvalues: TweenService (val), u184 (val)
    if u186 and u186.Parent and u187 then
        if not u187:FindFirstChild("Prompt") then
            u202 = false
        end

        local v1, v2, v3, v4 = anchor()
        local v5 = (stackHeight("top")) * u193

        if v2 and v5 > 0 and v1 < v3 and v2 < v1 + v5 then
            u202 = true
        end

        if u202 then
            v1 = math.max(v1, v3 or v1, v4 or v1)
        end

        v5 = math.round(v1 - u186.AbsolutePosition.Y)

        if v5 == u203 then
            return
        end

        u203 = v5
        v4 = UDim2.new(0.5, 0, 0, v5)

        if u187:FindFirstChild("Prompt") then
            TweenService:Create(
                u187,
                u184,
                {Position = v4}
            ):Play()
            return
        end

        u187.Position = v4
    end
end

local function deployed() -- Line: 704; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v1 = false

    if LocalPlayer ~= nil then
        v1 = false

        if Vehicles ~= nil then
            local Attribute = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name
            v1 = Vehicles:FindFirstChild(Attribute) ~= nil
        end
    end

    return v1
end

local function laneOf(a1) -- Line: 710; upvalues: Players (val)
    if a1.dock then
        local LocalPlayer = Players.LocalPlayer
        local Vehicles = workspace:FindFirstChild("Vehicles")
        local v1 = false

        if LocalPlayer ~= nil then
            v1 = false

            if Vehicles ~= nil then
                local Attribute = LocalPlayer:GetAttribute("CrewChassis")
                    or "Chassis" .. LocalPlayer.Name
                v1 = Vehicles:FindFirstChild(Attribute) ~= nil
            end
        end

        if v1 then
            return "side"
        end
    end

    return "top"
end

local function sideSpot(a1)
    -- Line: 714
    -- upvalues: u186 (ref), find (val), u93 (val), u194 (ref), u195 (ref), scan (val), u69 (val), onScreen (val)
    -- upvalues: u92 (val)
    local Detached
    local Parent = u186.Parent
    local AbsolutePosition = u186.AbsolutePosition
    local AbsoluteSize = u186.AbsoluteSize
    local v1 = find(Parent, u93)
    local v2 = if not v1 or not v1:IsA("GuiObject") then
        AbsoluteSize.X * 0.010000000000000009
    else
        AbsolutePosition.X + AbsoluteSize.X - v1.AbsolutePosition.X
            - v1.AbsoluteSize.X
    v1 = if a1 ~= "right" then
        AbsolutePosition.X + v2
    else
        AbsolutePosition.X + AbsoluteSize.X - v2
    local u45 = if a1 ~= "right" then v1 else v1 - u194 * u195
    local u50 = u45 + u194 * u195
    local u91 = math.max(AbsolutePosition.Y, 0)

    scan(
        Parent,
        u69[a1],
        function(a1) -- Line: 723; upvalues: u50 (val), u45 (val), u91 (ref)
            local AbsolutePosition = a1.AbsolutePosition
            local AbsoluteSize = a1.AbsoluteSize

            if 0 < AbsoluteSize.X
                and 0 < AbsoluteSize.Y
                and AbsolutePosition.X < u50
                and u45 < AbsolutePosition.X + AbsoluteSize.X then
                u91 = math.max(u91, AbsolutePosition.Y + AbsoluteSize.Y)
            end
        end
    )

    if a1 == "right" and not Parent:FindFirstChild("HitCam") then
        local v3 = math.clamp(tonumber(shared.HitCamScale) or 1, 0.5, 2)
        u91 = math.max(u91, AbsolutePosition.Y + AbsoluteSize.Y * 0.3 * v3)
    end

    u91 = u91 + u195 * 8
    local u245 = AbsolutePosition.Y + AbsoluteSize.Y * 0.8

    local function below(a1) -- Line: 735; upvalues: onScreen (upval), u50 (val), u45 (val), u91 (ref), u245 (ref)
        if a1 and a1:IsA("GuiObject") and onScreen(a1) then
            local AbsolutePosition = a1.AbsolutePosition
            local AbsoluteSize = a1.AbsoluteSize

            if 0 < AbsoluteSize.X
                and 0 < AbsoluteSize.Y
                and AbsolutePosition.X < u50
                and u45 < AbsolutePosition.X + AbsoluteSize.X then
                local Y = AbsolutePosition.Y

                if u91 <= Y then
                    u245 = math.min(u245, AbsolutePosition.Y)
                end
            end
        end
    end

    local function kids(a1) -- Line: 743; upvalues: below (val)
        if a1 then
            for i, j in a1:GetChildren() do
                below(j)
            end
        end
    end

    for i, j in Parent:GetChildren() do
        if j:IsA("ScreenGui") and j.Enabled then
            if not u92[j.Name] then
                if j.Name == "SSG" then
                    Detached = j:FindFirstChild("Detached")

                    if Detached then
                        for k, n in Detached:GetChildren() do
                            below(n)
                        end
                    end

                    below(j:FindFirstChild("RadarDock"))
                end
            elseif j then
                for m, i5 in j:GetChildren() do
                    below(i5)
                end
            end
        end
    end

    local GameGui = Parent:FindFirstChild("GameGui")

    if GameGui then
        local secondaryobjectives = GameGui:FindFirstChild("secondaryobjectives")

        if secondaryobjectives then
            for i6, i7 in secondaryobjectives:GetChildren() do
                below(i7)
            end
        end

        below(GameGui:FindFirstChild("MapBG"))
        below(GameGui:FindFirstChild("LineBG"))
    end

    local v4 = u91
    local v5 = u195 * 8

    return v1, v4, u245 - v5 - u91
end

local function sideFit(a1, a2) -- Line: 769; upvalues: u89 (val), sideSpot (val)
    local v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6 = nil

    for i, j in u89, v5, v6 do
        v2, v3, v1 = sideSpot(j)
        v4 = v4 or {j, v2, v3}

        if v7 and v7 <= v1 then
            return j, v2, v3, false
        end

        if v8 <= v1 then
            return j, v2, v3, true
        end
    end

    return v4[1], v4[2], v4[3], true
end

local function retire(a1, a2)
    -- Line: 783
    -- upvalues: GuiService (val), fadeTo (val), u179 (val), TweenService (val), Debris (val)
    local SelectedObject = GuiService.SelectedObject
    local v1 = false

    if SelectedObject ~= nil then
        v1 = false

        if a1.buttonObjects ~= nil then
            v1 = table.find(a1.buttonObjects, SelectedObject) ~= nil
        end
    end

    if v1 then
        GuiService.SelectedObject = nil
    end

    local card = a1.card

    if card and card.Parent and not a2 then
        card.ZIndex = 0

        for i, j in a1.buttonObjects do
            j.Active = false
            j.AutoButtonColor = false
        end

        fadeTo(a1, true, u179)

        TweenService:Create(
            card,
            u179,
            {Position = card.Position - UDim2.fromOffset(0, 8)}
        ):Play()

        Debris:AddItem(card, u179.Time)

        return
    end

    if card then
        card:Destroy()
    end
end

local function liftSide()
    -- Line: 800
    -- upvalues: u186 (ref), u190 (ref), u185 (val), u196 (ref), sideFit (val), u195 (ref), u197 (ref), shape (val)
    -- upvalues: retire (val), build (val), place (val), u198 (ref), u199 (ref), TweenService (val), u184 (val)
    if u186 and u186.Parent and u190 then
        local v1, v2, v3
        local v4 = 0
        local v5 = 0
        local v6 = 0
        local v7 = nil
        local v8 = nil

        for i, j in u185, v7, v8 do
            if j.shown and j.lane == "side" then
                v3 = if not (v6 > 0) then 0 else 8
                v4 = v4 + (j.fullHeight + v3)
                v5 = v5 + (j.slimHeight + v3)
                v6 = v6 + 1
            end
        end

        if v6 == 0 then
            u196 = false
            return false
        end

        v1, v7, v8, v2 = sideFit(if not (u186.AbsoluteSize.Y < 540) then v4 * u195 else nil, v5 * u195)
        v5 = v1 ~= u197 or v2 ~= u196

        if v5 then
            u197 = v1
            u196 = v2
            u190.AnchorPoint = if v1 ~= "right" then Vector2.zero else Vector2.new(1, 0)
            v3 = nil
            local v9 = nil

            for k, n in u185, v3, v9 do
                if n.shown and n.card and n.lane == "side" then
                    shape(n)

                    if v6 then
                        retire(n, true)
                        build(n)

                        n.fresh = true
                    end

                    place(n)
                end
            end
        end

        v2 = UDim2.fromOffset(math.round(v7 - u186.AbsolutePosition.X), (math.round(v8 - u186.AbsolutePosition.Y)))

        if not v6 and v2 == u198 then
            return v5
        end

        u198 = v2

        if u199 then
            u199:Cancel()

            u199 = nil
        end

        if u190:FindFirstChild("Prompt") and not v6 then
            u199 = TweenService:Create(
                u190,
                u184,
                {Position = v2}
            )
            u199:Play()

            return v5
        end

        u190.Position = v2

        return v5
    end

    return false
end

local function rehome()
    -- Line: 854
    -- upvalues: u185 (val), Players (val), retire (val), shape (val), build (val), place (val)
    local Attribute, LocalPlayer, Vehicles, lane, v1
    local v2 = false
    local v3 = nil
    local v4 = nil

    for i, j in u185, v3, v4 do
        if not j.shown or not j.card then
            lane = j.lane
        elseif not j.dock then
            lane = "top"
        else
            LocalPlayer = Players.LocalPlayer
            Vehicles = workspace:FindFirstChild("Vehicles")
            v1 = false

            if LocalPlayer ~= nil then
                v1 = false

                if Vehicles ~= nil then
                    Attribute = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name
                    v1 = Vehicles:FindFirstChild(Attribute) ~= nil
                end
            end

            lane = if not v1 then "top" else "side"
        end

        if lane ~= j.lane then
            retire(j)

            j.lane = lane
            shape(j)
            build(j)
            place(j)

            j.fresh = true
            v2 = true
        end
    end

    return v2
end

local function watch()
    -- Line: 871
    -- upvalues: u201 (ref), u186 (ref), u187 (ref), u190 (ref), rehome (val), lift (val), liftSide (val), restack (val)
    -- upvalues: refade (val)
    if u201 then
        return
    end

    u201 = true
    task.spawn(function()
        -- Line: 876
        -- upvalues: u186 (upval), u187 (upval), u190 (upval), rehome (upval), lift (upval), liftSide (upval)
        -- upvalues: restack (upval), refade (upval), u201 (upval)
        local v1

        while u186 do
            if not u186.Parent then
                break
            end

            if not u187:FindFirstChild("Prompt") and not u190:FindFirstChild("Prompt") then
                break
            end

            v1 = rehome()
            lift()

            if liftSide() or v1 then
                restack()
            end

            refade()
            task.wait(0.2)
        end

        u201 = false
    end)
end

local function capacity() -- Line: 890; upvalues: u186 (ref), Players (val), anchor (val), u202 (ref), u193 (ref)
    local v1, v2
    local AbsoluteSize = u186.AbsoluteSize
    local LocalPlayer = Players.LocalPlayer
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v3 = false

    if LocalPlayer ~= nil then
        v3 = false

        if Vehicles ~= nil then
            local Attribute = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name
            v3 = Vehicles:FindFirstChild(Attribute) ~= nil
        end
    end

    local v4 = if not v3 then 0.45 else 0.38
    v3, _, v1, v2 = anchor()

    if v1 or u202 then
        v3 = math.max(v3, v1 or v3, v2 or v3)
    end

    return (AbsoluteSize.Y * v4 - (v3 - u186.AbsolutePosition.Y)) / u193
end

local function room(a1)
    -- Line: 900
    -- upvalues: sideSpot (val), u197 (ref), u195 (ref), u186 (ref), Players (val), anchor (val), u202 (ref), u193 (ref)
    local v1, v2, v3

    if a1 == "side" then
        _, _, v1 = sideSpot(u197)
        return v1 / u195
    end

    local AbsoluteSize = u186.AbsoluteSize
    local LocalPlayer = Players.LocalPlayer
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v4 = false

    if LocalPlayer ~= nil then
        v4 = false

        if Vehicles ~= nil then
            local Attribute = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name
            v4 = Vehicles:FindFirstChild(Attribute) ~= nil
        end
    end

    v1 = if not v4 then 0.45 else 0.38
    v4, _, v2, v3 = anchor()

    if v2 or u202 then
        v4 = math.max(v4, v2 or v4, v3 or v4)
    end

    return (AbsoluteSize.Y * v1 - (v4 - u186.AbsolutePosition.Y)) / u193
end

local function pump()
    -- Line: 908
    -- upvalues: u186 (ref), u185 (val), Players (val), shape (val), sideSpot (val), u197 (ref), u195 (ref)
    -- upvalues: anchor (val), u202 (ref), u193 (ref), build (val), place (val), startTimer (val), lift (val)
    -- upvalues: liftSide (val), restack (val), u201 (ref), u187 (ref), u190 (ref), rehome (val), refade (val)
    if u186 and u186.Parent then
        local AbsoluteSize, Attribute, Attribute_2, LocalPlayer, LocalPlayer_2, Vehicles, Vehicles_2, height,
            height_2, lane, lane_2, v1, v2, v3, v4, v5, v6, v7, v8
        local v9 = {top = 0, side = 0}
        local v10 = {top = 0, side = 0}
        local v11 = {}
        local v12 = nil
        local v13 = nil

        for i, j in u185, v12, v13 do
            if j.shown then
                lane = j.lane
                v8 = v9[lane]
                height_2 = j.height
                v9[lane] = v8 + (height_2 + (if not (0 < v10[j.lane]) then 0 else 8))
                lane_2 = j.lane
                v10[lane_2] = v10[lane_2] + 1
            end
        end

        v12 = nil
        v13 = nil

        for k, n in u185, v12, v13 do
            if not n.shown then
                if not n.dock then
                    v7 = "top"
                else
                    LocalPlayer = Players.LocalPlayer
                    Vehicles = workspace:FindFirstChild("Vehicles")
                    v8 = false

                    if LocalPlayer ~= nil then
                        v8 = false

                        if Vehicles ~= nil then
                            Attribute = LocalPlayer:GetAttribute("CrewChassis")
                                or "Chassis" .. LocalPlayer.Name
                            v8 = Vehicles:FindFirstChild(Attribute) ~= nil
                        end
                    end

                    v7 = if not v8 then "top" else "side"
                end

                if v11[v7] then
                    v11[v7] = true
                elseif not (3 <= v10[v7]) then
                    n.lane = v7
                    shape(n)

                    height = n.height
                    v8 = height + (if not (0 < v10[v7]) then 0 else 8)

                    if not (0 < v10[v7]) then
                        build(n)
                        place(n)

                        n.shown = true
                        n.fresh = true

                        startTimer(n, n.duration)

                        v9[v7] = v9[v7] + v8
                        v10[v7] = v10[v7] + 1
                    else
                        v1 = v9[v7] + v8

                        if v7 ~= "side" then
                            AbsoluteSize = u186.AbsoluteSize
                            LocalPlayer_2 = Players.LocalPlayer
                            Vehicles_2 = workspace:FindFirstChild("Vehicles")
                            v4 = false

                            if LocalPlayer_2 ~= nil then
                                v4 = false

                                if Vehicles_2 ~= nil then
                                    Attribute_2 = LocalPlayer_2:GetAttribute("CrewChassis")
                                        or "Chassis" .. LocalPlayer_2.Name
                                    v4 = Vehicles_2:FindFirstChild(Attribute_2) ~= nil
                                end
                            end

                            v3 = if not v4 then 0.45 else 0.38
                            v4, _, v5, v6 = anchor()

                            if v5 or u202 then
                                v4 = math.max(v4, v5 or v4, v6 or v4)
                            end

                            v2 = (AbsoluteSize.Y * v3 - (v4 - u186.AbsolutePosition.Y))
                                / u193
                        else
                            _, _, v4 = sideSpot(u197)
                            v2 = v4 / u195
                        end

                        if not (v2 < v1) then
                            build(n)
                            place(n)

                            n.shown = true
                            n.fresh = true

                            startTimer(n, n.duration)

                            v9[v7] = v9[v7] + v8
                            v10[v7] = v10[v7] + 1
                        else
                            v11[v7] = true
                        end
                    end
                else
                    v11[v7] = true
                end
            end
        end

        lift()
        liftSide()
        restack()

        if u201 then
            return
        end

        u201 = true
        task.spawn(function()
            -- Line: 876
            -- upvalues: u186 (upval), u187 (upval), u190 (upval), rehome (upval), lift (upval), liftSide (upval)
            -- upvalues: restack (upval), refade (upval), u201 (upval)
            local v1

            while u186 do
                if not u186.Parent then
                    break
                end

                if not u187:FindFirstChild("Prompt") and not u190:FindFirstChild("Prompt") then
                    break
                end

                v1 = rehome()
                lift()

                if liftSide() or v1 then
                    restack()
                end

                refade()
                task.wait(0.2)
            end

            u201 = false
        end)
    end
end

function u247(a1) -- Line: 948; upvalues: u212 (val), GuiService (val), u185 (val), retire (val), BindableEvent (val)
    if a1.closing then
        return
    end

    a1.closing = true

    if a1.handle then
        u212[a1.handle] = nil
    end

    if a1.timer then
        task.cancel(a1.timer)

        a1.timer = nil
    end

    local SelectedObject = GuiService.SelectedObject
    local v1 = false

    if SelectedObject ~= nil then
        v1 = false

        if a1.buttonObjects ~= nil then
            v1 = table.find(a1.buttonObjects, SelectedObject) ~= nil
        end
    end

    if v1 then
        GuiService.SelectedObject = nil
    end

    v1 = table.find(u185, a1)

    if v1 then
        table.remove(u185, v1)
    end

    retire(a1)
    BindableEvent:Fire()
end

local function resize()
    -- Line: 969
    -- upvalues: u186 (ref), u187 (ref), u193 (ref), u188 (ref), u192 (ref), u195 (ref), u191 (ref), u194 (ref)
    -- upvalues: u190 (ref), u198 (ref), u185 (val), shape (val), place (val), restack (val), pump (val)
    if u186 and u187 then
        local AbsoluteSize = u186.AbsoluteSize

        if not (AbsoluteSize.X < 2) and not (AbsoluteSize.Y < 2) then
            u193 = math.max(1, AbsoluteSize.Y / 1080)
            u188.Scale = u193
            u192 = math.min(380, (AbsoluteSize.X - 16) / u193)
            u187.Size = UDim2.fromOffset(u192, 0)
            u195 = if not (AbsoluteSize.Y < 540) then u193 else 0.8
            u191.Scale = u195
            u194 = math.min(380, AbsoluteSize.X * 0.45 / u195)
            u190.Size = UDim2.fromOffset(u194, 0)
            u198 = nil

            for i, j in u185 do
                if j.shown and j.card then
                    shape(j)
                    place(j)
                end
            end

            restack()
            pump()
        end
    end
end

local function ensureGui()
    -- Line: 996
    -- upvalues: u186 (ref), Players (val), u185 (val), u203 (ref), u202 (ref), u187 (ref), u188 (ref), u189 (ref)
    -- upvalues: u198 (ref), u199 (ref), u197 (ref), u196 (ref), u190 (ref), u191 (ref), resize (val)
    if u186 and u186.Parent then
        return true
    end

    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return false
    end

    local v1 = nil
    local v2 = nil

    for i, j in u185, v1, v2 do
        if j.card then
            j.card:Destroy()

            j.card = nil
            j.iconLabel = nil
            j.row = nil
            j.buttonObjects = {}
        end

        if j.timer then
            task.cancel(j.timer)

            j.timer = nil
        end

        j.shown = false
        j.fresh = false
    end

    v1 = {
        Name = "Prompts",
        DisplayOrder = 6010,
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local v3 = Instance.new("ScreenGui")

    for k, n in v1 do
        v3[k] = n
    end

    v3.Parent = PlayerGui
    u186 = v3
    u203 = nil
    u202 = false
    v1 = {
        Name = "Stack",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0),
        Size = UDim2.fromOffset(380, 0),
    }
    v2 = u186
    v3 = Instance.new("Frame")

    for m, i5 in v1 do
        v3[m] = i5
    end

    v3.Parent = v2
    u187 = v3
    v2 = u187
    v3 = Instance.new("UIScale")

    for i6, i7 in {} do
        v3[i6] = i7
    end

    v3.Parent = v2
    u188 = v3
    v1 = {
        Name = "Measure",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextTransparency = 1,
        TextWrapped = true,
        Text = "",
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.fromOffset(0, -10000),
        Size = UDim2.fromOffset(380, 0),
    }
    v2 = u187
    v3 = Instance.new("TextLabel")

    for i8, i9 in v1 do
        v3[i8] = i9
    end

    v3.Parent = v2
    u189 = v3
    u198 = nil
    u199 = nil
    u197 = "right"
    u196 = false
    v1 = {
        Name = "Side",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(0.99, 0),
        Size = UDim2.fromOffset(380, 0),
    }
    v2 = u186
    v3 = Instance.new("Frame")

    for i10, i11 in v1 do
        v3[i10] = i11
    end

    v3.Parent = v2
    v2 = v3
    v3 = Instance.new("UIScale")

    for i12, i13 in {} do
        v3[i12] = i13
    end

    v3.Parent = v2
    u191 = v3

    ;(u186:GetPropertyChangedSignal("AbsoluteSize")):Connect(resize)
    resize()

    return true
end

BindableEvent.Event:Connect(function() -- Line: 1068; upvalues: ensureGui (val), pump (val), u200 (ref), Players (val)
    if ensureGui() then
        pump()
        return
    end

    if u200 then
        return
    end

    u200 = true
    task.spawn(function() -- Line: 1077; upvalues: Players (upval), u200 (upval), ensureGui (upval), pump (upval)
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer then
            LocalPlayer:WaitForChild("PlayerGui")
        end

        u200 = false

        if ensureGui() then
            pump()
        end
    end)
end)

local function asString(a1) -- Line: 1091
    if a1 == nil then
        return ""
    end

    return (tostring(a1))
end

local function durationOf(a1) -- Line: 1098
    if type(a1) == "number" and a1 == a1 then
        return (math.max(a1, 0))
    end

    return 5
end

local function labelList(a1) -- Line: 1105; upvalues: u36 (val)
    local v1 = {}

    for i, j in u36 do
        if a1[j] then
            table.insert(v1, a1[j])
        end
    end

    return v1
end

local function sameList(a1, a2) -- Line: 1115
    if #a1 ~= #a2 then
        return false
    end

    for i, j in a1 do
        if a2[i] ~= j then
            return false
        end
    end

    return true
end

function u208.Update(a1, a2)
    -- Line: 1127
    -- upvalues: u212 (val), u36 (val), labelList (val), startTimer (val), setIcon (val), GuiService (val)
    -- upvalues: makeButtons (val), UserInputService (val), shape (val), place (val), lift (val), liftSide (val)
    -- upvalues: restack (val)
    local v1 = u212[a1]

    if v1 and not v1.closing and type(a2) == "table" then
        local Duration, GamepadEnabled, SelectedObject, SelectedObject_2, buttonObjects, labels, v2, v3

        if a2.Title ~= nil then
            local Title = a2.Title
            v1.title = if Title ~= nil then tostring(Title) else ""
        end

        if a2.Text ~= nil then
            local Text = a2.Text
            v1.text = if Text ~= nil then tostring(Text) else ""
        end

        if a2.Short ~= nil then
            local Short = a2.Short
            v1.shortText = if Short ~= nil then tostring(Short) else ""
        end

        local v4 = false

        if a2.Icon ~= nil then
            local Icon_2
            v4 = (if type(a2.Icon) ~= "string" then "" else a2.Icon) ~= v1.icon
            v1.icon = Icon_2
        end

        local v5 = false
        local v6 = nil
        local v7 = nil

        for i, j in u36, v6, v7 do
            v2 = a2[j]

            if v2 ~= nil then
                labels = v1.labels
                v3 = if type(v2) ~= "string" then nil else if v2 == "" then nil else v2
                labels[j] = v3
            end
        end

        local v8 = labelList(v1.labels)
        local buttons = v1.buttons

        if #v8 == #buttons then
            for k, n in v8 do
                if buttons[k] ~= n then
                    if true then
                        v1.buttons = v8
                        v5 = true
                    end

                    if a2.Duration ~= nil then
                        Duration = a2.Duration
                        v1.duration = if type(Duration) ~= "number" then
                            5
                        else
                            if Duration ~= Duration then 5 else math.max(Duration, 0)

                        if v1.shown then
                            startTimer(v1, v1.duration)
                        end
                    end

                    if not v1.card then
                        return
                    end

                    if v4 then
                        setIcon(v1, true)
                    end

                    if v5 then
                        SelectedObject = GuiService.SelectedObject
                        v8 = false

                        if SelectedObject ~= nil then
                            v8 = false

                            if v1.buttonObjects ~= nil then
                                v8 = table.find(v1.buttonObjects, SelectedObject) ~= nil
                            end
                        end

                        SelectedObject_2 = GuiService.SelectedObject
                        v6 = false

                        if SelectedObject_2 ~= nil then
                            v6 = false

                            if v1.buttonObjects ~= nil then
                                v6 = table.find(v1.buttonObjects, SelectedObject_2) ~= nil
                            end
                        end

                        if v6 then
                            GuiService.SelectedObject = nil
                        end

                        makeButtons(v1, true)

                        if v8 and v1.focus then
                            GamepadEnabled = UserInputService.GamepadEnabled
                                and not UserInputService.MouseEnabled

                            if GamepadEnabled then
                                buttonObjects = v1.buttonObjects and v1.buttonObjects[1]

                                if buttonObjects
                                    and buttonObjects.Parent
                                    and buttonObjects:IsDescendantOf(game) then
                                    GuiService.SelectedObject = buttonObjects
                                end
                            end
                        end
                    end

                    shape(v1)
                    place(v1)
                    lift()
                    liftSide()
                    restack()

                    return
                end
            end

            v6 = true
        else
            v6 = false
        end

        if not v6 then
            v1.buttons = v8
            v5 = true
        end

        if a2.Duration ~= nil then
            Duration = a2.Duration
            v1.duration = if type(Duration) ~= "number" then
                5
            else
                if Duration ~= Duration then 5 else math.max(Duration, 0)

            if v1.shown then
                startTimer(v1, v1.duration)
            end
        end

        if not v1.card then
            return
        end

        if v4 then
            setIcon(v1, true)
        end

        if v5 then
            SelectedObject = GuiService.SelectedObject
            v8 = false

            if SelectedObject ~= nil then
                v8 = false

                if v1.buttonObjects ~= nil then
                    v8 = table.find(v1.buttonObjects, SelectedObject) ~= nil
                end
            end

            SelectedObject_2 = GuiService.SelectedObject
            v6 = false

            if SelectedObject_2 ~= nil then
                v6 = false

                if v1.buttonObjects ~= nil then
                    v6 = table.find(v1.buttonObjects, SelectedObject_2) ~= nil
                end
            end

            if v6 then
                GuiService.SelectedObject = nil
            end

            makeButtons(v1, true)

            if v8 and v1.focus then
                GamepadEnabled = UserInputService.GamepadEnabled and not UserInputService.MouseEnabled

                if GamepadEnabled then
                    buttonObjects = v1.buttonObjects and v1.buttonObjects[1]

                    if buttonObjects and buttonObjects.Parent and buttonObjects:IsDescendantOf(game) then
                        GuiService.SelectedObject = buttonObjects
                    end
                end
            end
        end

        shape(v1)
        place(v1)
        lift()
        liftSide()
        restack()
    end
end

function u208.Close(a1) -- Line: 1186; upvalues: u212 (val), u247 (ref)
    local v1 = u212[a1]

    if v1 then
        u247(v1)
    end
end

function u208.IsOpen(a1) -- Line: 1193; upvalues: u212 (val)
    local v1 = u212[a1]
    local v2 = false

    if v1 ~= nil then
        v2 = not v1.closing
    end

    return v2
end

function v3.Avoid(a1) -- Line: 1198; upvalues: u207 (val)
    if typeof(a1) == "Instance" and a1:IsA("GuiObject") then
        u207[a1] = true
    end
end

function v3.Escape(a1) -- Line: 1204
    return ((((((if a1 ~= nil then tostring(a1) else ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")):gsub("\"", "&quot;")):gsub("'", "&apos;"))
end

function v3.Send(a1)
    -- Line: 1208
    -- upvalues: RunService (val), u36 (val), labelList (val), u185 (val), startTimer (val), u208 (val), u212 (val)
    -- upvalues: BindableEvent (val)
    local v1

    if RunService:IsServer() then
        warn("Prompt.Send only runs on the client")
        return nil
    end

    if type(a1) ~= "table" then
        return nil
    end

    local v2 = {lane = "top"}
    local Title = a1.Title
    v2.title = if Title ~= nil then tostring(Title) else ""
    local Text = a1.Text
    v2.text = if Text ~= nil then tostring(Text) else ""
    v2.icon = if type(a1.Icon) ~= "string" then "" else a1.Icon
    local Duration = a1.Duration
    v2.duration = if type(Duration) ~= "number" then
        5
    else
        if Duration ~= Duration then 5 else math.max(Duration, 0)
    v2.callback = a1.Callback
    v2.rich = a1.RichText == true
    v2.keep = a1.KeepOpen == true
    v2.focus = a1.Focus == true
    v2.dock = a1.Dock == true
    local Short = a1.Short
    v2.shortText = if Short ~= nil then tostring(Short) else ""
    v2.labels = {}
    v2.buttons = {}
    v2.buttonObjects = {}

    for i, j in u36 do
        v1 = a1[j]

        if type(v1) == "string" and v1 ~= "" then
            v2.labels[j] = v1
        end
    end

    v2.buttons = labelList(v2.labels)

    if #v2.buttons == 0 and v2.callback == nil then
        for k, n in u185 do
            if #n.buttons == 0
                and n.callback == nil
                and n.rich == v2.rich
                and n.title == v2.title
                and n.text == v2.text
                and n.icon == v2.icon then
                if n.shown then
                    startTimer(n, v2.duration)
                end

                return n.handle
            end
        end
    end

    local v3 = setmetatable(
        {},
        u208
    )
    u212[v3] = v2
    v2.handle = v3

    table.insert(u185, v2)
    BindableEvent:Fire()

    return v3
end

return v3