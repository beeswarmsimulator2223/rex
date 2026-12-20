-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppHooks.RobloxAppHooks.useStatusBarHeight
-- Decompile time: 1.70 ms

local Parent = (script:FindFirstAncestor("RobloxAppHooks")).Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function() -- Line: 8; upvalues: useSelector (val)
    return useSelector(function(a1) -- Line: 9
        if not a1.TopBar then
            return 0
        end

        if a1.TopBar.statusBarHeight then
            return a1.TopBar.statusBarHeight
        end

        return 0
    end)
end