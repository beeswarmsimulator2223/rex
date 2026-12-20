-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.getElapsedTimeMs
-- Decompile time: 0.52 ms

return function(a1) -- Line: 4; types: a1: number
    local v1 = (os.clock() - a1) * 1000

    if v1 <= 0 then
        return 0
    end

    return math.round(v1 * 100) / 100
end