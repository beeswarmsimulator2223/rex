-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProof.SocialProof.Rodux.installReducer
-- Decompile time: 0.65 ms

local SocialProof = script:FindFirstAncestor("SocialProof")
local Parent = SocialProof.Parent
local Rodux = require(Parent.Rodux)
local myRoduxNetworking = require(SocialProof.Networking.myRoduxNetworking)
local ConnectionsByEntityId = require(SocialProof.Rodux.ConnectionsByEntityId)

return function() -- Line: 8; upvalues: Rodux (val), myRoduxNetworking (val), ConnectionsByEntityId (val)
    return Rodux.combineReducers({
        NetworkStatus = myRoduxNetworking.installReducer(),
        ConnectionsByEntityId = ConnectionsByEntityId,
    })
end