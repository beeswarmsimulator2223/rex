-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.debugLog
-- Decompile time: 0.60 ms

local u5 = game:DefineFastFlag("PPDebugLogging", false)
return function(a1) -- Line: 3; upvalues: u5 (val)
    if u5 and a1 then
        print("[PurchasePrompt]" .. a1())
    end
end