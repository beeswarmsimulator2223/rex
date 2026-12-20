-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Actions.SduiNavigateAction
-- Decompile time: 4.95 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local AppPage = (require(Parent.RobloxAppEnums)).AppPage
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local getStringParam = SduiCoreSystem.SduiActionParams.getStringParam

return function(a1, a2, a3, a4)
    -- Line: 21
    -- upvalues: SduiErrorType (val), SduiActionType (val), getStringParam (val), AppPage (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.Navigate},
            a3.appPage
        )
        return
    end

    local v1 = getStringParam(actionParams, "destination")

    if v1 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParam: destination",
                propName = "destination",
                name = SduiActionType.Navigate,
            },
            a3.appPage
        )
        return
    end

    local v2 = AppPage[v1]

    if v2 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "destination",
                name = SduiActionType.Navigate,
                message = ("Unknown destination: %*"):format(v1),
            },
            a3.appPage
        )
        return
    end

    a3.dependencies.getNavigation().navigate(v2)
end