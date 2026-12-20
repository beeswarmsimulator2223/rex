-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.installReducer.installReducer
-- Decompile time: 0.50 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local Rodux = require(Parent.Rodux)
local ProfileRoduxNetworking = require(EditProfile.Networking.ProfileRoduxNetworking)

return function() -- Line: 6; upvalues: Rodux (val), ProfileRoduxNetworking (val)
    return Rodux.combineReducers({NetworkStatus = ProfileRoduxNetworking.installReducer()})
end