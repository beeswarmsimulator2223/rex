-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Utils.determineUFRInterventionType
-- Decompile time: 0.85 ms

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local InterventionTypes = require(InterventionShared.InterventionAnalytics).Constants.InterventionTypes

return function(a1) -- Line: 13; upvalues: InterventionTypes (val); types: a1: string?
    local v1

    if string.find(if not a1 then "" else a1:lower(), "nudge") then
        return InterventionTypes.UFRNudge
    end

    if string.find(v1, "timeout") then
        return InterventionTypes.UFRTimeout
    end

    return InterventionTypes.UFRTimeout
end