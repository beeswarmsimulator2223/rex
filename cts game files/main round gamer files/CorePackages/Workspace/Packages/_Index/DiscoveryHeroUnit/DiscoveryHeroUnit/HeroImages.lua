-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryHeroUnit.DiscoveryHeroUnit.HeroImages
-- Decompile time: 13.59 ms

local DiscoveryHeroUnit = script:FindFirstAncestor("DiscoveryHeroUnit")
local Parent = DiscoveryHeroUnit.Parent
local React = require(Parent.React)

require(Parent.Foundation)

local ArgCheck = require(Parent.ArgCheck)
local FFlagLuaAppHomePageFirstImageLoadObserver = require(Parent.SharedFlags).FFlagLuaAppHomePageFirstImageLoadObserver
local ParallaxUtils = require(DiscoveryHeroUnit.ParallaxUtils)
local useNormalizedVerticalProgress = ParallaxUtils.useNormalizedVerticalProgress
local getYPositionOffsetForMotion = ParallaxUtils.getYPositionOffsetForMotion
local getNormalizedTopPosition = ParallaxUtils.getNormalizedTopPosition

require(DiscoveryHeroUnit.HeroUnitTypes)

local function calculateModifiedNormalizedPosition(a1, a2, a3)
    -- Line: 71
    -- types: a1: number, a2: number?, a3: number?
    if a1 < 0 and a3 and a3 > 0 then
        return (math.clamp(a1 / a3, -1, 0))
    end

    if a2 ~= nil and not (a2 <= 0) and not (a2 >= 1) then
        return (math.clamp(a1 / a2, 0, 1))
    end

    return a1
end

local function computeNormalizedHeroUnitHeight(a1, a2) -- Line: 87; types: a1: userdata?, a2: number
    if a1 == nil then
        return nil
    end

    local Y = a1.AbsoluteWindowSize.Y

    if Y <= 0 then
        return nil
    end

    return a2 / Y
end

return React.memo(function(a1)
    -- Line: 99
    -- upvalues: ArgCheck (val), React (val), getNormalizedTopPosition (val), useNormalizedVerticalProgress (val)
    -- upvalues: FFlagLuaAppHomePageFirstImageLoadObserver (val), getYPositionOffsetForMotion (val)
    -- types: a1: table
    local u50
    ArgCheck.assert(0 < a1.foregroundAspectRatio, "HeroImages: foregroundAspectRatio must be > 0")

    local u14 = React.useRef(nil)
    local u18 = React.useRef(nil)
    local v1, u26 = React.useBinding(Vector2.new(0, 0))

    React.useEffect(
        function() -- Line: 107; upvalues: u14 (val), u26 (val)
            if u14 and u14.current then
                u26(u14.current.AbsoluteSize)
            end
        end,
        {}
    )

    local useCallback = React.useCallback
    local v2 = {a1.verticalScrollingFrameRef}
    local v3 = useCallback(
        function(a1_2) -- Line: 113; upvalues: u18 (val), getNormalizedTopPosition (upval), a1 (val), u26 (val)
            if a1_2 then
                u18.current = getNormalizedTopPosition(a1.verticalScrollingFrameRef.current, a1_2)
                u26(a1_2.AbsoluteSize)
            end
        end,
        v2
    )
    local v4 = useNormalizedVerticalProgress(a1.verticalScrollingFrameRef, u14)
    v2, u50 = React.useBinding(Vector2.new(0, 0))
    local u55 = React.useCallback(
        function(a1, a2, a3, a4, a5)
            -- Line: 124
            -- upvalues: ArgCheck (upval)
            -- types: a1: number, a2: number, a3: number, a4: number, a5: number
            ArgCheck.assert(a4 > 0)
            ArgCheck.assert(a5 > 0)

            local v1 = a1 - a2 + a3 * 2

            return Vector2.new(a4 / a5 * v1, v1)
        end,
        {}
    )
    local u66 = if a1.foregroundAspectRatio ~= 1 then
        a1.foregroundOverflow - a1.tokens.Padding.Small
    else
        a1.foregroundOverflow + a1.tokens.Padding.Small
    local u69 = a1.backgroundOverflow * 2
    local backgroundOverflow = a1.backgroundOverflow
    local v5 = -a1.foregroundOverflow
    local v6 = v5
        * (if not a1.gradientHeightPercent then
            1
        else
            if not (0 < a1.gradientHeightPercent) then 1 else a1.gradientHeightPercent)
    local v7 = v6 + (if not (0.9 <= a1.gradientHeightPercent) then 0 else 1)
    local createElement = React.createElement
    local v8 = {
        [React.Change.AbsoluteSize] = v3,
        ["ref"] = u14,
        ["BackgroundTransparency"] = 1,
        ["Size"] = a1.Size,
        ["ZIndex"] = a1.ZIndex,
        ["Position"] = a1.Position,
        ["AnchorPoint"] = a1.AnchorPoint,
        ["LayoutOrder"] = a1.LayoutOrder,
        ["ClipsDescendants"] = true,
    }
    local v9 = {}
    local createElement_2 = React.createElement
    local v10 = {
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.new(1, 0, 1, -a1.foregroundOverflow),
        Position = UDim2.new(0.5, 0, 1, 0),
        BackgroundTransparency = 0,
        BackgroundColor3 = a1.tokens.Color.Surface.Surface_100.Color3,
        ZIndex = 0,
        Image = a1.backgroundImage,
        ScaleType = Enum.ScaleType.Crop,
    }
    local v11 = if not FFlagLuaAppHomePageFirstImageLoadObserver then
        "data-testid=--hero-unit-background-image"
    else
        "observed-image data-testid=--hero-unit-background-image"
    v10[React.Tag] = v11
    v10.ImageRectOffset = if not a1.enableBackgroundAnimation then
        nil
    else
        (React.joinBindings({normalizedPosition = v4, imageSize = v2, frameSize = v1})):map(function(a1_2)
            -- Line: 190
            -- upvalues: u18 (val), getNormalizedTopPosition (upval), a1 (val), u14 (val)
            -- upvalues: getYPositionOffsetForMotion (upval), u69 (val), backgroundOverflow (val), u55 (val)
            -- types: a1_2: table
            local v1

            if u18.current == nil then
                u18.current = getNormalizedTopPosition(a1.verticalScrollingFrameRef.current, u14.current)
            end

            local current = a1.verticalScrollingFrameRef.current
            local Y = a1_2.frameSize.Y

            if current ~= nil then
                local Y_2 = current.AbsoluteWindowSize.Y
                v1 = if not (Y_2 <= 0) then Y / Y_2 else nil
            else
                v1 = nil
            end

            local normalizedPosition = a1_2.normalizedPosition
            local current_2 = u18.current
            local v2 = if not (normalizedPosition < 0) or not v1 then
                if current_2 == nil or current_2 <= 0 then
                    normalizedPosition
                else
                    if not (current_2 >= 1) then
                        math.clamp(normalizedPosition / current_2, 0, 1)
                    else
                        normalizedPosition
            else
                if v1 > 0 then
                    math.clamp(normalizedPosition / v1, -1, 0)
                else
                    if current_2 == nil or current_2 <= 0 then
                        normalizedPosition
                    else
                        if not (current_2 >= 1) then
                            math.clamp(normalizedPosition / current_2, 0, 1)
                        else
                            normalizedPosition
            local v3 = getYPositionOffsetForMotion(v2, 0, u69, backgroundOverflow)
            local imageSize = a1_2.imageSize

            if 0 < imageSize.X and 0 < imageSize.Y and u14 and u14.current then
                local frameSize_2 = a1_2.frameSize
                local v4 = u55(frameSize_2.Y, a1.foregroundOverflow, a1.backgroundOverflow, imageSize.X, imageSize.Y)

                return Vector2.new((1 - frameSize_2.X / v4.X) * imageSize.X * 0.5, v3 * (imageSize.Y / v4.Y))
            end

            return Vector2.new(0, 0)
        end)
    v10.ImageRectSize = if not a1.enableBackgroundAnimation then
        nil
    else
        (React.joinBindings({imageSize = v2, frameSize = v1})):map(function(a1_2)
            -- Line: 233
            -- upvalues: u14 (val), u55 (val), a1 (val)
            -- types: a1_2: table
            local imageSize = a1_2.imageSize

            if 0 < imageSize.X and 0 < imageSize.Y and u14 and u14.current then
                local frameSize = a1_2.frameSize
                local v1 = u55(frameSize.Y, a1.foregroundOverflow, a1.backgroundOverflow, imageSize.X, imageSize.Y)

                return Vector2.new(frameSize.X / v1.X * imageSize.X, imageSize.Y - a1.backgroundOverflow * 2 / v1.Y * imageSize.Y)
            end

            return Vector2.new(0, 0)
        end)

    v10[React.Change.ContentImageSize] = function(a1) -- Line: 262; upvalues: u50 (val)
        if a1 then
            u50(a1.ContentImageSize)
        end
    end

    v9.BackgroundImage = createElement_2(
        "ImageLabel",
        v10,
        {
            CornerRadius = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, a1.cornerRadius)}
            ),
        }
    )
    local createElement_4 = React.createElement
    v10 = {
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.new(1, -a1.foregroundOverflow, 1 / a1.foregroundAspectRatio, -a1.foregroundOverflow / a1.foregroundAspectRatio),
        SizeConstraint = Enum.SizeConstraint.RelativeYY,
    }
    local v12 = if not a1.enableForegroundAnimation then
        UDim2.new(0.5, 0, 0, 0)
    else
        (React.joinBindings({normalizedPosition = v4, frameSize = v1})):map(function(a1_2)
            -- Line: 287
            -- upvalues: u18 (val), getNormalizedTopPosition (upval), a1 (val), u14 (val)
            -- upvalues: getYPositionOffsetForMotion (upval), u66 (val)
            -- types: a1_2: table
            local v1

            if u18.current == nil then
                u18.current = getNormalizedTopPosition(a1.verticalScrollingFrameRef.current, u14.current)
            end

            local current = a1.verticalScrollingFrameRef.current
            local Y = a1_2.frameSize.Y

            if current ~= nil then
                local Y_2 = current.AbsoluteWindowSize.Y
                v1 = if not (Y_2 <= 0) then Y / Y_2 else nil
            else
                v1 = nil
            end

            local normalizedPosition = a1_2.normalizedPosition
            local current_2 = u18.current
            local v2 = if not (normalizedPosition < 0) or not v1 then
                if current_2 == nil or current_2 <= 0 then
                    normalizedPosition
                else
                    if not (current_2 >= 1) then
                        math.clamp(normalizedPosition / current_2, 0, 1)
                    else
                        normalizedPosition
            else
                if v1 > 0 then
                    math.clamp(normalizedPosition / v1, -1, 0)
                else
                    if current_2 == nil or current_2 <= 0 then
                        normalizedPosition
                    else
                        if not (current_2 >= 1) then
                            math.clamp(normalizedPosition / current_2, 0, 1)
                        else
                            normalizedPosition
            local Y_3 = a1_2.frameSize.Y
            local v3 = -((Y_3 - a1.foregroundOverflow) / a1.foregroundAspectRatio - Y_3)

            if a1.foregroundAspectRatio == 1 then
                v3 = v3 - a1.tokens.Size.Size_1500
            end

            return UDim2.new(0.5, 0, 0, (getYPositionOffsetForMotion(v2, v3, u66, 0)))
        end)
    v10.Position = v12
    v10.Image = a1.foregroundImage
    v10.ZIndex = 1
    v10.BackgroundTransparency = 1
    v11 = if not FFlagLuaAppHomePageFirstImageLoadObserver then
        "data-testid=--hero-unit-foreground-image"
    else
        "observed-image data-testid=--hero-unit-foreground-image"
    v10[React.Tag] = v11
    v9.ForegroundImage = createElement_4("ImageLabel", v10)
    local v13 = a1.gradient
        and React.createElement(
            "Frame",
            {
                ZIndex = 2,
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.new(0, 0, 1, 1),
                Size = UDim2.new(a1.gradientWidthPercent, 0, a1.gradientHeightPercent, v7),
                BackgroundColor3 = Color3.new(1, 1, 1),
            },
            {
                HeroGradient = React.createElement(
                    "UIGradient",
                    {
                        Rotation = a1.gradient.degree,
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, a1.gradient.startOpacity),
                            (NumberSequenceKeypoint.new(1, a1.gradient.endOpacity)),
                        }),
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, a1.gradient.startColor),
                            (ColorSequenceKeypoint.new(1, a1.gradient.endColor)),
                        }),
                    }
                ),
                CornerRadius = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, a1.cornerRadius)}
                ),
            }
        )
        or nil
    v9.HeroGradientFrame = v13

    return createElement("Frame", v8, v9)
end)