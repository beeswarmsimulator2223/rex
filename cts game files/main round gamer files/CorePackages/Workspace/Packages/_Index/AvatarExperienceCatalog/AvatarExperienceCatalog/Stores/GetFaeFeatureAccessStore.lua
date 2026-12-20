-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Stores.GetFaeFeatureAccessStore
-- Decompile time: 0.74 ms

local createFaeFeatureAccessStore = require(script.createFaeFeatureAccessStore)
local useFaeFeatureAccess = require(script.useFaeFeatureAccess)
local u9 = createFaeFeatureAccessStore()

return {
    getFaeFeatureAccessStore = function() -- Line: 11; upvalues: u9 (val)
        return u9
    end,
    useFaeFeatureAccess = function() -- Line: 14; upvalues: useFaeFeatureAccess (val), u9 (val)
        return useFaeFeatureAccess(u9)
    end,
}