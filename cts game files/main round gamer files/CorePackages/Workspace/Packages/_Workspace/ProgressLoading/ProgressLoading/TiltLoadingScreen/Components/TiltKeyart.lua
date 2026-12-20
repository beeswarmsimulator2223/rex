-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.Components.TiltKeyart
-- Decompile time: 16.40 ms

local TiltLoadingScreen = script:FindFirstAncestor("TiltLoadingScreen")
local Parent = TiltLoadingScreen.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Foundation = require(Parent_2.Foundation)
local View = Foundation.View
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local useTokens = Foundation.Hooks.useTokens
local Constants = require(TiltLoadingScreen.Constants)
local FFlagLoadingScreenMilestones = require(Parent_2.SharedFlags).FFlagLoadingScreenMilestones
local FFlagTiltLoadingScreenCompactLandscapeKeyart = require(Parent.Flags.FFlagTiltLoadingScreenCompactLandscapeKeyart)
local TILT_DEGREES = Constants.KEYART.TILT_DEGREES

require(TiltLoadingScreen.Types)

local u34 = {}
u34.rotation = React.createBinding(TILT_DEGREES)
u34.sizeScale = React.createBinding(1)
u34.coverTransparency = React.createBinding(1)
local u44 = {}
u44.rotation = React.createBinding(-TILT_DEGREES)
u44.sizeScale = React.createBinding(1)
u44.groupTransparency = React.createBinding(0)

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: useTokens (val), React (val), u34 (val), u44 (val), FFlagTiltLoadingScreenCompactLandscapeKeyart (val)
    -- upvalues: TILT_DEGREES (val), FFlagLoadingScreenMilestones (val), View (val), Skeleton (val), Image (val)
    local v1
    local u2 = useTokens()
    local u6, u7 = React.useState(false)
    local keyart = a1.keyart or u34
    local frame = a1.frame or u44
    local Size_1800 = if not FFlagTiltLoadingScreenCompactLandscapeKeyart then
        u2.Size.Size_2400
    else
        if not a1.compact then u2.Size.Size_2400 else u2.Size.Size_1800
    local v2 = Size_1800 * 2
    local u36 = v2
        / ((math.cos((math.rad(TILT_DEGREES)))) + math.sin((math.rad(TILT_DEGREES))))
    local v3 = React.useCallback(
        function(a1) -- Line: 44; upvalues: u7 (val)
            if a1 == Enum.AssetFetchStatus.Success then
                u7(true)
            end
        end,
        {}
    )

    if FFlagLoadingScreenMilestones then
        local useEffect = React.useEffect
        v1 = {u6, a1.thumbnailUrl, a1.onThumbnailLoaded}

        useEffect(
            function() -- Line: 51; upvalues: a1 (val), u6 (val)
                local onThumbnailLoaded = a1.onThumbnailLoaded

                if not onThumbnailLoaded then
                    return
                end

                if u6 and a1.thumbnailUrl ~= "" then
                    onThumbnailLoaded(a1.thumbnailUrl)
                end

                return function() -- Line: 59; upvalues: onThumbnailLoaded (val)
                    onThumbnailLoaded(nil)
                end
            end,
            v1
        )
    end

    local createElement = React.createElement
    v1 = {testId = "tilt-keyart"}
    v1.Size = UDim2.fromOffset(v2, v2)
    local v4 = {
        Square = React.createElement(
            View,
            {
                tag = "position-center-center anchor-center-center stroke-standard stroke-system-neutral",
                testId = "tilt-keyart-frame",
                ZIndex = 1,
                Size = frame.sizeScale:map(function(a1) -- Line: 72; upvalues: u36 (val)
                    return UDim2.fromOffset(u36 * a1, u36 * a1)
                end),
                Rotation = frame.rotation,
                GroupTransparency = frame.groupTransparency,
                Visible = frame.groupTransparency:map(function(a1) -- Line: 77
                    return a1 < 1
                end),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v5 = {
        tag = "position-center-center anchor-center-center",
        testId = "tilt-keyart-card",
        ZIndex = 2,
        Size = keyart.sizeScale:map(function(a1) -- Line: 85; upvalues: u36 (val)
            return UDim2.fromOffset(u36 * a1, u36 * a1)
        end),
        Rotation = keyart.rotation,
    }
    local v6 = {
        ThumbnailSkeleton = if u6 then
            nil
        else
            React.createElement(
                Skeleton,
                {tag = "size-full", ZIndex = 1, testId = "tilt-keyart-skeleton"}
            ),
    }
    v6.Thumbnail = if a1.thumbnailUrl == "" then
        nil
    else
        React.createElement(
            Image,
            {
                tag = "size-full radius-small",
                ZIndex = 2,
                testId = "tilt-keyart-thumbnail",
                Image = a1.thumbnailUrl,
                ScaleType = Enum.ScaleType.Crop,
                ImageTransparency = if not u6 then 1 else 0,
                onLoaded = v3,
            }
        )
    v6.RevealCover = React.createElement(
        View,
        {
            tag = "size-full",
            ZIndex = 3,
            backgroundStyle = keyart.coverTransparency:map(function(a1) -- Line: 111; upvalues: u2 (val)
                return {
                    Color3 = u2.Color.Extended.Black.Black_100.Color3,
                    Transparency = a1,
                }
            end),
        }
    )
    v4.Keyart = createElement_3(View, v5, v6)

    return createElement(View, v1, v4)
end)