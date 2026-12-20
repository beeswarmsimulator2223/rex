-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiGameVideoThumbnail
-- Decompile time: 4.26 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.SduiCoreSystem)

local TileVideoBlockingConfig = (require(Parent.GameTile)).TileVideoBlockingConfig
local VideoUtils = require(Parent.VideoUtils)
local VideoEndReason = VideoUtils.AnalyticsEnums.VideoEndReason
local isVideoEligibleForPlayability = VideoUtils.isVideoEligibleForPlayability
local useCanDevicePlayVideoPreview = VideoUtils.useCanDevicePlayVideoPreview
local SduiVideoThumbnail = require(script.Parent.SduiVideoThumbnail)
local useSduiVideoAnalytics = require(Parent.SduiSharedContent).useSduiVideoAnalytics
local FIntLuaAppGameTileVideoDwellTimeInSec = require(Parent.SharedFlags).FIntLuaAppGameTileVideoDwellTimeInSec
local FIntLuaAppGameTileVideoVisiblePercent = require(Parent.SharedFlags).FIntLuaAppGameTileVideoVisiblePercent
local FFlagLuaAppSduiFullBleedHero = (require(Parent.SharedFlags)).FFlagLuaAppSduiFullBleedHero

return function(a1)
    -- Line: 47
    -- upvalues: DataHydration (val), SignalsReact (val), useSduiVideoAnalytics (val), React (val), VideoEndReason (val)
    -- upvalues: useCanDevicePlayVideoPreview (val), TileVideoBlockingConfig (val), SduiVideoThumbnail (val)
    -- upvalues: isVideoEligibleForPlayability (val), FIntLuaAppGameTileVideoDwellTimeInSec (val)
    -- upvalues: FIntLuaAppGameTileVideoVisiblePercent (val), FFlagLuaAppSduiFullBleedHero (val)
    -- types: a1: table
    local u5 = DataHydration.Game.getPlayabilityStore(false)
    local v1 = u5.getPlayability(a1.universeId)
    local v2 = SignalsReact.useSignalState(v1.data)
    local u21 = SignalsReact.useSignalState(v1.status) == DataHydration.DataStatus.Ready
    local u31 = useSduiVideoAnalytics(
        a1.analyticsContext,
        a1.sduiContext.appPage,
        {
            source = "universe",
            sourceId = a1.universeId,
            universeId = a1.universeId,
            placeId = a1.placeId,
        }
    )
    local v3 = {u31, u21}
    local v4 = React.useCallback(
        function(a1) -- Line: 61; upvalues: u21 (val), u31 (val), VideoEndReason (upval); types: a1: string?
            if u21 then
                u31.reportVideoEnd(nil, VideoEndReason.PlayabilityCheckFailed, a1, -1)
            end
        end,
        v3
    )
    local v5, u44 = React.useState(false)
    local u50 = useCanDevicePlayVideoPreview(TileVideoBlockingConfig, a1.universeId, a1.sduiContext.appPage)

    return React.createElement(
        SduiVideoThumbnail,
        {
            sduiContext = a1.sduiContext,
            videoPlayer = a1.videoPlayer,
            imageComponent = a1.imageComponent,
            videoPlaybackContext = a1.sduiContext.videoPlaybackContext,
            isVideoEligible = isVideoEligibleForPlayability(u21, v2, nil) and v5,
            onVideoIneligible = v4,
            onPlaybackCandidate = React.useCallback(
                function() -- Line: 72; upvalues: u21 (val), u5 (val), a1 (val), u44 (val), u50 (val)
                    if not u21 then
                        u5.fetchPlayability(a1.universeId)
                    end

                    u44(u50())
                end,
                {a1.universeId, u21, u5, u50}
            ),
            videoAnalytics = u31,
            videoDwellTimeInSec = FIntLuaAppGameTileVideoDwellTimeInSec,
            videoVisiblePercent = FIntLuaAppGameTileVideoVisiblePercent,
            isHovered = a1.isHovered,
            isSelected = a1.isSelected,
            cornerRadius = a1.cornerRadius,
            playbackCandidateRef = a1.playbackCandidateRef,
            isUserIntentModeAutoplayCandidate = if not FFlagLuaAppSduiFullBleedHero then nil else a1.isUserIntentModeAutoplayCandidate,
        }
    )
end