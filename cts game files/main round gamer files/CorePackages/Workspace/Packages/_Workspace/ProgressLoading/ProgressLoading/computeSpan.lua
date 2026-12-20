-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.computeSpan
-- Decompile time: 0.66 ms

return function(a1, a2, a3, a4, a5) -- Line: 1; types: a1: number, a2: number, a3: number, a4: number?, a5: number?
    local v1 = a1 - a3 * a2 * 2

    if a4 then
        v1 = math.min(v1, a4 * a2)
    end

    return (math.max(v1, a5 or 0))
end