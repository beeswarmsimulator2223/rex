-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.installReducer
-- Decompile time: 0.46 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local Rodux = dependencies.Rodux
local RoduxNetworking = dependencies.RoduxNetworking

return function() -- Line: 7; upvalues: Rodux (val), RoduxNetworking (val)
    return Rodux.combineReducers({
        Friends = require(script.Friends)(),
        NetworkStatus = RoduxNetworking.installReducer(),
    })
end