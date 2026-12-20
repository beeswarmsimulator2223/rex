-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Provider.validateBeduiData
-- Decompile time: 2.21 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local t = require(Parent.t)
local BeduiDataTypeInterface = (require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)).BeduiDataTypeInterface

local function validateInterface(a1, a2) -- Line: 15; upvalues: t (val); types: a2: table
    return t.interface(a2)(a1)
end

local function validateStepId(a1) -- Line: 24
    local v1 = false
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1.nodes, v3, v4 do
        if j.stepId == a1.rootStepId then
            if v1 then
                return false, "Bedui data contains multiple steps with the same rootStepId"
            end

            v1 = true
        end

        if table.find(v2, j.stepId) then
            return false, "Bedui data contains duplicate stepId: " .. tostring(j.stepId)
        end

        table.insert(v2, j.stepId)
    end

    if v1 then
        return true, nil
    end

    return false, "Bedui data does not contain a step with the rootStepId"
end

return function(a1)
    -- Line: 51
    -- upvalues: BeduiDataTypeInterface (val), t (val), validateStepId (val)
    -- types: a1: table?
    if a1 == nil then
        return false, "Bedui data is nil"
    end

    if not t.interface(BeduiDataTypeInterface)(a1) then
        return false, "Bedui data does not conform to the expected structure"
    end

    return validateStepId(a1)
end