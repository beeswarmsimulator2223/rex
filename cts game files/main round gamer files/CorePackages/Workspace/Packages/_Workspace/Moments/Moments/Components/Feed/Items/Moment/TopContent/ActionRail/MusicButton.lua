-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.ActionRail.MusicButton
-- Decompile time: 4.24 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local React = require(Parent.React)
local View = Foundation.View
local MusicThumbnailIcon = MomentsCommon.Components.MusicThumbnailIcon
local MusicThumbnailIconSize = MomentsCommon.Enums.MusicThumbnailIconSize
local useMusicInfo = require(Moments.Hooks.useMusicInfo)
local MusicModal = require(Moments.Components.MusicModal)
local FFlagMomentsActionRailSpacing = require(Moments.Flags.FFlagMomentsActionRailSpacing)

return React.memo(function(a1)
    -- Line: 27
    -- upvalues: React (val), useMusicInfo (val), View (val), FFlagMomentsActionRailSpacing (val)
    -- upvalues: MusicThumbnailIcon (val), MusicThumbnailIconSize (val), MusicModal (val)
    -- types: a1: table
    local moment = a1.moment
    local v1, u6 = React.useState(false)
    local v2 = {moment}
    local v3 = useMusicInfo(
        (React.useMemo(
            function() -- Line: 31; upvalues: moment (val)
                if moment == nil then
                    return nil
                end

                local edits = moment.metadata.edits

                if edits == nil then
                    return nil
                end

                local music = edits.music

                if music == nil then
                    return nil
                end

                return music.assetId
            end,
            v2
        ))
    )
    v2 = React.useCallback(
        function() -- Line: 48; upvalues: u6 (val)
            u6(true)
        end,
        {}
    )
    local v4 = React.useCallback(
        function() -- Line: 52; upvalues: u6 (val)
            u6(false)
        end,
        {}
    )

    if v3 == nil then
        return nil
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            Button = React.createElement(
                "CanvasGroup",
                {
                    BackgroundTransparency = 1,
                    GroupTransparency = a1.animationRatio,
                    LayoutOrder = a1.LayoutOrder,
                    Size = UDim2.fromOffset(0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                },
                {
                    Inner = React.createElement(
                        View,
                        {
                            isDisabled = a1.isDisabled,
                            onActivated = v2,
                            tag = if not FFlagMomentsActionRailSpacing then
                                "align-x-center align-y-center size-1200-1200 radius-medium"
                            else
                                "align-x-center align-y-center size-1000-1000 radius-medium",
                        },
                        {
                            MusicThumbnail = React.createElement(
                                MusicThumbnailIcon,
                                {
                                    assetId = v3.AssetId,
                                    size = MusicThumbnailIconSize.Small,
                                }
                            ),
                        }
                    ),
                }
            ),
            Modal = if not v1 then nil else React.createElement(
                MusicModal,
                {musicInfo = v3, onClose = v4}
            ),
        }
    )
end)