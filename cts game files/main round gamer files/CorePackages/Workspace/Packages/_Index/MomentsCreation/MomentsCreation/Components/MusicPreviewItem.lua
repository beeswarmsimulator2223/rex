-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.MusicPreviewItem
-- Decompile time: 5.00 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local IconButton = Foundation.IconButton
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local PlayLarge = BuilderIcons.Icon.PlayLarge
local PauseLarge = BuilderIcons.Icon.PauseLarge
local MusicThumbnailIcon = MomentsCommon.Components.MusicThumbnailIcon
local RadialProgressBar = require(MomentsCreation.Components.RadialProgressBar)
local useBinding = React.useBinding
local useEffect = React.useEffect
local useMusicInfo = require(MomentsCreation.Hooks.useMusicInfo)
local MusicThumbnailIconSize = MomentsCommon.Enums.MusicThumbnailIconSize

return function(a1)
    -- Line: 41
    -- upvalues: useMusicInfo (val), useBinding (val), useEffect (val), React (val), Skeleton (val), View (val)
    -- upvalues: MusicThumbnailIcon (val), MusicThumbnailIconSize (val), Text (val), IconButton (val), PauseLarge (val)
    -- upvalues: PlayLarge (val), Foundation (val), RadialProgressBar (val)
    -- types: a1: table
    local v1
    local v2 = useMusicInfo(a1.musicAssetId)
    local v3, u8 = useBinding(a1.progress or 0)
    local v4 = {a1.progress}

    useEffect(
        function() -- Line: 45; upvalues: u8 (val), a1 (val)
            u8(a1.progress or 0)
        end,
        v4
    )

    local useCallback = React.useCallback
    v4 = {a1.onMusicSelected, a1.musicAssetId}
    local v5 = useCallback(
        function() -- Line: 49; upvalues: a1 (val)
            if a1.onMusicSelected then
                a1.onMusicSelected(a1.musicAssetId)
            end
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v6 = {a1.togglePreviewMusic, a1.musicAssetId}
    local v7 = useCallback_2(
        function() -- Line: 55; upvalues: a1 (val)
            if a1.togglePreviewMusic then
                a1.togglePreviewMusic(a1.musicAssetId)
            end
        end,
        v6
    )

    if v2 == nil then
        return React.createElement(
            Skeleton,
            {Size = UDim2.new(1, 0, 0, 64)}
        )
    end

    local createElement_2 = React.createElement
    local v8 = {
        tag = "row align-x-left align-y-center gap-medium auto-y padding-x-xsmall padding-y-small radius-medium",
        LayoutOrder = a1.layoutOrder,
    }
    v8.onActivated = if not a1.onMusicSelected then nil else v5
    v8.Size = UDim2.fromScale(1, 0)
    local v9 = {
        MusicThumbnail = React.createElement(
            MusicThumbnailIcon,
            {assetId = v2.AssetId, size = MusicThumbnailIconSize.Large}
        ),
    }
    v9.MusicInfo = React.createElement(
        View,
        {LayoutOrder = 2, tag = "col shrink gap-xsmall size-full-0 auto-y"},
        {
            Title = React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-medium text-align-x-left text-align-y-top text-truncate-end content-emphasis",
                    Text = v2.Title or "",
                }
            ),
            Artist = React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-small text-align-x-left text-align-y-top text-truncate-end content-neutral",
                    Text = v2.Artist or "",
                }
            ),
        }
    )

    if not a1.togglePreviewMusic then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 3,
                tag = "position-center-center anchor-center-center size-900-900 padding-xxsmall radius-circle clip",
            },
            {
                PlaybackIndicator = React.createElement(
                    IconButton,
                    {
                        isCircular = true,
                        icon = if not a1.isPreviewing then PlayLarge else PauseLarge,
                        onActivated = v7,
                        size = Foundation.Enums.IconSize.Small,
                        variant = Foundation.Enums.ButtonVariant.Standard,
                    }
                ),
                ProgressBar = if a1.progress == nil then
                    nil
                else
                    React.createElement(
                        RadialProgressBar,
                        {progress = v3}
                    ),
            }
        )
    end

    v9.PlaybackButton = v1

    return createElement_2(View, v8, v9)
end