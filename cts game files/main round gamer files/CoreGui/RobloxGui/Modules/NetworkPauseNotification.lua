-- Script path: game:GetService("CoreGui").RobloxGui.Modules.NetworkPauseNotification
-- Decompile time: 5.80 ms

local u5 = UDim2.new(1.1, 0, 1.1, 0)
local u11 = UDim2.new(0.9, 0, 0.9, 0)
local TweenService = game:GetService("TweenService")
local CorePackages = game:GetService("CorePackages")
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local u42 = TweenInfo.new(0.15, Enum.EasingStyle.Sine)
local u49 = TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
local u55 = game:DefineFastFlag("LocalizeGameplayPaused", false)

local function build()
    -- Line: 23
    -- upvalues: Create (val), u11 (val), AppFonts (val), u55 (val), RobloxTranslator (val)
    local ImageLabel = Create("ImageLabel")
    local v1 = {
        Name = "NetworkPause",
        Image = "rbxasset://textures/ui/PurchasePrompt/LoadingBG.png",
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(8, 8, 12, 12),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        ImageColor3 = Color3.fromRGB(122, 122, 122),
        ImageTransparency = 0,
        BackgroundTransparency = 1,
    }
    local v2 = Create("UISizeConstraint")({MaxSize = Vector2.new(312, 251)})
    local v3 = Create("UIPadding")({
        PaddingTop = UDim.new(0, 24),
        PaddingLeft = UDim.new(0, 24),
        PaddingRight = UDim.new(0, 24),
        PaddingBottom = UDim.new(0, 24),
    })
    local v4 = Create("Frame")({
        Name = "Accent",
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        BackgroundColor3 = Color3.fromRGB(66, 66, 66),
        Size = UDim2.new(1, 0, 0, 1),
        Position = UDim2.new(0, 0, 0, 88),
    })
    local Frame_2 = Create("Frame")
    local v5 = {Name = "Upper", Size = UDim2.new(1, 0, 0, 88), BackgroundTransparency = 1}
    local v6 = Create("Frame")({
        Name = "IconContainer",
        Size = UDim2.new(0, 40, 0, 37),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 0),
        BackgroundTransparency = 1,
        Create("ImageLabel")({
            Name = "Icon",
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/NetworkPause/no connection.png",
            ImageTransparency = 0,
            Size = u11,
            Position = UDim2.new(0.5, 0, 0.88, 0),
            AnchorPoint = Vector2.new(0.5, 0.88),
        }),
    })
    local TextLabel = Create("TextLabel")
    local v7 = {
        Name = "Label",
        TextSize = 22,
        TextWrapped = true,
        BackgroundTransparency = 1,
        TextTransparency = 0,
        Font = AppFonts.default:getBold(),
    }
    v7.Text = u55 and RobloxTranslator:FormatByKey("InGame.GameplayPaused.Title") or "Gameplay Paused"
    v7.Size = UDim2.new(1, 0, 0, 22)
    v7.Position = UDim2.new(0, 0, 0, 54)
    v7.TextColor3 = Color3.fromRGB(255, 255, 255)
    v5[1] = v6
    v5[2] = TextLabel(v7)
    local v8 = Frame_2(v5)
    local TextLabel_2 = Create("TextLabel")
    v6 = {
        Name = "Lower",
        TextSize = 18,
        TextWrapped = true,
        BackgroundTransparency = 1,
        TextTransparency = 0,
        Font = AppFonts.default:getDefault(),
    }
    v6.Text = u55 and RobloxTranslator:FormatByKey("InGame.GameplayPaused.Body")
        or "Gameplay has been paused: please wait while the game content loads."
    v6.TextColor3 = Color3.fromRGB(190, 190, 190)
    v6.Position = UDim2.new(0, 0, 0, 89)
    v6.Size = UDim2.new(1, 0, 1, -89)
    v1[1] = v2
    v1[2] = v3
    v1[3] = v4
    v1[4] = v8
    v1[5] = TextLabel_2(v6)

    return ImageLabel(v1)
end

local u57 = {}
u57.__index = u57

function u57.new() -- Line: 122; upvalues: u57 (val), build (val), TweenService (val), u42 (val), u49 (val), u5 (val)
    local v1 = setmetatable(
        {},
        u57
    )
    local v2 = build()
    local v3 = TweenService:Create(
        v2,
        u42,
        {ImageTransparency = 0}
    )
    local v4 = TweenService:Create(
        v2,
        u42,
        {ImageTransparency = 1}
    )
    local v5 = TweenService:Create(
        v2.Upper.IconContainer.Icon,
        u49,
        {ImageTransparency = 0.75, Size = u5}
    )
    v1.__gui = v2
    v1.__guiParent = nil
    v1.__show = false
    v1.__animations = {show = v3, hide = v4, pulse = v5}

    return v1
end

function u57.Show(a1) -- Line: 146; upvalues: u11 (val)
    a1.__gui.Upper.IconContainer.Icon.Size = u11
    a1.__gui.Upper.IconContainer.Icon.ImageTransparency = 0
    a1.__show = true
    a1.__gui.Parent = a1.__guiParent

    a1.__animations.pulse:Play()
end

function u57.Hide(a1) -- Line: 154
    a1.__show = false
    a1.__gui.Parent = nil

    a1.__animations.pulse:Cancel()
end

function u57.SetParent(a1, a2) -- Line: 160
    a1.__guiParent = a2

    if a1.__show then
        a1.__gui.Parent = a2
    end
end

return u57