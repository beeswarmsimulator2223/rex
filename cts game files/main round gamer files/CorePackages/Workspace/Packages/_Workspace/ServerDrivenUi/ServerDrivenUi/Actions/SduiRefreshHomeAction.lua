-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiRefreshHomeAction
-- Decompile time: 4.82 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local refreshHomePage = require(Parent.Home).refreshHomePage
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

local function reportInvalidActionParams(a1, a2, a3)
    -- Line: 13
    -- upvalues: SduiErrorType (val), SduiActionType (val)
    -- types: a2: string, a3: string?
    a1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {name = SduiActionType.RefreshHome, message = a2, propName = a3},
        a1.appPage
    )
end

return function(a1, a2, a3) -- Line: 21; upvalues: SduiErrorType (val), SduiActionType (val), refreshHomePage (val)
    local actionParams = a1 and a1.actionParams or nil
    local requestIntent = if not actionParams then nil else actionParams.requestIntent

    if requestIntent ~= nil then
        if typeof(requestIntent) ~= "string" or requestIntent == "" then
            a3.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    propName = "requestIntent",
                    name = SduiActionType.RefreshHome,
                    message = ("Invalid requestIntent: %*"):format((tostring(requestIntent))),
                },
                a3.appPage
            )

            requestIntent = nil
        end
    end

    return refreshHomePage(requestIntent)
end