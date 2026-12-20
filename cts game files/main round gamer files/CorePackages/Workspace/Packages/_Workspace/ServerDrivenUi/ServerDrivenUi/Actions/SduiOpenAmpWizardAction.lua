-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenAmpWizardAction
-- Decompile time: 4.71 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local OpenAmpWizardContainer = (require(Parent.AmpUpsell)).OpenAmpWizardContainer
local onAmpWizardCompletion = require(ServerDrivenUi.Actions.onAmpWizardCompletion)
local FFlagLuaAppDismissUnlockUpsell = require(Parent.SharedFlags).FFlagLuaAppDismissUnlockUpsell
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType

local function noopCompletion(a1, a2) -- Line: 15
end

return function(a1, a2, a3, a4)
    -- Line: 30
    -- upvalues: SduiErrorType (val), SduiActionType (val), FFlagLuaAppDismissUnlockUpsell (val)
    -- upvalues: onAmpWizardCompletion (val), noopCompletion (val), OpenAmpWizardContainer (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenAmpWizard},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local featureName = actionParams.featureName

    if featureName == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParam: featureName",
                propName = "featureName",
                name = SduiActionType.OpenAmpWizard,
            },
            a3.appPage
        )
        return
    end

    a3.dependencies.dispatch(OpenAmpWizardContainer(featureName, if not FFlagLuaAppDismissUnlockUpsell then noopCompletion else onAmpWizardCompletion, nil, actionParams.entryPointEventCtx, nil, actionParams.nameSpace, actionParams.skipFacialAgeEstimationWebLinkModal))
end