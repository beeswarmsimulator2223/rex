-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryHeroUnit.DiscoveryHeroUnit.HeroUnitContainer
-- Decompile time: 11.37 ms

local DiscoveryHeroUnit = script:FindFirstAncestor("DiscoveryHeroUnit")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Parent = DiscoveryHeroUnit.Parent
local ArgCheck = require(Parent.ArgCheck)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Image = Foundation.Image
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local HeroImages = require(DiscoveryHeroUnit.HeroImages)
local HeroNarrowLayout = (require(DiscoveryHeroUnit.HeroUnitTypes)).HeroNarrowLayout
local CollectionViews = require(Parent.CollectionViews)
local CollectionHeader = CollectionViews.CollectionHeader
local maybeForceDarkTheme = CollectionViews.maybeForceDarkTheme
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppEnableHeroUnitV2 = SharedFlags.FFlagLuaAppEnableHeroUnitV2
local FFlagLuaAppHomePageFirstImageLoadObserver = SharedFlags.FFlagLuaAppHomePageFirstImageLoadObserver
local u47 = {Compact = 0.5625, Square = 1, Tall = 1.25}
local u48 = {Transparency = 0}
u48.Color3 = Color3.new(1, 1, 1)

local function scaleSizeForPlatform(a1, a2) -- Line: 128; types: a1: number
    return a1 * a2.Stroke.Standard
end

local function useHeroConfiguration(a1, a2)
    -- Line: 133
    -- upvalues: Responsive (val), HeroNarrowLayout (val), u47 (val), FFlagLuaAppEnableHeroUnitV2 (val), Cryo (val)
    -- upvalues: UserGameSettings (val)
    -- types: a1: table
    local BodyMedium, HeadingMedium, Large, Large_2, v1, v2, v3, v4
    local v5 = Responsive.useResponsive({{Key = "Small", maxWidth = 413}, {Key = "Medium", maxWidth = 600}})
    local v6 = true

    if v5 ~= "Small" then
        v6 = v5 == "Medium"
    end

    local v7 = v6
    v6 = nil
    local v8 = nil

    if not v7 then
        v8 = 336 * a2.Stroke.Standard
        HeadingMedium = a2.Typography.DisplaySmall
        BodyMedium = a2.Typography.BodyLarge
        v4 = a1.subtitle == nil
        Large = a2.Padding.XLarge
        Large_2 = a2.Gap.XXLarge

        if not FFlagLuaAppEnableHeroUnitV2 then
            v1 = 0.3
        else
            v1 = 0.2

            if a1.titleImageAspectRatio == 1 then
                v1 = 0.3
            end
        end
    else
        local narrowLayout = a1.narrowLayout or HeroNarrowLayout.Compact
        v3 = u47[narrowLayout] or u47[HeroNarrowLayout.Compact]
        v6 = v3
        HeadingMedium = if v5 ~= "Small" then
            a2.Typography.HeadingLarge
        else
            a2.Typography.HeadingMedium
        BodyMedium = a2.Typography.BodyMedium

        if a1.titleImage ~= nil then
            v3 = a1.subtitle == nil
        else
            v3 = true

            if narrowLayout ~= HeroNarrowLayout.Compact then
                v3 = a1.subtitle == nil
            end
        end

        v4 = v3
        Large = a2.Padding.Large
        Large_2 = a2.Gap.Large

        if not FFlagLuaAppEnableHeroUnitV2 then
            v1 = 0.25
        else
            v1 = 0.16

            if a1.titleImageAspectRatio == 1 then
                v1 = 0.26
            end
        end
    end

    if a1.gradient == nil or a1.gradient.degree == 270 or a1.gradient.degree ~= 0 then
        v3 = 0.5
        v2 = 1
    else
        v3 = 1
        v2 = 0.5
    end

    return Cryo.Dictionary.join(
        {
            foregroundAspectRatio = 1,
            sideMargin = 0,
            titleImageAspectRatio = 3,
            cornerRadius = a2.Radius.Medium,
            titleTypography = HeadingMedium,
            subtitleTypography = BodyMedium,
            aspectRatio = v6,
            backgroundImageFrameHeight = v8,
            hideSubtitle = v4,
            foregroundOverflow = Large_2,
            backgroundOverflow = 50 * a2.Stroke.Standard,
            gradientWidthPercent = v2,
            gradientHeightPercent = v3,
            contentPadding = Large,
            enableBackgroundAnimation = not UserGameSettings.ReducedMotion,
            enableForegroundAnimation = not UserGameSettings.ReducedMotion,
            titleImageHeightPercentage = v1,
            minCardHeight = 262 * a2.Stroke.Standard,
        },
        a1
    )
end

return React.memo(function(a1)
    -- Line: 234
    -- upvalues: React (val), useTokens (val), useHeroConfiguration (val), FFlagLuaAppEnableHeroUnitV2 (val)
    -- upvalues: ArgCheck (val), Image (val), FFlagLuaAppHomePageFirstImageLoadObserver (val), CollectionHeader (val)
    -- upvalues: u48 (val), HeroImages (val), UserGameSettings (val), maybeForceDarkTheme (val)
    -- types: a1: table
    local u4, u5 = React.useBinding(0)
    local v1 = React.useCallback(
        function(a1) -- Line: 236; upvalues: u5 (val)
            if a1 then
                u5(a1.AbsoluteSize.X)
            end
        end,
        {}
    )
    local v2 = useTokens()
    local u16 = useHeroConfiguration(a1, v2)
    local backgroundImageFrameHeight = if not u16.backgroundImageFrameHeight then
        u16.backgroundImageFrameHeight
    else
        if not u16.foregroundOverflow then
            u16.backgroundImageFrameHeight
        else
            u16.backgroundImageFrameHeight + u16.foregroundOverflow

    if FFlagLuaAppEnableHeroUnitV2 then
        assert(u16.minCardHeight ~= nil, "minCardHeight is required")
        assert(u16.titleImageAspectRatio ~= nil, "titleImageAspectRatio is required")
    end

    local useCallback_2 = React.useCallback
    local v3 = {
        u4,
        backgroundImageFrameHeight,
        a1.titleImage,
        u16.titleImageAspectRatio,
        u16.minCardHeight,
        u16.aspectRatio,
        u16.foregroundOverflow,
        u16.titleImageHeightPercentage,
    }
    local v4 = useCallback_2(
        function()
            -- Line: 258
            -- upvalues: a1 (val), ArgCheck (upval), React (upval), Image (upval), u4 (val)
            -- upvalues: backgroundImageFrameHeight (ref), u16 (val), FFlagLuaAppHomePageFirstImageLoadObserver (upval)
            if a1.titleImage then
                return React.createElement(
                    Image,
                    {
                        ZIndex = 0,
                        Image = a1.titleImage,
                        Size = u4:map(function(a1)
                            -- Line: 266
                            -- upvalues: backgroundImageFrameHeight (upval), u16 (upval)
                            -- types: a1: number
                            local v1 = backgroundImageFrameHeight

                            if u16.aspectRatio then
                                v1 = math.max(u16.minCardHeight, a1 * u16.aspectRatio + u16.foregroundOverflow)
                            end

                            return UDim2.new(0, a1, 0, v1 * u16.titleImageHeightPercentage)
                        end),
                        aspectRatio = u16.titleImageAspectRatio,
                        Position = UDim2.new(0, 0, 0.5, 0),
                        AnchorPoint = Vector2.new(0, 0.5),
                        tag = if not FFlagLuaAppHomePageFirstImageLoadObserver then nil else "observed-image",
                    }
                )
            end

            ArgCheck.assert(false, "The path should never be called")

            return React.createElement(React.Fragment)
        end,
        v3
    )
    local headerComponent = a1.headerComponent
        or React.createElement(
            CollectionHeader,
            {
                LayoutOrder = 0,
                hideButton = true,
                forceUpdatedHeader = true,
                AutomaticSize = Enum.AutomaticSize.Y,
                title = if not FFlagLuaAppEnableHeroUnitV2 then
                    if not a1.titleImage then a1.title else v4
                else
                    a1.title,
                AnchorPoint = Vector2.new(0, 0.5),
                subtitle = if not u16.hideSubtitle then a1.subtitle else nil,
                titleColor = u48,
                subtitleColor = u48,
                titleTypography = u16.titleTypography,
                subtitleTypography = u16.subtitleTypography,
                Position = UDim2.new(0, 0, 0.5, 0),
            }
        )
    local createElement_2 = React.createElement
    local v5 = {
        ref = v1,
        [React.Change.AbsoluteSize] = v1,
        ["Position"] = UDim2.new(0, u16.sideMargin, 0, 0),
    }
    local v6 = if not u16.aspectRatio then
        UDim2.new(1, -2 * u16.sideMargin, 0, backgroundImageFrameHeight)
    else
        u4:map(function(a1) -- Line: 315; upvalues: u16 (val); types: a1: number
            return UDim2.new(1, -2 * u16.sideMargin, 0, (math.max(u16.minCardHeight, a1 * u16.aspectRatio + u16.foregroundOverflow)))
        end)
    v5.Size = v6
    v5.BackgroundTransparency = 1
    v5.BorderSizePixel = 0
    v5.Text = ""
    v5[React.Event.Activated] = a1.onActivated
    v5.SelectionOrder = a1.SelectionOrder
    local Tag = React.Tag
    v5[Tag] = if not a1.testId then nil else ("data-testid=%*"):format(a1.testId)
    v6 = {}
    local backgroundComponent = a1.backgroundComponent

    if not backgroundComponent then
        local createElement_3 = React.createElement
        local v7 = {
            ZIndex = 0,
            Size = UDim2.new(1, 0, 1, 0),
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
            foregroundImage = a1.foregroundImage,
            backgroundImage = a1.backgroundImage,
            foregroundAspectRatio = u16.foregroundAspectRatio,
            foregroundOverflow = u16.foregroundOverflow,
            backgroundOverflow = u16.backgroundOverflow,
            cornerRadius = u16.cornerRadius,
        }
        local enableBackgroundAnimation = u16.enableBackgroundAnimation
            and not UserGameSettings.ReducedMotion
        v7.enableBackgroundAnimation = enableBackgroundAnimation
        local enableForegroundAnimation = u16.enableForegroundAnimation
            and not UserGameSettings.ReducedMotion
        v7.enableForegroundAnimation = enableForegroundAnimation
        v7.gradient = u16.gradient
        v7.gradientHeightPercent = u16.gradientHeightPercent
        v7.gradientWidthPercent = u16.gradientWidthPercent
        v7.tokens = v2
        backgroundComponent = createElement_3(HeroImages, v7)
    end

    v6.HeroBackground = backgroundComponent
    local createElement_4 = React.createElement
    local v8 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
        Size = UDim2.new(1, 0, 1, -u16.foregroundOverflow),
        Position = UDim2.new(0, 0, 0, u16.foregroundOverflow),
    }
    local v9 = {
        UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, u16.contentPadding),
                PaddingRight = UDim.new(0, u16.contentPadding),
                PaddingTop = UDim.new(0, u16.contentPadding),
                PaddingBottom = UDim.new(0, u16.contentPadding),
            }
        ),
    }
    v9.HeroLogo = if not FFlagLuaAppEnableHeroUnitV2 or not a1.titleImage then
        nil
    else
        React.createElement(
            Image,
            {
                Image = a1.titleImage,
                Size = u4:map(function(a1)
                    -- Line: 375
                    -- upvalues: backgroundImageFrameHeight (ref), u16 (val)
                    -- types: a1: number
                    local v1 = backgroundImageFrameHeight or 0

                    if u16.aspectRatio then
                        v1 = math.max(u16.minCardHeight, a1 * u16.aspectRatio + u16.foregroundOverflow)
                    end

                    return UDim2.new(0, a1, 0, v1 * u16.titleImageHeightPercentage)
                end),
                aspectRatio = u16.titleImageAspectRatio,
                Position = UDim2.new(1, 0, 0, 0),
                AnchorPoint = Vector2.new(1, 0),
            }
        )
    v9.HeroHeaderFrame = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Position = UDim2.new(0, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
        },
        {HeroHeader = headerComponent}
    )
    v9.HeroBottomRowFrame = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Position = UDim2.new(0, 0, 1, 0),
            AnchorPoint = Vector2.new(0, 1),
        },
        {HeroBottomRow = a1.bottomRowComponent}
    )
    v9.HeroOverlay = a1.overlayComponent
    v6.HeroForeground = maybeForceDarkTheme(createElement_4("Frame", v8, v9), true)

    return (createElement_2("TextButton", v5, v6))
end)