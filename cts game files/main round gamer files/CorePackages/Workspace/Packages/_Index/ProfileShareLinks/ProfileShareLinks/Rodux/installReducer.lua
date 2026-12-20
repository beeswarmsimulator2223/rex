-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileShareLinks.ProfileShareLinks.Rodux.installReducer
-- Decompile time: 0.51 ms

local ProfileShareLinks = script:FindFirstAncestor("ProfileShareLinks")
local Parent = ProfileShareLinks.Parent
local Rodux = require(Parent.Rodux)
local configuredRoduxNetworking = require(ProfileShareLinks.Networking.configuredRoduxNetworking)
local ProfileShareLinksReducer = require(script.Parent.ProfileShareLinksReducer)

return function() -- Line: 8; upvalues: Rodux (val), ProfileShareLinksReducer (val), configuredRoduxNetworking (val)
    return Rodux.combineReducers({
        ProfileShareLinks = ProfileShareLinksReducer,
        NetworkingStatus = configuredRoduxNetworking.installReducer(),
    })
end