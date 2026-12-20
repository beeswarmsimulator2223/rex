-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.getSearchViewportSize
-- Decompile time: 0.93 ms

local Parent = script:FindFirstAncestor("DiscoveryUtils").Parent
return function() -- Line: 7; upvalues: Parent (val)
    local v1 = require(Parent.Display).GetDisplayStore(false)
    local v2 = v1.getViewportSize(false)

    if not (v2.X <= 1) and not (v2.Y <= 1) then
        local v3 = v1.getPlatformScale(false)

        if v3 and v3 > 0 then
            v2 = v2 / v3
        end

        return v2
    end

    return nil
end