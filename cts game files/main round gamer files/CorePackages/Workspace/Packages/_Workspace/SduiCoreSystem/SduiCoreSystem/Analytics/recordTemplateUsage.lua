-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.Analytics.recordTemplateUsage
-- Decompile time: 23.37 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local SduiUsageRecorder = require(SduiCoreSystem.Analytics.SduiUsageRecorder)

local function unwrapOneofProp(a1) -- Line: 23
    if a1 and a1.oneof_prop and a1.oneof_prop.value then
        return a1.oneof_prop.value
    end

    return a1
end

local recordV2ActionPropDefinition = nil

local function unwrapInnerActionConfig(a1) -- Line: 37
    if typeof(a1) ~= "table" then
        return nil
    end

    local kind = a1.kind

    if typeof(kind) == "table" and typeof(kind.value) == "table" then
        return kind.value
    end

    if typeof(a1.action_type) == "string" then
        return a1
    end

    return nil
end

local function recordV2ActionConfig(a1, a2)
    -- Line: 56
    -- upvalues: SduiCoreSystem (val), SduiUsageRecorder (val), recordV2ActionPropDefinition (ref)
    -- types: a1: string
    local descriptor, value

    if typeof(a2) ~= "table" then
        return
    end

    local action_type = a2.action_type

    if typeof(action_type) ~= "string" then
        return
    end

    local v1 = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper).mapActionTypeToLua(action_type)

    if not v1 then
        return
    end

    if SduiUsageRecorder.isTypeSamplingEnabled() then
        SduiUsageRecorder.recordActionType(a1, "v2", v1)
    end

    local action_params = a2.action_params

    if typeof(action_params) ~= "table" then
        return
    end

    local v2 = SduiUsageRecorder.isParamSamplingEnabled()
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in action_params, v3, v4 do
        if typeof(i) == "string" and v2 then
            SduiUsageRecorder.recordActionParam(v5, "v2", v1, i)
        end

        value = if not j then
            j
        else
            if not j.oneof_prop then
                j
            else
                if not j.oneof_prop.value then j else j.oneof_prop.value
        descriptor = value and value.descriptor

        if descriptor and descriptor.name == "ActionProp" then
            recordV2ActionPropDefinition(v5, value)
        end
    end
end

function recordV2ActionPropDefinition(a1, a2) -- Line: 95; upvalues: recordV2ActionConfig (val)
    local kind_2, kind_3, v1, value_3
    local kind = a2 and a2.kind
    local value = kind and kind.value

    if not value then
        return
    end

    if kind.type ~= "conditional" then
        local value_5

        if typeof(value) == "table" then
            local kind_4 = value.kind
            value_5 = if typeof(kind_4) ~= "table" or typeof(kind_4.value) ~= "table" then
                if typeof(value.action_type) ~= "string" then nil else value
            else
                kind_4.value
        else
            value_5 = nil
        end

        if value_5 then
            recordV2ActionConfig(a1, value_5)
        end

        return
    end

    local options = value.options

    if typeof(options) ~= "table" then
        return
    end

    local v2 = nil
    local v3 = nil

    for i, j in options, v2, v3 do
        kind_2 = j and j.kind and j.kind.value

        if typeof(kind_2) == "table" then
            kind_3 = kind_2.kind
            value_3 = if typeof(kind_3) ~= "table" or typeof(kind_3.value) ~= "table" then
                if typeof(kind_2.action_type) ~= "string" then nil else kind_2
            else
                kind_3.value
        else
            value_3 = nil
        end

        if value_3 then
            recordV2ActionConfig(v1, value_3)
        end
    end
end

return function(a1, a2)
    -- Line: 123
    -- upvalues: SduiUsageRecorder (val), SduiCoreSystem (val), recordV2ActionPropDefinition (ref)
    -- types: a1: string
    local descriptor, value

    if not a2 then
        return
    end

    local v1 = SduiUsageRecorder.isTypeSamplingEnabled()
    local v2 = SduiUsageRecorder.isParamSamplingEnabled()

    if not v1 and not v2 then
        return
    end

    local kind = a2.kind and a2.kind.value

    if not kind then
        return
    end

    local shared = kind.shared and kind.shared.component_type

    if not shared then
        return
    end

    local v3 = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper).mapUiComponentTypeToLua(shared)

    if not v3 then
        return
    end

    if v1 then
        SduiUsageRecorder.recordComponentType(a1, "v2", v3)
    end

    local props = kind.props

    if not props then
        return
    end

    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in props, v4, v5 do
        if typeof(i) == "string" then
            if v2 then
                SduiUsageRecorder.recordProp(v6, "v2", v3, i)
            end

            value = if not j then
                j
            else
                if not j.oneof_prop then
                    j
                else
                    if not j.oneof_prop.value then j else j.oneof_prop.value
            descriptor = value and value.descriptor

            if descriptor and descriptor.name == "ActionProp" then
                recordV2ActionPropDefinition(v6, value)
            end
        end
    end
end