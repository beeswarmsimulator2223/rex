-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Flags.GetFFlagEnableARFlowSession
-- Decompile time: 0.32 ms

game:DefineFastFlag("EnableARFlowSession", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableARFlowSession")
end