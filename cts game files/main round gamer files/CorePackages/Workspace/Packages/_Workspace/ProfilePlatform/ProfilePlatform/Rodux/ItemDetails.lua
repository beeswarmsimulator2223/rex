-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Rodux.ItemDetails
-- Decompile time: 2.35 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Rodux = require(Parent.Rodux)
local Cryo = require(Parent.Cryo)
local NetworkingCurrentlyWearing = require(ProfilePlatform.Networking.NetworkingCurrentlyWearing)
local AssetInfo = require(ProfilePlatform.Common.AssetInfo)
local createReducer = Rodux.createReducer
local v1 = {}

v1[NetworkingCurrentlyWearing.GetItemDetails.Succeeded.name] = function(a1, a2)
    -- Line: 23
    -- upvalues: AssetInfo (val), Cryo (val)
    local v1
    local v2 = {}

    for i, j in a2.responseBody.data do
        v1 = AssetInfo.fromAsset(j)
        v2[v1.id] = v1
    end

    return Cryo.Dictionary.join(a1, v2)
end

return createReducer(
    {},
    v1
)