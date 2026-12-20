-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Utils.serializeTable
-- Decompile time: 10.78 ms

local Parent = (script:FindFirstAncestor("SquadsCore")).Parent
local HttpService = game:GetService("HttpService")
local FFlagDebugSquadLogsEnabled = require(Parent.SharedFlags).FFlagDebugSquadLogsEnabled

return function(a1) -- Line: 8; upvalues: FFlagDebugSquadLogsEnabled (val), HttpService (val)
    if FFlagDebugSquadLogsEnabled then
        return HttpService:JSONEncode(a1)
    end

    return a1
end