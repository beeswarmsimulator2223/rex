-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Utils.startCall
-- Decompile time: 1.65 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local Logger = require(FriendsCalling.Logger)
local logFriendsCallingTelemetry = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)

require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)

return function(a1, a2, a3)
    -- Line: 17
    -- upvalues: FFlagFriendsCallingDebugTraceLua (val), logFriendsCallingTelemetry (val)
    -- upvalues: FriendsCallingTelemetryEvent (val), FriendsCallingTelemetryEventType (val), Logger (val)
    -- types: a1: table, a3: table
    if FFlagFriendsCallingDebugTraceLua then
        logFriendsCallingTelemetry(a2, FriendsCallingTelemetryEvent.UserStartCall, FriendsCallingTelemetryEventType.UserAction, nil, a3)
    end

    local FriendsCallingService = game:GetService("FriendsCallingService")
    local success, err = pcall(function() -- Line: 29; upvalues: FriendsCallingService (val), a1 (val)
        FriendsCallingService:StartCall(a1)
    end)

    if not success then
        if FFlagFriendsCallingDebugTraceLua then
            local v1 = table.clone(a3)
            v1.error = tostring(err)

            logFriendsCallingTelemetry(a2, FriendsCallingTelemetryEvent.UserStartCallFailed, FriendsCallingTelemetryEventType.Error, nil, v1)
        end

        Logger:debug("FriendsCallingService:StartCall failed: {}", err)
    end
end