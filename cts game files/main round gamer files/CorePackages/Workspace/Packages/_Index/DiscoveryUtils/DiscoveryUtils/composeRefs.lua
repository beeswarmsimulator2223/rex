-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.composeRefs
-- Decompile time: 0.61 ms

return function(...) -- Line: 4
    local u0 = {}
    u0[1] = ...

    return function(a1) -- Line: 6; upvalues: u0 (val)
        for i, j in u0 do
            if type(j) == "function" then
                j(a1)
            elseif type(j) == "table" then
                j.current = a1
            end
        end
    end
end