-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Moments.MomentTile
-- Decompile time: 17.54 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.DataHydration.MomentsStoreTypes)

local ToMediaItem = require(Parent.Moments.ToMediaItem)
local useSceneOutfitMediaItem = require(script.Parent.useSceneOutfitMediaItem)
local SceneOutfitPoster = require(script.Parent.SceneOutfitPoster)
local FFlagProfileMomentSceneOutfitPoster = require(Parent.SharedFlags).FFlagProfileMomentSceneOutfitPoster
local FFlagMomentsPostFeedbackProfilePill = require(Parent.SharedFlags).FFlagMomentsPostFeedbackProfilePill
local PostStatusBadge = require(Parent.Moments.PostStatusBadge)
local useExperienceName = require(ProfilePlatform.Hooks.useExperienceName)
local View = Foundation.View
local Text = Foundation.Text
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useTokens = Foundation.Hooks.useTokens
local MomentMediaTile = MomentsCommon.Media.MomentMediaTile

return function(a1)
    -- Line: 39
    -- upvalues: useTokens (val), useExperienceName (val), React (val), ToMediaItem (val)
    -- upvalues: FFlagProfileMomentSceneOutfitPoster (val), useSceneOutfitMediaItem (val), View (val)
    -- upvalues: StateLayerAffordance (val), MomentMediaTile (val), SceneOutfitPoster (val)
    -- upvalues: FFlagMomentsPostFeedbackProfilePill (val), PostStatusBadge (val), Text (val)
    -- types: a1: table
    local moment = a1.moment
    local u3 = useTokens()
    local v1 = useExperienceName(moment.metadata.universeId)
    local useMemo = React.useMemo
    local v2 = {moment.momentId}
    local v3 = useMemo(
        function() -- Line: 49; upvalues: ToMediaItem (upval), moment (val), u3 (val)
            local v1 = ToMediaItem({kind = "moment", moment = moment})
            v1.cornerRadius = u3.Radius.Large

            return v1
        end,
        v2
    )
    local v4 = if not FFlagProfileMomentSceneOutfitPoster then nil else useSceneOutfitMediaItem(moment, v3)
    local createElement = React.createElement
    local v5 = {
        tag = "col gap-xsmall",
        LayoutOrder = a1.layoutOrder,
        Size = a1.itemSize,
        onActivated = a1.onActivated,
    }
    v5.stateLayer = {affordance = StateLayerAffordance.None}
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Size = UDim2.new(1, 0, 1, -48 - u3.Gap.XSmall),
    }
    local v8 = {
        Corner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, u3.Radius.Large)}
        ),
    }
    v8.Media = React.createElement(
        MomentMediaTile,
        {
            mediaItem = if v4 == nil then v3 else v4.mediaItem,
            isActive = a1.isActive,
        }
    )
    v8.ScenePoster = if v4 == nil or v4.scenePoster == nil then
        nil
    else
        React.createElement(
            SceneOutfitPoster,
            {zIndex = 2, content = v4.scenePoster, cornerRadius = u3.Radius.Large}
        )
    v8.StatusBadge = if not FFlagMomentsPostFeedbackProfilePill then
        nil
    else
        React.createElement(
            PostStatusBadge,
            {ZIndex = 3, momentId = moment.momentId}
        )
    v6.MediaContainer = createElement_2("Frame", v7, v8)
    local createElement_7 = React.createElement
    v7 = {
        LayoutOrder = 2,
        tag = "col align-x-left align-y-top gap-xxsmall",
        Size = UDim2.new(1, 0, 0, 48),
    }
    v8 = {}
    local createElement_8 = React.createElement
    local v9 = {
        LayoutOrder = 1,
        tag = "size-full-0 auto-y text-align-x-left text-truncate-end",
        fontStyle = u3.Typography.TitleMedium,
        textStyle = u3.Color.Content.Emphasis,
    }
    local experienceName = moment.metadata.experienceName or v1 or ""
    v9.Text = experienceName
    v8.Title = createElement_8(Text, v9)
    v6.Footer = createElement_7(View, v7, v8)

    return createElement(View, v5, v6)
end