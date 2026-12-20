-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Actions.SduiSetPageScopeFieldAction
-- Decompile time: 4.42 ms

local Parent = (script:FindFirstAncestor("SduiSharedContent")).Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local getSduiClientPageScope = SduiCoreSystem.getSduiClientPageScope
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiActionParams = SduiCoreSystem.SduiActionParams
local getStringParam = SduiActionParams.getStringParam
local getBooleanParam = SduiActionParams.getBooleanParam

return function(a1, a2, a3, a4)
    -- Line: 33
    -- upvalues: SduiErrorType (val), SduiActionType (val), getStringParam (val), getSduiClientPageScope (val)
    -- upvalues: getBooleanParam (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.SetPageScopeField},
            a3.appPage
        )
        return
    end

    local v1 = getStringParam(actionParams, "fieldName")

    if v1 ~= nil and v1 ~= "" then
        local v2 = getStringParam(actionParams, "value")

        if v2 == nil and actionParams.value ~= nil then
            a3.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    message = "actionParam value must be a string",
                    propName = "value",
                    name = SduiActionType.SetPageScopeField,
                },
                a3.appPage
            )
            return
        end

        local configKey = a3.configKey

        if configKey == nil then
            a3.dependencies.logger.reportError(
                SduiErrorType.FailedToExecuteAction,
                {
                    message = "Missing sduiContext.configKey; no client page scope to write to",
                    name = SduiActionType.SetPageScopeField,
                },
                a3.appPage
            )
            return
        end

        local v3 = getSduiClientPageScope(configKey)

        if not getBooleanParam(actionParams, "setIfUnset", false) then
            v3.set(v1, v2)
            return
        end

        local v4 = v3.get(v1)

        if v4 == nil or v4 == "" then
            v3.set(v1, v2)
        end

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            message = "Missing actionParam: fieldName",
            propName = "fieldName",
            name = SduiActionType.SetPageScopeField,
        },
        a3.appPage
    )
end