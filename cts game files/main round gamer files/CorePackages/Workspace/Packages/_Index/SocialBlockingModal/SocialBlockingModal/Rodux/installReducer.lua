-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialBlockingModal.SocialBlockingModal.Rodux.installReducer
-- Decompile time: 0.65 ms

local SocialBlockingModal = script:FindFirstAncestor("SocialBlockingModal")
local Parent = SocialBlockingModal.Parent
local Rodux = require(Parent.Rodux)
local myRoduxNetworking = require(SocialBlockingModal.Networking.myRoduxNetworking)

return function() -- Line: 8; upvalues: Rodux (val), myRoduxNetworking (val)
    return Rodux.combineReducers({NetworkStatus = myRoduxNetworking.installReducer()})
end