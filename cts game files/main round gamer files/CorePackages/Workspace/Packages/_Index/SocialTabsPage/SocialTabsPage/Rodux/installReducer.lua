-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Rodux.installReducer
-- Decompile time: 1.17 ms

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local Rodux = require(Parent.Rodux)
local myRoduxNetworking = require(SocialTabsPage.Networking.myRoduxNetworking)

return function() -- Line: 7; upvalues: Rodux (val), myRoduxNetworking (val)
    return Rodux.combineReducers({NetworkStatus = myRoduxNetworking.installReducer()})
end