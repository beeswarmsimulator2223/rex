-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.onAmpWizardCompletion
-- Decompile time: 1.80 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local AmpUpsell = require(Parent.AmpUpsell)
local AccessResponseEnum = AmpUpsell.AmpEnums.AccessResponseEnum
local ActionStatusEnum = AmpUpsell.AmpEnums.ActionStatusEnum
local ActionTypeEnum = AmpUpsell.AmpEnums.ActionTypeEnum
local AgeCheckUpsellDismissedData = (require(Parent.GameDetail)).AgeCheckUpsellDismissedData

return function(a1, a2)
    -- Line: 17
    -- upvalues: AccessResponseEnum (val), ActionTypeEnum (val), ActionStatusEnum (val)
    -- upvalues: AgeCheckUpsellDismissedData (val)
    if a1 == AccessResponseEnum.Granted
        and a2
        and a2[ActionTypeEnum.AgeEstimation] == ActionStatusEnum.Success then
        AgeCheckUpsellDismissedData.setAgeCheckUpsellDismissed()
    end
end