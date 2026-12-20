-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCarousel.FriendsCarousel.installReducer.installReducer
-- Decompile time: 0.51 ms

local FriendsCarousel = script:FindFirstAncestor("FriendsCarousel")
local dependencies = require(FriendsCarousel.dependencies)
local Rodux = dependencies.Rodux
local RoduxNetworking = dependencies.RoduxNetworking
local Friends = require(script.Parent.Friends)

return function() -- Line: 9; upvalues: Rodux (val), Friends (val), RoduxNetworking (val)
    return Rodux.combineReducers({Friends = Friends, NetworkStatus = RoduxNetworking.installReducer()})
end