-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FacialAnimationStreaming.FacialAnimationStreamingHeartbeatStats
-- Decompile time: 7.26 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local default = require(CorePackages.Workspace.Packages.LoggingProtocol).default
local MockableProxyServices = require(CorePackages.Workspace.Packages.MockableProxyServices)
local FFlagFacialAnimationStreamingUseExtractedModules = require(RobloxGui.Modules.Flags.FFlagFacialAnimationStreamingUseExtractedModules)
local Players = if not FFlagFacialAnimationStreamingUseExtractedModules then
    game:GetService("Players")
else
    MockableProxyServices.Players
local RbxAnalyticsService = if not FFlagFacialAnimationStreamingUseExtractedModules then
    game:GetService("RbxAnalyticsService")
else
    MockableProxyServices.RbxAnalyticsService
local FaceAnimatorService = if not FFlagFacialAnimationStreamingUseExtractedModules then
    game:GetService("FaceAnimatorService")
else
    MockableProxyServices.FaceAnimatorService
local GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec = require(RobloxGui.Modules.Flags.GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec)
local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local AvatarChatHeartbeatStats = require(script.Parent.RobloxTelemetryConfigs.AvatarChatHeartbeatStats)
local v1 = {}
local u72 = false
local u73 = {None = 0, AudioOnly = 1, VideoOnly = 2, AudioVideo = 3}
local None = u73.None
local u75 = {}
local u76 = nil
local u77 = {}

local function updateTrackingTimes() -- Line: 52; upvalues: u76 (ref), u75 (val), None (ref)
    local v1 = os.clock()

    if u76 then
        local v2 = v1 - u76
        local v3 = None
        u75[v3] = u75[v3] + v2
    end

    u76 = v1
end

local function reportHeartbeat()
    -- Line: 63
    -- upvalues: RbxAnalyticsService (val), Players (val), EngineFeature (val), None (ref), u76 (ref), u75 (val)
    -- upvalues: default (val), AvatarChatHeartbeatStats (val)
    local v1 = {
        pid = tostring(game.PlaceId),
        sessionid = RbxAnalyticsService:GetSessionId(),
        userid = tostring(Players.LocalPlayer.UserId),
        universeid = tostring(game.GameId),
    }

    if EngineFeature then
        v1.playSessionId = RbxAnalyticsService:GetPlaySessionId()
    end

    v1.trackingMode = None
    local v2 = os.clock()

    if u76 then
        local v3 = v2 - u76
        local v4 = None
        u75[v4] = u75[v4] + v3
    end

    u76 = v2

    for i, j in u75 do
        v1[tostring(i)] = j
        u75[i] = 0
    end

    default:logRobloxTelemetryEvent(AvatarChatHeartbeatStats, nil, v1)
end

local function startHeartbeat()
    -- Line: 87
    -- upvalues: GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec (val), u72 (ref), reportHeartbeat (val)
    local u1 = GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec()

    if u1 > 0 and not u72 then
        u72 = true
        task.spawn(function() -- Line: 91; upvalues: u72 (upval), reportHeartbeat (upval), u1 (val)
            while u72 do
                reportHeartbeat()
                task.wait(u1)
            end

            u72 = false
        end)
    end
end

local function updateTrackingMode()
    -- Line: 101
    -- upvalues: u76 (ref), u75 (val), None (ref), FaceAnimatorService (val), u73 (val)
    local v1 = os.clock()

    if u76 then
        local v2 = v1 - u76
        local v3 = None
        u75[v3] = u75[v3] + v2
    end

    u76 = v1

    if FaceAnimatorService.VideoAnimationEnabled and FaceAnimatorService.AudioAnimationEnabled then
        None = u73.AudioVideo
        return
    end

    if FaceAnimatorService.VideoAnimationEnabled then
        None = u73.VideoOnly
        return
    end

    if FaceAnimatorService.AudioAnimationEnabled then
        None = u73.AudioOnly
        return
    end

    None = u73.None
end

function v1.Initialize()
    -- Line: 115
    -- upvalues: GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec (val), u73 (val), u75 (val), u77 (val)
    -- upvalues: FaceAnimatorService (val), u76 (ref), None (ref), u72 (ref), reportHeartbeat (val)
    if GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec() <= 0 then
        return
    end

    local v1 = nil
    local v2 = nil

    for i, j in u73, v1, v2 do
        u75[j] = 0
    end

    u77.videoAnimationEnabled = (FaceAnimatorService:GetPropertyChangedSignal("VideoAnimationEnabled")):Connect(function()
        -- Line: 126
        -- upvalues: u76 (upval), u75 (upval), None (upval), FaceAnimatorService (upval), u73 (upval)
        local v1 = os.clock()

        if u76 then
            local v2 = v1 - u76
            local v3 = u75
            local v4 = None
            v3[v4] = v3[v4] + v2
        end

        u76 = v1

        if FaceAnimatorService.VideoAnimationEnabled and FaceAnimatorService.AudioAnimationEnabled then
            None = u73.AudioVideo
            return
        end

        if FaceAnimatorService.VideoAnimationEnabled then
            None = u73.VideoOnly
            return
        end

        if FaceAnimatorService.AudioAnimationEnabled then
            None = u73.AudioOnly
            return
        end

        None = u73.None
    end)
    u77.audioAnimationEnabled = (FaceAnimatorService:GetPropertyChangedSignal("AudioAnimationEnabled")):Connect(function()
        -- Line: 132
        -- upvalues: u76 (upval), u75 (upval), None (upval), FaceAnimatorService (upval), u73 (upval)
        local v1 = os.clock()

        if u76 then
            local v2 = v1 - u76
            local v3 = u75
            local v4 = None
            v3[v4] = v3[v4] + v2
        end

        u76 = v1

        if FaceAnimatorService.VideoAnimationEnabled and FaceAnimatorService.AudioAnimationEnabled then
            None = u73.AudioVideo
            return
        end

        if FaceAnimatorService.VideoAnimationEnabled then
            None = u73.VideoOnly
            return
        end

        if FaceAnimatorService.AudioAnimationEnabled then
            None = u73.AudioOnly
            return
        end

        None = u73.None
    end)
    local v3 = os.clock()

    if u76 then
        v1 = v3 - u76
        v2 = u75
        local v4 = None
        v2[v4] = v2[v4] + v1
    end

    u76 = v3
    None = if not FaceAnimatorService.VideoAnimationEnabled then
        if not FaceAnimatorService.VideoAnimationEnabled then
            if not FaceAnimatorService.AudioAnimationEnabled then u73.None else u73.AudioOnly
        else
            u73.VideoOnly
    else
        if not FaceAnimatorService.AudioAnimationEnabled then
            if not FaceAnimatorService.VideoAnimationEnabled then
                if not FaceAnimatorService.AudioAnimationEnabled then
                    u73.None
                else
                    u73.AudioOnly
            else
                u73.VideoOnly
        else
            u73.AudioVideo
    local u61 = GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec()

    if u61 > 0 and not u72 then
        u72 = true
        task.spawn(function() -- Line: 91; upvalues: u72 (upval), reportHeartbeat (upval), u61 (val)
            while u72 do
                reportHeartbeat()
                task.wait(u61)
            end

            u72 = false
        end)
    end
end

function v1.Cleanup()
    -- Line: 140
    -- upvalues: GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec (val), u77 (val), u72 (ref)
    if GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec() <= 0 then
        return
    end

    for k, v in pairs(u77) do
        if v then
            v:Disconnect()
        end
    end

    table.clear(u77)

    u72 = false
end

return v1