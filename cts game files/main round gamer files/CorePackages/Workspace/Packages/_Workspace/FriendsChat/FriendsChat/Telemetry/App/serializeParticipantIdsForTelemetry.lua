-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Telemetry.App.serializeParticipantIdsForTelemetry
-- Decompile time: 1.37 ms

local v1
local HttpService = game:GetService("HttpService")

return function(a1, a2) -- Line: 10; upvalues: HttpService (val); types: a1: table?, a2: number?
    local v1
    local u34 = {}
    local v2 = a1 or {}
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        v1 = tonumber(if typeof(j) ~= "table" then j else j.id)

        if v1 ~= nil and v1 ~= v5 then
            table.insert(u34, v1)
        end
    end

    local success, err = pcall(function() -- Line: 21; upvalues: HttpService (upval), u34 (val)
        return HttpService:JSONEncode(u34)
    end)

    if success then
        return err
    end

    return "[]"
end