-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.ConstantsInterface
-- Decompile time: 3.94 ms

local Parent = script.Parent
local Constants = require(Parent.Constants)
local ValidationRulesUtil = require(Parent.util.ValidationRulesUtil)
local flags = Parent.flags
local getEngineUGCValidateAssetTextureLimits = require(flags.getEngineUGCValidateAssetTextureLimits)

return {
    isBodyPart = function(a1) -- Line: 10; upvalues: Constants (val)
        return Constants.ASSET_TYPE_INFO[a1] and Constants.ASSET_TYPE_INFO[a1].isBodyPart
    end,
    isMakeupAsset = function(a1) -- Line: 14
        local v1 = true

        if a1 ~= Enum.AssetType.LipMakeup then
            v1 = true

            if a1 ~= Enum.AssetType.EyeMakeup then
                v1 = a1 == Enum.AssetType.FaceMakeup
            end
        end

        return v1
    end,
    getBodyPartAssets = function() -- Line: 20; upvalues: Constants (val)
        local v1 = {}

        for i, j in Constants.ASSET_TYPE_INFO do
            if j.isBodyPart then
                table.insert(v1, i)
            end
        end

        return v1
    end,
    getRigAttachmentToParent = function(a1, a2) -- Line: 31; upvalues: Constants (val); types: a2: string
        if not a1 then
            a1 = Constants.UGC_BODY_PART_NAMES_TO_ASSET_TYPE[a2]
        end

        if not a1 then
            return ""
        end

        local v1 = Constants.ASSET_TYPE_INFO[a1]

        if not v1.isBodyPart then
            return ""
        end

        return v1.subParts[a2].rigAttachmentToParent.name
    end,
    getAttachments = function(a1, a2) -- Line: 46; upvalues: Constants (val); types: a2: string
        local v1

        if not a1 then
            a1 = Constants.UGC_BODY_PART_NAMES_TO_ASSET_TYPE[a2]
        end

        local v2 = nil

        if a1 then
            v1 = Constants.ASSET_TYPE_INFO[a1]

            if not v1.isBodyPart then
                return {}
            end

            v2 = v1.subParts[a2]
        end

        v1 = {}

        if v2 then
            table.insert(v1, v2.rigAttachmentToParent.name)

            for i in v2.otherAttachments do
                table.insert(v1, i)
            end
        end

        return v1
    end,
    getTextureLimit = function(a1, a2, a3)
        -- Line: 70
        -- upvalues: getEngineUGCValidateAssetTextureLimits (val), Constants (val), ValidationRulesUtil (val)
        -- types: a2: userdata, a3: string
        if not getEngineUGCValidateAssetTextureLimits() or not a1 then
            return Constants.MAX_TEXTURE_SIZE
        end

        local v1 = ValidationRulesUtil:getRules().TextureRules.AssetTextureLimits[a1]

        if not v1 then
            return Constants.MAX_TEXTURE_SIZE
        end

        if a2:IsA("SpecialMesh") and a3 == "TextureId" then
            return v1.ColorMapSize
        end

        if a2:IsA("MeshPart") and a3 == "TextureID" then
            return v1.ColorMapSize
        end

        local v2 = a2:IsA("Decal")

        if not a2:IsA("SurfaceAppearance") and not v2 then
            return Constants.MAX_TEXTURE_SIZE
        end

        if a3 == "ColorMap" then
            return v1.ColorMapSize
        end

        if a3 == "MetalnessMap" then
            return v1.MetalnessMapSize
        end

        if a3 == "NormalMap" then
            return v1.NormalMapSize
        end

        if a3 == "RoughnessMap" then
            return v1.RoughnessMapSize
        end

        return Constants.MAX_TEXTURE_SIZE
    end,
}