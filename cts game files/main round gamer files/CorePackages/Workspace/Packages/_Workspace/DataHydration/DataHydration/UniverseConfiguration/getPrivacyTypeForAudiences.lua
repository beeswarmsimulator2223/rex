-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseConfiguration.getPrivacyTypeForAudiences
-- Decompile time: 1.32 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Audience = require(DataHydration.UniverseActivation.UniverseActivationStoreTypes).Audience
local PrivacyType = require(script.Parent.UniverseConfigurationStoreTypes).PrivacyType
local u16 = {}
local v1 = {audience = Audience.Public, privacyType = PrivacyType.Public}
local v2 = {audience = Audience.Friends, privacyType = PrivacyType.FriendsOnly}
u16[1] = v1
u16[2] = v2

return function(a1) -- Line: 20; upvalues: u16 (val), PrivacyType (val); types: a1: table
    for i, j in u16 do
        if table.find(a1, j.audience) then
            return j.privacyType
        end
    end

    return PrivacyType.Private
end