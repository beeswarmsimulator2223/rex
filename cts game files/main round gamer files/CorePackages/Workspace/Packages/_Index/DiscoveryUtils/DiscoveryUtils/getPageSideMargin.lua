-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.getPageSideMargin
-- Decompile time: 0.24 ms

return function(a1) -- Line: 1
    if a1 > 600 then
        return 48
    end

    if a1 > 320 then
        return 24
    end

    return 12
end