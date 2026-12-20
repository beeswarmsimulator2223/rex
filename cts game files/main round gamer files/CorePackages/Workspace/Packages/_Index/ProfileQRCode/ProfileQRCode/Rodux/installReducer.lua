-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Rodux.installReducer
-- Decompile time: 0.72 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local Rodux = require(Parent.Rodux)
local configuredRoduxNetworking = require(ProfileQRCode.Networking.configuredRoduxNetworking)
local ShareUrlReducer = require(script.Parent.ShareUrlReducer)

return function() -- Line: 13; upvalues: Rodux (val), configuredRoduxNetworking (val), ShareUrlReducer (val)
    return Rodux.combineReducers({NetworkStatus = configuredRoduxNetworking.installReducer(), ShareUrl = ShareUrlReducer})
end