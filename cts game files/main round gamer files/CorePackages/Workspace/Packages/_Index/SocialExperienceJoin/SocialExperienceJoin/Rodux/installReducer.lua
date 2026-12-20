-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialExperienceJoin.SocialExperienceJoin.Rodux.installReducer
-- Decompile time: 1.00 ms

local SocialExperienceJoin = script:FindFirstAncestor("SocialExperienceJoin")
local Parent = SocialExperienceJoin.Parent
local Rodux = require(Parent.Rodux)
local myRoduxNetworking = require(SocialExperienceJoin.Networking.myRoduxNetworking)
local Games = require(SocialExperienceJoin.Rodux.Games)

return function() -- Line: 12; upvalues: Rodux (val), myRoduxNetworking (val), Games (val)
    return Rodux.combineReducers({
        NetworkStatus = myRoduxNetworking.installReducer(),
        Games = Games.installReducer(),
    })
end