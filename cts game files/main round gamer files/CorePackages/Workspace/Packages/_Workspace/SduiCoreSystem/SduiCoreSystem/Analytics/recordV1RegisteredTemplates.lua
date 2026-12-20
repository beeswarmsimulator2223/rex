-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.Analytics.recordV1RegisteredTemplates
-- Decompile time: 2.31 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local SduiUsageRecorder = require(SduiCoreSystem.Analytics.SduiUsageRecorder)
local recordV1ComponentUsage = require(SduiCoreSystem.Analytics.recordV1ComponentUsage)

return function(a1, a2)
    -- Line: 18
    -- upvalues: SduiUsageRecorder (val), recordV1ComponentUsage (val)
    -- types: a1: string, a2: table?
    if not a2 then
        return
    end

    if not SduiUsageRecorder.isTypeSamplingEnabled()
        and not SduiUsageRecorder.isParamSamplingEnabled() then
        return
    end

    for i, j in a2 do
        pcall(recordV1ComponentUsage, a1, j)
    end
end