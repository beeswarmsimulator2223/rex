-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VerifiedParentalConsentDialog.VerifiedParentalConsentDialog.Features.VPCModalPrompt.VPCModalPrompt
-- Decompile time: 2.08 ms

local VerifiedParentalConsentDialog = script:FindFirstAncestor("VerifiedParentalConsentDialog")
local Parent = VerifiedParentalConsentDialog.Parent
local React = require(Parent.React)
local Images = require(Parent.UIBlox).App.ImageSet.Images
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AlertPrompt = require(VerifiedParentalConsentDialog.Components.AlertPrompt)

require(VerifiedParentalConsentDialog.VPCModalType)

return function(a1)
    -- Line: 22
    -- upvalues: useLocalization (val), React (val), AlertPrompt (val), Images (val)
    -- types: a1: table
    local v1 = {
        EnablePurchase = {
            if not a1.isActionable then
                "Common.VerifiedParentalConsent.Description.SpendingRestrictionWithoutSettings"
            else
                "Common.VerifiedParentalConsent.Description.SpendingRestrictionWithSettings",
        },
    }
    local v2 = useLocalization({title = "Common.VerifiedParentalConsent.Label.AskParent", message = v1[a1.modalType]})

    return React.createElement(
        AlertPrompt,
        {
            title = v2.title,
            titleIcon = Images["icons/graphic/lock_xxlarge"],
            bodyText = v2.message,
            onDismiss = a1.onDismiss,
            isActionable = a1.isActionable,
            screenSize = a1.screenSize,
            onAction = a1.onAction,
        }
    )
end