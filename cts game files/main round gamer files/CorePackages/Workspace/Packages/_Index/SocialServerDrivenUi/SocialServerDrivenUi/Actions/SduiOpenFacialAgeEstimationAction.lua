-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Actions.SduiOpenFacialAgeEstimationAction
-- Decompile time: 2.15 ms

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SocialUpsell = require(Parent.SocialUpsell)
local startFacialAgeEstimation = SocialUpsell.Thunks.startFacialAgeEstimation
local SocialUpsellType = SocialUpsell.Enums.SocialUpsellType
local UpsellEntrySurfaceType = SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType

return function(a1, a2, a3, a4)
    -- Line: 19
    -- upvalues: SduiErrorType (val), SduiActionType (val), AppPage (val), SocialUpsellType (val)
    -- upvalues: UpsellEntrySurfaceType (val), startFacialAgeEstimation (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenFacialAgeEstimation},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local source = actionParams.source

    if source == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParam: source",
                propName = "source",
                name = SduiActionType.OpenFacialAgeEstimation,
            },
            a3.appPage
        )
    end

    a3.dependencies.dispatch(startFacialAgeEstimation(if source ~= AppPage.ProfilePlatform then SocialUpsellType.FacialAgeEstimation .. UpsellEntrySurfaceType.Unknown else SocialUpsellType.FacialAgeEstimation .. UpsellEntrySurfaceType.ProfileCompletion, nil, nil, source, false))
end