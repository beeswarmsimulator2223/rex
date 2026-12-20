-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.FocusNavigation.composeRefs
-- Decompile time: 0.62 ms

return function(...) -- Line: 3
    local u0 = {}
    u0[1] = ...

    return function(a1) -- Line: 5; upvalues: u0 (val)
        for i, j in u0 do
            if type(j) == "function" then
                j(a1)
            elseif j ~= nil then
                j.current = a1
            end
        end
    end
end