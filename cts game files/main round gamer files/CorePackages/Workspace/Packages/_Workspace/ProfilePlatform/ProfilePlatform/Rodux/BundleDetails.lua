-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Rodux.BundleDetails
-- Decompile time: 2.86 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Rodux = require(Parent.Rodux)
local Cryo = require(Parent.Cryo)
local NetworkingCatalog = require(ProfilePlatform.Networking.NetworkingCatalog)
local AssetInfo = require(ProfilePlatform.Common.AssetInfo)
local Enums = require(ProfilePlatform.Common.Enums)
local createReducer = Rodux.createReducer
local v1 = {}

v1[NetworkingCatalog.GetItemAndBundleDetails.Succeeded.name] = function(a1, a2)
    -- Line: 23
    -- upvalues: Enums (val), AssetInfo (val), Cryo (val)
    local v1
    local v2 = {}

    for i, j in a2.responseBody.data do
        if j.itemType == Enums.ItemTypes.Bundle then
            v1 = AssetInfo.fromAsset(j)
            v2[v1.id] = v1
        end
    end

    return Cryo.Dictionary.union(a1, v2)
end

return createReducer(
    {},
    v1
)