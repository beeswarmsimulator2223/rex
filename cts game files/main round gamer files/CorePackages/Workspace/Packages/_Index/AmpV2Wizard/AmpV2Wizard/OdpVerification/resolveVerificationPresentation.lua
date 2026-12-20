-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.OdpVerification.resolveVerificationPresentation
-- Decompile time: 0.58 ms

local u0 = {Native = "Native", InAppWebView = "InAppWebView", ExternalLink = "ExternalLink"}
return {
    VerificationPresentation = u0,
    resolveVerificationPresentation = function(a1, a2) -- Line: 22; upvalues: u0 (val); types: a1: boolean, a2: boolean
        if a1 then
            return u0.Native
        end

        if a2 then
            return u0.InAppWebView
        end

        return u0.ExternalLink
    end,
}