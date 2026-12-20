-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfView.Analytics
-- Decompile time: 7.23 ms

function debugPrint(a1) -- Line: 4
end

debugPrint("Self View Analytics 10-19-2022__1")

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local u19 = {}
u19.__index = u19
u19.INFO = "info"
u19.WARNING = "warning"
u19.ERROR = "error"
local u23 = "SelfView"

function u19.new(a1) -- Line: 76; upvalues: RbxAnalyticsService (val), u19 (val); types: a1: table?
    if not a1 then
        a1 = RbxAnalyticsService
    end

    assert(a1, "Analytics impl must not be nil.")

    return (setmetatable(
        {_impl = a1},
        u19
    ))
end

local function stub() -- Line: 91
end

function u19.stubService() -- Line: 93; upvalues: stub (val)
    return {
        SetRBXEvent = stub,
        SetRBXEventStream = stub,
        SendEventDeferred = stub,
        ReportCounter = stub,
        ReportStats = stub,
        ReportInfluxSeries = stub,
        GetSessionId = stub,
    }
end

function u19.setImpl(a1, a2) -- Line: 105
    a1._impl = a2
end

function u19:_report(a2, a3, a4, a5) -- Line: 109; upvalues: RunService (val)
    local v1 = "client"

    if RunService:IsStudio() then
        v1 = "studio"
    end

    self._impl:SendEventDeferred(v1, a2, a3, a5)
end

function u19.reportMicState(a1, a2) -- Line: 119; upvalues: Players (val), u23 (ref)
    debugPrint("Self View: Analytics:reportMicState, newState: " .. (tostring(a2)) .. ",universeid: " .. (tostring(game.GameId)) .. ",pid: " .. (tostring(game.PlaceId)) .. ",uid: " .. (tostring(Players.LocalPlayer.UserId)) .. ",sessionid: " .. tostring((a1._impl:GetSessionId())))

    a1:_report(
        u23,
        "inExperienceMicState",
        tostring(a2),
        {
            state = a2,
            universeid = tostring(game.GameId),
            pid = tostring(game.PlaceId),
            uid = tostring(Players.LocalPlayer.UserId),
            sessionid = tostring((a1._impl:GetPlaySessionId())),
        }
    )
end

function u19.reportCamState(a1, a2) -- Line: 130; upvalues: Players (val), u23 (ref)
    debugPrint("Self View: Analytics:reporCamState, newState: " .. (tostring(a2)) .. ",universeid: " .. (tostring(game.GameId)) .. ",pid: " .. (tostring(game.PlaceId)) .. ",uid: " .. (tostring(Players.LocalPlayer.UserId)) .. ",sessionid: " .. tostring((a1._impl:GetSessionId())))

    a1:_report(
        u23,
        "inExperienceCamState",
        tostring(a2),
        {
            state = a2,
            universeid = tostring(game.GameId),
            pid = tostring(game.PlaceId),
            uid = tostring(Players.LocalPlayer.UserId),
            sessionid = tostring((a1._impl:GetPlaySessionId())),
        }
    )
end

function u19.reportSelfViewEnabledInCoreGuiState(a1, a2) -- Line: 141
    debugPrint("Self View: Analytics:reportSelfViewEnabledInCoreGuiState, newState: " .. (tostring(a2)) .. ",universeid: " .. (tostring(game.GameId)) .. ",pid: " .. (tostring(game.PlaceId)) .. ",sessionid: " .. tostring((a1._impl:GetSessionId())))

    a1:_report(
        "SelfView",
        "enabledinCoreGuiState",
        tostring(a2),
        {
            state = a2,
            universeid = tostring(game.GameId),
            pid = tostring(game.PlaceId),
            sessionid = tostring((a1._impl:GetPlaySessionId())),
        }
    )
end

function u19.reportSelfViewSessionStarted(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 151
    -- upvalues: RbxAnalyticsService (val)
    local _debugPrint = debugPrint
    local v1 = tostring(game.GameId)
    local v2 = tostring(game.PlaceId)
    local v3 = tostring((a1._impl:GetSessionId()))
    local v4 = tostring(a2)
    local v5 = tostring(a3)
    local v6 = tostring(a4)
    local v7 = tostring(a5)
    local v8 = tostring(a6)
    local v9 = tostring(a7)
    local v10 = tostring(a8)

    _debugPrint("Self View: Analytics:reportSelfViewSessionStarted,universeid: " .. v1 .. ",pid: " .. v2 .. ",sessionid: " .. v3 .. ",x: " .. v4 .. ",y: " .. v5 .. ",width: " .. v6 .. ",height: " .. v7 .. ",x_relative: " .. v8 .. ",y_relative: " .. v9 .. ",width_relative: " .. v10 .. ",height_relative: " .. tostring(a9))

    a1:_report(
        "SelfView",
        "sessionStarted",
        "true",
        {
            universeid = tostring(game.GameId),
            pid = tostring(game.PlaceId),
            sessionid = tostring((a1._impl:GetPlaySessionId())),
            x = tostring(a2),
            y = tostring(a3),
            width = tostring(a4),
            height = tostring(a5),
            x_relative = tostring(a6),
            y_relative = tostring(a7),
            width_relative = tostring(a8),
            height_relative = tostring(a9),
        }
    )

    RbxAnalyticsService:AddGlobalPointsField("feature/avatarChat/selfViewOn", 1)
end

function u19.reportSelfViewSessionStopped(a1) -- Line: 170; upvalues: RbxAnalyticsService (val)
    debugPrint("Self View: Analytics:reportSelfViewSessionStopped,universeid: " .. (tostring(game.GameId)) .. ",pid: " .. (tostring(game.PlaceId)) .. ",sessionid: " .. tostring((a1._impl:GetSessionId())))

    a1:_report(
        "SelfView",
        "sessionStopped",
        "true",
        {
            universeid = tostring(game.GameId),
            pid = tostring(game.PlaceId),
            sessionid = tostring((a1._impl:GetPlaySessionId())),
        }
    )

    RbxAnalyticsService:AddGlobalPointsField("feature/avatarChat/selfViewOn", 0)
end

function u19.reportUserAccountSettings(a1, a2, a3) -- Line: 181; types: a1: table, a2: boolean, a3: boolean
    debugPrint("Self View: Analytics:reportUserAccountSettings,universeid: " .. (tostring(game.GameId)) .. ",pid: " .. (tostring(game.PlaceId)) .. ",sessionid: " .. (tostring((a1._impl:GetSessionId()))) .. ",userAccount_videoEnabled: " .. (tostring(a2)) .. ",userAccount_audioEnabled: " .. tostring(a3))

    a1:_report(
        "SelfView",
        "userAccountSettings",
        "true",
        {
            universeid = tostring(game.GameId),
            pid = tostring(game.PlaceId),
            sessionid = tostring((a1._impl:GetPlaySessionId())),
            videoenabled = tostring(a2),
            audioenabled = tostring(a3),
        }
    )
end

function u19.reportExperienceSettings(a1, a2, a3, a4)
    -- Line: 192
    -- types: a1: table, a2: boolean, a3: boolean, a4: boolean
    debugPrint("Self View: Analytics:reportExperienceSettings,universeid: " .. (tostring(game.GameId)) .. ",pid: " .. (tostring(game.PlaceId)) .. ",sessionid: " .. (tostring((a1._impl:GetSessionId()))) .. ",experienceSettings_placeEnabled: " .. (tostring(a2)) .. ",experienceSettings_videoEnabled: " .. (tostring(a3)) .. ",experienceSettings_audioEnabled: " .. tostring(a4))

    a1:_report(
        "SelfView",
        "experienceSettings",
        "true",
        {
            universeid = tostring(game.GameId),
            pid = tostring(game.PlaceId),
            sessionid = tostring((a1._impl:GetPlaySessionId())),
            placeenabled = tostring(a2),
            videoenabled = tostring(a3),
            audioenabled = tostring(a4),
        }
    )
end

function u19.setLastCtx(a1, a2) -- Line: 204; upvalues: u23 (ref)
    u23 = a2
end

return u19