-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FilePicker.createImageAttachmentAssetAsync
-- Decompile time: 1.25 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Promise = require(Parent.Promise)
local AssetUserAuth = require(Parent.DataHydration.AssetUserAuth)
local DataHydrationUtils = require(Parent.DataHydration).DataHydrationUtils

return function(a1, a2)
    -- Line: 11
    -- upvalues: DataHydrationUtils (val), Promise (val), AssetUserAuth (val)
    -- types: a1: buffer, a2: string
    local v1 = DataHydrationUtils.getLocalPlayerUserId()

    if v1 == nil then
        return Promise.reject("No local user")
    end

    return (AssetUserAuth.getAssetUserAuthStore()).createImageAsset(
        buffer.tostring(a1),
        a2,
        {
            displayName = "Build chat attachment",
            description = "Build chat image attachment",
            userId = tostring(v1),
        }
    )
end