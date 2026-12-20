-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageSkin.Topbar
-- Decompile time: 99.20 ms

local GuiService = game:GetService("GuiService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextService = game:GetService("TextService")
local UserInputService = game:GetService("UserInputService")
local Theme = require(script.Parent.Theme)
local Skin = require(script.Parent.Skin)
local v1 = {}
local u35 = Color3.fromRGB(35, 35, 35)
local u40 = Color3.fromRGB(60, 60, 60)
local u45 = Color3.fromRGB(227, 208, 110)
local u50 = Color3.fromRGB(155, 146, 255)
local u51 = {{1000000000000, "T"}, {1000000000, "B"}, {1000000, "M"}, {1000, "K"}}
local u106 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(88, 149, 156)),
    ColorSequenceKeypoint.new(0.18, Color3.fromRGB(208, 244, 255)),
    ColorSequenceKeypoint.new(0.64, Color3.fromRGB(155, 189, 212)),
    ColorSequenceKeypoint.new(0.83, Color3.fromRGB(208, 244, 255)),
    (ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 149, 156))),
})
local u107 = {
    {pad = 12, gap = 6, text = 0.4, budget = 0},
    {pad = 10, gap = 5, text = 0.36, budget = 0},
    {pad = 8, gap = 4, text = 0.36, budget = 0},
    {pad = 10, gap = 5, text = 0.38, budget = 4},
    {pad = 8, gap = 4, text = 0.36, budget = 4},
    {pad = 6, gap = 3, text = 0.34, budget = 4},
}
local u114 = {{"Garage", "Dealership"}, {"Tier"}, {"Tutorial"}}
local u122 = {{"Codes", "Shop"}, {"DailyRewards"}, {"XP"}}
local u130 = {"LeftButtons", "CenterLeft", "CenterRight", "RightButtons"}
local u135 = {"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}

local function round(a1) -- Line: 54
    return (math.floor(a1 + 0.5))
end

local function themeColor() -- Line: 58; upvalues: ReplicatedStorage (val), Theme (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME.Value or Theme.accent
end

local u142 = {}
local u143 = 0

local function textWidth(a1, a2, a3) -- Line: 66; upvalues: u142 (val), TextService (val), u143 (ref)
    if a1 == "" then
        return 0
    end

    local v1 = a1 .. "|" .. (tostring(a2)) .. "|" .. a3
    local v2 = u142[v1]

    if v2 then
        return v2
    end

    local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
    GetTextBoundsParams.Text = a1
    GetTextBoundsParams.Font = a2
    GetTextBoundsParams.Size = a3
    GetTextBoundsParams.Width = 100000
    local success, err = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams)
    v2 = success and math.ceil(err.X) or math.ceil(#a1 * a3 * 0.6)

    if u143 > 400 then
        table.clear(u142)

        u143 = 0
    end

    u142[v1] = v2
    u143 = u143 + 1

    return v2
end

local function suffix(a1) -- Line: 91; upvalues: u51 (val)
    local v1, v2, v3

    for i, j in u51 do
        if j[1] <= a1 then
            v1 = a1 / j[1]
            v3 = 10 ^ (if not (v1 >= 100) then if not (v1 >= 10) then 2 else 1 else 0)

            return string.format("%." .. v2 .. "f%s", math.floor(v1 * v3) / v3, j[2])
        end
    end

    return (tostring((math.floor(a1))))
end

local function amountParts(a1) -- Line: 103
    local v1, v2 = a1:match("^%s*([%d,]+)(.*)$")
    local v3 = v1 and v1:gsub(",", "")
    v1 = v3 and tonumber(v3)

    if not v1 then
        return nil, a1, nil
    end

    return v1, (v2:gsub("%s+$", "")), v3
end

local function shortAmount(a1) -- Line: 113; upvalues: suffix (val)
    local v1, v2
    local v3, v4 = a1:match("^%s*([%d,]+)(.*)$")
    local v5 = v3 and v3:gsub(",", "")
    v3 = v5 and tonumber(v5)

    if v3 then
        v1 = v3
        v2 = v4:gsub("%s+$", "")
    else
        v1 = nil
        v2 = a1
    end

    if not v1 then
        return a1
    end

    return (suffix(v1)) .. v2
end

local function fullAmount(a1) -- Line: 121; upvalues: Skin (val)
    local v1, v2, v3
    local v4, v5 = a1:match("^%s*([%d,]+)(.*)$")
    local v6 = v4 and v4:gsub(",", "")
    v4 = v6 and tonumber(v6)

    if v4 then
        v1 = v4
        v2 = v5:gsub("%s+$", "")
        v3 = v6
    else
        v1 = nil
        v2 = a1
        v3 = nil
    end

    if not v1 then
        return a1
    end

    return (Skin.thousands(v3)) .. v2
end

local function labelOf(a1) -- Line: 129
    if a1:IsA("TextLabel") then
        return a1
    end

    local TextLabel = a1:FindFirstChild("TextLabel")

    return TextLabel and TextLabel:IsA("TextLabel") and TextLabel or nil
end

local function mobile() -- Line: 138; upvalues: UserInputService (val), Skin (val)
    local v1 = true

    if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        v1 = Skin.phone()
    end

    return v1
end

local function leftInset(a1) -- Line: 142; upvalues: GuiService (val)
    local success, err = pcall(function() -- Line: 143; upvalues: GuiService (upval)
        return GuiService.TopbarInset
    end)

    if success and typeof(err) == "Rect" and 0 < err.Width then
        return (math.max(0, err.Min.X - (a1 and a1.AbsolutePosition.X or 0)))
    end

    return 120
end

local function scaled(a1) -- Line: 153; upvalues: Skin (val)
    return (math.floor(a1 * (Skin.resolution()) + 0.5))
end

local function bandOf(a1) -- Line: 157; upvalues: UserInputService (val), GuiService (val), Skin (val)
    local CurrentCamera = workspace.CurrentCamera
    local TouchEnabled = UserInputService.TouchEnabled

    if TouchEnabled then
        TouchEnabled = false

        if CurrentCamera ~= nil then
            TouchEnabled = CurrentCamera.ViewportSize.Y <= 600
        end
    end

    local v1 = math.max(math.floor(a1.AbsoluteSize.Y + 0.5), 36)

    if TouchEnabled then
        return 6, v1
    end

    local success, err = pcall(function() -- Line: 164; upvalues: GuiService (upval)
        return GuiService.TopbarInset
    end)

    if success and typeof(err) == "Rect" and 50 <= err.Height then
        return 12,
            (math.max(math.floor(err.Height - 14 + 0.5), 36, (math.floor(44 * (Skin.resolution()) + 0.5))))
    end

    return 8, v1
end

function v1.apply(a1, a2)
    -- Line: 173
    -- upvalues: u130 (val), leftInset (val), Skin (val), Theme (val), u35 (val), u135 (val), ReplicatedStorage (val)
    -- upvalues: TextService (val), u40 (val), u45 (val), u50 (val), shortAmount (val), u106 (val), textWidth (val)
    -- upvalues: bandOf (val), u107 (val), UserInputService (val), u114 (val), u122 (val), GuiService (val)
    local None, UIScale, v1
    local TopBar = a2:FindFirstChild("TopBar")
    local FrameBar = TopBar

    if FrameBar then
        FrameBar = TopBar:FindFirstChild("FrameBar")
    end

    if not FrameBar then
        return nil
    end

    local FrameBarBG = FrameBar:FindFirstChild("FrameBarBG")
    local ViewServerButton = FrameBar:FindFirstChild("ViewServerButton")
    local ViewServerButtonBG = FrameBar:FindFirstChild("ViewServerButtonBG")
    local u261 = {}

    for i, j in u130 do
        v1 = FrameBar:FindFirstChild(j)

        if not v1 then
            return nil
        end

        u261[j] = v1
    end

    local TopBarLayout = FrameBar:FindFirstChild("TopBarLayout")

    if TopBarLayout and TopBarLayout:IsA("LocalScript") then
        a1:set(TopBarLayout, "Enabled", false)
    end

    local u304 = {}
    local v2 = nil
    local v3 = nil

    for k, n in u261, v2, v3 do
        None = Enum.AutomaticSize.None
        a1:set(n, "AutomaticSize", None)
        a1:set(n, "BackgroundTransparency", 1)

        UIScale = n:FindFirstChildOfClass("UIScale") or a1:make(
            "UIScale",
            {Name = "SkinScale", Parent = n}
        )
        u304[k] = UIScale
    end

    local u265 = {top = 8, h = 36, scale = 1, shed = {}}
    local u267 = {}
    local u244 = {}
    local u69 = false
    local u237 = false
    local u71 = nil

    local function queue() -- Line: 210; upvalues: u69 (ref), u237 (ref), a1 (val), u71 (ref)
        u69 = true

        if u237 then
            return
        end

        u237 = true
        task.defer(function() -- Line: 216; upvalues: u69 (upval), a1 (upval), u71 (upval), u237 (upval)
            while u69 do
                if not a1.on then
                    break
                end

                u69 = false
                u71()
            end

            u237 = false
        end)
    end

    local function normalBackdrop() -- Line: 225; upvalues: leftInset (upval), TopBar (val), Skin (upval), u265 (val)
        local v1 = leftInset(TopBar)
        local v2 = math.floor(10 * (Skin.resolution()) + 0.5)

        return {
            Size = UDim2.new(1, -(v1 + v2 * 2), 0, u265.h),
            Position = UDim2.new(1, -v2, 0, u265.top + math.floor(u265.h / 2 + 0.5)),
        }
    end

    if FrameBarBG then
        a1:panel(FrameBarBG, Theme.base, 0.05)
        a1:shadow(FrameBarBG, 0.35)
        a1:dots((FrameBarBG:FindFirstChild("BG")))
        a1:set(FrameBarBG, "AnchorPoint", (Vector2.new(1, 0.5)))

        local function dealerMode() -- Line: 239; upvalues: a1 (val), FrameBarBG (val)
            return 0 < a1:legacyOf(FrameBarBG, "Size").Y.Scale
        end

        a1:map(
            FrameBarBG,
            "Size",
            function(a1) -- Line: 242; upvalues: normalBackdrop (val)
                if 0 < a1.Y.Scale then
                    return a1
                end

                return normalBackdrop().Size
            end
        )

        a1:map(
            FrameBarBG,
            "Position",
            function(a1_2) -- Line: 248; upvalues: a1 (val), FrameBarBG (val), normalBackdrop (val)
                if 0 < a1:legacyOf(FrameBarBG, "Size").Y.Scale then
                    return a1_2
                end

                return normalBackdrop().Position
            end
        )

        shared.topbarBackdropNormal = normalBackdrop
    end

    local function hover(a1_2, a2) -- Line: 257; upvalues: a1 (val), u35 (upval), Theme (upval)
        if not a1_2:IsA("GuiButton") then
            return
        end

        a1:set(a1_2, "AutoButtonColor", false)

        a1:connect(
            a1_2.MouseEnter,
            function() -- Line: 262; upvalues: a1 (upval), a1_2 (val), u35 (upval), a2 (val)
                a1:set(a1_2, "BackgroundColor3", u35)
                a1:edgeBoost(a2, 0.18)
            end
        )

        a1:connect(
            a1_2.MouseLeave,
            function() -- Line: 266; upvalues: a1 (upval), a1_2 (val), Theme (upval), a2 (val)
                a1:set(a1_2, "BackgroundColor3", Theme.tile)
                a1:edgeBoost(a2, 0)
            end
        )
    end

    local function tile(a1_2, a2) -- Line: 272; upvalues: a1 (val), u135 (upval), Theme (upval), hover (val)
        a1:set(a1_2, "AutomaticSize", Enum.AutomaticSize.None)
        a1:flat(a1_2)

        local UIPadding = a1_2:FindFirstChildOfClass("UIPadding")

        if UIPadding then
            local v1

            for i, j in u135 do
                v1 = UDim.new()
                a1:set(UIPadding, j, v1)
            end
        end

        for k, n in a1_2:GetChildren() do
            if n:IsA("GuiObject") and n.Name == "Stripes" then
                a1:fade(n, "BackgroundTransparency")
            end
        end

        if not a2 then
            a1:lift(a1_2)
            return
        end

        a1:set(a1_2, "BackgroundColor3", Theme.tile)
        a1:surface(a1_2, a2)
        hover(a1_2, nil)
    end

    local function bare(a1_2) -- Line: 296; upvalues: a1 (val), u135 (upval)
        a1:set(a1_2, "AutomaticSize", Enum.AutomaticSize.None)
        a1:clean(a1_2)

        local UIPadding = a1_2:FindFirstChildOfClass("UIPadding")

        if UIPadding then
            local v1

            for i, j in u135 do
                v1 = UDim.new()
                a1:set(UIPadding, j, v1)
            end
        end
    end

    local function textStyle(a1_2, a2) -- Line: 307; upvalues: a1 (val), Theme (upval), u135 (upval)
        local v1
        a1:set(a1_2, "FontFace", Theme.bold)
        a1:set(a1_2, "TextScaled", false)
        a1:set(a1_2, "TextWrapped", false)
        a1:set(a1_2, "AutomaticSize", Enum.AutomaticSize.None)
        a1:set(a1_2, "TextStrokeTransparency", 1)
        a1:set(a1_2, "BackgroundTransparency", 1)
        a1:flat(a1_2)

        local v2, v3 = a2, a1_2

        for i, j in a1_2:GetChildren() do
            if j:IsA("UITextSizeConstraint") then
                a1:set(j, "MaxTextSize", 100)
            elseif j:IsA("UIPadding") then
                for k, n in u135 do
                    v1 = UDim.new()
                    a1:set(j, n, v1)
                end
            end
        end

        if v2 then
            a1:set(v3, "TextColor3", v2)
        end
    end

    local function navLabel(a1_2, a2, a3) -- Line: 329; upvalues: a1 (val), Skin (upval), Theme (upval)
        local u10

        if a3.Name ~= "LeftButtons" then
            u10 = nil
        else
            u10 = a1:underline(a1_2, false)

            if not u10 then
                u10 = nil
            end
        end

        a1:map(
            a2,
            "TextColor3",
            function(a1) -- Line: 331; upvalues: Skin (upval), u10 (val), Theme (upval)
                local v1 = Skin.isTheme(a1)

                if u10 then
                    u10.Visible = v1
                end

                if u10 and not v1 and not (0.9 < (Skin.brightness(a1))) then
                    return Theme.text2
                end

                return Theme.text
            end
        )
    end

    local function amounts(a1_2, a2)
        -- Line: 343
        -- upvalues: ReplicatedStorage (upval), a1 (val), Theme (upval), Skin (upval), TextService (upval)
        local v1, v2, v3, v4
        local THEME = ReplicatedStorage:FindFirstChild("THEME")
        local THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
        local u402 = a1:make(
            "Frame",
            {
                Name = "SkinAmounts",
                BorderSizePixel = 0,
                Visible = false,
                ZIndex = 20,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, 0, 1, 6),
                Size = UDim2.fromOffset(250, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundColor3 = Theme.panel,
                Parent = a1_2,
            }
        )

        a1:make(
            "UICorner",
            {CornerRadius = UDim.new(0, 6), Parent = u402}
        )

        a1:shadow(u402, nil, true)

        local u60 = a1:make(
            "UIScale",
            {Name = "SkinScale", Scale = Skin.resolution(), Parent = u402}
        )
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            a1:connect(
                CurrentCamera:GetPropertyChangedSignal("ViewportSize"),
                function() -- Line: 364; upvalues: u60 (val), Skin (upval)
                    u60.Scale = Skin.resolution()
                end
            )
        end

        a1:make(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, 12),
                PaddingRight = UDim.new(0, 12),
                PaddingTop = UDim.new(0, 9),
                PaddingBottom = UDim.new(0, 9),
                Parent = u402,
            }
        )

        a1:make(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 5),
                Parent = u402,
            }
        )

        local function text(a1_2) -- Line: 380; upvalues: u402 (val), a1 (upval)
            a1_2.BackgroundTransparency = 1
            a1_2.ZIndex = 21
            local Parent = a1_2.Parent or u402
            a1_2.Parent = Parent

            return a1:make("TextLabel", a1_2)
        end

        local u411 = {}
        local u442 = {}
        local v5 = nil
        local v6 = nil

        for i, j in a2, v5, v6 do
            v2 = a1:make(
                "Frame",
                {
                    Name = "row",
                    BackgroundTransparency = 1,
                    ZIndex = 21,
                    Size = UDim2.new(1, 0, 0, 18),
                    LayoutOrder = i,
                    Parent = u402,
                }
            )
            v3 = {
                Name = "name",
                TextSize = 12,
                Text = if j.button.Name ~= "Yen" then "QUID" else "YEN",
                FontFace = Theme.bold,
                TextXAlignment = Enum.TextXAlignment.Left,
                Size = UDim2.fromScale(0.4, 1),
                Parent = v2,
                BackgroundTransparency = 1,
                ZIndex = 21,
            }
            v3.Parent = v3.Parent or u402
            u411[i] = (a1:make("TextLabel", v3))
            v3 = {
                Name = "amount",
                TextSize = 14,
                FontFace = Theme.bold,
                TextColor3 = j.color,
                TextXAlignment = Enum.TextXAlignment.Right,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.fromScale(1, 0),
                Size = UDim2.fromScale(0.6, 1),
                Parent = v2,
                BackgroundTransparency = 1,
                ZIndex = 21,
            }
            v3.Parent = v3.Parent or u402
            u442[i] = (a1:make("TextLabel", v3))
        end

        local u132 = a1:make(
            "Frame",
            {
                Name = "divider",
                BorderSizePixel = 0,
                LayoutOrder = 10,
                Visible = false,
                ZIndex = 21,
                Size = UDim2.new(1, 0, 0, 1),
                Parent = u402,
            }
        )
        local u133 = {}

        for k, n in {
            "Earn it from daily missions, rewards, the wheel and codes.",
            "Spend it on crates and cosmetics.",
        } do
            v4 = {
                Name = "note",
                TextSize = 12,
                TextWrapped = true,
                Visible = false,
                Text = n,
                FontFace = Theme.medium,
                TextColor3 = Theme.text2,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                Size = UDim2.new(1, 0, 0, 14),
                LayoutOrder = 10 + k,
                BackgroundTransparency = 1,
                ZIndex = 21,
            }
            v4.Parent = v4.Parent or u402
            u133[k] = (a1:make("TextLabel", v4))
        end

        task.spawn(function() -- Line: 443; upvalues: u133 (val), TextService (upval)
            local GetTextBoundsParams, err, new, success, v1

            for i, j in u133 do
                GetTextBoundsParams = Instance.new("GetTextBoundsParams")
                GetTextBoundsParams.Text = j.Text
                GetTextBoundsParams.Font = j.FontFace
                GetTextBoundsParams.Size = j.TextSize
                GetTextBoundsParams.Width = 226
                v1 = TextService
                success, err = pcall(TextService.GetTextBoundsAsync, v1, GetTextBoundsParams)

                if success and j.Parent then
                    new = UDim2.new
                    j.Size = new(1, 0, 0, math.ceil(err.Y) + 2)
                end
            end
        end)

        local function paint()
            -- Line: 456
            -- upvalues: THEME (val), Theme (upval), THEME_ALT (val), u411 (val), u132 (val)
            local Value = THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
            local Value_2 = THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value
                or Theme.second

            for i, j in u411 do
                j.TextColor3 = Value
            end

            u132.BackgroundColor3 = Value_2
        end

        local function fill() -- Line: 464; upvalues: a2 (val), u442 (val), a1 (upval), Skin (upval)
            local v1, v2, v3, v4, v5, v6, v7, v8
            local v9 = nil
            local v10 = nil

            for i, j in a2, v9, v10 do
                v5 = u442[i]
                v6 = a1:legacyOf(j.label, "Text")
                v2, v3 = v6:match("^%s*([%d,]+)(.*)$")
                v4 = v2 and v2:gsub(",", "")
                v2 = v4 and tonumber(v4)

                if v2 then
                    v7 = v2
                    v8 = v3:gsub("%s+$", "")
                    v1 = v4
                else
                    v7 = nil
                    v8 = v6
                    v1 = nil
                end

                v5.Text = if v7 then (Skin.thousands(v1)) .. v8 else v6
            end
        end

        local Value = THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
        local Value_2 = THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value
            or Theme.second

        for m, i5 in u411 do
            i5.TextColor3 = Value
        end

        u132.BackgroundColor3 = Value_2
        fill()

        for i6, i7 in {THEME, THEME_ALT} do
            if i7 and i7:IsA("Color3Value") then
                a1:connect(i7.Changed, paint)
            end
        end

        local v7 = v1:FindFirstChild("InfoPds")

        if v7 then
            a1:map(
                v7,
                "Visible",
                function() -- Line: 478
                    return false
                end
            )
        end

        local u220 = {}

        local function sync() -- Line: 483; upvalues: u220 (val), a2 (val), u402 (val), u132 (val), u133 (val)
            local v1
            local v2 = false

            for i, j in u220 do
                v2 = v2 or j
            end

            local v3 = nil

            for k, n in a2 do
                if n.button.Name == "Pounds" and u220[k] then
                    v3 = true
                end
            end

            u402.Visible = v2
            u132.Visible = v3 == true
            local v4 = nil
            local v5 = nil

            for m, i5 in u133, v4, v5 do
                v1 = v3 == true
                i5.Visible = v1
            end
        end

        for i8, i9 in a2 do
            a1:connect(i9.label:GetPropertyChangedSignal("Text"), fill)

            a1:connect(
                i9.button.MouseEnter,
                function() -- Line: 502; upvalues: u220 (val), i8 (val), sync (val)
                    u220[i8] = true
                    sync()
                end
            )

            a1:connect(
                i9.button.MouseLeave,
                function() -- Line: 506; upvalues: u220 (val), i8 (val), sync (val)
                    u220[i8] = false
                    task.defer(sync)
                end
            )

            a1:connect(
                i9.button.InputBegan,
                function(a1) -- Line: 510; upvalues: u220 (val), i8 (val), sync (val)
                    if a1.UserInputType == Enum.UserInputType.Touch then
                        u220[i8] = true
                        sync()
                    end
                end
            )

            a1:connect(
                i9.button.InputEnded,
                function(a1) -- Line: 516; upvalues: u220 (val), i8 (val), sync (val)
                    if a1.UserInputType == Enum.UserInputType.Touch then
                        u220[i8] = false
                        sync()
                    end
                end
            )
        end
    end

    local function addItem(a1_2, a2)
        -- Line: 525
        -- upvalues: u244 (val), a1 (val), u40 (upval), u135 (upval), bare (val), textStyle (val), u45 (upval)
        -- upvalues: u50 (upval), shortAmount (upval), queue (val), amounts (val), Theme (upval), u106 (upval)
        -- upvalues: tile (val), Skin (upval), u265 (val)
        if a1_2:IsA("GuiObject") and not u244[a1_2] then
            local v1 = {item = a1_2, group = a2}
            local Name = a1_2.Name

            if a1_2:GetAttribute("divider") then
                v1.kind = "divider"
                a1:set(a1_2, "BackgroundColor3", u40)
                a1:set(a1_2, "BackgroundTransparency", 0)
                a1:flat(a1_2)
            else
                local v2, v3

                if Name == "Frame2" then
                    local TextLabel, lines, v4, v5
                    v1.kind = "currency"

                    a1:set(a1_2, "BackgroundTransparency", 1)
                    a1:set(a1_2, "AutomaticSize", Enum.AutomaticSize.None)
                    a1:flat(a1_2)

                    local UIPadding = a1_2:FindFirstChildOfClass("UIPadding")

                    if UIPadding then
                        local v6

                        for m, i5 in u135 do
                            v4 = a1
                            v6 = UDim.new()

                            v4:set(UIPadding, i5, v6)
                        end
                    end

                    v1.lines = {}
                    v3 = {"Yen", "Pounds"}
                    local v7 = nil
                    local v8 = nil

                    for i6, i7 in v3, v7, v8 do
                        v2 = a1_2:FindFirstChild(i7)
                        v4 = v2

                        if v4 then
                            if not v2:IsA("TextLabel") then
                                TextLabel = v2:FindFirstChild("TextLabel")
                                v4 = TextLabel and TextLabel:IsA("TextLabel") and TextLabel or nil
                            else
                                v4 = v2
                            end
                        end

                        if v2 and v4 then
                            bare(v2)
                            textStyle(v4, not (i7 ~= "Yen") and u45 or u50)
                            a1:set(v4, "TextXAlignment", Enum.TextXAlignment.Center)
                            a1:set(v4, "AnchorPoint", (Vector2.new(0.5, 0.5)))
                            a1:transform(v4, "suffix", shortAmount)

                            lines = v1.lines
                            v5 = {button = v2, label = v4}
                            v5.color = not (i7 ~= "Yen") and u45 or u50

                            table.insert(lines, v5)
                            a1:connect(v4:GetPropertyChangedSignal("Text"), queue)
                        end
                    end

                    amounts(a1_2, v1.lines)
                elseif Name == "Frame1" then
                    v1.kind = "level"
                    bare(a1_2)

                    local Level = a1_2:FindFirstChild("Level")
                    v1.button = Level

                    if Level then
                        a1:set(Level, "BackgroundTransparency", 1)
                        a1:flat(Level)

                        v1.title = Level:FindFirstChild("Level")
                        v1.xp = Level:FindFirstChild("XP")
                        v1.track = Level:FindFirstChild("LevelBar")

                        if v1.title then
                            textStyle(v1.title, Theme.text)
                            a1:set(v1.title, "TextXAlignment", Enum.TextXAlignment.Left)
                            a1:set(v1.title, "AnchorPoint", (Vector2.new(0, 0.5)))
                            a1:connect(v1.title:GetPropertyChangedSignal("Text"), queue)
                        end

                        if v1.xp then
                            textStyle(v1.xp, Theme.text2)
                            a1:commas(v1.xp)
                            a1:set(v1.xp, "FontFace", Theme.medium)
                            a1:set(v1.xp, "TextXAlignment", Enum.TextXAlignment.Left)
                            a1:set(v1.xp, "AnchorPoint", (Vector2.new(0, 0.5)))
                            a1:connect(v1.xp:GetPropertyChangedSignal("Text"), queue)
                        end

                        if v1.track then
                            a1:set(v1.track, "BackgroundColor3", Theme.line)
                            a1:set(v1.track, "BackgroundTransparency", 0)
                            a1:set(v1.track, "AnchorPoint", (Vector2.new(0, 0.5)))
                            a1:flat(v1.track)

                            local Progress = v1.track:FindFirstChild("Progress")

                            if Progress then
                                a1:set(Progress, "BackgroundColor3", Theme.text)
                                a1:set(Progress, "BackgroundTransparency", 0)
                                a1:flat(Progress)

                                a1:make(
                                    "UIGradient",
                                    {Name = "SkinFill", Color = u106, Parent = Progress}
                                )
                            end
                        end
                    end
                elseif not a1_2:IsA("TextLabel") then
                    local TextLabel_3, v9, v10
                    tile(a1_2)

                    local ImageLabel = a1_2:FindFirstChild("ImageLabel")
                    v3 = ImageLabel and ImageLabel:IsA("ImageLabel") and ImageLabel or nil
                    v2 = v3

                    if a1_2:IsA("ImageButton") and not v2 and a1_2.Image ~= "" then
                        v2 = a1:make(
                            "ImageLabel",
                            {
                                Name = "SkinIcon",
                                BackgroundTransparency = 1,
                                Image = a1_2.Image,
                                ImageColor3 = a1_2.ImageColor3,
                                ScaleType = Enum.ScaleType.Fit,
                                ZIndex = a1_2.ZIndex + 1,
                                Parent = a1_2,
                            }
                        )
                        a1:set(a1_2, "ImageTransparency", 1)

                        local u464 = v2
                        a1:connect(
                            a1_2:GetPropertyChangedSignal("Image"),
                            function() -- Line: 622; upvalues: u464 (val), a1 (upval), a1_2 (val)
                                u464.Image = a1:legacyOf(a1_2, "Image")
                            end
                        )
                    end

                    if not a1_2:IsA("TextLabel") then
                        local TextLabel_2 = a1_2:FindFirstChild("TextLabel")
                        v3 = TextLabel_2 and TextLabel_2:IsA("TextLabel") and TextLabel_2 or nil
                    else
                        v3 = a1_2
                    end

                    if a1_2:GetAttribute("fixed")
                        or v3 and not v3.Visible and a1_2:IsA("ImageButton") then
                        v3 = nil
                    end

                    if a1_2:IsA("TextButton") and v3 then
                        a1:set(a1_2, "TextTransparency", 1)
                    end

                    v1.kind = "button"
                    v1.icon = v2
                    v1.label = v3

                    if v2 then
                        a1:set(v2, "ScaleType", Enum.ScaleType.Fit)
                    end

                    if v3 then
                        local u590
                        textStyle(v3, nil)
                        a1:set(v3, "TextXAlignment", Enum.TextXAlignment.Left)
                        a1:set(v3, "AnchorPoint", (Vector2.new(0, 0.5)))
                        a1:connect(v3:GetPropertyChangedSignal("Text"), queue)

                        if a2.Name ~= "LeftButtons" then
                            u590 = nil
                        else
                            u590 = a1:underline(a1_2, false)

                            if not u590 then
                                u590 = nil
                            end
                        end

                        a1:map(
                            v3,
                            "TextColor3",
                            function(a1) -- Line: 331; upvalues: Skin (upval), u590 (val), Theme (upval)
                                local v1 = Skin.isTheme(a1)

                                if u590 then
                                    u590.Visible = v1
                                end

                                if u590 and not v1 and not (0.9 < (Skin.brightness(a1))) then
                                    return Theme.text2
                                end

                                return Theme.text
                            end
                        )
                    end

                    for i, j in a1_2:GetChildren() do
                        if j:IsA("GuiObject") and j:GetAttribute("dropdown") then
                            v1.dropdown = j

                            for k, n in j:GetChildren() do
                                if n:IsA("TextButton") then
                                    tile(n, true)
                                    a1:dots(n:FindFirstChild("BG"), true)

                                    if not n:IsA("TextLabel") then
                                        TextLabel_3 = n:FindFirstChild("TextLabel")
                                        v3 = TextLabel_3 and TextLabel_3:IsA("TextLabel") and TextLabel_3
                                            or nil
                                    else
                                        v3 = n
                                    end

                                    if v3 then
                                        a1:label(v3, Enum.FontWeight.Bold, Theme.text)
                                        a1:fit(v3, 0.42, n)
                                    end
                                elseif n:IsA("UIListLayout") then
                                    v9 = a1
                                    v10 = UDim.new(0, 2)

                                    v9:set(n, "Padding", v10)
                                end
                            end
                        end
                    end
                else
                    v1.kind = "text"
                    textStyle(a1_2, Theme.text2)
                    a1:set(a1_2, "TextXAlignment", Enum.TextXAlignment.Center)
                    a1:connect(a1_2:GetPropertyChangedSignal("Text"), queue)
                end
            end

            a1:map(
                a1_2,
                "Visible",
                function(a1) -- Line: 665; upvalues: u265 (upval), a1_2 (val)
                    return a1 and not u265.shed[a1_2]
                end
            )

            a1:connect(a1_2:GetPropertyChangedSignal("Visible"), queue)

            u244[a1_2] = v1
        end
    end

    local v4 = nil
    local v5 = nil

    for m, i5 in u261, v4, v5 do
        for i6, i7 in i5:GetChildren() do
            addItem(i7, i5)
        end

        a1:connect(
            i5.ChildAdded,
            function(a1_2) -- Line: 676; upvalues: a1 (val), i5 (val), addItem (val), u69 (ref), u237 (ref), u71 (ref)
                task.defer(function()
                    -- Line: 677
                    -- upvalues: a1 (upval), a1_2 (val), i5 (upval), addItem (upval), u69 (upval), u237 (upval)
                    -- upvalues: u71 (upval)
                    if a1.on and a1_2.Parent == i5 then
                        addItem(a1_2, i5)

                        u69 = true

                        if u237 then
                            return
                        end

                        u237 = true
                        task.defer(function()
                            -- Line: 216
                            -- upvalues: u69 (upval), a1 (upval), u71 (upval), u237 (upval)
                            while u69 do
                                if not a1.on then
                                    break
                                end

                                u69 = false
                                u71()
                            end

                            u237 = false
                        end)
                    end
                end)
            end
        )

        a1:connect(
            i5.ChildRemoved,
            function(a1_2) -- Line: 684; upvalues: u244 (val), u69 (ref), u237 (ref), a1 (val), u71 (ref)
                u244[a1_2] = nil
                u69 = true

                if u237 then
                    return
                end

                u237 = true
                task.defer(function() -- Line: 216; upvalues: u69 (upval), a1 (upval), u71 (upval), u237 (upval)
                    while u69 do
                        if not a1.on then
                            break
                        end

                        u69 = false
                        u71()
                    end

                    u237 = false
                end)
            end
        )
    end

    local function shown(a1_2) -- Line: 690; upvalues: a1 (val)
        return a1:legacyOf(a1_2.item, "Visible") ~= false
    end

    local function shedKey(a1) -- Line: 694
        local Name = a1.item.Name

        if Name ~= "Tier" and Name ~= "Tutorial" then
            return nil
        end

        return Name
    end

    local function put(a1_2, a2, a3, a4) -- Line: 702; upvalues: a1 (val)
        if a4 then
            a1:set(a1_2, a2, a3)
        end
    end

    local function measureItem(a1_2, a2, a3, a4, a5) -- Line: 708; upvalues: a1 (val), textWidth (upval)
        local v1, v2, v3, v4, v5
        local item = a1_2.item
        local pad = a2.pad
        local v6 = math.floor(a3 * 0.6 + 0.5)

        if a1_2.kind == "divider" then
            v4 = UDim2.fromOffset(2, (math.floor(a3 * 0.6 + 0.5)))

            if a5 then
                a1:set(item, "Size", v4)
            end

            return 2
        end

        if a1_2.kind == "currency" then
            local button, button_2, button_3, label, label_2, label_3, v7, v8, zero
            v4 = 0
            v1 = nil
            v2 = nil

            for i, j in a1_2.lines, v1, v2 do
                v7 = (textWidth(j.label.Text, j.label.FontFace, a4)) + pad * 2
                button = j.button
                zero = Vector2.zero

                if a5 then
                    a1:set(button, "AnchorPoint", zero)
                end

                button_2 = j.button
                v8 = UDim2.new(0, v4, 0, 0)

                if a5 then
                    a1:set(button_2, "Position", v8)
                end

                button_3 = j.button
                v8 = UDim2.new(0, v7, 1, 0)

                if a5 then
                    a1:set(button_3, "Size", v8)
                end

                label = j.label

                if a5 then
                    a1:set(label, "TextSize", a4)
                end

                label_2 = j.label
                v8 = UDim2.new(1, -pad * 2, 1, 0)

                if a5 then
                    a1:set(label_2, "Size", v8)
                end

                label_3 = j.label
                v8 = UDim2.fromScale(0.5, 0.5)

                if a5 then
                    a1:set(label_3, "Position", v8)
                end

                v4 = v4 + v7

                if i < #a1_2.lines then
                    v4 = v4 + a2.gap
                end
            end

            v5 = UDim2.new(0, v4, 0, a3)

            if a5 then
                a1:set(item, "Size", v5)
            end

            return v4
        end

        if a1_2.kind == "level" then
            v4 = math.max(9, (math.floor(a3 * 0.33 + 0.5)))
            v5 = math.max(8, (math.floor(a3 * 0.28 + 0.5)))
            v1 = false

            if a1_2.xp ~= nil then
                v1 = not a2.cuts.XP
            end

            v2 = a1_2.title
                and textWidth(a1_2.title.Text, a1_2.title.FontFace, v4)
                or 0

            if v1 then
                v2 = math.max(v2, (textWidth(a1_2.xp.Text, a1_2.xp.FontFace, v5)))
            end

            v2 = math.max(v2 + pad * 2, (math.floor(a3 * 2.4 + 0.5)))
            local v9 = UDim2.new(0, v2, 0, a3)

            if a5 then
                a1:set(item, "Size", v9)
            end

            if a1_2.button then
                local button_4 = a1_2.button
                v3 = Vector2.new(0.5, 0.5)

                if a5 then
                    a1:set(button_4, "AnchorPoint", v3)
                end

                local button_5 = a1_2.button
                v3 = UDim2.fromScale(0.5, 0.5)

                if a5 then
                    a1:set(button_5, "Position", v3)
                end

                local button_6 = a1_2.button
                v3 = UDim2.fromScale(1, 1)

                if a5 then
                    a1:set(button_6, "Size", v3)
                end
            end

            if a1_2.title then
                local title = a1_2.title

                if a5 then
                    a1:set(title, "TextSize", v4)
                end

                local title_2 = a1_2.title
                v3 = UDim2.new(1, -pad * 2, 0, v4 + 2)

                if a5 then
                    a1:set(title_2, "Size", v3)
                end

                local title_3 = a1_2.title
                v3 = UDim2.new(0, pad, if not v1 then 0.4 else 0.27, 0)

                if a5 then
                    a1:set(title_3, "Position", v3)
                end
            end

            if a1_2.xp then
                local xp_3 = a1_2.xp

                if a5 then
                    a1:set(xp_3, "Visible", v1)
                end

                local xp_4 = a1_2.xp

                if a5 then
                    a1:set(xp_4, "TextSize", v5)
                end

                local xp_5 = a1_2.xp
                v3 = UDim2.new(1, -pad * 2, 0, v5 + 2)

                if a5 then
                    a1:set(xp_5, "Size", v3)
                end

                local xp_6 = a1_2.xp
                v3 = UDim2.new(0, pad, 0.76, 0)

                if a5 then
                    a1:set(xp_6, "Position", v3)
                end
            end

            if a1_2.track then
                local track = a1_2.track
                v3 = UDim2.new(1, -pad * 2, 0, 3)

                if a5 then
                    a1:set(track, "Size", v3)
                end

                local track_2 = a1_2.track
                v3 = UDim2.new(0, pad, if not v1 then 0.72 else 0.52, 0)

                if a5 then
                    a1:set(track_2, "Position", v3)
                end
            end

            return v2
        end

        if a1_2.kind == "text" then
            v4 = (textWidth(item.Text, item.FontFace, a4)) + pad * 2

            if a5 then
                a1:set(item, "TextSize", a4)
            end

            v5 = UDim2.new(0, v4, 0, a3)

            if a5 then
                a1:set(item, "Size", v5)
            end

            return v4
        end

        v4 = false

        if a1_2.label ~= nil then
            local icon = a1_2.icon and a2.cuts[item.Name]
            v4 = not icon
        end

        if not v4 then
            v5 = a3

            if a1_2.label then
                local label_8 = a1_2.label

                if a5 then
                    a1:set(label_8, "Visible", false)
                end
            end

            if a1_2.icon then
                local icon_5 = a1_2.icon
                v2 = Vector2.new(0.5, 0.5)

                if a5 then
                    a1:set(icon_5, "AnchorPoint", v2)
                end

                local icon_6 = a1_2.icon
                v2 = UDim2.fromOffset(v6, v6)

                if a5 then
                    a1:set(icon_6, "Size", v2)
                end

                local icon_7 = a1_2.icon
                v2 = UDim2.fromScale(0.5, 0.5)

                if a5 then
                    a1:set(icon_7, "Position", v2)
                end
            end
        else
            v1 = textWidth(a1_2.label.Text, a1_2.label.FontFace, a4)
            v2 = pad + (a1_2.icon and v6 + a2.iconGap or 0)
            v5 = v2 + v1 + pad
            local label_4 = a1_2.label

            if a5 then
                a1:set(label_4, "Visible", true)
            end

            local label_5 = a1_2.label

            if a5 then
                a1:set(label_5, "TextSize", a4)
            end

            local label_6 = a1_2.label
            v3 = UDim2.new(0, v1 + 2, 1, 0)

            if a5 then
                a1:set(label_6, "Size", v3)
            end

            local label_7 = a1_2.label
            v3 = UDim2.new(0, v2, 0.5, 0)

            if a5 then
                a1:set(label_7, "Position", v3)
            end

            if a1_2.icon then
                local icon_2 = a1_2.icon
                v3 = Vector2.new(0, 0.5)

                if a5 then
                    a1:set(icon_2, "AnchorPoint", v3)
                end

                local icon_3 = a1_2.icon
                v3 = UDim2.fromOffset(v6, v6)

                if a5 then
                    a1:set(icon_3, "Size", v3)
                end

                local icon_4 = a1_2.icon
                v3 = UDim2.new(0, pad, 0.5, 0)

                if a5 then
                    a1:set(icon_4, "Position", v3)
                end
            end
        end

        v1 = UDim2.new(0, v5, 0, a3)

        if a5 then
            a1:set(item, "Size", v1)
        end

        if a1_2.dropdown then
            local dropdown = a1_2.dropdown
            v2 = UDim2.new(0, math.max(v5, (math.floor(a3 * 4.6 + 0.5))), 0, (math.max(48, (math.floor(a3 * 2 + 0.5)))))

            if a5 then
                a1:set(dropdown, "Size", v2)
            end
        end

        return v5
    end

    local function groupWidth(a1_2, a2, a3, a4, a5) -- Line: 802; upvalues: u244 (val), a1 (val), measureItem (val)
        local Name, v1
        local v2 = 0
        local v3 = 0
        local v4 = nil
        local v5 = nil
        local v6, v7, v8, v9, v10 = a2, a1_2, a3, a4, a5

        for i, j in u244, v4, v5 do
            if j.group == v7 then
                v1 = a1:legacyOf(j.item, "Visible") ~= false

                if v1 then
                    Name = j.item.Name
                    v1 = if Name == "Tier" then Name else if Name ~= "Tutorial" then nil else Name

                    if not v1 or not v6.cuts[v1] then
                        v2 = v2 + measureItem(j, v6, v8, v9, v10)
                        v3 = v3 + 1
                    end
                end
            end
        end

        if v3 > 1 then
            v2 = v2 + v6.gap * (v3 - 1)
        end

        return v2
    end

    function u71()
        -- Line: 819
        -- upvalues: FrameBar (val), TopBar (val), bandOf (upval), u265 (val), Skin (upval), leftInset (upval)
        -- upvalues: ViewServerButton (val), groupWidth (val), u261 (val), u107 (upval), UserInputService (upval)
        -- upvalues: u114 (upval), u122 (upval), u244 (val), a1 (val), u304 (val), ViewServerButtonBG (val)
        -- upvalues: FrameBarBG (val), u267 (val)
        if FrameBar.Parent and TopBar.Parent then
            local Name, UIListLayout, v1, v2, v3, v4, v5, v6
            local X = FrameBar.AbsoluteSize.X

            if X <= 0 then
                return
            end

            local v7, v8 = bandOf(FrameBar)
            local v9 = math.max(3, (math.floor(v8 * 0.09 + 0.5)))
            local u977 = v8 - v9 * 2
            u265.top = v7
            u265.h = v8
            local v10 = Skin.resolution()
            local v11 = math.floor(10 * v10 + 0.5)
            local u523 = math.floor(10 * v10 + 0.5)
            local u524 = math.floor(10 * v10 + 0.5)
            local v12 = leftInset(TopBar)
            local v13 = math.max(math.floor(X * (ViewServerButton and ViewServerButton:GetAttribute("width") or 0.1) + 0.5), (math.floor(v8 * 2 + 0.5)))
            local u531 = X / 2 - v13 / 2
            local u437 = X / 2 + v13 / 2
            local u538 = v12 + v11 + v9
            local u430 = X - v11 - v9

            local function width(a1, a2) -- Line: 842; upvalues: groupWidth (upval), u261 (upval), u977 (val)
                return (groupWidth(u261[a2], a1, u977, math.max(9, (math.floor(u977 * a1.text + 0.5))), false))
            end

            local function fitsLeft(a1)
                -- Line: 845
                -- upvalues: u538 (val), groupWidth (upval), u261 (upval), u977 (val), u524 (val), u531 (val)
                -- upvalues: u523 (val)
                return u538
                    + groupWidth(u261.LeftButtons, a1, u977, math.max(9, (math.floor(u977 * a1.text + 0.5))), false)
                    + u524
                    <= u531 - u523
                        - groupWidth(u261.CenterLeft, a1, u977, math.max(9, (math.floor(u977 * a1.text + 0.5))), false)
            end

            local function fitsRight(a1)
                -- Line: 848
                -- upvalues: u437 (val), u523 (val), groupWidth (upval), u261 (upval), u977 (val), u524 (val)
                -- upvalues: u430 (val)
                return u437 + u523
                    + groupWidth(u261.CenterRight, a1, u977, math.max(9, (math.floor(u977 * a1.text + 0.5))), false)
                    + u524
                    <= u430
                        - groupWidth(u261.RightButtons, a1, u977, math.max(9, (math.floor(u977 * a1.text + 0.5))), false)
            end

            local v14 = nil
            local v15 = nil
            local v16 = nil
            local v17 = nil

            for i, j in u107, v16, v17 do
                v1 = {
                    pad = math.floor(j.pad * v10 + 0.5),
                    gap = math.floor(j.gap * v10 + 0.5),
                    iconGap = math.floor(8 * v10 + 0.5),
                    text = j.text,
                }
                v2 = {}
                v4 = true

                if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
                    v4 = Skin.phone()
                end

                v2.Crates = v4 or nil
                v1.cuts = v2
                v14 = v1
                v15 = i
                v1 = u538
                    + groupWidth(u261.LeftButtons, v14, u977, math.max(9, (math.floor(u977 * v14.text + 0.5))), false)
                    + u524
                    <= u531 - u523
                        - groupWidth(u261.CenterLeft, v14, u977, math.max(9, (math.floor(u977 * v14.text + 0.5))), false)
                v2 = u437 + u523
                    + groupWidth(u261.CenterRight, v14, u977, math.max(9, (math.floor(u977 * v14.text + 0.5))), false)
                    + u524
                    <= u430
                        - groupWidth(u261.RightButtons, v14, u977, math.max(9, (math.floor(u977 * v14.text + 0.5))), false)
                v3 = 0

                while not v1 do
                    if not (v3 < math.min(j.budget, #u114)) then
                        break
                    end

                    v3 = v3 + 1

                    for k, n in u114[v3] do
                        v14.cuts[n] = true
                    end

                    v1 = u538
                        + groupWidth(u261.LeftButtons, v14, u977, math.max(9, (math.floor(u977 * v14.text + 0.5))), false)
                        + u524
                        <= u531 - u523
                            - groupWidth(u261.CenterLeft, v14, u977, math.max(9, (math.floor(u977 * v14.text + 0.5))), false)
                end

                v3 = 0

                while not v2 do
                    if not (v3 < math.min(j.budget, #u122)) then
                        break
                    end

                    v3 = v3 + 1

                    for m, i5 in u122[v3] do
                        v14.cuts[i5] = true
                    end

                    v2 = u437 + u523
                        + groupWidth(u261.CenterRight, v14, u977, math.max(9, (math.floor(u977 * v14.text + 0.5))), false)
                        + u524
                        <= u430
                            - groupWidth(u261.RightButtons, v14, u977, math.max(9, (math.floor(u977 * v14.text + 0.5))), false)
                end

                if not v2 and i == #u107 then
                    v14.cuts.Crates = true
                    v2 = u437 + u523
                        + groupWidth(u261.CenterRight, v14, u977, math.max(9, (math.floor(u977 * v14.text + 0.5))), false)
                        + u524
                        <= u430
                            - groupWidth(u261.RightButtons, v14, u977, math.max(9, (math.floor(u977 * v14.text + 0.5))), false)
                end

                if v1 and v2 then
                    break
                end
            end

            v10 = math.max(9, (math.floor(u977 * v14.text + 0.5)))
            v9 = {}

            for i6 in u261 do
                v3 = groupWidth
                v4 = u261[i6]
                v5 = math.max(9, (math.floor(u977 * v14.text + 0.5)))
                v9[i6] = (v3(v4, v14, u977, v5, false))
            end

            local v18 = u531 - u523 - u524 - u538
            local v19 = u430 - u524 - u437 - u523
            v16 = math.clamp(math.min(1, v18 / math.max(1, v9.LeftButtons + v9.CenterLeft), v19 / (math.max(1, v9.CenterRight + v9.RightButtons))), 0.6, 1)
            u265.scale = v16
            v19 = false
            local v20 = nil
            local v21 = nil

            for i7, i8 in u244, v20, v21 do
                Name = i8.item.Name
                v9 = if Name == "Tier" then Name else if Name ~= "Tutorial" then nil else Name
                v3 = false

                if v9 ~= nil then
                    v3 = v14.cuts[v9] == true
                end

                if u265.shed[i7] == true ~= v3 then
                    u265.shed[i7] = v3 or nil
                    v19 = true
                end
            end

            if v19 then
                for i9 in u244 do
                    a1:refresh(i9, "Visible")
                end
            end

            v20 = nil
            v21 = nil

            for i10, i11 in u261, v20, v21 do
                v19 = groupWidth(i11, v14, u977, v10, true)
                UIListLayout = i11:FindFirstChildOfClass("UIListLayout")

                if UIListLayout then
                    a1:set(UIListLayout, "Padding", (UDim.new(0, v14.gap)))
                    a1:set(UIListLayout, "VerticalAlignment", Enum.VerticalAlignment.Center)
                end

                v4 = a1
                v6 = UDim2.new(0, v19, 0, u977)

                v4:set(i11, "Size", v6)

                if u304[i10].Name ~= "SkinScale" then
                    a1:set(u304[i10], "Scale", v16)
                else
                    u304[i10].Scale = v16
                end
            end

            local u680 = v7 + (math.floor(v8 / 2 + 0.5))

            local function place(a1_2, a2, a3) -- Line: 928; upvalues: a1 (upval), u680 (val)
                a1:set(a1_2, "AnchorPoint", (Vector2.new(a2, 0.5)))
                a1:set(a1_2, "Position", (UDim2.new(0, math.floor(a3 + 0.5), 0, u680)))
            end

            place(u261.LeftButtons, 0, u538)
            place(u261.CenterLeft, 1, u531 - u523)
            place(u261.CenterRight, 0, u437 + u523)
            place(u261.RightButtons, 1, u430)

            if ViewServerButton then
                a1:set(ViewServerButton, "AnchorPoint", (Vector2.new(0.5, 0)))
                a1:set(ViewServerButton, "Size", (UDim2.new(0, v13, 0, v7 + v8)))
                a1:set(ViewServerButton, "Position", (UDim2.new(0.5, 0, 0, v7)))
            end

            if ViewServerButtonBG then
                a1:set(ViewServerButtonBG, "AnchorPoint", (Vector2.new(0.5, 0)))
                a1:set(ViewServerButtonBG, "Size", (UDim2.new(0, v13, 0, (math.floor((v7 + v8) / 2 + 0.5)))))
                a1:set(ViewServerButtonBG, "Position", (UDim2.new(0.5, 0, 0, v7)))
            end

            if FrameBarBG then
                a1:refresh(FrameBarBG, "Size")
                a1:refresh(FrameBarBG, "Position")
            end

            FrameBar:SetAttribute("mode", v15)

            if u267.changed then
                u267.changed()
            end
        end
    end

    a1:connect(FrameBar:GetPropertyChangedSignal("AbsoluteSize"), queue)
    a1:connect(TopBar:GetPropertyChangedSignal("Enabled"), queue)
    a1:connect(UserInputService:GetPropertyChangedSignal("PreferredInput"), queue)

    pcall(function() -- Line: 960; upvalues: a1 (val), GuiService (upval), queue (val)
        a1:connect(GuiService:GetPropertyChangedSignal("TopbarInset"), queue)
    end)

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        a1:connect(CurrentCamera:GetPropertyChangedSignal("ViewportSize"), queue)
    end

    u69 = true

    if not u237 then
        u237 = true
        task.defer(function() -- Line: 216; upvalues: u69 (ref), a1 (val), u71 (ref), u237 (ref)
            while u69 do
                if not a1.on then
                    break
                end

                u69 = false
                u71()
            end

            u237 = false
        end)
    end

    task.delay(1, queue)

    function u267.bottom() -- Line: 970; upvalues: bandOf (upval), FrameBar (val)
        local v1, v2 = bandOf(FrameBar)
        return FrameBar.AbsolutePosition.Y + v1 + v2
    end

    function u267.right() -- Line: 974; upvalues: FrameBar (val), Skin (upval)
        return FrameBar.AbsoluteSize.X - math.floor(10 * (Skin.resolution()) + 0.5)
    end

    return u267
end

return v1