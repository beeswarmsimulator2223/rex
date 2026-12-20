-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.SurfaceAppearanceTexturesBounded.SurfaceAppearanceTexturesBounded
-- Decompile time: 6.03 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local ConstantsInterface = require(Parent.ConstantsInterface)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local FetchAllDesiredData = require(Parent.validationSystem.dataFetchModules.FetchAllDesiredData)
local u53 = {
    ColorMap = game:DefineFastInt("AccessoryColorMapMaxSize", 1024),
    MetalnessMap = game:DefineFastInt("AccessoryMetalnessMapMaxSize", 256),
    NormalMap = game:DefineFastInt("AccessoryNormalMapMaxSize", 256),
    RoughnessMap = game:DefineFastInt("AccessoryRoughnessMapMaxSize", 256),
}

return {
    categories = {
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
    },
    requiredData = {},
    conditionalData = {ValidationEnums.SharedDataMember.meshTextures},
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 44
        -- upvalues: FetchAllDesiredData (val), ValidationEnums (val), ConstantsInterface (val), u53 (val)
        -- upvalues: UGCValidationService (val), ErrorSourceStrings (val)
        local rootInstance = a2.rootInstance
        local assetType = a2.uploadEnum.assetType
        local meshTextures = a2.meshTextures
        local consumerConfig = a2.consumerConfig

        if meshTextures and meshTextures ~= FetchAllDesiredData.DATA_FETCH_FAILURE then
            local SurfaceAppearance, err, success, v1, v2, v3, v4, v5
            local v6 = consumerConfig.validationEnv == ValidationEnums.ValidationEnv.Backend
            local Descendants = rootInstance:GetDescendants()

            table.insert(Descendants, rootInstance)

            local v7 = nil
            local v8 = nil
            local v9 = a1

            for i, j in Descendants, v7, v8 do
                if j:IsA("MeshPart") then
                    SurfaceAppearance = j:FindFirstChildWhichIsA("SurfaceAppearance")

                    if SurfaceAppearance then
                        v1 = meshTextures[j.Name]

                        if v1 and v1.isPBR then
                            v2 = {"ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap", "EmissiveMask"}
                            v3 = nil
                            v4 = nil

                            for k, n in v2, v3, v4 do
                                local u67 = v1[n]

                                if u67 and u67.editable then
                                    v5 = if not assetType then
                                        u53[n]
                                    else
                                        ConstantsInterface.getTextureLimit(assetType, SurfaceAppearance, n)
                                    success, err = pcall(function()
                                        -- Line: 91
                                        -- upvalues: UGCValidationService (upval), u67 (val)
                                        return UGCValidationService:GetEditableImageSize(u67.editable)
                                    end)

                                    if not success then
                                        if v6 then
                                            v9:fetchError((string.format("Failed to get texture size for '%s'. Make sure the texture exists and try again.", (SurfaceAppearance:GetFullName()) .. "." .. n)))
                                        end

                                        v9:fail(
                                            ErrorSourceStrings.Keys.TextureSize_FailedToLoad,
                                            {
                                                FullName = (SurfaceAppearance:GetFullName()) .. "." .. n,
                                            },
                                            SurfaceAppearance
                                        )
                                    elseif v5 < err.X or v5 < err.Y then
                                        v9:fail(
                                            ErrorSourceStrings.Keys.TextureSize_TooBig,
                                            {
                                                Width = tostring(err.X),
                                                Height = tostring(err.Y),
                                                FullName = (SurfaceAppearance:GetFullName()) .. "." .. n,
                                                MaxSize = tostring(v5),
                                                FieldName = n,
                                            },
                                            SurfaceAppearance
                                        )
                                    end
                                end
                            end
                        end
                    end
                end
            end

            return
        end

        a1:fetchError("Failed to load texture data for surface appearance texture bounds check")
    end,
}