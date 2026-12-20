-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppStartup.AppStartup.navigateWithPlatformAccount
-- Decompile time: 0.55 ms

local Parent = (script:FindFirstAncestor("AppStartup")).Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage

return function(a1, a2) -- Line: 8; upvalues: AppPage (val); types: a1: boolean, a2: function
    if a1 then
        a2(AppPage.SingleSignOnContainer)
        return
    end

    a2(AppPage.Startup)
end