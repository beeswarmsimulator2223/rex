-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatCarousel.BuildChatGameCard
-- Decompile time: 3.06 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local BuildChatGameCardVideo = require(script.Parent.BuildChatGameCardVideo)
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 25
    -- upvalues: React (val), useTokens (val), View (val), BuildChatGameCardVideo (val), Skeleton (val), Radius (val)
    -- types: a1: table
    local v1 = a1.testId or "BuildChatGameCard"
    local videoAssetId = a1.videoAssetId
    local v2, u8 = React.useState(false)
    local v3 = useTokens()
    local useEffect = React.useEffect
    local v4 = {a1.shouldLoadVideo}

    useEffect(
        function() -- Line: 32; upvalues: a1 (val), u8 (val)
            if not a1.shouldLoadVideo then
                u8(false)
            end
        end,
        v4
    )

    local v5 = React.useCallback(
        function() -- Line: 38; upvalues: u8 (val)
            u8(true)
        end,
        {}
    )
    local shouldLoadVideo = a1.shouldLoadVideo and videoAssetId ~= nil
    local createElement = React.createElement
    local v6 = {
        RoundedClip = if not shouldLoadVideo then
            nil
        else
            React.createElement(
                "CanvasGroup",
                {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
                {
                    Corner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, v3.Radius.Large)}
                    ),
                    Video = React.createElement(
                        BuildChatGameCardVideo,
                        {
                            video = ("rbxassetid://%*"):format(videoAssetId),
                            isPlaying = a1.isPlaying,
                            onLoaded = v5,
                        }
                    ),
                }
            ),
    }
    v6.LoadingSkeleton = if videoAssetId == nil or v2 then
        nil
    else
        React.createElement(
            Skeleton,
            {ZIndex = 2, radius = Radius.Large, testId = ("%*.LoadingSkeleton"):format(v1)}
        )

    return createElement(
        View,
        {tag = "size-full radius-large clip bg-surface-100", testId = v1},
        v6
    )
end