-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Flags.GetFFlagDisableVerifyPhoneViewOnSuccess
-- Decompile time: 0.36 ms

game:DefineFastFlag("DisableVerifyPhoneViewOnSuccess", false)
return function() -- Line: 3
    return game:GetFastFlag("DisableVerifyPhoneViewOnSuccess")
end