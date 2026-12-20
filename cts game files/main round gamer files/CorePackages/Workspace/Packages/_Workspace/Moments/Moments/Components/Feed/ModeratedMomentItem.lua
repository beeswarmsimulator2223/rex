-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.ModeratedMomentItem
-- Decompile time: 3.63 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Players = game:GetService("Players")
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local React = require(Parent.React)
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local Text = Foundation.Text
local useImageLoadingState = MomentsCommon.Hooks.useImageLoadingState
local useLocalization = Localization.Hooks.useLocalization
local Constants = require(Moments.Constants)
local u37 = {
    moderatedBody = "Feature.Moments.Label.ModeratedRodeoBody",
    unavailableBody = "Feature.Moments.Label.MomentUnavailableDefault",
}

return function(a1)
    -- Line: 34
    -- upvalues: useLocalization (val), u37 (val), Players (val), React (val), useImageLoadingState (val), Image (val)
    -- upvalues: Skeleton (val), View (val), Constants (val), Text (val)
    -- types: a1: table
    local v1 = useLocalization(u37)
    local LocalPlayer = Players.LocalPlayer
    local UserId = if not LocalPlayer then nil else LocalPlayer.UserId
    local useMemo = React.useMemo
    local v2 = {a1.creatorId, UserId or false}
    local v3 = useMemo(
        function() -- Line: 39; upvalues: UserId (val), a1 (val)
            local v1 = false

            if UserId ~= nil then
                v1 = a1.creatorId == UserId
            end

            return v1
        end,
        v2
    )
    local v4 = "rbxthumb://type=Asset&id=" .. a1.moment.assetId .. "&w=480&h=270"
    v2 = useImageLoadingState(if not v3 then nil else v4)
    local v5 = nil

    if v3 then
        v5 = React.createElement(
            Image,
            {
                Size = UDim2.fromScale(1, 1),
                ScaleType = Enum.ScaleType.Crop,
                Image = v4,
            },
            {
                Skeleton = if v2 then nil else React.createElement(
                    Skeleton,
                    {Size = UDim2.fromScale(1, 1)}
                ),
            }
        )
    end

    local createElement_3 = React.createElement
    local v6 = {}
    local createElement_4 = React.createElement
    local v7 = {
        tag = "col flex-evenly align-x-center position-center-center anchor-center-center size-full padding-xlarge",
        testId = "--moments-moderated-overlay-text",
        ZIndex = 3,
        sizeConstraint = {MaxSize = Constants.MaxSize.BottomUI},
    }
    local v8 = {}
    local createElement_5 = React.createElement
    local v9 = {tag = "auto-xy text-wrap", LayoutOrder = 1}
    local moderatedBody = if not v3 then v1.unavailableBody else v1.moderatedBody
    v9.Text = moderatedBody
    v8.Text = createElement_5(Text, v9)
    v6.OverlayText = createElement_4(View, v7, v8)
    v6.Overlay = React.createElement(
        View,
        {tag = "position-center-center anchor-center-center size-full bg-over-media-0", ZIndex = 2}
    )
    v6.Content = v5

    return createElement_3(
        View,
        {tag = "position-center-center anchor-center-center size-full"},
        v6
    )
end