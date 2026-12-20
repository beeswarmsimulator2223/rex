-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Actions.SduiOpenAddConnectionsPageAction
-- Decompile time: 0.51 ms

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage

require(Parent.SduiCoreSystem)

return function(a1, a2, a3, a4) -- Line: 10; upvalues: AppPage (val); types: a4: userdata?
    a3.dependencies.getNavigation().navigate(AppPage.CoHubAddConnections)
end