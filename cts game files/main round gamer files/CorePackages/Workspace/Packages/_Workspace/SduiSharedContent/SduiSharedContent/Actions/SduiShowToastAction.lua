-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Actions.SduiShowToastAction
-- Decompile time: 4.92 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local ToastRodux = require(Parent.ToastRodux)
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local ToastType = ToastRodux.Enums.ToastType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry
local SduiActionParams = SduiCoreSystem.SduiActionParams
local getStringParam = SduiActionParams.getStringParam
local getBooleanParam = SduiActionParams.getBooleanParam
local SduiDismissPromptAction = require(SduiSharedContent.Actions.SduiDismissPromptAction)
local FFlagSduiDismissPromptAction = require(Parent.SharedFlags).FFlagSduiDismissPromptAction
local FFlagLuaAppSduiMovePromptsActions = (require(Parent.SharedFlags)).FFlagLuaAppSduiMovePromptsActions

return function(a1, a2, a3, a4)
    -- Line: 27
    -- upvalues: SduiErrorType (val), SduiActionType (val), getStringParam (val), ToastType (val)
    -- upvalues: SetCurrentToastMessage (val), FFlagSduiDismissPromptAction (val), getBooleanParam (val)
    -- upvalues: FFlagLuaAppSduiMovePromptsActions (val), getSduiActionHandlerRegistry (val)
    -- upvalues: SduiDismissPromptAction (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.ShowToast},
            a3.appPage
        )
        return
    end

    local v1 = getStringParam(actionParams, "toastMessage")

    if v1 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParam: toastMessage",
                propName = "toastMessage",
                name = SduiActionType.ShowToast,
            },
            a3.appPage
        )
        return
    end

    local v2 = getStringParam(actionParams, "toastType")
    a3.dependencies.dispatch(
        SetCurrentToastMessage({
            isLocalized = true,
            toastMessage = v1,
            toastType = if not v2 then
                ToastType.SuccessConfirmation
            else
                if not ToastType[v2] then ToastType.SuccessConfirmation else ToastType[v2],
        })
    )

    if FFlagSduiDismissPromptAction and getBooleanParam(actionParams, "dismissPrompt", false) then
        local v3 = {actionType = SduiActionType.DismissPrompt}
        local v4 = {promptType = actionParams.promptType, promptId = actionParams.promptId}
        v3.actionParams = v4

        if FFlagLuaAppSduiMovePromptsActions then
            v4 = getSduiActionHandlerRegistry().getActionHandlerConfig(SduiActionType.DismissPrompt)

            if v4 and v4.handler then
                v4.handler(v3, a2, a3)
                return
            end

            a3.dependencies.logger.reportError(
                SduiErrorType.FailedToExecuteAction,
                {
                    message = "DismissPrompt handler is not registered",
                    propName = "dismissPrompt",
                    name = SduiActionType.ShowToast,
                },
                a3.appPage
            )

            return
        end

        SduiDismissPromptAction(v3, a2, a3)
    end
end