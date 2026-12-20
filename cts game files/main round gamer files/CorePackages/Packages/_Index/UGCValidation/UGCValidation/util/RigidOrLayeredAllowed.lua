-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.RigidOrLayeredAllowed
-- Decompile time: 1.18 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)
local getFStringUGCLCAllowedAssetTypeIds = require(Parent.flags.getFStringUGCLCAllowedAssetTypeIds)

return {
    isRigidAccessoryAllowed = function(a1) -- Line: 9; upvalues: Constants (val)
        local v1 = Constants.ASSET_TYPE_INFO[a1]

        if v1 == nil then
            return false
        end

        return v1.rigidAllowed == true
    end,
    isLayeredClothingAllowed = function(a1) -- Line: 18; upvalues: getFStringUGCLCAllowedAssetTypeIds (val)
        return table.find(string.split(getFStringUGCLCAllowedAssetTypeIds(), ","), (tostring(a1.Value)))
            ~= nil
    end,
}