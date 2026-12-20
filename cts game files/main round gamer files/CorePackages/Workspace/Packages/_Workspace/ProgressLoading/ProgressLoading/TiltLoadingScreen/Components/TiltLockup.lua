-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.Components.TiltLockup
-- Decompile time: 18.58 ms

local TiltLoadingScreen = script:FindFirstAncestor("TiltLoadingScreen")
local Parent = TiltLoadingScreen.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Foundation = require(Parent_2.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local TiltKeyart = require(TiltLoadingScreen.Components.TiltKeyart)
local VerifiedBadge = require(Parent_2.VerifiedBadges.VerifiedBadge)
local Constants = require(TiltLoadingScreen.Constants)
local FFlagLoadingScreenMilestones = require(Parent_2.SharedFlags).FFlagLoadingScreenMilestones
local FFlagTiltLoadingScreenCompactLandscapeKeyart = require(Parent.Flags.FFlagTiltLoadingScreenCompactLandscapeKeyart)

require(TiltLoadingScreen.Types)

local TILT_DEGREES = Constants.KEYART.TILT_DEGREES
local u41 = {}
u41.keyart = {
    rotation = React.createBinding(TILT_DEGREES),
    sizeScale = React.createBinding(1),
    coverTransparency = React.createBinding(1),
}
u41.frame = {
    rotation = React.createBinding(-TILT_DEGREES),
    sizeScale = React.createBinding(1),
    groupTransparency = React.createBinding(0),
}
u41.title = {
    reveal = React.createBinding(1),
    slide = React.createBinding(UDim.new(0, 0)),
}
u41.creator = {
    reveal = React.createBinding(1),
    slide = React.createBinding(UDim.new(0, 0)),
}
u41.verified = {reveal = React.createBinding(1)}

local function clamp01(a1) -- Line: 51; types: a1: number
    return (math.clamp(a1, 0, 1))
end

local function clipWindowHeight(a1) -- Line: 55; types: a1: table
    return (math.ceil(a1.FontSize * a1.LineHeight))
end

local function clippingFromReveal(a1) -- Line: 59
    return a1:map(function(a1) -- Line: 60; types: a1: number
        return a1 < 0.999
    end)
end

return React.memo(function(a1)
    -- Line: 65
    -- upvalues: useTokens (val), u41 (val), FFlagLoadingScreenMilestones (val), React (val), View (val)
    -- upvalues: TiltKeyart (val), FFlagTiltLoadingScreenCompactLandscapeKeyart (val), Text (val), VerifiedBadge (val)
    local u2 = useTokens()
    local animation = a1.animation or u41
    local Color3 = u2.Color.Content.Emphasis.Color3
    local Color3_2 = u2.Color.Content.Default.Color3
    local Color3_3 = u2.Color.System.Emphasis.Color3
    local HeadingLarge = u2.Typography.HeadingLarge
    local v1 = math.ceil(HeadingLarge.FontSize * HeadingLarge.LineHeight)
    local BodyMedium = u2.Typography.BodyMedium
    local v2 = math.ceil(BodyMedium.FontSize * BodyMedium.LineHeight)
    local v3 = animation.title.reveal:map(function(a1) -- Line: 60; types: a1: number
        return a1 < 0.999
    end)
    local v4 = animation.creator.reveal:map(function(a1) -- Line: 60; types: a1: number
        return a1 < 0.999
    end)
    local v5 = animation.title.reveal:map(function(a1) -- Line: 78; upvalues: Color3 (val); types: a1: number
        return {Color3 = Color3, Transparency = 1 - math.clamp(a1, 0, 1)}
    end)
    local v6 = animation.creator.reveal:map(function(a1) -- Line: 82; upvalues: Color3_2 (val); types: a1: number
        return {Color3 = Color3_2, Transparency = 1 - math.clamp(a1, 0, 1) * 0.6}
    end)
    local v7 = animation.verified.reveal:map(function(a1) -- Line: 86; upvalues: Color3_3 (val); types: a1: number
        return {Color3 = Color3_3, Transparency = 1 - math.clamp(a1, 0, 1)}
    end)
    local v8 = animation.verified.reveal:map(function(a1) -- Line: 90; upvalues: u2 (val); types: a1: number
        return {
            Color3 = u2.Color.Content.Emphasis.Color3,
            Transparency = 1 - math.clamp(a1, 0, 1),
        }
    end)
    local v9 = a1.thumbnailUrl or ""

    return React.createElement(
        View,
        {tag = "col align-x-center gap-large size-full-0 auto-y", testId = "tilt-lockup"},
        {
            ArtTitle = React.createElement(
                View,
                {tag = "col align-x-center gap-small size-full-0 auto-y", LayoutOrder = 1},
                {
                    Card = React.createElement(
                        TiltKeyart,
                        {
                            key = if not FFlagLoadingScreenMilestones then "Card" else "Card_" .. v9,
                            thumbnailUrl = v9,
                            onThumbnailLoaded = a1.onThumbnailLoaded,
                            keyart = animation.keyart,
                            frame = animation.frame,
                            compact = if not FFlagTiltLoadingScreenCompactLandscapeKeyart then
                                nil
                            else
                                a1.compactKeyart,
                        }
                    ),
                    TitleCreator = React.createElement(
                        View,
                        {
                            tag = "col align-x-center gap-xsmall auto-y padding-y-xsmall",
                            LayoutOrder = 2,
                            Size = UDim2.new(a1.textWidthScale or 0.8, 0, 0, 0),
                        },
                        {
                            TitleWrap = React.createElement(
                                View,
                                {
                                    LayoutOrder = 1,
                                    ClipsDescendants = v3,
                                    Size = UDim2.new(1, 0, 0, v1),
                                    padding = {top = animation.title.slide},
                                },
                                {
                                    Title = React.createElement(
                                        Text,
                                        {
                                            tag = "size-full text-heading-large text-no-wrap text-align-x-center text-align-y-center text-truncate-end",
                                            Text = a1.gameName or "",
                                            textStyle = v5,
                                        }
                                    ),
                                }
                            ),
                            SubWrap = React.createElement(
                                View,
                                {
                                    tag = "col align-x-center align-y-center",
                                    LayoutOrder = 2,
                                    ClipsDescendants = v4,
                                    Size = UDim2.new(1, 0, 0, v2),
                                    padding = {top = animation.creator.slide},
                                },
                                {
                                    Row = React.createElement(
                                        View,
                                        {
                                            tag = "row align-x-center align-y-center gap-xsmall size-full-0 auto-y",
                                        },
                                        {
                                            Author = React.createElement(
                                                Text,
                                                {tag = "shrink auto-xy text-body-medium text-no-wrap text-truncate-end", LayoutOrder = 1, Text = a1.creatorName or "", textStyle = v6}
                                            ),
                                            Verified = if not a1.isCreatorVerified then
                                                nil
                                            else
                                                React.createElement(
                                                    VerifiedBadge,
                                                    {LayoutOrder = 2, testId = "tilt-verified-badge", backplateStyle = v7, checkStyle = v8}
                                                ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end)