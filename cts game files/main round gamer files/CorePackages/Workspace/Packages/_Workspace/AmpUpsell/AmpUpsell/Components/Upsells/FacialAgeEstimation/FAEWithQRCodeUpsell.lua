-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.FacialAgeEstimation.FAEWithQRCodeUpsell
-- Decompile time: 1.80 ms

local Parent = script:FindFirstAncestor("AmpUpsell").Parent
local React = require(Parent.React)
local QRDeepLinkDialog = require(Parent.IdentityVerification).QRDeepLinkDialog
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local authButtonClick = (require(Parent.AuthAnalytics)).Events.authButtonClick

return function(a1)
    -- Line: 19
    -- upvalues: useLocalization (val), React (val), authButtonClick (val), QRDeepLinkDialog (val)
    -- types: a1: table
    local appsFlyerLink = a1.appsFlyerLink
    local onCancel = a1.onCancel
    local sessionId = a1.sessionId
    local entryPointEventCtx = a1.entryPointEventCtx
    local v1 = useLocalization({
        title = "Amp.FAEUpsell.Modal.QRCode.Title",
        description = "Amp.FAEUpsell.Modal.QRCode.Description",
        footer = "Amp.FAEUpsell.Modal.QRCode.Footer",
    })

    return React.createElement(
        QRDeepLinkDialog,
        {
            deeplink = appsFlyerLink,
            title = v1.title,
            description = v1.description,
            footer = v1.footer,
            onClose = React.useCallback(
                function()
                    -- Line: 31
                    -- upvalues: authButtonClick (upval), entryPointEventCtx (val), sessionId (val), onCancel (val)
                    authButtonClick(entryPointEventCtx, "closeFaeQR", sessionId)
                    onCancel()
                end,
                {onCancel, sessionId, entryPointEventCtx}
            ),
        }
    )
end