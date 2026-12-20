-- Script path: game:GetService("ReplicatedStorage").StatLayout
-- Decompile time: 189.83 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextService = game:GetService("TextService")
local GarageStats = require(ReplicatedStorage:WaitForChild("GarageStats"))
local u16 = {BODY = 11, SMALL = 10}
local u19 = {HE = true, HESH = true, HEAT = true, ATGM = true}
local u20 = {HEAT = true, ATGM = true}
local u21 = {10, 100, 500, 1000, 1500, 2000}
local u28 = {0, 30, 60}
local u32 = {}
u32.card = Color3.fromRGB(20, 20, 20)
u32.panel = Color3.fromRGB(31, 31, 31)
u32.panelAlt = Color3.fromRGB(15, 15, 15)
u32.rowAlt = Color3.fromRGB(25, 25, 25)
u32.divider = Color3.fromRGB(48, 48, 48)
u32.title = Color3.fromRGB(150, 150, 150)
u32.label = Color3.fromRGB(140, 140, 140)
u32.value = Color3.fromRGB(220, 220, 220)
u32.bright = Color3.fromRGB(240, 240, 240)
u32.axis = Color3.fromRGB(185, 185, 185)
local u83 = {}
u83.bold = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u83.semibold = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
u83.medium = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
u83.regular = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
local u104 = {}
local u105 = 0

local function viewportY() -- Line: 51
    local CurrentCamera = workspace.CurrentCamera
    return CurrentCamera and CurrentCamera.ViewportSize.Y or 720
end

local function round(a1) -- Line: 56
    return (math.floor(a1 + 0.5))
end

local function plain(a1) -- Line: 60
    return ((((((a1:gsub("<[^>]->", "")):gsub("&lt;", "<")):gsub("&gt;", ">")):gsub("&quot;", "\"")):gsub("&apos;", "'")):gsub("&amp;", "&"))
end

local function enumFor(a1) -- Line: 66
    local v1 = 600 <= a1.Weight.Value

    if a1.Family:lower():find("montserrat") then
        return v1 and Enum.Font.MontserratBold or Enum.Font.Montserrat
    end

    return v1 and Enum.Font.GothamBold or Enum.Font.GothamMedium
end

local function measure(a1, a2, a3, a4)
    -- Line: 74
    -- upvalues: plain (val), u104 (val), TextService (val), enumFor (val), u105 (ref)
    local u9 = plain((tostring(a1)))
    local u17 = math.clamp(math.floor(a3), 1, 100)
    local Family = a2.Family
    local Name = a2.Weight.Name
    local Name_2 = a2.Style.Name
    local v1 = u17
    local v2 = "|"
    local v3 = a4 and math.floor(a4) or 0
    local v4 = Family
        .. "|" .. Name .. "|" .. Name_2 .. "|" .. v1 .. v2 .. v3 .. "|" .. u9
    local v5 = u104[v4]

    if v5 then
        return v5
    end

    local u96 = nil

    if not pcall(function()
            -- Line: 83
            -- upvalues: u9 (ref), a2 (val), u17 (ref), a4 (val), u96 (ref), TextService (upval)
            local v1
            local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
            GetTextBoundsParams.Text = u9
            GetTextBoundsParams.Font = a2
            GetTextBoundsParams.Size = u17

            if not a4 then
                v1 = 100000
            else
                v1 = math.max(1, (math.floor(a4)))

                if not v1 then
                    v1 = 100000
                end
            end

            GetTextBoundsParams.Width = v1
            u96 = TextService:GetTextBoundsAsync(GetTextBoundsParams)
        end)
        or not u96 then
        local GetTextSize = TextService.GetTextSize
        local v6 = TextService
        v2 = enumFor(a2)
        v3 = Vector2.new(a4 or 100000, 100000)
        local success, err = pcall(GetTextSize, v6, u9, u17, v2, v3)
        u96 = success and err or Vector2.new(#u9 * u17 * 0.6, u17)
    end

    if u105 >= 4000 then
        table.clear(u104)

        u105 = 0
    end

    u104[v4] = u96
    u105 = u105 + 1

    return u96
end

u16.measure = measure

function u16.scaleOf(a1) -- Line: 106
    local UIScale
    local v1 = 1
    local Parent = a1

    while Parent do
        UIScale = Parent:FindFirstChildOfClass("UIScale")

        if UIScale then
            v1 = v1 * UIScale.Scale
        end

        if Parent:IsA("LayerCollector") then
            break
        end

        Parent = Parent.Parent
    end

    return (math.max(v1, 0.01))
end

function u16.metrics(a1, a2) -- Line: 122; upvalues: u16 (val)
    local Y = a2

    if not Y then
        local CurrentCamera = workspace.CurrentCamera
        Y = CurrentCamera and CurrentCamera.ViewportSize.Y or 720
    end

    local v1 = Y
    local u15 = u16.scaleOf(a1)
    local u19 = math.max(1, v1 / 1080)

    return {
        s = u15,
        res = u19,
        vy = v1,
        body = math.ceil(u19 * 11 / u15),
        small = math.ceil(u19 * 10 / u15),
        pad = math.ceil(u19 * 4 / u15),
        gap = math.ceil(u19 * 8 / u15),
        px = function(a1) -- Line: 134; upvalues: u19 (val), u15 (val)
            return (math.ceil(a1 * u19 / u15))
        end,
    }
end

local function innerWidth(a1, a2) -- Line: 140
    local X = a1.AbsoluteSize.X
    local v1 = X

    if a1:IsA("ScrollingFrame") then
        v1 = v1 - a1.ScrollBarThickness * a2
    end

    local UIPadding = a1:FindFirstChildOfClass("UIPadding")

    if UIPadding then
        v1 = v1
            - (UIPadding.PaddingLeft.Scale * X + UIPadding.PaddingLeft.Offset * a2)
        v1 = v1
            - (UIPadding.PaddingRight.Scale * X + UIPadding.PaddingRight.Offset * a2)
    end

    return (math.max(0, v1 / a2))
end

u16.innerWidth = innerWidth

function u16.key(a1, a2) -- Line: 156; upvalues: u16 (val)
    local Y = a2

    if not Y then
        local CurrentCamera = workspace.CurrentCamera
        Y = CurrentCamera and CurrentCamera.ViewportSize.Y or 720
    end

    return string.format("%d|%d|%d", math.floor(a1.AbsoluteSize.X + 0.5), math.floor((u16.scaleOf(a1)) * 100 + 0.5), (math.floor(Y + 0.5)))
end

local function setIf(a1, a2, a3) -- Line: 162
    if a1[a2] ~= a3 then
        a1[a2] = a3
    end
end

local function fixed(a1, a2, a3) -- Line: 168
    if a1.TextScaled ~= false then
        a1.TextScaled = false
    end

    if a1.TextSize ~= a2 then
        a1.TextSize = a2
    end

    if a1.TextWrapped ~= a3 then
        a1.TextWrapped = a3
    end
end

local function legacyShare(a1) -- Line: 174
    local Attribute = a1:GetAttribute("statShare")

    if type(Attribute) ~= "number" then
        a1:SetAttribute("statShare", 0 < a1.Size.Y.Scale and a1.Size.Y.Scale or 1)
    end

    return Attribute
end

local function legacyHeight(a1, a2) -- Line: 183
    local Scale = a1:GetAttribute("statBaseScale")
    local Attribute = a1:GetAttribute("statBaseOffset")

    if type(Scale) ~= "number" or type(Attribute) ~= "number" then
        Scale = a1.Size.Y.Scale
        Attribute = a1.Size.Y.Offset

        a1:SetAttribute("statBaseScale", Scale)
        a1:SetAttribute("statBaseOffset", Attribute)
    end

    return Attribute + Scale * a2
end

local function fitHeader(a1, a2, a3, a4, a5, a6) -- Line: 193; upvalues: measure (val)
    local body = a4.body
    local Attribute = a2:GetAttribute("statShare")

    if type(Attribute) ~= "number" then
        a2:SetAttribute("statShare", 0 < a2.Size.Y.Scale and a2.Size.Y.Scale or 1)
    end

    local v1 = math.max(body, (math.floor(a6 * Attribute)))

    if a2.TextScaled ~= false then
        a2.TextScaled = false
    end

    if a2.TextSize ~= v1 then
        a2.TextSize = v1
    end

    if a2.TextWrapped ~= false then
        a2.TextWrapped = false
    end

    local AtEnd = Enum.TextTruncate.AtEnd

    if a2.TextTruncate ~= AtEnd then
        a2.TextTruncate = AtEnd
    end

    local v2 = UDim2.new(1, 0, 0, (math.max(math.ceil(a6), v1 + a4.pad)))

    if a1.Size ~= v2 then
        a1.Size = v2
    end

    if a3 and a3:IsA("GuiObject") then
        local v3 = UDim2.new(0, math.max(0, (math.floor(a5 - (measure(a2.Text, a2.FontFace, v1)).X - a4.gap))), a3.Size.Y.Scale, a3.Size.Y.Offset)

        if a3.Size ~= v3 then
            a3.Size = v3
        end
    end
end

local function fitPair(a1, a2, a3, a4, a5, a6) -- Line: 205; upvalues: measure (val)
    local body = a4.body
    local Attribute = a2:GetAttribute("statShare")

    if type(Attribute) ~= "number" then
        a2:SetAttribute("statShare", 0 < a2.Size.Y.Scale and a2.Size.Y.Scale or 1)
    end

    local v1 = math.max(body, (math.floor(a6 * Attribute)))
    local body_2 = a4.body
    local Attribute_2 = a3:GetAttribute("statShare")

    if type(Attribute_2) ~= "number" then
        a3:SetAttribute("statShare", 0 < a3.Size.Y.Scale and a3.Size.Y.Scale or 1)
    end

    local v2 = math.max(body_2, (math.floor(a6 * Attribute_2)))
    local v3 = a5 * 0.95
    local X = measure(a2.Text, a2.FontFace, v1).X
    local X_2 = measure(a3.Text, a3.FontFace, v2).X

    if a2.TextScaled ~= false then
        a2.TextScaled = false
    end

    if a2.TextSize ~= v1 then
        a2.TextSize = v1
    end

    if a2.TextWrapped ~= true then
        a2.TextWrapped = true
    end

    if a3.TextScaled ~= false then
        a3.TextScaled = false
    end

    if a3.TextSize ~= v2 then
        a3.TextSize = v2
    end

    if a3.TextWrapped ~= true then
        a3.TextWrapped = true
    end

    local v4 = Vector2.new(0.5, 0)

    if a2.AnchorPoint ~= v4 then
        a2.AnchorPoint = v4
    end

    v4 = Vector2.new(0.5, 0)

    if a3.AnchorPoint ~= v4 then
        a3.AnchorPoint = v4
    end

    local Center = Enum.TextYAlignment.Center

    if a2.TextYAlignment ~= Center then
        a2.TextYAlignment = Center
    end

    local Center_2 = Enum.TextYAlignment.Center

    if a3.TextYAlignment ~= Center_2 then
        a3.TextYAlignment = Center_2
    end

    if X + a4.gap + X_2 <= v3 then
        v4 = UDim2.new(1, 0, 0, (math.max(math.ceil(a6), (math.max(v1, v2)) + a4.pad)))

        if a1.Size ~= v4 then
            a1.Size = v4
        end

        v4 = UDim2.fromScale(0.5, 0)

        if a2.Position ~= v4 then
            a2.Position = v4
        end

        v4 = UDim2.fromScale(0.95, 1)

        if a2.Size ~= v4 then
            a2.Size = v4
        end

        v4 = UDim2.fromScale(0.5, 0)

        if a3.Position ~= v4 then
            a3.Position = v4
        end

        v4 = UDim2.fromScale(0.95, 1)

        if a3.Size ~= v4 then
            a3.Size = v4
        end

        return
    end

    local v5 = math.floor(a4.pad / 2)
    local v6 = math.max(v1, (math.ceil((measure(a2.Text, a2.FontFace, v1, v3)).Y)))
    v1 = math.max(v2, (math.ceil((measure(a3.Text, a3.FontFace, v2, v3)).Y)))
    v4 = UDim2.new(1, 0, 0, v6 + v1 + a4.pad)

    if a1.Size ~= v4 then
        a1.Size = v4
    end

    v4 = UDim2.new(0.5, 0, 0, v5)

    if a2.Position ~= v4 then
        a2.Position = v4
    end

    v4 = UDim2.new(0.95, 0, 0, v6)

    if a2.Size ~= v4 then
        a2.Size = v4
    end

    v4 = UDim2.new(0.5, 0, 0, v5 + v6)

    if a3.Position ~= v4 then
        a3.Position = v4
    end

    v4 = UDim2.new(0.95, 0, 0, v1)

    if a3.Size ~= v4 then
        a3.Size = v4
    end
end

local function fitMarquee(a1, a2, a3) -- Line: 235
    local v1 = UDim2.new(1, 0, 0, (math.max(math.ceil(a3), (math.ceil(a2.body / (0.55 * a2.s))) + 1)))

    if a1.Size ~= v1 then
        a1.Size = v1
    end
end

function u16.fitRows(a1, a2)
    -- Line: 240
    -- upvalues: u16 (val), innerWidth (val), legacyHeight (val), fitHeader (val), fitPair (val)
    if a1 and a1.Parent then
        local Line, v1, v2, v3, v4, v5
        local v6 = u16.metrics(a1, a2)
        local v7 = innerWidth(a1, v6.s)

        if v7 <= 0 then
            return
        end

        local Y = a1:IsA("ScrollingFrame") and a1.AbsoluteWindowSize.Y
            or a1.AbsoluteSize.Y
        local v8 = Y / v6.s

        for i, j in a1:GetChildren() do
            if j:IsA("Frame")
                and j.Visible
                and not j.Name:match("^RoundGraph_")
                and not j.Name:match("^pengraphs?spacer") then
                v1 = {}

                for k, n in j:GetChildren() do
                    if n:IsA("TextLabel") and n.Visible then
                        table.insert(v1, n)
                    end
                end

                Line = j:FindFirstChild("Line")
                v2 = legacyHeight(j, v8)

                if #v1 ~= 1 then
                    if #v1 == 2 then
                        v3 = v1[1]
                        v4 = v1[2]

                        if v3.TextXAlignment ~= Enum.TextXAlignment.Left
                            and v4.TextXAlignment == Enum.TextXAlignment.Left then
                            v5 = v4
                            v4 = v3
                            v3 = v5
                        end

                        fitPair(j, v3, v4, v6, v7, v2)
                    elseif #v1 == 1 and j.ClipsDescendants then
                        v4 = UDim2.new(1, 0, 0, (math.max(math.ceil(v2), (math.ceil(v6.body / (0.55 * v6.s))) + 1)))

                        if j.Size ~= v4 then
                            j.Size = v4
                        end
                    end
                elseif Line then
                    fitHeader(j, v1[1], Line, v6, v7, v2)
                elseif #v1 == 2 then
                    v3 = v1[1]
                    v4 = v1[2]

                    if v3.TextXAlignment ~= Enum.TextXAlignment.Left
                        and v4.TextXAlignment == Enum.TextXAlignment.Left then
                        v5 = v4
                        v4 = v3
                        v3 = v5
                    end

                    fitPair(j, v3, v4, v6, v7, v2)
                elseif #v1 == 1 and j.ClipsDescendants then
                    v4 = UDim2.new(1, 0, 0, (math.max(math.ceil(v2), (math.ceil(v6.body / (0.55 * v6.s))) + 1)))

                    if j.Size ~= v4 then
                        j.Size = v4
                    end
                end
            end
        end
    end
end

function u16.fitList(a1, a2) -- Line: 275; upvalues: u16 (val), legacyHeight (val)
    if a1 and a1.Parent then
        local Attribute, TextLabel, v1, v2, v3
        local v4 = u16.metrics(a1, a2)
        local Y = a1:IsA("ScrollingFrame") and a1.AbsoluteWindowSize.Y
            or a1.AbsoluteSize.Y
        local v5 = Y / v4.s

        if v5 <= 0 then
            return
        end

        for i, j in a1:GetChildren() do
            if j:IsA("GuiButton") and j.Visible and j.Name ~= "template" then
                TextLabel = j:FindFirstChildWhichIsA("TextLabel")

                if TextLabel then
                    v1 = legacyHeight(j, v5)
                    Attribute = TextLabel:GetAttribute("statShare")

                    if type(Attribute) ~= "number" then
                        TextLabel:SetAttribute("statShare", 0 < TextLabel.Size.Y.Scale and TextLabel.Size.Y.Scale or 1)
                    end

                    v2 = math.max(math.ceil(v1), (math.ceil(v4.body / Attribute)) + 1)
                    v3 = UDim2.new(j.Size.X.Scale, j.Size.X.Offset, 0, v2)

                    if j.Size ~= v3 then
                        j.Size = v3
                    end
                end
            end
        end
    end
end

local u127 = setmetatable(
    {},
    {__mode = "k"}
)
local u131 = setmetatable(
    {},
    {__mode = "k"}
)

local function baseOf(a1) -- Line: 300; upvalues: u127 (val)
    local v1 = u127[a1]

    if not v1 then
        local Size = a1.Size
        local Position = a1.Position
        u127[a1] = {
            sx = Size.X,
            sy = Size.Y.Scale,
            px = Position.X,
            py = Position.Y.Scale,
        }
    end

    return v1
end

local function extent(a1, a2) -- Line: 315; upvalues: u127 (val)
    local v1 = u127[a1]

    if not v1 then
        local Size = a1.Size
        local Position = a1.Position
        u127[a1] = {
            sx = Size.X,
            sy = Size.Y.Scale,
            px = Position.X,
            py = Position.Y.Scale,
        }
    end

    local v2 = v1.sy * a2

    return v1.py * a2 - a1.AnchorPoint.Y * v2, v2
end

local function fraction(a1) -- Line: 321
    local UIPadding = a1:FindFirstChildOfClass("UIPadding")

    if not UIPadding then
        return 1
    end

    return (math.max(0.2, 1 - UIPadding.PaddingTop.Scale - UIPadding.PaddingBottom.Scale))
end

local function needed(a1, a2, a3) -- Line: 329
    local UIPadding = a1:FindFirstChildOfClass("UIPadding")
    return (math.max(a2, (math.ceil(a3 / (if UIPadding then math.max(0.2, 1 - UIPadding.PaddingTop.Scale - UIPadding.PaddingBottom.Scale) else 1))) + 1))
end

local function put(a1, a2, a3, a4) -- Line: 333; upvalues: u127 (val), u131 (val)
    local v1 = u127[a1]

    if not v1 then
        local Size = a1.Size
        local Position = a1.Position
        u127[a1] = {
            sx = Size.X,
            sy = Size.Y.Scale,
            px = Position.X,
            py = Position.Y.Scale,
        }
    end

    local v2 = UDim2.new(v1.sx.Scale, v1.sx.Offset, a3 / a4, 0)
    local v3 = UDim2.new(v1.px.Scale, v1.px.Offset, (a2 + a1.AnchorPoint.Y * a3) / a4, 0)
    v1 = u131[a1]

    if v1 and v1.size == v2 and v1.pos == v3 then
        return
    end

    u131[a1] = {size = v2, pos = v3}
    a1.Size = v2
    a1.Position = v3
end

function u16.fitCard(a1, a2) -- Line: 346; upvalues: u16 (val), u127 (val), put (val)
    if a1 and a1.Parent then
        local v1, v2
        local v3 = u16.metrics(a1, a2)

        local function find(a1_2) -- Line: 351; upvalues: a1 (val)
            local v1 = a1:FindFirstChild(a1_2)
            return v1 and v1:IsA("GuiObject") and v1 or nil
        end

        local v4 = u127[a1]

        if not v4 then
            local Size = a1.Size
            local Position = a1.Position
            u127[a1] = {
                sx = Size.X,
                sy = Size.Y.Scale,
                px = Position.X,
                py = Position.Y.Scale,
            }
        end

        local Parent = a1.Parent

        if Parent and Parent:IsA("GuiBase2d") then
            local X = Parent.AbsoluteSize.X
            v1 = v4.sx.Scale * X + v4.sx.Offset
            v2 = UDim2.new(v4.sx.Scale, v4.sx.Offset + (math.max(0, (math.ceil(150 * v3.res / v3.s)) - (math.floor(v1)))), a1.Size.Y.Scale, a1.Size.Y.Offset)

            if a1.Size ~= v2 and X > 0 then
                a1.Size = v2
            end
        end

        local v5 = a1.AbsoluteSize.Y / v3.s
        v4 = a1:FindFirstChild("basic_p")
        local v6 = v4 and v4:IsA("GuiObject") and v4 or nil
        local xray_p = a1:FindFirstChild("xray_p")
        v1 = xray_p and xray_p:IsA("GuiObject") and xray_p or nil
        local stats = a1:FindFirstChild("stats")
        v2 = stats and stats:IsA("GuiObject") and stats or nil

        if not (v5 < 20) and v6 and v2 then
            local v7, v8, v9, v10, v11, v12, v13, v14
            local title = a1:FindFirstChild("title")
            local v15 = title and title:IsA("GuiObject") and title or nil
            local xray_show_all = a1:FindFirstChild("xray_show_all")
            local v16 = xray_show_all and xray_show_all:IsA("GuiObject") and xray_show_all or nil
            local xray_hide_all = a1:FindFirstChild("xray_hide_all")
            local v17 = xray_hide_all and xray_hide_all:IsA("GuiObject") and xray_hide_all or nil
            local xray_src = a1:FindFirstChild("xray_src")
            local v18 = xray_src and xray_src:IsA("GuiObject") and xray_src or nil
            local xray = a1:FindFirstChild("xray")
            local v19 = xray and xray:IsA("GuiObject") and xray or nil
            local ammoheader = a1:FindFirstChild("ammoheader")
            local v20 = ammoheader and ammoheader:IsA("GuiObject") and ammoheader or nil
            local SliderContainer = a1:FindFirstChild("SliderContainer")
            local v21 = SliderContainer and SliderContainer:IsA("GuiObject") and SliderContainer or nil
            local small = v3.small
            local body = v3.body
            local v22 = u127[v6]

            if not v22 then
                local Size_2 = v6.Size
                local Position_2 = v6.Position
                u127[v6] = {
                    sx = Size_2.X,
                    sy = Size_2.Y.Scale,
                    px = Position_2.X,
                    py = Position_2.Y.Scale,
                }
            end

            local v23 = v22.sy * v5
            local v24 = v22.py * v5 - v6.AnchorPoint.Y * v23
            local v25 = v23
            v22 = v24
            local UIPadding = v6:FindFirstChildOfClass("UIPadding")
            v23 = math.max(v25, (math.ceil(small / (if UIPadding then math.max(0.2, 1 - UIPadding.PaddingTop.Scale - UIPadding.PaddingBottom.Scale) else 1))) + 1)

            if v15 then
                v9 = u127[v15]

                if not v9 then
                    local Size_3 = v15.Size
                    local Position_3 = v15.Position
                    u127[v15] = {
                        sx = Size_3.X,
                        sy = Size_3.Y.Scale,
                        px = Position_3.X,
                        py = Position_3.Y.Scale,
                    }
                end

                v10 = v9.sy * v5
                v7 = v9.py * v5 - v15.AnchorPoint.Y * v10
                v8 = v10
                local UIPadding_2 = v15:FindFirstChildOfClass("UIPadding")
                v14 = if UIPadding_2 then
                    math.max(0.2, 1 - UIPadding_2.PaddingTop.Scale - UIPadding_2.PaddingBottom.Scale)
                else
                    1
                v9 = math.max(v8, (math.ceil((body + v3.px(2)) / v14)) + 1)

                put(v15, v7, v9, v5)

                v22 = v7 + v9 + (v24 - (v7 + v8))
            end

            put(v6, v22, v23, v5)

            if v1 then
                put(v1, v22, v23, v5)
            end

            v7 = v24 + v25
            v8 = v22 + v23
            v23 = u127[v2]

            if not v23 then
                local Size_4 = v2.Size
                local Position_4 = v2.Position
                u127[v2] = {
                    sx = Size_4.X,
                    sy = Size_4.Y.Scale,
                    px = Position_4.X,
                    py = Position_4.Y.Scale,
                }
            end

            v22 = v23.sy * v5
            v9 = v23.py * v5 - v2.AnchorPoint.Y * v22
            v10 = v22
            v25 = v8 + (v9 - v7)
            v24 = v9 + v10
            local v26 = nil
            local v27 = nil

            if v20 and v21 then
                v15 = u127[v20]

                if not v15 then
                    local Size_5 = v20.Size
                    local Position_5 = v20.Position
                    u127[v20] = {
                        sx = Size_5.X,
                        sy = Size_5.Y.Scale,
                        px = Position_5.X,
                        py = Position_5.Y.Scale,
                    }
                end

                v1 = v15.sy * v5
                v11 = v15.py * v5 - v20.AnchorPoint.Y * v1
                v12 = v1
                v6 = u127[v21]

                if not v6 then
                    local Size_6 = v21.Size
                    local Position_6 = v21.Position
                    u127[v21] = {
                        sx = Size_6.X,
                        sy = Size_6.Y.Scale,
                        px = Position_6.X,
                        py = Position_6.Y.Scale,
                    }
                end

                v3 = v6.sy * v5
                v13 = v6.py * v5 - v21.AnchorPoint.Y * v3
                v14 = v3
                local UIPadding_3 = v21:FindFirstChildOfClass("UIPadding")
                local v28 = math.max(v14, (math.ceil(body / (if UIPadding_3 then math.max(0.2, 1 - UIPadding_3.PaddingTop.Scale - UIPadding_3.PaddingBottom.Scale) else 1))) + 1)
                local v29 = v13 + v14 - v28
                local UIPadding_4 = v20:FindFirstChildOfClass("UIPadding")
                v14 = math.max(v12, (math.ceil(body / (if UIPadding_4 then math.max(0.2, 1 - UIPadding_4.PaddingTop.Scale - UIPadding_4.PaddingBottom.Scale) else 1))) + 1)
                local v30 = v29 - (v13 - (v11 + v12)) - v14

                put(v21, v29, v28, v5)
                put(v20, v30, v14, v5)

                v26 = v11
                v27 = v30
                v24 = v30 - (v11 - (v9 + v10))
            end

            put(v2, v25, math.max(0, v24 - v25), v5)

            v11 = v7
            v12 = v8

            if v16 then
                v10 = u127[v16]

                if not v10 then
                    local Size_7 = v16.Size
                    local Position_7 = v16.Position
                    u127[v16] = {
                        sx = Size_7.X,
                        sy = Size_7.Y.Scale,
                        px = Position_7.X,
                        py = Position_7.Y.Scale,
                    }
                end

                v9 = v10.sy * v5
                v13 = v10.py * v5 - v16.AnchorPoint.Y * v9
                v14 = v9
                v8 = v12 + (v13 - v11)
                v25 = v16:FindFirstChildOfClass("UIPadding")
                v7 = math.max(v14, (math.ceil(small / (if v25 then math.max(0.2, 1 - v25.PaddingTop.Scale - v25.PaddingBottom.Scale) else 1))) + 1)

                put(v16, v8, v7, v5)

                if v17 then
                    put(v17, v8, v7, v5)
                end

                v11 = v13 + v14
                v12 = v8 + v7
            end

            if v18 then
                v24 = u127[v18]

                if not v24 then
                    local Size_8 = v18.Size
                    local Position_8 = v18.Position
                    u127[v18] = {
                        sx = Size_8.X,
                        sy = Size_8.Y.Scale,
                        px = Position_8.X,
                        py = Position_8.Y.Scale,
                    }
                end

                v21 = v24.sy * v5
                v13 = v24.py * v5 - v18.AnchorPoint.Y * v21
                v14 = v21
                v20 = v12 + (v13 - v11)
                v16 = v18:FindFirstChildOfClass("UIPadding")
                v17 = math.max(v14, (math.ceil(body / (if v16 then math.max(0.2, 1 - v16.PaddingTop.Scale - v16.PaddingBottom.Scale) else 1))) + 1)

                put(v18, v20, v17, v5)

                v11 = v13 + v14
                v12 = v20 + v17
            end

            if v19 then
                local v31 = u127[v19]

                if not v31 then
                    local Size_9 = v19.Size
                    local Position_9 = v19.Position
                    u127[v19] = {
                        sx = Size_9.X,
                        sy = Size_9.Y.Scale,
                        px = Position_9.X,
                        py = Position_9.Y.Scale,
                    }
                end

                v18 = v31.sy * v5
                v13 = v31.py * v5 - v19.AnchorPoint.Y * v18
                v14 = v18
                v2 = v12 + (v13 - v11)
                local v32 = v13 + v14

                if v27 then
                    v32 = v27 - (v26 - (v13 + v14))
                end

                put(v19, v2, math.max(0, v32 - v2), v5)
            end
        end
    end
end

local function rgbTag(a1) -- Line: 441
    return string.format("<font color=\"rgb(%d,%d,%d)\">", math.floor(a1.R * 255 + 0.5), math.floor(a1.G * 255 + 0.5), (math.floor(a1.B * 255 + 0.5)))
end

local function hasFalloff(a1) -- Line: 445; upvalues: u19 (val)
    return not u19[a1]
end

local function penFactorAtAngle(a1, a2, a3) -- Line: 449; upvalues: u20 (val)
    local v1

    if a3 <= 0 then
        return 1
    end

    if a1 == "APFSDS" then
        v1 = tonumber(a2.Penetration60)

        if not (a3 >= 60) then
            return (math.cos((math.asin((math.clamp(a2.Penetration / (v1 and v1 > 0 and v1 or a2.Penetration) / 2 * math.sin((math.rad(a3))), -1, 1))))))
        end

        if v1 and v1 > 0 then
            return v1 / a2.Penetration
        end

        return 0.5000000000000001
    end

    if a1 ~= "HE" and a1 ~= "HESH" then
        if u20[a1] then
            return (math.cos((math.rad(a3))))
        end

        local v2 = math.sin((math.rad((tonumber(a2.RicochetAngle)) or 70)))

        if v2 == 0 then
            return 1
        end

        v1 = math.sin((math.rad(a3))) / v2

        if v1 >= 1 then
            return 0
        end

        return (math.cos((math.asin(v1))))
    end

    return 1
end

local function explosiveMassText(a1, a2, a3) -- Line: 481
    local v1 = tonumber(a3.ExplosiveMult)

    if v1 and v1 > 0 then
        if a1 ~= "HE" and a1 ~= "HESH" and a1 ~= "APHE" then
            return nil
        end

        local v2 = (a2 / 40) ^ 3 * v1
        local v3 = v2 / (if a1 ~= "APHE" then 12 else 150)

        if v3 >= 1 then
            return string.format("%.2f kg", v3)
        end

        return (math.floor(v3 * 1000 + 0.5)) .. " g"
    end

    return nil
end

local function niceAxis(a1, a2) -- Line: 496
    local v1 = a2 - a1

    if v1 < 1 then
        a1 = a2 - (math.max(a2 * 0.1, 1))
    end

    local v2 = v1 / 4
    v1 = 10 ^ math.floor((math.log(v2, 10)))
    local v3 = v2 / v1
    local v4 = (if not (v3 < 1.5) then if not (v3 < 3) then if not (v3 < 7) then 10 else 5 else 2 else 1)
        * v1
    v3 = math.floor(a1 / v4) * v4
    v2 = math.ceil(a2 / v4) * v4

    if v2 <= v3 then
        v2 = v3 + v4
    end

    return v3, v2, v4
end

local function cellPen(a1, a2, a3, a4, a5, a6) -- Line: 524; upvalues: penFactorAtAngle (val), GarageStats (val)
    local v1 = penFactorAtAngle(a1, a2, a4)

    if v1 <= 0 then
        return nil
    end

    return (math.floor((GarageStats.getPenAtDist(a2.Penetration, a5, a3, a6)) * v1 + 0.5))
end

local function thousands(a1) -- Line: 533
    local v1 = tostring(a1)
    local v2, v3, v4 = v1:match("^(-?)(%d+)(.*)$")

    if not v3 then
        return v1
    end

    return v2 .. v3:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. v4
end

local function distLabel(a1) -- Line: 543
    if a1 >= 1000 then
        return a1 / 1000 .. "k"
    end

    return a1 .. "m"
end

local function label(a1, a2) -- Line: 550; upvalues: u32 (val), u83 (val)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.BorderSizePixel = 0
    TextLabel.RichText = true
    TextLabel.TextScaled = false
    local color = a2.color or u32.value
    TextLabel.TextColor3 = color
    TextLabel.Text = a2.text or ""
    local font = a2.font or u83.medium
    TextLabel.FontFace = font
    TextLabel.TextSize = a2.size
    TextLabel.TextWrapped = a2.wrap == true
    TextLabel.TextTruncate = a2.wrap and Enum.TextTruncate.None
        or Enum.TextTruncate.AtEnd
    local xalign = a2.xalign or Enum.TextXAlignment.Left
    TextLabel.TextXAlignment = xalign
    local yalign = a2.yalign or Enum.TextYAlignment.Center
    TextLabel.TextYAlignment = yalign
    local anchor = a2.anchor or Vector2.zero
    TextLabel.AnchorPoint = anchor
    local pos = a2.pos or UDim2.new()
    TextLabel.Position = pos
    local dim = a2.dim or UDim2.fromScale(1, 1)
    TextLabel.Size = dim
    TextLabel.Parent = a1

    return TextLabel
end

local function frame(a1, a2, a3) -- Line: 571
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.LayoutOrder = a2
    Frame.Size = UDim2.new(1, 0, 0, a3)
    Frame.Parent = a1

    return Frame
end

local function corner(a1, a2) -- Line: 581
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, a2)
    UICorner.Parent = a1

    return UICorner
end

local function fitsEach(a1, a2, a3, a4) -- Line: 588; upvalues: measure (val)
    for i, j in a1 do
        if a4 < measure(j, a2, a3).X then
            return false
        end
    end

    return true
end

local function largest(a1, a2, a3) -- Line: 597
    for i = a1, a2, -1 do
        if a3(i) then
            return i
        end
    end

    return nil
end

function u16.shellCard(a1, a2, a3, a4, a5, a6)
    -- Line: 606
    -- upvalues: u16 (val), innerWidth (val), u32 (val), measure (val), u83 (val), label (val), u19 (val)
    -- upvalues: GarageStats (val), niceAxis (val), thousands (val), ReplicatedStorage (val), explosiveMassText (val)
    -- upvalues: fitsEach (val), u28 (val), u21 (val), penFactorAtAngle (val), u20 (val)
    local CurrentCamera, Frame, Penetration, ShellName, UICorner, UIListLayout, UIPadding, UIStroke, Value, body_6,
        body_7, divider, infoLine, label_2, local_, name, nextOrder, px, s, tryLayout, u1224, u1240, u1730, u1732,
        u2198, u2324, u2545, u2729, u2776, u2798, u2804, u281, u2897, u2994, u3153, u3178, u3215, u362, u363, u3671,
        u3766, u3930, u3993, u4034, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18,
        v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40,
        v41, v42, vy, width
    local dispatch = 0

    while true do
        if dispatch < 119 then
            if dispatch < 45 then
                if dispatch < 14 then
                    if dispatch < 7 then
                        if dispatch < 3 then
                            if dispatch < 1 then
                                v41 = a6
                                dispatch = if v41 then 2 else 1
                            elseif dispatch < 2 then
                                v41 = {}
                                dispatch = 2
                            else
                                v31 = v41
                                vy = v31.vy
                                dispatch = if vy then 6 else 3
                            end
                        elseif dispatch < 5 then
                            if dispatch < 4 then
                                CurrentCamera = workspace.CurrentCamera
                                dispatch = if not CurrentCamera then 5 else 4
                            else
                                vy = CurrentCamera.ViewportSize.Y
                                dispatch = if vy then 6 else 5
                            end
                        elseif dispatch < 6 then
                            vy = 720
                            dispatch = 6
                        else
                            u3671 = u16.metrics(a1, vy)
                            s = u3671.s

                            function px(a1) -- Line: 611; upvalues: vy (val)
                                return (math.floor(vy * a1 + 0.5))
                            end

                            function local_(a1) -- Line: 614; upvalues: u3671 (val), s (val)
                                return (math.ceil(a1 * u3671.res / s))
                            end

                            Value = a2.Config.GunCaliber.Value
                            Penetration = a4.Penetration
                            v1 = a4.ShellSpeed * (workspace:GetAttribute("shellspeedmult") or 1)
                            width = v31.width
                            dispatch = if width then 8 else 7
                        end
                    elseif dispatch < 10 then
                        if dispatch < 8 then
                            width = innerWidth(a1, s)
                            dispatch = 8
                        elseif dispatch < 9 then
                            dispatch = if not (width <= 0) then 10 else 9
                        else
                            width = vy * 0.42
                            dispatch = 10
                        end
                    elseif dispatch < 12 then
                        if dispatch < 11 then
                            v2 = math.max(math.floor(vy * 0.011 + 0.5), (math.ceil(4 * u3671.res / s)))
                            u3766 = math.max(1, width - v2 * 2)
                            u3930 = math.max(math.floor(vy * 0.006 + 0.5), (math.ceil(2 * u3671.res / s)))
                            v3 = math.ceil(2 * u3671.res / s)
                            u3993 = {}
                            u3993.name = math.max(math.floor(vy * 0.026 + 0.5), u3671.body + (math.ceil(3 * u3671.res / s)))
                            u3993.sub = math.max(math.floor(vy * 0.0142 + 0.5), u3671.small)
                            u3993.val = math.max(math.floor(vy * 0.025 + 0.5), u3671.body)
                            u3993.lbl = math.max(math.floor(vy * 0.0135 + 0.5), u3671.small)
                            u3993.info = math.max(math.floor(vy * 0.017 + 0.5), u3671.body)
                            u3993.title = math.max(math.floor(vy * 0.0145 + 0.5), u3671.small)
                            u3993.ric = math.max(math.floor(vy * 0.0195 + 0.5), u3671.body)
                            u3993.axis = math.max(math.floor(vy * 0.0125 + 0.5), u3671.small)
                            u3993.cell = math.max(math.floor((math.floor(vy * 0.031 + 0.5)) * 0.66), u3671.body)
                            label_2 = u32.label
                            u4034 = string.format("<font color=\"rgb(%d,%d,%d)\">", math.floor(label_2.R * 255 + 0.5), math.floor(label_2.G * 255 + 0.5), (math.floor(label_2.B * 255 + 0.5)))
                            Frame = Instance.new("Frame")
                            Frame.Name = "RoundGraph_" .. a3
                            Frame.LayoutOrder = a5
                            Frame.BackgroundColor3 = u32.card
                            Frame.BackgroundTransparency = 0.5
                            Frame.BorderSizePixel = 0
                            Frame.Size = UDim2.new(1, 0, 0, 0)
                            Frame.AutomaticSize = Enum.AutomaticSize.Y
                            v5 = math.floor(vy * 0.008 + 0.5)
                            UICorner = Instance.new("UICorner")
                            UICorner.CornerRadius = UDim.new(0, v5)
                            UICorner.Parent = Frame
                            UIStroke = Instance.new("UIStroke")
                            UIStroke.Color = u32.divider
                            UIStroke.Transparency = 0.55
                            UIStroke.Thickness = 1
                            UIStroke.Parent = Frame
                            UIPadding = Instance.new("UIPadding")
                            UIPadding.PaddingTop = UDim.new(0, v2)
                            UIPadding.PaddingBottom = UDim.new(0, v2)
                            UIPadding.PaddingLeft = UDim.new(0, v2)
                            UIPadding.PaddingRight = UDim.new(0, v2)
                            UIPadding.Parent = Frame
                            UIListLayout = Instance.new("UIListLayout")
                            UIListLayout.FillDirection = Enum.FillDirection.Vertical
                            UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
                            UIListLayout.Padding = UDim.new(0, (math.max(math.floor(vy * 0.009 + 0.5), (math.ceil(4 * u3671.res / s)))))
                            UIListLayout.Parent = Frame
                            u281 = 0

                            function nextOrder() -- Line: 670; upvalues: u281 (ref)
                                u281 = u281 + 1
                                return u281
                            end

                            function divider() -- Line: 674; upvalues: Frame (val), u281 (ref), u32 (upval)
                                u281 = u281 + 1
                                local v1 = u281
                                local v2 = Instance.new("Frame")
                                v2.BackgroundTransparency = 1
                                v2.BorderSizePixel = 0
                                v2.LayoutOrder = v1
                                v2.Size = UDim2.new(1, 0, 0, 1)
                                v2.Parent = Frame
                                v2.BackgroundColor3 = u32.divider
                                v2.BackgroundTransparency = 0.3
                            end

                            function infoLine(a1, a2)
                                -- Line: 679
                                -- upvalues: measure (upval), u83 (upval), u3993 (val), u3766 (val), Frame (val)
                                -- upvalues: u281 (ref), vy (val), u3671 (val), s (val), label (upval), u4034 (val)
                                local v1 = a1 .. " - " .. a2
                                local v2 = math.ceil((measure(v1, u83.semibold, u3993.info, u3766)).Y)
                                u281 = u281 + 1
                                local v3 = u281
                                local v4 = math.max(math.floor(vy * 0.03 + 0.5), v2 + (math.ceil(4 * u3671.res / s)))
                                v1 = Instance.new("Frame")
                                v1.BackgroundTransparency = 1
                                v1.BorderSizePixel = 0
                                v1.LayoutOrder = v3
                                v1.Size = UDim2.new(1, 0, 0, v4)
                                v1.Parent = Frame

                                label(
                                    v1,
                                    {
                                        wrap = true,
                                        text = a1 .. " " .. u4034 .. "- " .. a2 .. "</font>",
                                        font = u83.semibold,
                                        size = u3993.info,
                                    }
                                )
                            end

                            ShellName = a4.ShellName
                            dispatch = if type(ShellName) ~= "string" then 12 else 11
                        else
                            dispatch = if ShellName ~= "" then 13 else 12
                        end
                    elseif dispatch < 13 then
                        ShellName = nil
                        dispatch = 13
                    else
                        u362 = 0
                        dispatch = if workspace:GetAttribute("garage_redesign") ~= true then 15 else 14
                    end
                elseif dispatch < 27 then
                    if dispatch < 23 then
                        if dispatch < 15 then
                            u362 = u3993.name + v3 + u3993.sub
                                + math.ceil(8 * u3671.res / s)
                                + 4
                            dispatch = 15
                        elseif dispatch < 22 then
                            u363 = ShellName or a3
                            name = u3993.name
                            body_6 = u3671.body

                            function v11(a1)
                                -- Line: 700
                                -- upvalues: measure (upval), u363 (val), u83 (upval), u3766 (val), u362 (ref)
                                return measure(u363, u83.bold, a1).X <= u3766 - u362
                            end

                            v12 = body_6
                            local dispatchExit = nil

                            for i79 = name, v12, -1 do
                                local dispatch2 = 16

                                while true do
                                    if dispatch2 < 18 then
                                        if dispatch2 < 17 then
                                            dispatch2 = if measure(u363, u83.bold, i79).X
                                                <= u3766 - u362 then
                                                18
                                            else
                                                17
                                        else
                                            v15 = false
                                            dispatch2 = 19
                                        end
                                    elseif dispatch2 < 19 then
                                        v15 = true
                                        dispatch2 = 19
                                    else
                                        if not (dispatch2 < 20) then
                                            body_7 = i79
                                            dispatchExit = 23
                                            break
                                        end

                                        if not v15 then
                                            break
                                        else
                                            dispatch2 = 20
                                        end
                                    end
                                end

                                if dispatchExit then
                                    break
                                end
                            end

                            if dispatchExit == 23 then
                                dispatch = 23
                            else
                                if not dispatchExit then end

                                dispatch = 22
                            end
                        else
                            body_7 = nil
                            dispatch = 23
                        end
                    elseif dispatch < 25 then
                        if dispatch < 24 then
                            dispatch = if body_7 then 25 else 24
                        else
                            body_7 = u3671.body
                            dispatch = 25
                        end
                    elseif dispatch < 26 then
                        dispatch = if not ShellName then 27 else 26
                    else
                        v8 = body_7 + 2 + v3 + u3993.sub + 2
                        u281 = u281 + 1
                        v11 = u281
                        v9 = Instance.new("Frame")
                        v9.BackgroundTransparency = 1
                        v9.BorderSizePixel = 0
                        v9.LayoutOrder = v11
                        v9.Size = UDim2.new(1, 0, 0, v8)
                        v9.Parent = Frame

                        label(
                            v9,
                            {
                                text = ShellName,
                                font = u83.bold,
                                color = u32.bright,
                                size = body_7,
                                dim = UDim2.new(1, 0, 0, body_7 + 2),
                            }
                        )

                        label(
                            v9,
                            {
                                text = v4,
                                font = u83.medium,
                                color = u32.title,
                                size = u3993.sub,
                                pos = UDim2.fromOffset(0, body_7 + 2 + v3),
                                dim = UDim2.new(1, 0, 0, u3993.sub + 2),
                            }
                        )

                        dispatch = 28
                    end
                elseif dispatch < 34 then
                    if dispatch < 29 then
                        if dispatch < 28 then
                            v8 = body_7 + 4
                            u281 = u281 + 1
                            v11 = u281
                            v9 = Instance.new("Frame")
                            v9.BackgroundTransparency = 1
                            v9.BorderSizePixel = 0
                            v9.LayoutOrder = v11
                            v9.Size = UDim2.new(1, 0, 0, v8)
                            v9.Parent = Frame

                            label(
                                v9,
                                {
                                    text = v4,
                                    font = u83.bold,
                                    color = u32.bright,
                                    size = body_7,
                                }
                            )

                            dispatch = 28
                        else
                            u281 = u281 + 1
                            v11 = u281
                            v9 = Instance.new("Frame")
                            v9.BackgroundTransparency = 1
                            v9.BorderSizePixel = 0
                            v9.LayoutOrder = v11
                            v9.Size = UDim2.new(1, 0, 0, 1)
                            v9.Parent = Frame
                            v9.BackgroundColor3 = u32.divider
                            v9.BackgroundTransparency = 0.3
                            dispatch = if u19[v4] then 89 else 29
                        end
                    elseif dispatch < 31 then
                        u1240, v12, v13 = niceAxis(GarageStats.getPenAtDist(Penetration, 2000, Value, v1), Penetration)
                        u1224 = v12 - u1240

                        function v7(a1) -- Line: 741; upvalues: u1240 (val), u1224 (val)
                            return (math.clamp(1 - (a1 - u1240) / u1224, 0, 1))
                        end

                        v6 = {}
                        v14 = v12 + 0.001
                        v15 = v13
                        local dispatchExit2 = nil

                        for i80 = u1240, v14, v15 do
                            table.insert(v6, i80)
                        end

                        if not dispatchExit2 then end

                        dispatch = 31
                    else
                        v13 = u3993.axis
                        v12 = 0
                        v14 = v6
                        v15 = nil
                        v16 = nil
                        local dispatchExit3 = nil

                        for i81, i82 in v14, v15, v16 do
                            local dispatch3 = 32

                            while true do
                                v12 = math.max(v12, (measure(thousands((math.floor(i82 + 0.5))), u83.bold, v13)).X)
                                break
                            end

                            if dispatchExit3 then
                                break
                            end
                        end

                        dispatch = 34
                    end
                elseif dispatch < 43 then
                    if dispatch < 37 then
                        v14 = (math.ceil(v12)) + math.ceil(6 * u3671.res / s)
                        v12 = math.ceil(4 * u3671.res / s)
                        v15 = (math.ceil(v13 / 2)) + math.ceil(2 * u3671.res / s)
                        v16 = v13 + math.ceil(4 * u3671.res / s)
                        v17 = math.max(math.floor(vy * 0.155 + 0.5) - v15 - v16, (#v6 - 1) * (v13 + (math.ceil(3 * u3671.res / s))))
                        v18 = math.max(1, u3766 - v14 - v12)
                        u281 = u281 + 1
                        v20 = u281
                        v21 = v15 + v17 + v16
                        v19 = Instance.new("Frame")
                        v19.BackgroundTransparency = 1
                        v19.BorderSizePixel = 0
                        v19.LayoutOrder = v20
                        v19.Size = UDim2.new(1, 0, 0, v21)
                        v19.Parent = Frame
                        v19.BackgroundColor3 = u32.panelAlt
                        v19.BackgroundTransparency = 0.5
                        v20 = math.floor(vy * 0.008 + 0.5)
                        v16 = Instance.new("UICorner")
                        v16.CornerRadius = UDim.new(0, v20)
                        v16.Parent = v19
                        v20 = Instance.new("CanvasGroup")
                        v20.BackgroundTransparency = 1
                        v20.GroupTransparency = 0
                        v20.BorderSizePixel = 0
                        v20.Position = UDim2.fromOffset(v14, v15)
                        v20.Size = UDim2.new(1, -(v14 + v12), 0, v17)
                        v20.Parent = v19
                        v21 = v6
                        v22 = nil
                        v23 = nil
                        local dispatchExit4 = nil

                        for i83, i84 in v21, v22, v23 do
                            local dispatch4 = 35

                            while true do
                                v12 = math.clamp(1 - (i84 - u1240) / u1224, 0, 1)
                                v26 = Instance.new("Frame")
                                v26.BorderSizePixel = 0
                                v26.BackgroundColor3 = u32.divider
                                v26.BackgroundTransparency = 0.45
                                v26.Size = UDim2.new(1, 0, 0, 1)
                                v26.Position = UDim2.new(0, 0, v12, 0)
                                v26.Parent = v20

                                label(
                                    v19,
                                    {
                                        text = thousands((math.floor(i84 + 0.5))),
                                        font = u83.bold,
                                        color = u32.axis,
                                        size = v13,
                                        xalign = Enum.TextXAlignment.Right,
                                        anchor = Vector2.new(1, 0.5),
                                        pos = UDim2.fromOffset(v14 - math.ceil(3 * u3671.res / s), v15 + math.floor(v12 * v17 + 0.5)),
                                        dim = UDim2.fromOffset(v14 - math.ceil(3 * u3671.res / s), v13 + 2),
                                    }
                                )
                                break
                            end

                            if dispatchExit4 then
                                break
                            end
                        end

                        dispatch = 37
                    else
                        v6 = {0, 1000, 2000}
                        v21 = {}
                        v22 = v6
                        v23 = nil
                        v24 = nil
                        local dispatchExit5 = nil

                        for i85, i86 in v22, v23, v24 do
                            local dispatch5 = 38

                            while true do
                                if not (dispatch5 < 40) then
                                    if not (dispatch5 < 41) then
                                        v21[i85] = v27(v28, u83.bold, v13).X
                                        break
                                    end

                                    v28 = (thousands(i86)) .. "m"
                                    dispatch5 = 41
                                elseif dispatch5 < 39 then
                                    v27 = measure
                                    dispatch5 = if i86 ~= 0 then 40 else 39
                                else
                                    v28 = "0m"
                                    dispatch5 = 41
                                end
                            end

                            if dispatchExit5 then
                                break
                            end
                        end

                        dispatch = 43
                    end
                elseif dispatch < 44 then
                    v22 = v18 / 2
                    dispatch = if v22 < v21[1] + v21[2] / 2 + u3671.gap then 45 else 44
                else
                    dispatch = if not (v22 < v21[2] / 2 + v21[3] + u3671.gap) then 46 else 45
                end
            elseif dispatch < 95 then
                if dispatch < 84 then
                    if dispatch < 79 then
                        if dispatch < 46 then
                            v6 = {0, 2000}
                            dispatch = 46
                        elseif dispatch < 60 then
                            v22 = 0
                            local dispatchExit6 = nil

                            for i87 = 0, 2000, 250 do
                                local dispatch6 = 47

                                while true do
                                    if dispatch6 < 53 then
                                        if dispatch6 < 50 then
                                            if dispatch6 < 48 then
                                                v22 = v22 + 1
                                                dispatch6 = if v22 % 4 == 1 then 49 else 48
                                            else
                                                v21 = not (dispatch6 < 49)
                                                dispatch6 = 50
                                            end
                                        elseif dispatch6 < 51 then
                                            v26 = Instance.new("Frame")
                                            v26.BorderSizePixel = 0
                                            dispatch6 = if not v21 then 52 else 51
                                        elseif dispatch6 < 52 then
                                            v27 = u32.axis
                                            dispatch6 = if v27 then 53 else 52
                                        else
                                            v27 = u32.divider
                                            dispatch6 = 53
                                        end
                                    elseif not (dispatch6 < 56) then
                                        if not (dispatch6 < 57) then
                                            if not (dispatch6 < 58) then
                                                v29 = 0
                                                break
                                            end

                                            v29 = -1
                                            break
                                        end

                                        v26.BackgroundTransparency = v27
                                        v26.Size = UDim2.new(0, 1, 1, 0)
                                        v27 = UDim2.new
                                        v28 = i87 / 2000
                                        dispatch6 = if i87 ~= 2000 then 58 else 57
                                    elseif dispatch6 < 54 then
                                        v26.BackgroundColor3 = v27
                                        dispatch6 = if not v21 then 55 else 54
                                    else
                                        v27 = if dispatch6 < 55 then 0.25 else 0.55
                                        dispatch6 = 56
                                    end
                                end

                                if dispatchExit6 then
                                    break
                                end

                                v26.Position = v27(v28, v29, 0, 0)
                                v26.Parent = v20
                            end

                            if not dispatchExit6 then end

                            dispatch = 60
                        else
                            v23 = v6
                            v24 = nil
                            v25 = nil
                            local dispatchExit7 = nil

                            for i88, i89 in v23, v24, v25 do
                                local dispatch7 = 61

                                while true do
                                    if dispatch7 < 69 then
                                        if dispatch7 < 65 then
                                            if dispatch7 < 63 then
                                                if dispatch7 < 62 then
                                                    v22 = i89 / 2000
                                                    dispatch7 = if i89 ~= 0 then 63 else 62
                                                else
                                                    v28 = 0
                                                    dispatch7 = 66
                                                end
                                            elseif dispatch7 < 64 then
                                                dispatch7 = if i89 ~= 2000 then 65 else 64
                                            else
                                                v28 = 1
                                                dispatch7 = 66
                                            end
                                        elseif dispatch7 < 67 then
                                            if dispatch7 < 66 then
                                                v28 = 0.5
                                                dispatch7 = 66
                                            else
                                                v29 = label
                                                v30 = v19
                                                v32 = {}
                                                dispatch7 = if i89 ~= 0 then 68 else 67
                                            end
                                        else
                                            v33 = if dispatch7 < 68 then "0m" else (thousands(i89)) .. "m"
                                            dispatch7 = 69
                                        end
                                    elseif dispatch7 < 73 then
                                        if dispatch7 < 71 then
                                            if dispatch7 < 70 then
                                                v32.text = v33
                                                v32.font = u83.bold
                                                v32.color = u32.axis
                                                v32.size = v13
                                                dispatch7 = if i89 ~= 0 then 71 else 70
                                            else
                                                v33 = Enum.TextXAlignment.Left
                                                dispatch7 = if v33 then 74 else 71
                                            end
                                        elseif dispatch7 < 72 then
                                            dispatch7 = if i89 ~= 2000 then 73 else 72
                                        else
                                            v33 = Enum.TextXAlignment.Right
                                            dispatch7 = if v33 then 74 else 73
                                        end
                                    elseif dispatch7 < 75 then
                                        if dispatch7 < 74 then
                                            v33 = Enum.TextXAlignment.Center
                                            dispatch7 = 74
                                        else
                                            v32.xalign = v33
                                            v32.anchor = Vector2.new(v28, 0)
                                            v32.pos = UDim2.new(0, v14 + math.floor(v22 * v18 + 0.5), 0, v15 + v17 + math.ceil(2 * u3671.res / s))
                                            v33 = UDim2.fromOffset
                                            v35 = measure
                                            dispatch7 = if i89 ~= 0 then 76 else 75
                                        end
                                    else
                                        if dispatch7 < 76 then
                                            v36 = "0m"
                                        else
                                            if not (dispatch7 < 77) then
                                                v35 = v35(v36, u83.bold, v13)
                                                v35 = v35.X
                                                v32.dim = v33(math.ceil(v35) + 2, v13 + 2)

                                                v29(v30, v32)
                                                break
                                            end

                                            v36 = (thousands(i89)) .. "m"
                                        end

                                        dispatch7 = 77
                                    end
                                end

                                if dispatchExit7 then
                                    break
                                end
                            end

                            dispatch = 79
                        end
                    elseif dispatch < 81 then
                        if dispatch < 80 then
                            v19 = Instance.new("Path2D")
                            v19.ZIndex = 2
                            v19.Thickness = 2
                            dispatch = if not ReplicatedStorage:FindFirstChild("THEME") then 81 else 80
                        else
                            v23 = ReplicatedStorage.THEME.Value
                            dispatch = if v23 then 82 else 81
                        end
                    elseif dispatch < 82 then
                        v23 = u32.bright
                        dispatch = 82
                    else
                        v19.Color3 = v23
                        v19.Parent = v20
                        v20 = {}
                        local dispatchExit8 = nil

                        for i90 = 0, 2000, 250 do
                            table.insert(
                                v20,
                                {
                                    x = i90 / 2000,
                                    y = math.clamp(1 - (GarageStats.getPenAtDist(Penetration, i90, Value, v1) - u1240) / u1224, 0, 1),
                                }
                            )
                        end

                        if not dispatchExit8 then end

                        dispatch = 84
                    end
                elseif dispatch < 91 then
                    if dispatch < 89 then
                        v23 = #v20
                        local dispatchExit9 = nil

                        for i91 = 1, v23 do
                            local dispatch8 = 85

                            while true do
                                if dispatch8 < 86 then
                                    v18 = v20[i91]
                                    v26 = UDim2.new()
                                    v27 = UDim2.new()

                                    if i91 <= 1 then
                                        break
                                    else
                                        dispatch8 = 86
                                    end
                                else
                                    if not (dispatch8 < 87) then
                                        v28 = v20[i91 - 1]
                                        v29 = v20[i91 + 1]
                                        v26 = UDim2.new(-(v29.x - v28.x) * 0.25, 0, -(v29.y - v28.y) * 0.25, 0)
                                        v27 = UDim2.new((v29.x - v28.x) * 0.25, 0, (v29.y - v28.y) * 0.25, 0)
                                        break
                                    end

                                    if not (i91 < #v20) then
                                        break
                                    else
                                        dispatch8 = 87
                                    end
                                end
                            end

                            if dispatchExit9 then
                                break
                            end

                            v32 = Path2DControlPoint.new(UDim2.new(v18.x, 0, v18.y, 0), v26, v27)
                            v19:InsertControlPoint(i91, v32)
                        end

                        if not dispatchExit9 then end

                        dispatch = 89
                    elseif dispatch < 90 then
                        v11 = explosiveMassText(v4, Value, v10)
                        dispatch = if u19[v4] then 91 else 90
                    else
                        v12 = (thousands((math.floor((GarageStats.getPenAtDist(Penetration, 100, Value, v1)) + 0.5))))
                            .. " mm"
                        v13 = "Penetration  |  100m"
                        dispatch = 92
                    end
                elseif dispatch < 93 then
                    if dispatch < 92 then
                        v12 = (thousands((math.floor(Penetration + 0.5)))) .. " mm"
                        v13 = "Penetration"
                        dispatch = 92
                    else
                        v14 = {}
                        v15 = {}
                        v16 = (thousands((math.floor(v1 + 0.5)))) .. " m/s"
                        dispatch = if v4 ~= "ATGM" then 94 else 93
                    end
                else
                    v17 = if dispatch < 94 then "Maximum Speed" else "Muzzle Velocity"
                    dispatch = 95
                end
            elseif dispatch < 107 then
                if dispatch < 100 then
                    if dispatch < 96 then
                        v15[1] = v16
                        v15[2] = v17
                        v14[1] = v15
                        v14[2] = {v12, v13}
                        dispatch = if not v11 then 97 else 96
                    elseif dispatch < 97 then
                        table.insert(
                            v14,
                            {v11, "Explosive Mass"}
                        )

                        dispatch = 97
                    else
                        v13 = #v14
                        v12 = math.max(math.floor(u3766 * 0.02 + 0.5), (math.ceil(4 * u3671.res / s)))
                        u1730 = (u3766 - v12 * (v13 - 1)) / v13
                        v15 = {}
                        u1732 = {}
                        v17 = v14
                        v18 = nil
                        v19 = nil
                        local dispatchExit10 = nil

                        for i92, i93 in v17, v18, v19 do
                            local dispatch9 = 98

                            while true do
                                u1732[i92] = i93[1]
                                v15[i92] = i93[2]
                                break
                            end

                            if dispatchExit10 then
                                break
                            end
                        end

                        dispatch = 100
                    end
                elseif dispatch < 105 then
                    if dispatch < 101 then
                        v13 = nil
                        dispatch = if not fitsEach(v15, u83.medium, u3993.lbl, u1730 - u3930 * 2) then
                            106
                        else
                            101
                    else
                        v17 = u3993.val
                        v18 = u3671.body

                        function v19(a1)
                            -- Line: 877
                            -- upvalues: fitsEach (upval), u1732 (val), u83 (upval), u1730 (val), u3930 (val)
                            return (fitsEach(u1732, u83.bold, a1, u1730 - u3930 * 2))
                        end

                        v20 = v18
                        local dispatchExit11 = nil

                        for i94 = v17, v20, -1 do
                            local dispatch10 = 102

                            while true do
                                if not (dispatch10 < 103) then
                                    v13 = i94
                                    dispatchExit11 = 106
                                    break
                                end

                                if not fitsEach(u1732, u83.bold, i94, u1730 - u3930 * 2) then
                                    break
                                else
                                    dispatch10 = 103
                                end
                            end

                            if dispatchExit11 then
                                break
                            end
                        end

                        if dispatchExit11 == 106 then
                            dispatch = 106
                        else
                            if not dispatchExit11 then end

                            dispatch = 105
                        end
                    end
                elseif dispatch < 106 then
                    v13 = nil
                    dispatch = 106
                else
                    dispatch = if not v13 then 111 else 107
                end
            elseif dispatch < 115 then
                if dispatch < 111 then
                    if dispatch < 110 then
                        v15 = math.max(math.ceil(v13 * 0.16), (math.ceil(2 * u3671.res / s)))
                        v17 = v15 + v13 + 2 + v3 + u3993.lbl + 2 + v15
                        u281 = u281 + 1
                        v19 = u281
                        v18 = Instance.new("Frame")
                        v18.BackgroundTransparency = 1
                        v18.BorderSizePixel = 0
                        v18.LayoutOrder = v19
                        v18.Size = UDim2.new(1, 0, 0, v17)
                        v18.Parent = Frame
                        v19 = v14
                        v20 = nil
                        v21 = nil
                        local dispatchExit12 = nil

                        for i95, i96 in v19, v20, v21 do
                            local dispatch11 = 108

                            while true do
                                v17 = Instance.new("Frame")
                                v17.BackgroundColor3 = u32.panel
                                v17.BackgroundTransparency = 0.5
                                v17.BorderSizePixel = 0
                                v17.Position = UDim2.fromScale((i95 - 1) * (u1730 + v12) / u3766, 0)
                                v17.Size = UDim2.new(u1730 / u3766, 0, 1, 0)
                                v17.Parent = v18
                                v24 = math.floor(vy * 0.008 + 0.5)
                                v25 = Instance.new("UICorner")
                                v25.CornerRadius = UDim.new(0, v24)
                                v25.Parent = v17

                                label(
                                    v17,
                                    {
                                        text = i96[1],
                                        font = u83.bold,
                                        color = u32.bright,
                                        size = v13,
                                        xalign = Enum.TextXAlignment.Center,
                                        pos = UDim2.fromOffset(0, v15),
                                        dim = UDim2.new(1, 0, 0, v13 + 2),
                                    }
                                )

                                label(
                                    v17,
                                    {
                                        text = i96[2],
                                        font = u83.medium,
                                        color = u32.label,
                                        size = u3993.lbl,
                                        xalign = Enum.TextXAlignment.Center,
                                        pos = UDim2.fromOffset(0, v15 + v13 + 2 + v3),
                                        dim = UDim2.new(1, 0, 0, u3993.lbl + 2),
                                    }
                                )
                                break
                            end

                            if dispatchExit12 then
                                break
                            end
                        end

                        dispatch = 110
                    else
                        dispatch = 114
                    end
                elseif dispatch < 114 then
                    v17 = v14
                    v18 = nil
                    v19 = nil
                    local dispatchExit13 = nil

                    for i97, i98 in v17, v18, v19 do
                        local dispatch12 = 112

                        while true do
                            infoLine(i98[1], i98[2])
                            break
                        end

                        if dispatchExit13 then
                            break
                        end
                    end

                    if not dispatchExit13 then end

                    dispatch = 114
                else
                    infoLine((thousands(Value)) .. " mm", "Caliber")

                    dispatch = if v4 ~= "ATGM" then 117 else 115
                end
            elseif dispatch < 117 then
                if dispatch < 116 then
                    dispatch = if not tonumber(v10.MaxRange) then 117 else 116
                else
                    infoLine(v10.MaxRange .. " km", "Range")

                    dispatch = 117
                end
            else
                dispatch = if dispatch < 118 then
                    if v4 ~= "APHE" then 122 else 118
                else
                    if not tonumber(v10.FuseSensitivity) then 120 else 119
            end
        elseif dispatch < 195 then
            if dispatch < 140 then
                if dispatch < 126 then
                    if dispatch < 122 then
                        if dispatch < 120 then
                            infoLine(v10.FuseSensitivity .. " mm", "Fuse Sensitivity")

                            dispatch = 120
                        elseif dispatch < 121 then
                            dispatch = if not tonumber(v10.FuseDelay) then 122 else 121
                        else
                            infoLine(v10.FuseDelay .. " m", "Fuse Delay")

                            dispatch = 122
                        end
                    elseif dispatch < 124 then
                        if dispatch < 123 then
                            dispatch = if not tonumber(v10.FuseRadius) then 124 else 123
                        else
                            infoLine(v10.FuseRadius .. " m", "Fuse Radius")

                            dispatch = 124
                        end
                    elseif dispatch < 125 then
                        dispatch = if not tonumber(v10.ArmDistance) then 126 else 125
                    else
                        infoLine(v10.ArmDistance .. " m", "Arming Distance")

                        dispatch = 126
                    end
                elseif dispatch < 136 then
                    if dispatch < 134 then
                        u281 = u281 + 1
                        v17 = u281
                        v14 = Instance.new("Frame")
                        v14.BackgroundTransparency = 1
                        v14.BorderSizePixel = 0
                        v14.LayoutOrder = v17
                        v14.Size = UDim2.new(1, 0, 0, 1)
                        v14.Parent = Frame
                        v14.BackgroundColor3 = u32.divider
                        v14.BackgroundTransparency = 0.3
                        v13 = tonumber(v10.RicochetAngle) or 0
                        v12 = math.ceil((measure("Angle of attack with a chance of ricochet", u83.medium, u3993.title, u3766)).Y)
                        u2324 = {}
                        v17 = {"0 - " .. v13 .. "°", "0%", "0 - " .. v13 .. "° 0%"}
                        v18 = {"&gt;" .. v13 .. "°", "100%", ">" .. v13 .. "° 100%"}
                        u2324[1] = v17
                        u2324[2] = v18
                        u2198 = u3766 * 0.49 - u3930 * 2
                        v18 = u3993.ric
                        v19 = u3671.body

                        function v20(a1)
                            -- Line: 948
                            -- upvalues: measure (upval), u2324 (val), u83 (upval), u2198 (val)
                            local v1 = false

                            if measure(u2324[1][3], u83.semibold, a1).X <= u2198 then
                                v1 = measure(u2324[2][3], u83.semibold, a1).X <= u2198
                            end

                            return v1
                        end

                        v21 = v19
                        local dispatchExit14 = nil

                        for i99 = v18, v21, -1 do
                            local dispatch13 = 127

                            while true do
                                if dispatch13 < 130 then
                                    if dispatch13 < 128 then
                                        v24 = false
                                        dispatch13 = if not (measure(u2324[1][3], u83.semibold, i99).X
                                            <= u2198) then
                                            131
                                        else
                                            128
                                    elseif dispatch13 < 129 then
                                        dispatch13 = if measure(u2324[2][3], u83.semibold, i99).X
                                            <= u2198 then
                                            130
                                        else
                                            129
                                    else
                                        v24 = false
                                        dispatch13 = 131
                                    end
                                elseif dispatch13 < 131 then
                                    v24 = true
                                    dispatch13 = 131
                                else
                                    if not (dispatch13 < 132) then
                                        v17 = i99
                                        dispatchExit14 = 135
                                        break
                                    end

                                    if not v24 then
                                        break
                                    else
                                        dispatch13 = 132
                                    end
                                end
                            end

                            if dispatchExit14 then
                                break
                            end
                        end

                        if dispatchExit14 == 135 then
                            dispatch = 135
                        else
                            if not dispatchExit14 then end

                            dispatch = 134
                        end
                    elseif dispatch < 135 then
                        v17 = nil
                        dispatch = 135
                    else
                        dispatch = if v17 ~= nil then 137 else 136
                    end
                elseif dispatch < 138 then
                    v18 = not (dispatch < 137)
                    dispatch = 138
                elseif dispatch < 139 then
                    v19 = v17
                    dispatch = if v19 then 140 else 139
                else
                    v19 = u3671.body
                    dispatch = 140
                end
            elseif dispatch < 155 then
                if dispatch < 143 then
                    if dispatch < 141 then
                        v17 = v19
                        v19 = v17 + math.ceil(4 * u3671.res / s)
                        u281 = u281 + 1
                        v21 = u281
                        v23 = v12 + v3
                        dispatch = if not v18 then 142 else 141
                    elseif dispatch < 142 then
                        v24 = v19
                        dispatch = if v24 then 143 else 142
                    else
                        v24 = v19 * 2
                        dispatch = 143
                    end
                elseif dispatch < 153 then
                    if dispatch < 152 then
                        v22 = v23 + v24
                        v20 = Instance.new("Frame")
                        v20.BackgroundTransparency = 1
                        v20.BorderSizePixel = 0
                        v20.LayoutOrder = v21
                        v20.Size = UDim2.new(1, 0, 0, v22)
                        v20.Parent = Frame

                        label(
                            v20,
                            {
                                text = "Angle of attack with a chance of ricochet",
                                wrap = true,
                                font = u83.medium,
                                color = u32.title,
                                size = u3993.title,
                                xalign = Enum.TextXAlignment.Center,
                                dim = UDim2.new(1, 0, 0, v12),
                            }
                        )

                        v21 = u2324
                        v22 = nil
                        v23 = nil
                        local dispatchExit15 = nil

                        for i100, i101 in v21, v22, v23 do
                            local dispatch14 = 144

                            while true do
                                if dispatch14 < 147 then
                                    if dispatch14 < 145 then
                                        v26 = label
                                        v27 = v20
                                        v28 = {
                                            text = i101[1] .. " " .. u4034 .. i101[2] .. "</font>",
                                            font = u83.semibold,
                                            size = v17,
                                            xalign = Enum.TextXAlignment.Center,
                                        }
                                        dispatch14 = if not v18 then 146 else 145
                                    elseif dispatch14 < 146 then
                                        v29 = UDim2.new((i100 - 1) * 0.51, 0, 0, v12 + v3)
                                        dispatch14 = if v29 then 147 else 146
                                    else
                                        v29 = UDim2.new(0, 0, 0, v12 + v3 + (i100 - 1) * v19)
                                        dispatch14 = 147
                                    end
                                elseif not (dispatch14 < 149) then
                                    if not (dispatch14 < 150) then
                                        v28.dim = v29
                                        v26(v27, v28)
                                        break
                                    end

                                    v29 = UDim2.new(1, 0, 0, v19)
                                    dispatch14 = 150
                                elseif dispatch14 < 148 then
                                    v28.pos = v29
                                    dispatch14 = if not v18 then 149 else 148
                                else
                                    v29 = UDim2.new(0.49, 0, 0, v19)
                                    dispatch14 = if v29 then 150 else 149
                                end
                            end

                            if dispatchExit15 then
                                break
                            end
                        end

                        dispatch = 152
                    else
                        dispatch = if not v18 then 154 else 153
                    end
                elseif dispatch < 154 then
                    v17 = Instance.new("Frame")
                    v17.BackgroundColor3 = u32.divider
                    v17.BackgroundTransparency = 0.4
                    v17.BorderSizePixel = 0
                    v17.AnchorPoint = Vector2.new(0.5, 0)
                    v17.Position = UDim2.new(0.5, 0, 0, v12 + v3 + math.floor(v19 * 0.2))
                    v17.Size = UDim2.new(0, 1, 0, (math.ceil(v19 * 0.6)))
                    v17.Parent = v20
                    dispatch = 154
                else
                    u281 = u281 + 1
                    v21 = u281
                    v20 = Instance.new("Frame")
                    v20.BackgroundTransparency = 1
                    v20.BorderSizePixel = 0
                    v20.LayoutOrder = v21
                    v20.Size = UDim2.new(1, 0, 0, 1)
                    v20.Parent = Frame
                    v20.BackgroundColor3 = u32.divider
                    v20.BackgroundTransparency = 0.3
                    dispatch = if u19[v4] then 219 else 155
                end
            elseif dispatch < 179 then
                if dispatch < 169 then
                    if dispatch < 166 then
                        u281 = u281 + 1
                        v21 = u281
                        u3153 = Instance.new("Frame")
                        u3153.BackgroundTransparency = 1
                        u3153.BorderSizePixel = 0
                        u3153.LayoutOrder = v21
                        u3153.Size = UDim2.new(1, 0, 0, 0)
                        u3153.Parent = Frame
                        u3153.AutomaticSize = Enum.AutomaticSize.Y
                        v18 = Instance.new("UIListLayout")
                        v18.FillDirection = Enum.FillDirection.Vertical
                        v18.SortOrder = Enum.SortOrder.LayoutOrder
                        v18.Padding = UDim.new(0, 1)
                        v18.Parent = u3153
                        v21 = math.ceil((measure("Armor penetration  Kinetic (mm)", u83.semibold, u3993.title, u3766)).Y)
                        v21 = math.max(math.floor(vy * 0.026 + 0.5), v21 + 2)
                        v12 = Instance.new("Frame")
                        v12.BackgroundTransparency = 1
                        v12.BorderSizePixel = 0
                        v12.LayoutOrder = 1
                        v12.Size = UDim2.new(1, 0, 0, v21)
                        v12.Parent = u3153

                        label(
                            v12,
                            {
                                wrap = true,
                                text = "Armor penetration  " .. u4034 .. "Kinetic (mm)</font>",
                                font = u83.semibold,
                                size = u3993.title,
                            }
                        )

                        v18 = {}
                        v21 = u28
                        v22 = nil
                        v23 = nil
                        local dispatchExit16 = nil

                        for i102, i103 in v21, v22, v23 do
                            local dispatch15 = 156

                            while true do
                                v18[i102] = {}
                                v26 = u21
                                v27 = nil
                                v28 = nil
                                local dispatchExit17 = nil

                                for i104, i105 in v26, v27, v28 do
                                    local dispatch16 = 157

                                    while true do
                                        if dispatch16 < 160 then
                                            if dispatch16 < 158 then
                                                v3 = penFactorAtAngle(v4, v10, i103)
                                                dispatch16 = if not (v3 <= 0) then 159 else 158
                                            else
                                                v12 = if dispatch16 < 159 then
                                                    nil
                                                else
                                                    math.floor((GarageStats.getPenAtDist(v10.Penetration, i105, Value, v1)) * v3 + 0.5)
                                                dispatch16 = 160
                                            end
                                        elseif not (dispatch16 < 162) then
                                            if not (dispatch16 < 163) then
                                                v32[i104] = v33
                                                break
                                            end

                                            v33 = "-"
                                            dispatch16 = 163
                                        elseif dispatch16 < 161 then
                                            v32 = v18[i102]
                                            dispatch16 = if not v12 then 162 else 161
                                        else
                                            v33 = thousands(v12)
                                            dispatch16 = if v33 then 163 else 162
                                        end
                                    end

                                    if dispatchExit17 then
                                        break
                                    end
                                end

                                if not dispatchExit17 then end

                                break
                            end

                            if dispatchExit16 then
                                break
                            end
                        end

                        dispatch = 166
                    else
                        u2897 = {}
                        u2994 = {}
                        v23 = u28
                        v24 = nil
                        v25 = nil
                        local dispatchExit18 = nil

                        for i106, i107 in v23, v24, v25 do
                            local dispatch17 = 167

                            while true do
                                u2897[i106] = i107 .. "°"
                                break
                            end

                            if dispatchExit18 then
                                break
                            end
                        end

                        dispatch = 169
                    end
                elseif dispatch < 175 then
                    v23 = u21
                    v24 = nil
                    v25 = nil
                    local dispatchExit19 = nil

                    for i108, i109 in v23, v24, v25 do
                        local dispatch18 = 170

                        while true do
                            if not (dispatch18 < 172) then
                                if not (dispatch18 < 173) then
                                    u2994[i108] = v28
                                    break
                                end

                                v28 = i109 .. "m"
                                dispatch18 = 173
                            elseif dispatch18 < 171 then
                                dispatch18 = if not (i109 >= 1000) then 172 else 171
                            else
                                v28 = i109 / 1000 .. "k"
                                dispatch18 = 173
                            end
                        end

                        if dispatchExit19 then
                            break
                        end
                    end

                    dispatch = 175
                else
                    u2545 = {}
                    v24 = #u28
                    local dispatchExit20 = nil

                    for i110 = 1, v24 do
                        local dispatch19 = 176

                        while true do
                            v27 = #u21
                            local dispatchExit21 = nil

                            for i111 = 1, v27 do
                                table.insert(u2545, v18[i110][i111])
                            end

                            if not dispatchExit21 then end

                            break
                        end

                        if dispatchExit20 then
                            break
                        end
                    end

                    if not dispatchExit20 then end

                    dispatch = 179
                end
            elseif dispatch < 187 then
                if dispatch < 186 then
                    function v24(a1) -- Line: 1028; upvalues: u3671 (val)
                        return (math.min(a1, (math.max(u3671.small, a1 - 1))))
                    end

                    function tryLayout(a1, a2, a3, a4)
                        -- Line: 1032
                        -- upvalues: u3671 (val), measure (upval), u83 (upval), u3930 (val), u3766 (val)
                        -- upvalues: fitsEach (upval), u2545 (val)
                        local semibold, v1
                        local v2 = math.min(a4, (math.max(u3671.small, a4 - 1)))
                        local v3 = table.clone(a2)

                        table.insert(v3, a1)

                        local v4 = 0

                        for i, j in v3 do
                            v1 = measure
                            semibold = u83.semibold
                            v1 = v1(j, semibold, v2)
                            v4 = math.max(v4, v1.X)
                        end

                        v4 = v4 + u3930 * 2
                        v3 = (u3766 - v4) / #a3

                        if v3 - u3930 * 2 <= 0
                            or not fitsEach(a3, u83.semibold, v2, v3 - u3930 * 2)
                            or not fitsEach(u2545, u83.regular, a4, v3 - u3930 * 2) then
                            return nil
                        end

                        return v4, v3
                    end

                    v26 = true
                    u2798 = nil
                    u2804 = nil
                    v30 = u3993.cell
                    v32 = u3671.body

                    function v33(a1)
                        -- Line: 1056
                        -- upvalues: tryLayout (val), u2897 (val), u2994 (val), u2798 (ref), u2804 (ref)
                        local v1, v2 = tryLayout("-", u2897, u2994, a1)
                        u2798 = v1
                        u2804 = v2

                        return v1 ~= nil
                    end

                    v34 = v32
                    local dispatchExit22 = nil

                    for i112 = v30, v34, -1 do
                        local dispatch20 = 180

                        while true do
                            if dispatch20 < 182 then
                                if dispatch20 < 181 then
                                    v37, v38 = tryLayout("-", u2897, u2994, i112)
                                    u2798 = v37
                                    u2804 = v38
                                    dispatch20 = if v37 ~= nil then 182 else 181
                                else
                                    v36 = false
                                    dispatch20 = 183
                                end
                            elseif dispatch20 < 183 then
                                v36 = true
                                dispatch20 = 183
                            else
                                if not (dispatch20 < 184) then
                                    v27 = i112
                                    dispatchExit22 = 187
                                    break
                                end

                                if not v36 then
                                    break
                                else
                                    dispatch20 = 184
                                end
                            end
                        end

                        if dispatchExit22 then
                            break
                        end
                    end

                    if dispatchExit22 == 187 then
                        dispatch = 187
                    else
                        if not dispatchExit22 then end

                        dispatch = 186
                    end
                else
                    v27 = nil
                    dispatch = 187
                end
            elseif dispatch < 188 then
                dispatch = if v27 then 196 else 188
            else
                v26 = false
                v30 = u3993.cell
                v32 = u3671.small

                function v33(a1)
                    -- Line: 1063
                    -- upvalues: tryLayout (val), u2994 (val), u2897 (val), u2798 (ref), u2804 (ref)
                    local v1, v2 = tryLayout("-", u2994, u2897, a1)
                    u2798 = v1
                    u2804 = v2

                    return v1 ~= nil
                end

                v34 = v32
                local dispatchExit23 = nil

                for i113 = v30, v34, -1 do
                    local dispatch21 = 189

                    while true do
                        if dispatch21 < 191 then
                            if dispatch21 < 190 then
                                v37, v38 = tryLayout("-", u2994, u2897, i113)
                                u2798 = v37
                                u2804 = v38
                                dispatch21 = if v37 ~= nil then 191 else 190
                            else
                                v36 = false
                                dispatch21 = 192
                            end
                        elseif dispatch21 < 192 then
                            v36 = true
                            dispatch21 = 192
                        else
                            if not (dispatch21 < 193) then
                                v27 = i113
                                dispatchExit23 = 196
                                break
                            end

                            if not v36 then
                                break
                            else
                                dispatch21 = 193
                            end
                        end
                    end

                    if dispatchExit23 then
                        break
                    end
                end

                if dispatchExit23 == 196 then
                    dispatch = 196
                else
                    if not dispatchExit23 then end

                    dispatch = 195
                end
            end
        elseif dispatch < 222 then
            if dispatch < 202 then
                if dispatch < 198 then
                    if dispatch < 196 then
                        v27 = nil
                        dispatch = 196
                    elseif dispatch < 197 then
                        dispatch = if v27 then 204 else 197
                    else
                        v27 = u3671.small
                        dispatch = if not v26 then 199 else 198
                    end
                elseif dispatch < 200 then
                    v30 = if dispatch < 199 then 0.13 else 0.25
                    dispatch = 200
                elseif dispatch < 201 then
                    u2798 = u3766 * v30
                    v30 = u3766 - u2798
                    dispatch = if not v26 then 202 else 201
                else
                    v32 = #u21
                    dispatch = if v32 then 203 else 202
                end
            elseif dispatch < 210 then
                if dispatch < 204 then
                    if dispatch < 203 then
                        v32 = #u28
                        dispatch = 203
                    else
                        u2804 = v30 / v32
                        dispatch = 204
                    end
                elseif dispatch < 205 then
                    u2729 = math.min(v27, (math.max(u3671.small, v27 - 1)))
                    u2776 = math.max(math.floor(vy * 0.031 + 0.5), v27 + (math.ceil(6 * u3671.res / s)))

                    function v33(a1, a2, a3, a4, a5, a6, a7, a8)
                        -- Line: 1077
                        -- upvalues: u3153 (val), u2776 (val), label (upval), u2798 (ref), u83 (upval), u2729 (val)
                        -- upvalues: u2804 (ref)
                        local v1
                        local u13 = Instance.new("Frame")
                        u13.BackgroundTransparency = 1
                        u13.BorderSizePixel = 0
                        u13.LayoutOrder = a1
                        u13.Size = UDim2.new(1, 0, 0, u2776)
                        u13.Parent = u3153
                        u13.BackgroundColor3 = a4
                        u13.BackgroundTransparency = a5

                        local function cell(a1, a2, a3, a4, a5)
                            -- Line: 1081
                            -- upvalues: label (upval), u13 (val), a6 (val)
                            label(
                                u13,
                                {
                                    text = a1,
                                    font = a4,
                                    color = a6,
                                    size = a5,
                                    xalign = Enum.TextXAlignment.Center,
                                    pos = UDim2.fromOffset(math.floor(a2 + 0.5), 0),
                                    dim = UDim2.new(0, math.floor(a3 + 0.5), 1, 0),
                                }
                            )
                        end

                        cell(a2, 0, u2798, u83.semibold, u2729)

                        for i, j in a3 do
                            v1 = u2798 + (i - 1) * u2804
                            cell(j, v1, u2804, a7, a8)
                        end
                    end

                    dispatch = if not v26 then 211 else 205
                else
                    v33(2, "-", u2994, u32.panel, 0.1, u32.title, u83.semibold, u2729)

                    v34 = #u28
                    local dispatchExit24 = nil

                    for i114 = 1, v34 do
                        local dispatch22 = 206

                        while true do
                            if dispatch22 < 207 then
                                v36 = v33
                                v37 = i114 + 2
                                v38 = u2897[i114]
                                v39 = v18[i114]
                                dispatch22 = if i114 % 2 ~= 1 then 208 else 207
                            else
                                if not (dispatch22 < 208) then
                                    v40 = u32.panelAlt
                                    break
                                end

                                v40 = u32.rowAlt

                                if v40 then
                                    break
                                else
                                    dispatch22 = 208
                                end
                            end
                        end

                        if dispatchExit24 then
                            break
                        end

                        v36(v37, v38, v39, v40, 0.5, u32.value, u83.regular, v27)
                    end

                    dispatch = 210
                end
            elseif dispatch < 218 then
                if not (dispatch < 211) then
                    v33(2, "-", u2897, u32.panel, 0.1, u32.title, u83.semibold, u2729)

                    v34 = #u21
                    local dispatchExit25 = nil

                    for i115 = 1, v34 do
                        local dispatch23 = 212

                        while true do
                            if not (dispatch23 < 215) then
                                if not (dispatch23 < 216) then
                                    v42 = u32.panelAlt
                                    break
                                end

                                v42 = u32.rowAlt

                                if v42 then
                                    break
                                else
                                    dispatch23 = 216
                                end
                            elseif dispatch23 < 214 then
                                v36 = {}
                                v37 = #u28
                                local dispatchExit26 = nil

                                for i116 = 1, v37 do
                                    v36[i116] = v18[i116][i115]
                                end

                                if not dispatchExit26 then end

                                dispatch23 = 214
                            else
                                v37 = v33
                                v38 = i115 + 2
                                v39 = u2994[i115]
                                v40 = v36
                                dispatch23 = if i115 % 2 ~= 1 then 216 else 215
                            end
                        end

                        if dispatchExit25 then
                            break
                        end

                        v37(v38, v39, v40, v42, 0.5, u32.value, u83.regular, v27)
                    end

                    if not dispatchExit25 then end
                end

                dispatch = 218
            elseif dispatch < 219 then
                dispatch = 244
            else
                v21 = {}
                u3178 = {}
                v23 = u28
                v24 = nil
                v25 = nil
                local dispatchExit27 = nil

                for i117, i118 in v23, v24, v25 do
                    local dispatch24 = 220

                    while true do
                        v29 = Penetration * (penFactorAtAngle(v4, v10, i118)) + 0.5
                        v21[i117] = (math.floor(v29))
                        v29 = thousands(v21[i117])
                        u3178[i117] = v29 .. " mm  -  " .. i118 .. "°"
                        break
                    end

                    if dispatchExit27 then
                        break
                    end
                end

                dispatch = 222
            end
        elseif dispatch < 232 then
            if dispatch < 225 then
                if dispatch < 223 then
                    dispatch = if not u20[v4] then 224 else 223
                else
                    v23 = if dispatch < 224 then
                        "Cumulative jet (Angle of attack)"
                    else
                        "Penetration (Angle of attack)"
                    dispatch = 225
                end
            elseif dispatch < 230 then
                if dispatch < 229 then
                    v24 = math.ceil((measure(v23, u83.semibold, u3993.title, u3766)).Y)
                    u3215 = u3766 / #u28 - u3930 * 2
                    v27 = math.max(math.floor((math.floor(vy * 0.031 + 0.5)) * 0.62), u3671.body)
                    v28 = u3671.body

                    function v29(a1) -- Line: 1122; upvalues: fitsEach (upval), u3178 (val), u83 (upval), u3215 (val)
                        return (fitsEach(u3178, u83.regular, a1, u3215))
                    end

                    v30 = v28
                    local dispatchExit28 = nil

                    for i119 = v27, v30, -1 do
                        local dispatch25 = 226

                        while true do
                            if not (dispatch25 < 227) then
                                v26 = i119
                                dispatchExit28 = 230
                                break
                            end

                            if not fitsEach(u3178, u83.regular, i119, u3215) then
                                break
                            else
                                dispatch25 = 227
                            end
                        end

                        if dispatchExit28 then
                            break
                        end
                    end

                    if dispatchExit28 == 230 then
                        dispatch = 230
                    else
                        if not dispatchExit28 then end

                        dispatch = 229
                    end
                else
                    v26 = nil
                    dispatch = 230
                end
            elseif dispatch < 231 then
                dispatch = if v26 ~= nil then 232 else 231
            else
                v27 = false
                dispatch = 233
            end
        elseif dispatch < 236 then
            if dispatch < 234 then
                if dispatch < 233 then
                    v27 = true
                    dispatch = 233
                else
                    v28 = v26
                    dispatch = if v28 then 235 else 234
                end
            elseif dispatch < 235 then
                v28 = u3671.body
                dispatch = 235
            else
                v26 = v28
                v28 = math.max(math.floor(vy * 0.031 + 0.5), v26 + (math.ceil(6 * u3671.res / s)))
                u281 = u281 + 1
                v30 = u281
                v33 = math.max(math.floor(vy * 0.026 + 0.5), v24 + 2) + 2
                dispatch = if not v27 then 237 else 236
            end
        elseif not (dispatch < 238) then
            if not (dispatch < 244) then
                return Frame
            end

            v32 = v33 + v34
            v29 = Instance.new("Frame")
            v29.BackgroundTransparency = 1
            v29.BorderSizePixel = 0
            v29.LayoutOrder = v30
            v29.Size = UDim2.new(1, 0, 0, v32)
            v29.Parent = Frame

            label(
                v29,
                {
                    wrap = true,
                    text = v23,
                    font = u83.semibold,
                    size = u3993.title,
                    dim = UDim2.new(1, 0, 0, (math.max(math.floor(vy * 0.026 + 0.5), v24 + 2))),
                }
            )

            v23 = math.max(math.floor(vy * 0.026 + 0.5), v24 + 2) + 2
            v30 = u28
            v32 = nil
            v33 = nil
            local dispatchExit29 = nil

            for i120, i121 in v30, v32, v33 do
                local dispatch26 = 239

                while true do
                    if not (dispatch26 < 241) then
                        if not (dispatch26 < 242) then
                            v24.Parent = v29
                            label(
                                v24,
                                {
                                    text = (thousands(v21[i120]))
                                        .. " " .. u4034 .. "mm  -  " .. i121 .. "°</font>",
                                    font = u83.regular,
                                    size = v26,
                                    xalign = Enum.TextXAlignment.Center,
                                }
                            )
                            break
                        end

                        v24.Position = UDim2.fromOffset(0, v23 + (i120 - 1) * v28)
                        v24.Size = UDim2.new(1, 0, 0, v28)
                        dispatch26 = 242
                    elseif dispatch26 < 240 then
                        v24 = Instance.new("Frame")
                        v24.BackgroundColor3 = u32.rowAlt
                        v24.BackgroundTransparency = 0.5
                        v24.BorderSizePixel = 0
                        dispatch26 = if not v27 then 241 else 240
                    else
                        v24.Position = UDim2.new((i120 - 1) / #u28, 0, 0, v23)
                        v24.Size = UDim2.new(1 / #u28, 0, 0, v28)
                        dispatch26 = 242
                    end
                end

                if dispatchExit29 then
                    break
                end
            end

            if not dispatchExit29 then end

            dispatch = 244
        elseif dispatch < 237 then
            v34 = v28
            dispatch = if v34 then 238 else 237
        else
            v34 = v28 * #u28
            dispatch = 238
        end
    end
end

return u16