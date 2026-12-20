-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Hooks.usePageSize
-- Decompile time: 0.60 ms

local Parent = (script:FindFirstAncestor("SocialTabsPage")).Parent
local useIsWideMode = require(Parent.SocialCommon).Hooks.useIsWideMode

return function() -- Line: 10; upvalues: useIsWideMode (val)
    if useIsWideMode() then
        return 50
    end

    return 25
end