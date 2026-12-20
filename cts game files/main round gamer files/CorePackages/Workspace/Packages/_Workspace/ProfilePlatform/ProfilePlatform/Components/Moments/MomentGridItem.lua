-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Moments.MomentGridItem
-- Decompile time: 8.23 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local BuilderIcons = require(Parent.BuilderIcons)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.DataHydration.MomentsStoreTypes)

local SignalsReact = require(Parent.SignalsReact)
local ToMediaItem = require(Parent.Moments.ToMediaItem)
local useSceneOutfitMediaItem = require(script.Parent.useSceneOutfitMediaItem)
local SceneOutfitPoster = require(script.Parent.SceneOutfitPoster)
local MomentEngagementCount = require(script.Parent.MomentEngagementCount)
local FFlagProfileMomentSceneOutfitPoster = require(Parent.SharedFlags).FFlagProfileMomentSceneOutfitPoster
local FFlagMomentsPostFeedbackProfilePill = require(Parent.SharedFlags).FFlagMomentsPostFeedbackProfilePill
local PostStatusBadge = require(Parent.Moments.PostStatusBadge)
local View = Foundation.View
local ControlState = Foundation.Enums.ControlState
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState
local Analytics = MomentsCommon.Analytics
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent
local EventNames = Analytics.EventNames
local makeProfileTileFields = require(ProfilePlatform.Analytics.makeProfileTileFields)
local MomentMediaTile = MomentsCommon.Media.MomentMediaTile
local GradientBackdrop = MomentsCommon.Components.GradientBackdrop
local ThumbUp = BuilderIcons.Icon.ThumbUp

return function(a1)
    -- Line: 54
    -- upvalues: useTokens (val), useSignalState (val), GetMomentsCapabilities (val), React (val)
    -- upvalues: makeProfileTileFields (val), fireAnalyticsEvent (val), EventNames (val), ToMediaItem (val)
    -- upvalues: FFlagProfileMomentSceneOutfitPoster (val), useSceneOutfitMediaItem (val), ControlState (val)
    -- upvalues: View (val), StateLayerAffordance (val), MomentMediaTile (val), SceneOutfitPoster (val)
    -- upvalues: GradientBackdrop (val), MomentEngagementCount (val), ThumbUp (val)
    -- upvalues: FFlagMomentsPostFeedbackProfilePill (val), PostStatusBadge (val)
    -- types: a1: table
    local moment = a1.moment
    local onHoverChanged = a1.onHoverChanged
    local v1 = useTokens()
    local v2 = useSignalState(GetMomentsCapabilities(false).getIsEngagementMetricsEnabled)

    React.useEffect(
        function()
            -- Line: 62
            -- upvalues: a1 (val), moment (val), makeProfileTileFields (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval)
            if a1.userId and moment.recommendationMetadata then
                local v1 = makeProfileTileFields.makeProfileTileImpressionFields(moment, a1.userId, "grid", a1.index or 0)

                if v1 then
                    fireAnalyticsEvent(EventNames.ProfileMomentTileImpression, v1)
                end
            end
        end,
        {}
    )

    local useMemo = React.useMemo
    local v3 = {moment.momentId}
    local v4 = useMemo(
        function() -- Line: 76; upvalues: ToMediaItem (upval), moment (val)
            return (ToMediaItem({kind = "moment", moment = moment}))
        end,
        v3
    )
    local v5 = if not FFlagProfileMomentSceneOutfitPoster then nil else useSceneOutfitMediaItem(moment, v4)
    local v6 = {onHoverChanged}
    v3 = React.useCallback(
        function(a1) -- Line: 81; upvalues: onHoverChanged (val), ControlState (upval)
            onHoverChanged(a1 == ControlState.Hover)
        end,
        v6
    )
    local v7 = v2

    if v7 then
        v7 = false

        if moment.metadata.likeCount ~= nil then
            v7 = 0 < moment.metadata.likeCount
        end
    end

    local createElement = React.createElement
    local v8 = {
        tag = "clip",
        Size = UDim2.fromScale(1, 1),
        onActivated = a1.onActivated,
        onStateChanged = v3,
    }
    v8.stateLayer = {affordance = StateLayerAffordance.None}
    local v9 = {
        Media = React.createElement(
            MomentMediaTile,
            {
                mediaItem = if v5 == nil then v4 else v5.mediaItem,
                isActive = a1.isActive,
            }
        ),
    }
    v9.ScenePoster = if v5 == nil or v5.scenePoster == nil then
        nil
    else
        React.createElement(
            SceneOutfitPoster,
            {zIndex = 2, content = v5.scenePoster}
        )
    v9.BottomGradient = if not v7 then
        nil
    else
        React.createElement(
            GradientBackdrop,
            {
                rotation = -90,
                startingTransparency = 0,
                anchorPoint = Vector2.new(0, 1),
                color3 = v1.Color.Common.Scrim.Color3,
                position = UDim2.fromScale(0, 1),
                size = UDim2.fromScale(1, 0.5),
                zIndex = if not FFlagProfileMomentSceneOutfitPoster then 2 else 3,
            }
        )
    v9.Engagement = if not v7 then
        nil
    else
        React.createElement(
            View,
            {
                tag = "row align-x-right align-y-center gap-small position-bottom-right anchor-bottom-right auto-xy padding-small",
                ZIndex = if not FFlagProfileMomentSceneOutfitPoster then 3 else 4,
            },
            {
                Reactions = React.createElement(
                    MomentEngagementCount,
                    {
                        layoutOrder = 1,
                        onMedia = true,
                        icon = ThumbUp,
                        count = moment.metadata.likeCount,
                    }
                ),
            }
        )
    v9.StatusBadge = if not FFlagMomentsPostFeedbackProfilePill then
        nil
    else
        React.createElement(
            PostStatusBadge,
            {ZIndex = 5, momentId = moment.momentId}
        )

    return createElement(View, v8, v9)
end