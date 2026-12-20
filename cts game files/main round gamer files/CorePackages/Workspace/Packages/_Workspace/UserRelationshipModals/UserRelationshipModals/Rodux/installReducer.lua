-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserRelationshipModals.UserRelationshipModals.Rodux.installReducer
-- Decompile time: 1.76 ms

local UserRelationshipModals = script:FindFirstAncestor("UserRelationshipModals")
local Parent = UserRelationshipModals.Parent
local Rodux = require(Parent.Rodux)
local myRoduxNetworking = require(UserRelationshipModals.Networking.myRoduxNetworking)

return function() -- Line: 7; upvalues: Rodux (val), myRoduxNetworking (val)
    return Rodux.combineReducers({NetworkStatus = myRoduxNetworking.installReducer()})
end