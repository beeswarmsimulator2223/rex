-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Hooks.useAppShortcutBarHeight
-- Decompile time: 0.55 ms

local Parent = (script:FindFirstAncestor("AppShortcutBar")).Parent
local useTokens = require(Parent.Foundation).Hooks.useTokens

return function() -- Line: 5; upvalues: useTokens (val)
    return useTokens().Size.Size_1200
end