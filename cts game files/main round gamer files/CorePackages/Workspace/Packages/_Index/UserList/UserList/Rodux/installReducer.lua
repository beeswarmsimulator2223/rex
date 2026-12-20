-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Rodux.installReducer
-- Decompile time: 0.41 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local Rodux = require(Parent.Rodux)
local myRoduxNetworking = require(UserList.Networking.myRoduxNetworking)

return function() -- Line: 7; upvalues: Rodux (val), myRoduxNetworking (val)
    return Rodux.combineReducers({NetworkStatus = myRoduxNetworking.installReducer()})
end