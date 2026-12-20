-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppPageShell.AppPageShell.computeStickyOffset
-- Decompile time: 0.63 ms

return function(a1, a2, a3) -- Line: 12; types: a1: number, a2: number, a3: number?
    local v1 = math.min(math.floor(a1 - a2), 0)

    if a3 ~= nil and a3 > 0 and a3 < a2 then
        return (math.max(v1, a3 - a2))
    end

    return v1
end