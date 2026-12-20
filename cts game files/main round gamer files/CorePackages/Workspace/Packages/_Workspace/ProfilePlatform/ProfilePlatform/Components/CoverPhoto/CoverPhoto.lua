-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CoverPhoto.CoverPhoto
-- Decompile time: 24.36 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local View = Foundation.View
local LoadableImage = require(Parent.UIBlox).App.Loading.LoadableImage
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileCardWidth = require(ProfilePlatform.Hooks.useProfileCardWidth)
local FFlagProfilePlatformCoverPhotoAspectRatio = require(ProfilePlatform.Flags.FFlagProfilePlatformCoverPhotoAspectRatio)

local function interpolateHeight(a1, a2, a3) -- Line: 35; types: a1: number, a2: number, a3: number
    return a1 + (a2 - a1) * a3
end

local function useMeasuredWidth(a1) -- Line: 40; upvalues: React (val); types: a1: number
    local v1, u5 = React.useState(a1)
    return v1,
        (React.useCallback(
            function(a1) -- Line: 42; upvalues: u5 (val); types: a1: userdata
                u5(a1.AbsoluteSize.X)
            end,
            {}
        ))
end

return function(a1)
    -- Line: 48
    -- upvalues: Enums (val), useScreenSize (val), FFlagProfilePlatformCoverPhotoAspectRatio (val)
    -- upvalues: useMeasuredWidth (val), useProfileCardWidth (val), React (val), View (val), LoadableImage (val)
    -- types: a1: table
    local v1
    local v2 = a1.profileFormFactorInfo.formFactor == Enums.ProfileFormFactor.Wide
    local u15 = a1.profileFormFactorInfo.formFactor == Enums.ProfileFormFactor.PeekView
    local isFullView = a1.profileFormFactorInfo.isFullView
    local v3 = useScreenSize()
    local X = 0
    local v4 = nil

    if FFlagProfilePlatformCoverPhotoAspectRatio then
        local v5
        v5, v1 = useMeasuredWidth(useProfileCardWidth(v2))
        X = if not isFullView then v5 else v3.X
        v4 = v1
    end

    local useMemo = React.useMemo
    local v6 = {}
    local peekViewOpenPercent = a1.peekViewOpenPercent
    v6[1] = u15
    v6[2] = isFullView
    v6[3] = peekViewOpenPercent
    v6[4] = if not FFlagProfilePlatformCoverPhotoAspectRatio then nil else X
    local u62 = useMemo(
        function()
            -- Line: 64
            -- upvalues: FFlagProfilePlatformCoverPhotoAspectRatio (upval), u15 (val), isFullView (val), X (ref)
            if FFlagProfilePlatformCoverPhotoAspectRatio then
                return (math.min(X / 3, if not u15 then 456 else if isFullView then 456 else 356))
            end

            if u15 then
                return 393
            end

            return 456
        end,
        v6
    )
    local useMemo_2 = React.useMemo
    local v7 = {u15, isFullView, a1.peekViewOpenPercent, u62}
    v1 = useMemo_2(
        function()
            -- Line: 85
            -- upvalues: FFlagProfilePlatformCoverPhotoAspectRatio (upval), u62 (val), u15 (val), isFullView (val)
            -- upvalues: a1 (val)
            if FFlagProfilePlatformCoverPhotoAspectRatio then
                return u62
            end

            if u15 and not isFullView then
                return a1.peekViewOpenPercent * 98 + 295
            end

            return u62
        end,
        v7
    )
    v7 = v1
        - (if not FFlagProfilePlatformCoverPhotoAspectRatio then 100 else math.floor(v1 * 100 / 456))
    local v8 = v1 - a1.parallaxOffset
    local v9 = v7 - a1.parallaxOffset
    local createElement = React.createElement
    local v10 = {
        ZIndex = -1,
        LayoutOrder = a1.layoutOrder,
        Size = UDim2.new(if not isFullView then UDim.new(1, 0) else UDim.new(0, v3.X), UDim.new(0, v7)),
        onAbsoluteSizeChanged = v4,
    }
    local v11 = {}
    local createElement_2 = React.createElement
    local v12 = {
        Size = UDim2.new(1, 0, 0, v9),
        Position = UDim2.new(0, 0, 0, a1.parallaxOffset),
    }
    local v13 = {
        CoverPhotoWrapper = React.createElement(
            View,
            {ClipsDescendants = true, Size = UDim2.new(1, 0, 0, v8)},
            {
                CoverPhoto = React.createElement(
                    LoadableImage,
                    {
                        BackgroundTransparency = 1,
                        useShimmerAnimationWhileLoading = true,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Image = a1.coverPhotoThumbnail,
                        Position = UDim2.fromScale(0.5, 0.5),
                        ScaleType = Enum.ScaleType.Crop,
                        Size = UDim2.new(1, 0, 0, u62),
                    }
                ),
            }
        ),
    }
    local createElement_5 = React.createElement
    local v14 = {Size = UDim2.new(1, 0, 0, v6), Position = UDim2.new(0, 0, 0, v9)}
    v14.tag = if v2 then "bg-surface-0" else if not isFullView then "bg-surface-100" else "bg-surface-0"
    v13.GradientWrapper = createElement_5(
        View,
        v14,
        {
            Gradient = React.createElement(
                "UIGradient",
                {
                    Rotation = 270,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(0.25, 0),
                        NumberSequenceKeypoint.new(0.5, 0.1),
                        NumberSequenceKeypoint.new(0.75, 0.5),
                        (NumberSequenceKeypoint.new(1, 1)),
                    }),
                }
            ),
        }
    )
    v11.ParallaxWrapper = createElement_2(View, v12, v13)

    return (createElement(View, v10, v11))
end