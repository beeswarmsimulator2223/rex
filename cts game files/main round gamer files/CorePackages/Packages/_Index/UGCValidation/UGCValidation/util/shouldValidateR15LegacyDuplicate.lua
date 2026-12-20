-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.shouldValidateR15LegacyDuplicate
-- Decompile time: 0.92 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

return function(a1) -- Line: 10; upvalues: Constants (val)
    if a1 and a1.consumerConfig and a1.consumerConfig.enforceR15FolderStructure then
        local uploadEnum = a1.uploadEnum

        if uploadEnum.bundleType == Enum.BundleType.BodyParts then
            return true
        end

        local assetType = uploadEnum.assetType
        local v1 = false

        if assetType ~= nil then
            v1 = Constants.AssetUploadsWithFolderStructure[assetType] == true
        end

        return v1
    end

    return false
end