-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Rodux.ShareUrlReducer
-- Decompile time: 0.58 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local Rodux = require(Parent.Rodux)
local createOrGetProfileShareUrl = require(ProfileQRCode.Networking.createOrGetProfileShareUrl)
local createReducer = Rodux.createReducer
local v1 = {}

v1[createOrGetProfileShareUrl.Succeeded.name] = function(a1, a2) -- Line: 16; types: a1: table, a2: table
    return a2.responseBody
end

return createReducer(
    {},
    v1
)