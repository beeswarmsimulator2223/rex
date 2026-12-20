-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.SurfaceReadyTracker
-- Decompile time: 1.37 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local MomentsCommon = require(Parent.MomentsCommon)
local SignalsReact = require(Parent.SignalsReact)
local useMomentMediaController = MomentsCommon.Media.useMomentMediaController
local useMomentsSurfaceReadyTracking = MomentsCommon.Performance.useMomentsSurfaceReadyTracking

require(script.Parent.FeedTypes)

return function(a1)
    -- Line: 19
    -- upvalues: SignalsReact (val), useMomentMediaController (val), useMomentsSurfaceReadyTracking (val)
    -- types: a1: table
    local v1 = SignalsReact.useSignalState(a1.pager.getCurrentItem)
    local momentId = if v1 == nil then
        nil
    else
        if v1.kind ~= "moment" then nil else v1.moment.momentId
    local v2 = if v1 == nil then
        false
    else
        if v1.kind ~= "moment" then
            false
        else
            v1.moment.metadata.captureType == Enum.CaptureType.Video
    local v3 = useMomentMediaController(momentId or "")

    useMomentsSurfaceReadyTracking({
        controller = if not momentId then nil else v3,
        isVideo = v2,
        enabled = momentId ~= nil,
    })

    return nil
end