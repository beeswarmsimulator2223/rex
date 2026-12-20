-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.VideoPlayerBottomOverlay
-- Decompile time: 9.23 ms

local Parent = script:FindFirstAncestor("VideoUtils").Parent
local React = require(Parent.React)
local BuilderIcons = require(Parent.BuilderIcons)
local Icon = BuilderIcons.Icon
local IconVariant = BuilderIcons.IconVariant
local maybeForceDarkTheme = (require(Parent.CollectionViews)).maybeForceDarkTheme
local Foundation = require(Parent.Foundation)
local IconButton = Foundation.IconButton
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local Responsive = require(Parent.Responsive)
local useBreakpointXOrSmaller = Responsive.useBreakpointXOrSmaller
local VideoProgressBar = require(script.Parent.VideoProgressBar)
local FFlagLuaAppEdpMediaGalleryFullScreen = (require(Parent.SharedFlags)).FFlagLuaAppEdpMediaGalleryFullScreen

return function(a1)
    -- Line: 45
    -- upvalues: useTokens (val), FFlagLuaAppEdpMediaGalleryFullScreen (val), useBreakpointXOrSmaller (val)
    -- upvalues: Responsive (val), React (val), IconButton (val), Icon (val), IconVariant (val), IconSize (val)
    -- upvalues: VideoProgressBar (val), maybeForceDarkTheme (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = useTokens()
    local v9 = true

    if a1.muteButtonConfig == nil then
        v9 = FFlagLuaAppEdpMediaGalleryFullScreen

        if v9 then
            v9 = true

            if a1.playButtonConfig == nil then
                v9 = a1.progressBarConfig ~= nil
            end
        end
    end

    local v10 = useBreakpointXOrSmaller(Responsive.Keys.Small)
    local XXLarge = v8.Padding.XXLarge
    local Medium = if not v10 then v8.Padding.Medium else 0
    local Medium_2 = v8.Padding.Medium
    local Size_1000 = v8.Size.Size_1000
    local Size_100 = v8.Size.Size_100
    local XSmall = v8.Padding.XSmall

    if not a1.muteButtonConfig then
        v1 = nil
    else
        local createElement = React.createElement
        v2 = {Selectable = false}
        local v11 = {}
        local SpeakerSlash = if not a1.muteButtonConfig.muted then
            Icon.Speaker
        else
            Icon.SpeakerSlash
        v11.name = SpeakerSlash
        v11.variant = IconVariant.Filled
        v2.icon = v11
        v2.iconSize = IconSize.Medium
        v2.onActivated = a1.muteButtonConfig.onMuteButtonActivated or nil
        v2.AnchorPoint = Vector2.new(1, 1)
        v2.Position = UDim2.fromScale(1, 1)
        v1 = createElement(IconButton, v2)
    end

    local v12 = nil

    if FFlagLuaAppEdpMediaGalleryFullScreen then
        v2 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = UDim.new(0, XSmall),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
        }
        v2.Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, XXLarge),
                PaddingBottom = UDim.new(0, Medium),
                PaddingLeft = UDim.new(0, Medium_2),
                PaddingRight = UDim.new(0, Medium_2),
            }
        )
        v2.ProgressBar = if not a1.progressBarConfig then
            nil
        else
            React.createElement(
                VideoProgressBar,
                {
                    LayoutOrder = 1,
                    progressBinding = a1.progressBarConfig.progressBinding,
                    Size = UDim2.new(1, 0, 0, Size_100),
                }
            )
        local createElement_5 = React.createElement
        v3 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, Size_1000),
        }
        v4 = {}

        if not a1.playButtonConfig then
            v5 = nil
        else
            local createElement_6 = React.createElement
            v6 = {Selectable = false}
            v7 = {}
            local PauseLarge = if not a1.playButtonConfig.isVideoPlaying then
                Icon.PlayLarge
            else
                Icon.PauseLarge
            v7.name = PauseLarge
            v7.variant = IconVariant.Filled
            v6.icon = v7
            v6.iconSize = IconSize.Medium
            v6.onActivated = a1.playButtonConfig.onPlayButtonActivated
            v6.AnchorPoint = Vector2.new(0, 1)
            v6.Position = UDim2.fromScale(0, 1)
            v5 = createElement_6(IconButton, v6)
        end

        v4.PlayButton = v5
        v4.MuteButton = if not a1.muteButtonConfig then nil else v1
        v2.ButtonsContainer = createElement_5("Frame", v3, v4)
        v12 = v2
    end

    local useMemo = React.useMemo
    local v13 = {
        a1.muteButtonConfig,
        if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else a1.playButtonConfig,
        if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else a1.progressBarConfig,
        XXLarge,
        Medium,
        Size_1000,
        Size_100,
        XSmall,
    }
    v2 = useMemo(
        function()
            -- Line: 124
            -- upvalues: XXLarge (val), Medium (val), a1 (val), FFlagLuaAppEdpMediaGalleryFullScreen (upval)
            -- upvalues: Size_1000 (val), Size_100 (val), XSmall (val)
            local v1 = XXLarge + Medium

            if a1.muteButtonConfig or FFlagLuaAppEdpMediaGalleryFullScreen and a1.playButtonConfig then
                v1 = v1 + Size_1000
            end

            if FFlagLuaAppEdpMediaGalleryFullScreen and a1.progressBarConfig then
                v1 = v1 + (Size_100 + XSmall)
            end

            return v1
        end,
        v13
    )
    local createElement_7 = React.createElement
    v3 = {BackgroundTransparency = 1, BorderSizePixel = 0}
    v3.AnchorPoint = Vector2.new(0, 1)
    v3.Position = UDim2.fromScale(0, 1)
    v3.Size = UDim2.new(1, 0, 0, v2)
    v3.ZIndex = a1.ZIndex
    v4 = {}
    local createElement_8 = React.createElement
    v6 = {
        BorderSizePixel = 0,
        ZIndex = 1,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = v8.Color.Extended.Black.Black_100.Color3,
    }
    v7 = {
        Gradient = React.createElement(
            "UIGradient",
            {
                Rotation = 90,
                Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), (NumberSequenceKeypoint.new(1, 0.2))}),
            }
        ),
        UICorner = if not a1.cornerRadius then
            nil
        else
            React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, a1.cornerRadius)}
            ),
    }
    v4.GradientOverlay = createElement_8("Frame", v6, v7)

    if not a1.videoLoaded or not v9 then
        v5 = nil
    else
        local v14
        local createElement_11 = React.createElement
        v7 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 10,
            Size = UDim2.fromScale(1, 1),
        }

        if not FFlagLuaAppEdpMediaGalleryFullScreen then
            v14 = {
                Padding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, XXLarge),
                        PaddingBottom = UDim.new(0, Medium),
                        PaddingLeft = UDim.new(0, Medium_2),
                        PaddingRight = UDim.new(0, Medium_2),
                    }
                ),
            }
            v14.MuteButton = if not a1.muteButtonConfig then nil else v1
        else
            v14 = v12
        end

        v5 = maybeForceDarkTheme(createElement_11("Frame", v7, v14), true)
    end

    v4.UserControls = v5

    return createElement_7("Frame", v3, v4)
end