-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.OdpVerification.ExternalBrowser
-- Decompile time: 0.46 ms

local LinkingService = game:GetService("LinkingService")
return {
    open = function(a1) -- Line: 16; upvalues: LinkingService (val); types: a1: string
        LinkingService:OpenUrl(a1)
    end,
}