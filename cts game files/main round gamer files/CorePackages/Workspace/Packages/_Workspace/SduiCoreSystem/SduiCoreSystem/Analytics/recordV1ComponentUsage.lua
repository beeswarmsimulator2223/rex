-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.Analytics.recordV1ComponentUsage
-- Decompile time: 4.93 ms

local recordV1ComponentUsage
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local SduiUsageRecorder = require(SduiCoreSystem.Analytics.SduiUsageRecorder)

function recordV1ComponentUsage(a1, a2)
    -- Line: 21
    -- upvalues: SduiUsageRecorder (val), recordV1ComponentUsage (val)
    -- types: a1: string
    local visitValueForActions

    if not a2 then
        return
    end

    local u4 = SduiUsageRecorder.isTypeSamplingEnabled()
    local u7 = SduiUsageRecorder.isParamSamplingEnabled()

    if not u4 and not u7 then
        return
    end

    local componentType = a2.componentType

    if typeof(componentType) ~= "string" then
        return
    end

    if u4 then
        SduiUsageRecorder.recordComponentType(a1, "v1", componentType)
    end

    local recordActionConfig = nil

    function visitValueForActions(a1) -- Line: 45; upvalues: recordActionConfig (ref), visitValueForActions (val)
        if typeof(a1) ~= "table" then
            return
        end

        if typeof(a1.actionType) == "string" then
            recordActionConfig(a1)
            return
        end

        for i, j in a1 do
            if typeof(j) == "table" then
                visitValueForActions(j)
            end
        end
    end

    function recordActionConfig(a1_2)
        -- Line: 60
        -- upvalues: u4 (val), SduiUsageRecorder (upval), a1 (val), u7 (val), visitValueForActions (val)
        local actionType = a1_2.actionType

        if typeof(actionType) ~= "string" then
            return
        end

        if u4 then
            SduiUsageRecorder.recordActionType(a1, "v1", actionType)
        end

        local actionParams = a1_2.actionParams

        if typeof(actionParams) ~= "table" then
            return
        end

        local v1 = nil
        local v2 = nil

        for i, j in actionParams, v1, v2 do
            if typeof(i) == "string" and u7 then
                SduiUsageRecorder.recordActionParam(a1, "v1", actionType, i)
            end

            visitValueForActions(j)
        end
    end

    local function walkProps(a1_2)
        -- Line: 80
        -- upvalues: u7 (val), SduiUsageRecorder (upval), a1 (val), componentType (val), visitValueForActions (val)
        if typeof(a1_2) ~= "table" then
            return
        end

        local v1 = nil
        local v2 = nil

        for i, j in a1_2, v1, v2 do
            if typeof(i) == "string" and u7 then
                SduiUsageRecorder.recordProp(a1, "v1", componentType, i)
            end

            visitValueForActions(j)
        end
    end

    walkProps(a2.props)

    if typeof(a2.conditionalProps) == "table" then
        for i, j in a2.conditionalProps do
            if typeof(j) == "table" then
                walkProps(j.propOverrides)
            end
        end
    end

    if typeof(a2.children) == "table" then
        for k, n in a2.children do
            recordV1ComponentUsage(a1, n)
        end
    end
end

return recordV1ComponentUsage