-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.useChatSessionTelemetryGranularity
-- Decompile time: 0.71 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
require(Parent.DataHydration.CreatorAgentChat)

local React = require(Parent.React)
require(script.Parent.sendBuildExperienceEvent)

return function(a1) -- Line: 14; upvalues: React (val)
    local u4 = React.useRef(a1)
    u4.current = a1

    return React.useCallback(
        function() -- Line: 17; upvalues: u4 (val)
            local current = u4.current

            if current == nil then
                return {}
            end

            return {
                universeId = current.universeId,
                placeId = current.placeId,
                conversationId = current.getCasSessionId(),
            }
        end,
        {}
    )
end