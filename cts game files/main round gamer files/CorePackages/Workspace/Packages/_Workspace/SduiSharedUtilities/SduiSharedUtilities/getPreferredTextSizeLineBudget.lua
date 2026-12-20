-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.getPreferredTextSizeLineBudget
-- Decompile time: 0.31 ms

return function(a1, a2) -- Line: 13; types: a1: number, a2: number?
    return a1 * math.max(a2 or 0, 0)
end