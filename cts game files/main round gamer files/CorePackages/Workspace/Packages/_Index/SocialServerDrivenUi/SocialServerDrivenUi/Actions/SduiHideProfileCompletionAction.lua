-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Actions.SduiHideProfileCompletionAction
-- Decompile time: 3.15 ms

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local createProfileCompletionPromptsConfig = require(Parent.ProfilePlatformCommon).Utils.createProfileCompletionPromptsConfig
local ServerTriggeredModals = require(Parent.ServerTriggeredModals)
local fetchPrompts = ServerTriggeredModals.fetchPrompts
local reportPromptImpression = ServerTriggeredModals.reportPromptImpression
local SetCurrentToastMessage = (require(Parent.ToastRodux)).Actions.SetCurrentToastMessage

return function(a1, a2, a3, a4)
    -- Line: 21
    -- upvalues: SduiErrorType (val), SduiActionType (val), reportPromptImpression (val), fetchPrompts (val)
    -- upvalues: createProfileCompletionPromptsConfig (val), SetCurrentToastMessage (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.HideProfileCompletion},
            a3.appPage
        )
        return
    end

    local promptType = actionParams.promptType

    if promptType == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParam: promptType",
                propName = "promptType",
                name = SduiActionType.HideProfileCompletion,
            },
            a3.appPage
        )
        return
    end

    ;((reportPromptImpression(promptType, actionParams.promptId)):andThen(function()
        -- Line: 49
        -- upvalues: fetchPrompts (upval), createProfileCompletionPromptsConfig (upval)
        fetchPrompts(createProfileCompletionPromptsConfig(), true)
    end)):catch(function() -- Line: 52; upvalues: a3 (val), SetCurrentToastMessage (upval)
        a3.dependencies.dispatch(
            SetCurrentToastMessage({toastMessage = "Feature.Toast.NetworkingError.SomethingIsWrong"})
        )
    end)
end