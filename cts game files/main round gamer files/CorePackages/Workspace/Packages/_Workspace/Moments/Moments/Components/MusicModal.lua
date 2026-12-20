-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MusicModal
-- Decompile time: 7.88 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Songbird = require(Parent.Songbird)
local IconButton = Foundation.IconButton
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local useLocalization = Localization.Hooks.useLocalization
local sendAudioPlayerAnalytics = Songbird.Analytics.sendAudioPlayerAnalytics
local AnalyticActions = Songbird.Analytics.AnalyticActions
local MusicThumbnailIcon = MomentsCommon.Components.MusicThumbnailIcon
local MusicThumbnailIconSize = MomentsCommon.Enums.MusicThumbnailIconSize
local FFlagMomentsAudioSaveButton = MomentsCommon.Flags.FFlagMomentsAudioSaveButton
local FFlagMomentsAudioSaveSongbirdAnalytics = require(Moments.Flags.FFlagMomentsAudioSaveSongbirdAnalytics)

require(Moments.Hooks.useMusicInfo)

local u48 = {title = "Feature.Moments.Label.Music"}

local function SaveButtonWithAnalytics(a1)
    -- Line: 38
    -- upvalues: React (val), sendAudioPlayerAnalytics (val), AnalyticActions (val), IconButton (val)
    -- upvalues: BuilderIcons (val), Foundation (val)
    -- types: a1: table
    local u4, u5 = React.useState(false)
    local useCallback = React.useCallback
    local v1 = {u4, a1.assetId}
    local v2 = useCallback(
        function()
            -- Line: 41
            -- upvalues: sendAudioPlayerAnalytics (upval), u4 (val), AnalyticActions (upval), a1 (val), u5 (val)
            local v1 = sendAudioPlayerAnalytics
            local v2 = {thumbnailId = "-1", source = "moments"}
            local Unlike = if not u4 then AnalyticActions.Like else AnalyticActions.Unlike
            v2.action = Unlike
            v2.songId = tostring(a1.assetId)

            v1(v2)
            u5(not u4)
        end,
        v1
    )
    local createElement = React.createElement
    local v3 = {LayoutOrder = 3, testId = "MomentsMusicSaveButton"}
    local v4 = {name = BuilderIcons.Icon.Bookmark}
    local Filled = if not u4 then
        BuilderIcons.IconVariant.Regular
    else
        BuilderIcons.IconVariant.Filled
    v4.variant = Filled
    v3.icon = v4
    v3.onActivated = v2
    v3.size = Foundation.Enums.InputSize.Medium

    return createElement(IconButton, v3)
end

return function(a1)
    -- Line: 65
    -- upvalues: useLocalization (val), u48 (val), React (val), Sheet (val), Text (val), View (val)
    -- upvalues: MusicThumbnailIcon (val), MusicThumbnailIconSize (val), FFlagMomentsAudioSaveButton (val)
    -- upvalues: FFlagMomentsAudioSaveSongbirdAnalytics (val), SaveButtonWithAnalytics (val), IconButton (val)
    -- upvalues: BuilderIcons (val), Foundation (val)
    -- types: a1: table
    local v1 = useLocalization(u48)
    local musicInfo = a1.musicInfo
    local createElement = React.createElement
    local Root = Sheet.Root
    local v2 = {isOpen = true, preferCenterSheet = true, onClose = a1.onClose}
    local v3 = {
        Header = React.createElement(
            Sheet.Header,
            nil,
            {
                Title = React.createElement(
                    Text,
                    {tag = "auto-xy text-heading-small content-emphasis", Text = v1.title}
                ),
            }
        ),
    }
    local createElement_4 = React.createElement
    local Content = Sheet.Content
    local v4 = {}
    local createElement_5 = React.createElement
    local v5 = {
        MusicThumbnail = React.createElement(
            MusicThumbnailIcon,
            {assetId = musicInfo.AssetId, size = MusicThumbnailIconSize.Large}
        ),
    }
    v5.MusicInfo = React.createElement(
        View,
        {tag = "col shrink gap-xsmall size-full-0 auto-y", LayoutOrder = 2},
        {
            Title = React.createElement(
                Text,
                {
                    tag = "auto-xy text-title-medium text-align-x-left text-align-y-top text-truncate-end content-emphasis",
                    LayoutOrder = 1,
                    Text = musicInfo.Title or "",
                }
            ),
            Artist = if not musicInfo.Artist then
                nil
            else
                React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-small text-align-x-left text-align-y-top text-truncate-end content-neutral",
                        LayoutOrder = 2,
                        Text = musicInfo.Artist,
                    }
                ),
        }
    )
    v5.SaveButton = if not FFlagMomentsAudioSaveButton then
        if not FFlagMomentsAudioSaveButton then
            nil
        else
            React.createElement(
                IconButton,
                {
                    LayoutOrder = 3,
                    testId = "MomentsMusicSaveButton",
                    icon = BuilderIcons.Icon.Bookmark,
                    onActivated = function() -- Line: 112
                    end,
                    size = Foundation.Enums.InputSize.Medium,
                }
            )
    else
        if FFlagMomentsAudioSaveSongbirdAnalytics then
            React.createElement(
                SaveButtonWithAnalytics,
                {assetId = musicInfo.AssetId}
            )
        else
            if not FFlagMomentsAudioSaveButton then
                nil
            else
                React.createElement(
                    IconButton,
                    {
                        LayoutOrder = 3,
                        testId = "MomentsMusicSaveButton",
                        icon = BuilderIcons.Icon.Bookmark,
                        onActivated = function() -- Line: 112
                        end,
                        size = Foundation.Enums.InputSize.Medium,
                    }
                )
    v4.MusicInfoContainer = createElement_5(
        View,
        {tag = "row align-y-center gap-medium size-full-0 auto-y padding-bottom-large"},
        v5
    )
    v3.Content = createElement_4(Content, nil, v4)

    return createElement(Root, v2, v3)
end