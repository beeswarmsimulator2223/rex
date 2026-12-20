-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.installReducer.installReducer
-- Decompile time: 0.79 ms

local EditProfileBackground = script:FindFirstAncestor("EditProfileBackground")
local Parent = EditProfileBackground.Parent
local Rodux = require(Parent.Rodux)
local ProfileRoduxNetworking = require(EditProfileBackground.Networking.ProfileRoduxNetworking)

return function() -- Line: 6; upvalues: Rodux (val), ProfileRoduxNetworking (val)
    return Rodux.combineReducers({NetworkStatus = ProfileRoduxNetworking.installReducer()})
end