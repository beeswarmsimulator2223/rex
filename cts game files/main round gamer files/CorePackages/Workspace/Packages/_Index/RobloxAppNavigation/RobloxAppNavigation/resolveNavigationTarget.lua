-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppNavigation.RobloxAppNavigation.resolveNavigationTarget
-- Decompile time: 0.60 ms

local resolveNavigationTarget

function resolveNavigationTarget(a1) -- Line: 9; upvalues: resolveNavigationTarget (val)
    if type(a1) ~= "table" then
        return nil
    end

    if type(a1.action) == "table" and a1.action.routeName then
        return a1.action.routeName
    end

    if a1.routeName then
        return a1.routeName
    end

    if type(a1.actions) == "table" and a1.index then
        return resolveNavigationTarget(a1.actions[a1.index])
    end

    return nil
end

return resolveNavigationTarget