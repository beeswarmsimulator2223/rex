-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useDictationTelemetryGranularity
-- Decompile time: 0.84 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)

require(script.Parent.createComposerDictationTelemetry)

return function(a1, a2, a3) -- Line: 12; upvalues: React (val); types: a1: number?, a2: number?, a3: string?
    local u6 = React.useRef({})
    u6.current = {universeId = a1, placeId = a2, conversationId = a3}

    return React.useCallback(
        function() -- Line: 23; upvalues: u6 (val)
            return u6.current
        end,
        {}
    )
end