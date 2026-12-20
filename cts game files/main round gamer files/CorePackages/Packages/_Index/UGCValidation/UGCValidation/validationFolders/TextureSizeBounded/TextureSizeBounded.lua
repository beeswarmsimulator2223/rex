-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.TextureSizeBounded.TextureSizeBounded
-- Decompile time: 8.06 ms

local v1
local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local ConstantsInterface = require(Parent.ConstantsInterface)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local FetchAllDesiredData = require(Parent.validationSystem.dataFetchModules.FetchAllDesiredData)
local v2 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
    },
    requiredData = {},
    conditionalData = {ValidationEnums.SharedDataMember.meshTextures},
    expectedFailures = {},
}

local function checkEditableImageSize(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 28
    -- upvalues: UGCValidationService (val), ValidationEnums (val), ErrorSourceStrings (val)
    -- types: a1: userdata, a2: number, a3: string, a4: string, a6: userdata?
    local success, err = pcall(function() -- Line: 37; upvalues: UGCValidationService (upval), a1 (val)
        return UGCValidationService:GetEditableImageSize(a1)
    end)

    if not success then
        if a7 and a7.validationEnv == ValidationEnums.ValidationEnv.Backend then
            a5:fetchError((string.format("Failed to get texture size for '%s'. Make sure the texture exists and try again.", a3)))
        end

        a5:fail(
            ErrorSourceStrings.Keys.TextureSize_FailedToLoad,
            {FullName = a3},
            a6
        )

        return
    end

    if a2 < err.X or a2 < err.Y then
        a5:fail(
            ErrorSourceStrings.Keys.TextureSize_TooBig,
            {
                Width = tostring(err.X),
                Height = tostring(err.Y),
                FullName = a3,
                MaxSize = tostring(a2),
                FieldName = a4,
            },
            a6
        )
    end
end

function v2.run(a1, a2)
    -- Line: 67
    -- upvalues: FetchAllDesiredData (val), ValidationEnums (val), ConstantsInterface (val)
    -- upvalues: checkEditableImageSize (val)
    local rootInstance = a2.rootInstance
    local assetType = a2.uploadEnum.assetType
    local meshTextures = a2.meshTextures
    local consumerConfig = a2.consumerConfig
    local uploadCategory = a2.uploadCategory

    if meshTextures and meshTextures ~= FetchAllDesiredData.DATA_FETCH_FAILURE then
        local Name, SpecialMesh, SurfaceAppearance, v1, v2, v3, v4, v5
        local Descendants = rootInstance:GetDescendants()

        table.insert(Descendants, rootInstance)

        local v6 = nil
        local v7 = nil

        for i, j in Descendants, v6, v7 do
            v1 = nil
            Name = ""

            if j:IsA("MeshPart") then
                v1 = j
                Name = j.Name
            elseif j:IsA("Part") then
                SpecialMesh = j:FindFirstChildOfClass("SpecialMesh")

                if SpecialMesh then
                    v1 = SpecialMesh
                    Name = j.Name
                end
            end

            if v1 then
                v2 = meshTextures[Name]

                if v2 then
                    v3 = true

                    if uploadCategory ~= ValidationEnums.UploadCategory.TORSO_AND_LIMBS then
                        v3 = uploadCategory == ValidationEnums.UploadCategory.DYNAMIC_HEAD
                    end

                    if not v2.isPBR then
                        if not v2.isPBR and v2.Texture and v2.Texture.editable then
                            checkEditableImageSize(v2.Texture.editable, ConstantsInterface.getTextureLimit(assetType, v1, if not v1:IsA("MeshPart") then "TextureId" else "TextureID"), v1:GetFullName(), v4, v8, v1, consumerConfig)
                        end
                    elseif v3 then
                        SurfaceAppearance = v1:FindFirstChildWhichIsA("SurfaceAppearance")

                        if SurfaceAppearance then
                            for k, n in {"ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap", "EmissiveMask"} do
                                v5 = v2[n]

                                if v5 and v5.editable then
                                    checkEditableImageSize(v5.editable, ConstantsInterface.getTextureLimit(assetType, SurfaceAppearance, n), (SurfaceAppearance:GetFullName()) .. "." .. n, n, v8, SurfaceAppearance, consumerConfig)
                                end
                            end
                        end
                    elseif not v2.isPBR and v2.Texture and v2.Texture.editable then
                        checkEditableImageSize(v2.Texture.editable, ConstantsInterface.getTextureLimit(assetType, v1, if not v1:IsA("MeshPart") then "TextureId" else "TextureID"), v1:GetFullName(), v4, v8, v1, consumerConfig)
                    end
                end
            end
        end

        return
    end

    a1:fetchError("Failed to load texture data for texture size check")
end

return v2