-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppPageShell.AppPageShell.isEndReached
-- Decompile time: 0.54 ms

return function(a1, a2, a3, a4) -- Line: 2; types: a1: number, a2: number, a3: number, a4: number?
    if not (a3 <= 0) and not (a2 <= 0) then
        return a3 - (a1 + a2) <= (a4 or 0)
    end

    return false
end