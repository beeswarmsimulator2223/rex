-- Script path: game:GetService("ReplicatedStorage").changelogpages
-- Decompile time: 11.56 ms

local addsection
local u0 = {PAGE_WIDTH = 0.549, TEXT_WIDTH = 0.85, PAGE_ASPECT = 0.707, SPACER_HEIGHT = 0.25}
local u8 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u12 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
local u16 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy)
local u21 = Color3.new(0, 0, 0)

function u0.luminance(a1) -- Line: 16
    return 0.299 * a1.R + 0.587 * a1.G + 0.114 * a1.B
end

function u0.themeof(a1) -- Line: 20; upvalues: u21 (val)
    local theme = a1.theme or {}
    local color = a1.color
    local v1 = {}
    local headers = theme.headers
        or color and color:Lerp(u21, 0.8) or Color3.fromRGB(47, 35, 35)
    v1.headers = headers
    local imageshadows = theme.imageshadows or color and color:Lerp(u21, 0.65) or u21
    v1.imageshadows = imageshadows

    return v1
end

local function shadow(a1, a2) -- Line: 30; upvalues: u21 (val)
    local UIShadow = Instance.new("UIShadow")
    UIShadow.Color = a2 or u21
    UIShadow.BlurRadius = UDim.new(0, 25)
    UIShadow.Transparency = 0.5
    UIShadow.ShowBehindParent = true
    UIShadow.ZIndex = -1
    UIShadow.Parent = a1

    return UIShadow
end

local function imagepage(a1, a2, a3, a4) -- Line: 42; upvalues: u0 (val), u21 (val)
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "page" .. a4
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.BorderSizePixel = 0
    ImageLabel.Image = a2
    ImageLabel.ScaleType = Enum.ScaleType.Fit
    ImageLabel.LayoutOrder = a4
    ImageLabel.Size = UDim2.fromOffset(0, 0)
    local imageshadows = (u0.themeof(a3)).imageshadows
    local UIShadow = Instance.new("UIShadow")
    UIShadow.Color = imageshadows or u21
    UIShadow.BlurRadius = UDim.new(0, 25)
    UIShadow.Transparency = 0.5
    UIShadow.ShowBehindParent = true
    UIShadow.ZIndex = -1
    UIShadow.Parent = ImageLabel
    ImageLabel.Parent = a1

    return {kind = "image", inst = ImageLabel}
end

local function spacerpage(a1, a2) -- Line: 59
    local Frame = Instance.new("Frame")
    Frame.Name = "page" .. a2
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.LayoutOrder = a2
    Frame.Size = UDim2.fromOffset(0, 0)
    Frame.Parent = a1

    return {kind = "spacer", inst = Frame}
end

local function textlabel(a1, a2, a3, a4, a5, a6) -- Line: 71
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.BorderSizePixel = 0
    TextLabel.AutomaticSize = Enum.AutomaticSize.Y
    TextLabel.Size = UDim2.new(1, 0, 0, 0)
    TextLabel.FontFace = a3
    TextLabel.RichText = true
    TextLabel.Text = a2
    TextLabel.TextColor3 = Color3.fromRGB(230, 230, 230)
    TextLabel.TextWrapped = true
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top
    TextLabel.TextSize = 14
    TextLabel.LayoutOrder = a5
    TextLabel.Parent = a1

    table.insert(
        a6,
        {label = TextLabel, mult = a4}
    )

    return TextLabel
end

function addsection(a1, a2, a3, a4, a5, a6)
    -- Line: 93
    -- upvalues: textlabel (val), u8 (val), u0 (val), addsection (val), u12 (val), u16 (val)
    local TextLabel, UIPadding_2
    local v1 = textlabel(a1, tostring(a2.header or ""), u8, if a3 ~= 0 then 0.028 else 0.034, a4, a6)
    local UIPadding = Instance.new("UIPadding")

    if a3 ~= 0 then
        v1.TextColor3 = Color3.fromRGB(255, 255, 255)
        UIPadding.PaddingTop = UDim.new(0, 4)
        UIPadding.PaddingBottom = UDim.new(0, 2)
        UIPadding.PaddingLeft = UDim.new(0, 14 + 22 * (a3 - 1))
        UIPadding.PaddingRight = UDim.new(0, 12)
    else
        v1.BackgroundTransparency = 0
        v1.BackgroundColor3 = u0.themeof(a5).headers
        v1.TextColor3 = Color3.fromRGB(255, 255, 255)
        UIPadding.PaddingTop = UDim.new(0, 8)
        UIPadding.PaddingBottom = UDim.new(0, 8)
        UIPadding.PaddingLeft = UDim.new(0, 12)
        UIPadding.PaddingRight = UDim.new(0, 12)
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0, 5)
        UICorner.Parent = v1
    end

    UIPadding.Parent = v1
    local v2 = a4
    local _ipairs = ipairs
    local points = a2.points or {}

    for i, v in _ipairs(points) do
        v2 = v2 + 1

        if type(v) ~= "table" then
            v1 = textlabel(a1, tostring(v), u12, 0.026, v2, a6)
            UIPadding_2 = Instance.new("UIPadding")
            UIPadding_2.PaddingTop = UDim.new(0, 2)
            UIPadding_2.PaddingBottom = UDim.new(0, 2)
            UIPadding_2.PaddingLeft = UDim.new(0, 14 + 22 * a3)
            UIPadding_2.PaddingRight = UDim.new(0, 12)
            UIPadding_2.Parent = v1
            TextLabel = Instance.new("TextLabel")
            TextLabel.Name = "bullet"
            TextLabel.BackgroundTransparency = 1
            TextLabel.BorderSizePixel = 0
            TextLabel.FontFace = u16
            TextLabel.Text = "•"
            TextLabel.TextColor3 = v1.TextColor3
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left
            TextLabel.TextYAlignment = Enum.TextYAlignment.Top
            TextLabel.Parent = v1
            v1 = a6[#a6]
            v1.bullet = TextLabel
            v1.pad = UIPadding_2
            v1.indent = 14 + 22 * a3
        else
            v2 = addsection(a1, v, a3 + 1, v2, a5, a6)
        end
    end

    return v2
end

local function textpage(a1, a2, a3, a4) -- Line: 156; upvalues: u0 (val), u21 (val), addsection (val)
    local Frame = Instance.new("Frame")
    Frame.Name = "page" .. a4
    Frame.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
    Frame.BackgroundTransparency = 0.1
    Frame.BorderSizePixel = 0
    Frame.AutomaticSize = Enum.AutomaticSize.Y
    Frame.LayoutOrder = a4
    Frame.Size = UDim2.fromOffset(0, 0)
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 8)
    UICorner.Parent = Frame
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingTop = UDim.new(0, 16)
    UIPadding.PaddingBottom = UDim.new(0, 16)
    UIPadding.PaddingLeft = UDim.new(0, 16)
    UIPadding.PaddingRight = UDim.new(0, 16)
    UIPadding.Parent = Frame
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.FillDirection = Enum.FillDirection.Vertical
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 6)
    UIListLayout.Parent = Frame
    local imageshadows = (u0.themeof(a3)).imageshadows
    local v1 = Instance.new("UIShadow")
    v1.Color = imageshadows or u21
    v1.BlurRadius = UDim.new(0, 25)
    v1.Transparency = 0.5
    v1.ShowBehindParent = true
    v1.ZIndex = -1
    v1.Parent = Frame
    local v2 = {}
    local v3 = 0

    for i, v in ipairs(a2) do
        v3 = addsection(Frame, v, 0, v3 + 1, a3, v2)
    end

    Frame.Parent = a1

    return {kind = "text", inst = Frame, textnodes = v2}
end

function u0.build(a1, a2, a3, a4) -- Line: 197; upvalues: textpage (val), spacerpage (val), imagepage (val)
    if type(a2) == "table" then
        return (textpage(a1, a2, a3, a4))
    end

    if a2 == "spacer" then
        return (spacerpage(a1, a4))
    end

    if type(a2) == "string" then
        return (imagepage(a1, a2, a3, a4))
    end

    return nil
end

function u0.layout(a1, a2) -- Line: 209; upvalues: u0 (val)
    local v1, v2
    local v3 = math.floor(a2 * u0.PAGE_WIDTH)
    local v4 = math.floor(v3 / u0.PAGE_ASPECT)

    if a1.kind == "image" then
        a1.inst.Size = UDim2.fromOffset(v3, v4)
        return
    end

    if a1.kind == "spacer" then
        a1.inst.Size = UDim2.fromOffset(v3, (math.floor(v4 * u0.SPACER_HEIGHT)))
        return
    end

    a1.inst.Size = UDim2.fromOffset(math.floor(a2 * u0.TEXT_WIDTH), 0)

    for i, v in ipairs(a1.textnodes) do
        v2 = math.max(10, (math.floor(v3 * v.mult)))
        v.label.TextSize = v2

        if v.bullet then
            v1 = math.ceil(v2 * 1.1)
            v.pad.PaddingLeft = UDim.new(0, v.indent + v1)
            v.bullet.TextSize = v2
            v.bullet.Size = UDim2.fromOffset(v1, v2)
            v.bullet.Position = UDim2.fromOffset(-v1, 0)
        end
    end
end

function u0.destroy(a1) -- Line: 235
    a1.inst:Destroy()
end

return u0