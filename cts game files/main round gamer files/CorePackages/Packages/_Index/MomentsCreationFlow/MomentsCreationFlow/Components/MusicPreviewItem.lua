-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.MusicPreviewItem
-- Decompile time: 3.67 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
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
local MusicThumbnailIcon = MomentsCommon.MusicThumbnailIcon
local RadialProgressBar = require(MomentsCreationFlow.Components.RadialProgressBar)
local useBinding = React.useBinding
local useEffect = React.useEffect
local useMusicInfo = require(MomentsCreationFlow.Hooks.useMusicInfo)
local MusicThumbnailIconSize = MomentsCommon.Enums.MusicThumbnailIconSize

return function(a1)
    -- Line: 36
    -- upvalues: useMusicInfo (val), useBinding (val), useEffect (val), React (val), Skeleton (val), View (val)
    -- upvalues: MusicThumbnailIcon (val), MusicThumbnailIconSize (val), Text (val), IconButton (val), PauseLarge (val)
    -- upvalues: PlayLarge (val), Foundation (val), RadialProgressBar (val)
    -- types: a1: table
    local v1
    local v2 = useMusicInfo(a1.musicAssetId)
    local v3, u8 = useBinding(a1.progress or 0)
    local v4 = {a1.progress}

    useEffect(
        function() -- Line: 40; upvalues: u8 (val), a1 (val)
            u8(a1.progress or 0)
        end,
        v4
    )

    local useCallback = React.useCallback
    v4 = {a1.onMusicSelected, a1.musicAssetId}
    local v5 = useCallback(
        function() -- Line: 44; upvalues: a1 (val)
            if a1.onMusicSelected then
                a1.onMusicSelected(a1.musicAssetId)
            end
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v6 = {a1.togglePreviewMusic, a1.musicAssetId}
    local v7 = useCallback_2(
        function() -- Line: 50; upvalues: a1 (val)
            if a1.togglePreviewMusic then
                a1.togglePreviewMusic(a1.musicAssetId)
            end
        end,
        v6
    )

    if not v2 then
        return React.createElement(
            Skeleton,
            {Size = UDim2.new(1, 0, 0, 64)}
        )
    end

    local createElement_2 = React.createElement
    local v8 = {
        tag = "align-x-left align-y-center auto-y row gap-medium padding-x-xsmall padding-y-small radius-medium",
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
        {LayoutOrder = 2, tag = "auto-y col gap-xsmall size-full-0 shrink"},
        {
            Title = React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-medium content-emphasis text-truncate-end text-align-x-left text-align-y-top",
                    Text = v2.Title,
                }
            ),
            Artist = React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-small content-neutral text-truncate-end text-align-x-left text-align-y-top",
                    Text = v2.Artist,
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
                tag = "anchor-center-center clip position-center-center radius-circle size-900-900 padding-xxsmall",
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
                ProgressBar = if not a1.progress then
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