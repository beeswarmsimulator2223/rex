-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.AudioPlayerActions
-- Decompile time: 9.46 ms

local Songbird = script:FindFirstAncestor("Songbird")
local CoreGui = game:GetService("CoreGui")
local React = require(Songbird.Parent.React)
local ReactUtils = require(Songbird.Parent.ReactUtils)
local ReactRoblox = require(Songbird.Parent.ReactRoblox)
local Foundation = require(Songbird.Parent.Foundation)
local Localization = require(Songbird.Parent.Localization)
local CustomFoundationChip = require(Songbird.Components.CustomFoundationChip)
local AnalyticActions = require(Songbird.Analytics.AnalyticActions)
local sendAudioPlayerAnalytics = require(Songbird.Analytics.sendAudioPlayerAnalytics)

require(Songbird.types)

local ReportSongDialog = require(Songbird.Components.ReportSongDialog)
local GetFFlagSongDetailsPageDesignPass = (require(Songbird.Parent.SharedFlags)).GetFFlagSongDetailsPageDesignPass
local useLocalization = Localization.Hooks.useLocalization
local useCallback = React.useCallback
local useState = React.useState
local createNextOrder = ReactUtils.createNextOrder

return function(a1)
    -- Line: 37
    -- upvalues: useLocalization (val), useState (val), createNextOrder (val), useCallback (val)
    -- upvalues: sendAudioPlayerAnalytics (val), AnalyticActions (val), React (val), Foundation (val)
    -- upvalues: GetFFlagSongDetailsPageDesignPass (val), CustomFoundationChip (val), ReactRoblox (val)
    -- upvalues: ReportSongDialog (val), CoreGui (val)
    -- types: a1: table
    local v1 = useLocalization({favorite = "Feature.SongDetails.Action.Favorite", report = "Feature.SongDetails.Action.Report"})
    local v2, u7 = useState(false)
    local v3 = createNextOrder()
    local v4 = {
        a1.audio.assetId,
        a1.audio.thumbnail,
        a1.audio.thumbnailAssetId,
        a1.analyticsSource,
    }
    local u20 = useCallback(
        function(a1_2) -- Line: 47; upvalues: a1 (val), sendAudioPlayerAnalytics (upval)
            local v1 = a1.audio.assetId:gsub("rbxassetid://", "")
            local v2 = if not a1.audio.thumbnailAssetId then
                nil
            else
                a1.audio.thumbnailAssetId:gsub("rbxassetid://", "")

            sendAudioPlayerAnalytics({
                action = a1_2,
                songId = v1,
                thumbnailId = v2 or "-1",
                source = a1.analyticsSource,
            })
        end,
        v4
    )
    local v5 = {a1.audio.isLiked, a1.onLike, a1.onUnlike, u20}
    local v6 = useCallback(
        function() -- Line: 72; upvalues: a1 (val), u20 (val), AnalyticActions (upval)
            if not a1.audio.isLiked then
                if a1.onLike then
                    u20(AnalyticActions.Like)
                    a1.onLike()
                end

                return
            end

            if not a1.onUnlike then
                return
            end

            u20(AnalyticActions.Unlike)
            a1.onUnlike()
        end,
        v5
    )
    v4 = useCallback(
        function() -- Line: 93; upvalues: u20 (val), AnalyticActions (upval), u7 (val)
            u20(AnalyticActions.StartAudioReport)
            u7(true)
        end,
        {}
    )
    v5 = useCallback(
        function() -- Line: 98; upvalues: u7 (val)
            u7(false)
        end,
        {}
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v7 = {tag = "auto-xy row gap-small", LayoutOrder = a1.LayoutOrder}
    local v8 = {}
    local v9 = if not GetFFlagSongDetailsPageDesignPass() then
        React.createElement(
            CustomFoundationChip,
            {
                LayoutOrder = v3(),
                text = v1.favorite,
                icon = if not a1.audio.isLiked then "icons/actions/favoriteOff" else "icons/actions/favoriteOn",
                onActivated = v6,
            }
        )
    else
        React.createElement(
            Foundation.Chip,
            {
                text = v1.favorite,
                leading = {
                    iconName = Foundation.Enums.IconName.Star,
                    iconVariant = if not a1.audio.isLiked then
                        nil
                    else
                        Foundation.Enums.IconVariant.Filled,
                },
                onActivated = v6,
                LayoutOrder = v3(),
            }
        )
    v8.Favorite = v9
    v9 = if not GetFFlagSongDetailsPageDesignPass() then
        React.createElement(
            CustomFoundationChip,
            {
                icon = "icons/actions/feedback",
                LayoutOrder = v3(),
                text = v1.report,
                onActivated = v4,
            }
        )
    else
        React.createElement(
            Foundation.Chip,
            {
                text = v1.report,
                leading = {iconName = Foundation.Enums.IconName.Flag},
                onActivated = v4,
                LayoutOrder = v3(),
            }
        )
    v8.Report = v9
    v8.ReportDialog = v2
        and ReactRoblox.createPortal(
            React.createElement(
                "ScreenGui",
                {DisplayOrder = 2, ZIndexBehavior = Enum.ZIndexBehavior.Sibling},
                {
                    Background = React.createElement(
                        Foundation.View,
                        {
                            tag = "size-full row align-y-center align-x-center bg-over-media-100",
                            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                            onActivated = v5,
                        },
                        {
                            Dialog = React.createElement(
                                ReportSongDialog,
                                {
                                    audio = a1.audio,
                                    analyticsSource = a1.analyticsSource or "unknown",
                                    onClose = v5,
                                }
                            ),
                        }
                    ),
                }
            ),
            CoreGui
        )

    return createElement(View, v7, v8)
end