-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.sendConfigurationRowClick
-- Decompile time: 0.85 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

return function(a1, a2, a3)
    -- Line: 15
    -- upvalues: sendBuildExperienceEvent (val)
    -- types: a1: string, a2: table, a3: string
    local v1 = {
        item = a3,
        context = a1,
        isInExperience = if game.GameId ~= 0 then "true" else "false",
    }
    sendBuildExperienceEvent(
        "CONFIGURATION_ROW_CLICK",
        {
            universeId = a2.universeId,
            placeId = a2.placeId,
            conversationId = a2.sessionId,
        },
        v1
    )
end