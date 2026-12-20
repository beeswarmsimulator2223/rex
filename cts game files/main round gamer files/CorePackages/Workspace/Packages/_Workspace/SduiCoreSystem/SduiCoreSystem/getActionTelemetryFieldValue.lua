-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.getActionTelemetryFieldValue
-- Decompile time: 0.85 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local findAnalyticsFieldInAncestors = require(SduiCoreSystem.findAnalyticsFieldInAncestors)

require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.SduiConfigTypes)

return function(a1, a2, a3, a4) -- Line: 12; upvalues: findAnalyticsFieldInAncestors (val); types: a3: string
    local v1 = findAnalyticsFieldInAncestors(a3, a2)

    if v1 ~= nil then
        return v1
    end

    if a1 then
        local actionParams = a1.actionParams

        if actionParams and actionParams[a3] ~= nil then
            return actionParams[a3]
        end
    end

    return a4
end