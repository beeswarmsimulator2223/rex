-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.EmissiveAreaChecks.EmissiveAreaChecks
-- Decompile time: 24.85 ms

local Parent = script.Parent.Parent.Parent
local AssetService = game:GetService("AssetService")

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateEmissiveAreaChecks = require(Parent.flags.getFFlagUGCValidateEmissiveAreaChecks)
local getFIntUGCValidateMaxEmissivePercentageBody = require(Parent.flags.getFIntUGCValidateMaxEmissivePercentageBody)
local getFIntUGCValidateMaxEmissivePercentageDynamicHead = require(Parent.flags.getFIntUGCValidateMaxEmissivePercentageDynamicHead)
local getFIntUGCValidateMaxEmissiveAreaRigidAccessory = require(Parent.flags.getFIntUGCValidateMaxEmissiveAreaRigidAccessory)
local getFIntUGCValidateMaxEmissiveAreaLayeredClothing = require(Parent.flags.getFIntUGCValidateMaxEmissiveAreaLayeredClothing)
local getFIntUGCValidateEmissiveR15BlockyBoundingBoxVolume = require(Parent.flags.getFIntUGCValidateEmissiveR15BlockyBoundingBoxVolume)
local getFIntUGCValidationMaxEmissiveStrengthForAreaChecks = require(Parent.flags.getFIntUGCValidationMaxEmissiveStrengthForAreaChecks)
local getFFlagUGCValidateEmissiveFixAreaChecks = require(Parent.flags.getFFlagUGCValidateEmissiveFixAreaChecks)
local getFFlagUGCValidateEmissiveAreaChecksFixedAlgo = require(Parent.flags.getFFlagUGCValidateEmissiveAreaChecksFixedAlgo)
local v1 = {
    fflag = getFFlagUGCValidateEmissiveAreaChecks,
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.renderMeshesData,
        ValidationEnums.SharedDataMember.innerCagesData,
        ValidationEnums.SharedDataMember.meshTextures,
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.uploadCategory,
    },
    expectedFailures = {},
}

local function getEmissiveStrength(a1, a2) -- Line: 44; types: a2: string
    local rootInstance = a1.rootInstance

    if rootInstance.Name ~= a2 then
        rootInstance = a1.rootInstance:FindFirstChild(a2, true)
    end

    if not rootInstance then
        return 0
    end

    local SurfaceAppearance = rootInstance:FindFirstChildWhichIsA("SurfaceAppearance", true)

    if SurfaceAppearance then
        return SurfaceAppearance.EmissiveStrength
    end

    return 0
end

local function getWeightedAreaForTextures(a1, a2, a3) -- Line: 56; types: a2: userdata, a3: userdata?
    local FaceUVs, FaceVertices, Position, Size_3, UV, UV_2, UV_3, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
        v13
    local editable = a1.editable
    local Size = a2.Size
    local v14 = a2:ReadPixelsBuffer(Vector2.zero, Size)
    local v15 = nil

    if a3 then
        v15 = a3:ReadPixelsBuffer(Vector2.zero, a3.Size)
    end

    local v16 = 0
    local v17 = 0
    local v18, v19 = a1, a3

    for i, j in editable:GetFaces() do
        FaceVertices = editable:GetFaceVertices(j)
        Position = editable:GetPosition(FaceVertices[1])
        v1 = ((editable:GetPosition(FaceVertices[2]) - Position) * v18.scale):Cross((editable:GetPosition(FaceVertices[3]) - Position) * v18.scale).Magnitude
            * 0.5

        if v1 ~= 0 then
            v17 = v17 + v1
            FaceUVs = editable:GetFaceUVs(j)
            UV = editable:GetUV(FaceUVs[1])
            UV_2 = editable:GetUV(FaceUVs[2])
            UV_3 = editable:GetUV(FaceUVs[3])

            if UV and UV_2 and UV_3 then
                v2 = (UV + UV_2 + UV_3) / 3
                v3 = math.floor(v2.X % 1 * Size.X)
                v4 = ((math.floor(v2.Y % 1 * Size.Y)) * Size.X + v3) * 4
                v5 = buffer.readu8(v14, v4)
                v6 = 1

                if v19 then
                    Size_3 = v19.Size
                    v7 = math.floor(v2.X % 1 * Size_3.X)
                    v8 = (math.floor(v2.Y % 1 * Size_3.Y) * Size_3.X + v7) * 4
                    v9 = buffer.readu8(v15, v8)
                    v12 = v8 + 1
                    v10 = buffer.readu8(v15, v12)
                    v13 = v8 + 2
                    v11 = buffer.readu8(v15, v13)
                    v6 = (v9 + v10 + v11) / 765
                end

                v16 = v16 + v1 * v5 * v6
            end
        end
    end

    return v16 / 255, v17
end

local function getTotalEmissiveSurfaceArea(a1, a2) -- Line: 115; types: a2: userdata
    local FaceUVs, FaceVertices, Position, UV, UV_2, UV_3, v1, v2, v3, v4, v5
    local editable = a1.editable
    local Size = a2.Size
    local v6 = a2:ReadPixelsBuffer(Vector2.zero, Size)
    local v7 = 0
    local v8 = 0

    for i, j in editable:GetFaces() do
        FaceVertices = editable:GetFaceVertices(j)
        Position = editable:GetPosition(FaceVertices[1])
        v1 = ((editable:GetPosition(FaceVertices[2]) - Position) * a1.scale):Cross((editable:GetPosition(FaceVertices[3]) - Position) * a1.scale).Magnitude
            * 0.5

        if v1 ~= 0 then
            FaceUVs = editable:GetFaceUVs(j)
            UV = editable:GetUV(FaceUVs[1])
            UV_2 = editable:GetUV(FaceUVs[2])
            UV_3 = editable:GetUV(FaceUVs[3])

            if UV and UV_2 and UV_3 then
                v2 = (UV + UV_2 + UV_3) / 3
                v3 = math.floor(v2.X % 1 * Size.X)
                v4 = ((math.floor(v2.Y % 1 * Size.Y)) * Size.X + v3) * 4
                v5 = buffer.readu8(v6, v4)
                v7 = v7 + v1
                v8 = v8 + v1 * v5
            end
        end
    end

    return v8 / 255, v7
end

local function getEmissiveFraction(a1, a2, a3, a4)
    -- Line: 152
    -- upvalues: getTotalEmissiveSurfaceArea (val), getFIntUGCValidationMaxEmissiveStrengthForAreaChecks (val)
    -- types: a2: userdata, a4: string
    local EmissiveStrength
    local v1, v2 = getTotalEmissiveSurfaceArea(a1, a2)

    if not (v2 > 0) then
        return 0
    end

    local v3 = v1 / v2
    local rootInstance = a3.rootInstance

    if rootInstance.Name ~= a4 then
        rootInstance = a3.rootInstance:FindFirstChild(a4, true)
    end

    if rootInstance then
        local SurfaceAppearance = rootInstance:FindFirstChildWhichIsA("SurfaceAppearance", true)
        EmissiveStrength = if not SurfaceAppearance then 0 else SurfaceAppearance.EmissiveStrength
    else
        EmissiveStrength = 0
    end

    return v3 * EmissiveStrength / getFIntUGCValidationMaxEmissiveStrengthForAreaChecks()
end

local function getTotalEmissiveArea(a1, a2, a3, a4)
    -- Line: 168
    -- upvalues: getWeightedAreaForTextures (val)
    -- types: a4: string
    local editable = a2.editable
    local ColorMap = a3.meshTextures[a4].ColorMap
    local editable_2 = nil

    if ColorMap then
        editable_2 = ColorMap.editable
    end

    return getWeightedAreaForTextures(a1, editable, editable_2)
end

local function runEmissiveAreaChecks(a1, a2)
    -- Line: 184
    -- upvalues: getWeightedAreaForTextures (val), getFIntUGCValidationMaxEmissiveStrengthForAreaChecks (val)
    -- upvalues: ValidationEnums (val), getFIntUGCValidateMaxEmissiveAreaRigidAccessory (val), ErrorSourceStrings (val)
    -- upvalues: getFIntUGCValidateMaxEmissivePercentageBody (val)
    -- upvalues: getFIntUGCValidateMaxEmissivePercentageDynamicHead (val), AssetService (val)
    -- upvalues: getFIntUGCValidateEmissiveR15BlockyBoundingBoxVolume (val)
    -- upvalues: getFIntUGCValidateMaxEmissiveAreaLayeredClothing (val)
    local BoundingBox_2, ColorMap, EmissiveArea_AboveThresholdNew, EmissiveArea_SurfaceAreaExceededNew,
        EmissiveArea_SurfaceAreaExceededNew_2, EmissiveMask, EmissiveStrength, EmissiveTint, Model, Name, editable,
        editable_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local v12 = nil
    local v13 = nil
    local v14 = a2

    for i, j in a2.renderMeshesData, v12, v13 do
        v11 = v14.meshTextures[i]
        EmissiveMask = if not v11 then nil else v11.EmissiveMask

        if EmissiveMask then
            Name = v14.uploadEnum.assetType.Name
            editable = EmissiveMask.editable
            ColorMap = v14.meshTextures[i].ColorMap
            editable_2 = nil

            if ColorMap then
                editable_2 = ColorMap.editable
            end

            v5, v6 = getWeightedAreaForTextures(j, editable, editable_2)
            v2 = v6
            EmissiveStrength = v11.EmissiveStrength
            EmissiveTint = v11.EmissiveTint
            v3 = (EmissiveTint.R + EmissiveTint.G + EmissiveTint.B) / 3
            v4 = EmissiveStrength / getFIntUGCValidationMaxEmissiveStrengthForAreaChecks()
            v1 = v5 * v3 * v4

            if v14.uploadCategory ~= ValidationEnums.UploadCategory.RIGID_ACCESSORY then
                if v14.uploadCategory == ValidationEnums.UploadCategory.TORSO_AND_LIMBS then
                    v5 = v1 / v2
                    v6 = getFIntUGCValidateMaxEmissivePercentageBody()

                    if v14.uploadCategory == ValidationEnums.UploadCategory.DYNAMIC_HEAD then
                        v6 = getFIntUGCValidateMaxEmissivePercentageDynamicHead()
                    end

                    if v6 / 100 < v5 then
                        EmissiveArea_AboveThresholdNew = ErrorSourceStrings.Keys.EmissiveArea_AboveThresholdNew
                        v9 = {
                            meshName = i,
                            emissivePercentage = string.format("%.2f", v5 * 100),
                            maxEmissivePercentage = tostring(v6),
                        }

                        v15:fail(EmissiveArea_AboveThresholdNew, v9)
                    end
                elseif v14.uploadCategory ~= ValidationEnums.UploadCategory.DYNAMIC_HEAD then
                    v5 = v14.innerCagesData[i]
                    Model = Instance.new("Model")
                    v8 = Content.fromObject(v5.editable)
                    AssetService:CreateMeshPartAsync(v8).Parent = Model
                    _, BoundingBox_2 = Model:GetBoundingBox()
                    v9 = BoundingBox_2.X * BoundingBox_2.Y * BoundingBox_2.Z
                    v1 = v1
                        * (getFIntUGCValidateEmissiveR15BlockyBoundingBoxVolume() / v9) ^ 0.6666666666666666

                    if getFIntUGCValidateMaxEmissiveAreaLayeredClothing() < v1 then
                        EmissiveArea_SurfaceAreaExceededNew_2 = ErrorSourceStrings.Keys.EmissiveArea_SurfaceAreaExceededNew
                        v10 = {
                            assetTypeName = Name,
                            emissiveArea = string.format("%.2f", v1),
                            maxEmissiveArea = tostring((getFIntUGCValidateMaxEmissiveAreaLayeredClothing())),
                        }

                        v15:fail(EmissiveArea_SurfaceAreaExceededNew_2, v10)
                    end
                else
                    v5 = v1 / v2
                    v6 = getFIntUGCValidateMaxEmissivePercentageBody()

                    if v14.uploadCategory == ValidationEnums.UploadCategory.DYNAMIC_HEAD then
                        v6 = getFIntUGCValidateMaxEmissivePercentageDynamicHead()
                    end

                    if v6 / 100 < v5 then
                        EmissiveArea_AboveThresholdNew = ErrorSourceStrings.Keys.EmissiveArea_AboveThresholdNew
                        v9 = {
                            meshName = i,
                            emissivePercentage = string.format("%.2f", v5 * 100),
                            maxEmissivePercentage = tostring(v6),
                        }

                        v15:fail(EmissiveArea_AboveThresholdNew, v9)
                    end
                end
            elseif getFIntUGCValidateMaxEmissiveAreaRigidAccessory() < v1 then
                EmissiveArea_SurfaceAreaExceededNew = ErrorSourceStrings.Keys.EmissiveArea_SurfaceAreaExceededNew
                v7 = {
                    assetTypeName = Name,
                    emissiveArea = string.format("%.2f", v1),
                    maxEmissiveArea = tostring((getFIntUGCValidateMaxEmissiveAreaRigidAccessory())),
                }

                v15:fail(EmissiveArea_SurfaceAreaExceededNew, v7)
            end
        end
    end
end

function v1.run(a1, a2)
    -- Line: 248
    -- upvalues: getFFlagUGCValidateEmissiveAreaChecksFixedAlgo (val), runEmissiveAreaChecks (val)
    -- upvalues: ValidationEnums (val), getTotalEmissiveSurfaceArea (val)
    -- upvalues: getFFlagUGCValidateEmissiveFixAreaChecks (val)
    -- upvalues: getFIntUGCValidationMaxEmissiveStrengthForAreaChecks (val)
    -- upvalues: getFIntUGCValidateMaxEmissiveAreaRigidAccessory (val), ErrorSourceStrings (val)
    -- upvalues: getFIntUGCValidateMaxEmissivePercentageBody (val)
    -- upvalues: getFIntUGCValidateMaxEmissivePercentageDynamicHead (val), AssetService (val)
    -- upvalues: getFIntUGCValidateEmissiveR15BlockyBoundingBoxVolume (val)
    -- upvalues: getFIntUGCValidateMaxEmissiveAreaLayeredClothing (val)
    local BoundingBox_2, EmissiveMask, EmissiveStrength, EmissiveStrength_2, EmissiveStrength_3, Model,
        SurfaceAppearance, SurfaceAppearance_2, SurfaceAppearance_3, rootInstance, rootInstance_2, rootInstance_3, v1,
        v2, v3, v4, v5, v6, v7, v8, v9, v10

    if getFFlagUGCValidateEmissiveAreaChecksFixedAlgo() then
        runEmissiveAreaChecks(a1, a2)
        return
    end

    local v11 = nil
    local v12 = nil
    local v13 = a2

    for i, j in a2.renderMeshesData, v11, v12 do
        v9 = v13.meshTextures[i]
        EmissiveMask = if not v9 then nil else v9.EmissiveMask

        if EmissiveMask then
            if v13.uploadCategory == ValidationEnums.UploadCategory.RIGID_ACCESSORY then
                v10 = getTotalEmissiveSurfaceArea(j, EmissiveMask.editable)

                if getFFlagUGCValidateEmissiveFixAreaChecks() then
                    rootInstance = v13.rootInstance

                    if rootInstance.Name ~= i then
                        rootInstance = v13.rootInstance:FindFirstChild(i, true)
                    end

                    if rootInstance then
                        SurfaceAppearance = rootInstance:FindFirstChildWhichIsA("SurfaceAppearance", true)
                        EmissiveStrength = if not SurfaceAppearance then
                            0
                        else
                            SurfaceAppearance.EmissiveStrength
                    else
                        EmissiveStrength = 0
                    end

                    v10 = v10 * EmissiveStrength / getFIntUGCValidationMaxEmissiveStrengthForAreaChecks()
                end

                if getFIntUGCValidateMaxEmissiveAreaRigidAccessory() < v10 then
                    v1:fail(
                        ErrorSourceStrings.Keys.EmissiveArea_SurfaceAreaExceeded,
                        {
                            meshName = i,
                            emissiveArea = string.format("%.2f", v10),
                            maxEmissiveArea = tostring((getFIntUGCValidateMaxEmissiveAreaRigidAccessory())),
                        }
                    )
                end
            elseif v13.uploadCategory == ValidationEnums.UploadCategory.TORSO_AND_LIMBS then
                v3, v4 = getTotalEmissiveSurfaceArea(j, EmissiveMask.editable)

                if not (v4 > 0) then
                    v10 = 0
                else
                    v6 = v3 / v4
                    rootInstance_3 = v13.rootInstance

                    if rootInstance_3.Name ~= i then
                        rootInstance_3 = v13.rootInstance:FindFirstChild(i, true)
                    end

                    if rootInstance_3 then
                        SurfaceAppearance_3 = rootInstance_3:FindFirstChildWhichIsA("SurfaceAppearance", true)
                        EmissiveStrength_3 = if not SurfaceAppearance_3 then
                            0
                        else
                            SurfaceAppearance_3.EmissiveStrength
                    else
                        EmissiveStrength_3 = 0
                    end

                    v10 = v6 * EmissiveStrength_3 / getFIntUGCValidationMaxEmissiveStrengthForAreaChecks()
                end

                v2 = getFIntUGCValidateMaxEmissivePercentageBody()

                if v13.uploadCategory == ValidationEnums.UploadCategory.DYNAMIC_HEAD then
                    v2 = getFIntUGCValidateMaxEmissivePercentageDynamicHead()
                end

                if v2 / 100 < v10 then
                    v1:fail(
                        ErrorSourceStrings.Keys.EmissiveArea_AboveThreshold,
                        {
                            meshName = i,
                            emissivePercentage = string.format("%.2f", v10 * 100),
                            maxEmissivePercentage = tostring(v2),
                        }
                    )
                end
            elseif v13.uploadCategory ~= ValidationEnums.UploadCategory.DYNAMIC_HEAD then
                v10 = v13.innerCagesData[i]
                Model = Instance.new("Model")
                v5 = Content.fromObject(v10.editable)
                AssetService:CreateMeshPartAsync(v5).Parent = Model
                _, BoundingBox_2 = Model:GetBoundingBox()
                v6 = BoundingBox_2.X * BoundingBox_2.Y * BoundingBox_2.Z
                v7 = ((getFIntUGCValidateEmissiveR15BlockyBoundingBoxVolume() / v6) ^ 0.3333333333333333) ^ 2
                v8 = getTotalEmissiveSurfaceArea(j, EmissiveMask.editable)

                if getFFlagUGCValidateEmissiveFixAreaChecks() then
                    rootInstance_2 = v13.rootInstance

                    if rootInstance_2.Name ~= i then
                        rootInstance_2 = v13.rootInstance:FindFirstChild(i, true)
                    end

                    if rootInstance_2 then
                        SurfaceAppearance_2 = rootInstance_2:FindFirstChildWhichIsA("SurfaceAppearance", true)
                        EmissiveStrength_2 = if not SurfaceAppearance_2 then
                            0
                        else
                            SurfaceAppearance_2.EmissiveStrength
                    else
                        EmissiveStrength_2 = 0
                    end

                    v8 = v8 * EmissiveStrength_2 / getFIntUGCValidationMaxEmissiveStrengthForAreaChecks()
                end

                v8 = v8 * v7

                if getFIntUGCValidateMaxEmissiveAreaLayeredClothing() < v8 then
                    v1:fail(
                        ErrorSourceStrings.Keys.EmissiveArea_SurfaceAreaExceeded,
                        {
                            meshName = i,
                            emissiveArea = string.format("%.2f", v8),
                            maxEmissiveArea = tostring((getFIntUGCValidateMaxEmissiveAreaLayeredClothing())),
                        }
                    )
                end
            else
                v3, v4 = getTotalEmissiveSurfaceArea(j, EmissiveMask.editable)

                if not (v4 > 0) then
                    v10 = 0
                else
                    v6 = v3 / v4
                    rootInstance_3 = v13.rootInstance

                    if rootInstance_3.Name ~= i then
                        rootInstance_3 = v13.rootInstance:FindFirstChild(i, true)
                    end

                    if rootInstance_3 then
                        SurfaceAppearance_3 = rootInstance_3:FindFirstChildWhichIsA("SurfaceAppearance", true)
                        EmissiveStrength_3 = if not SurfaceAppearance_3 then
                            0
                        else
                            SurfaceAppearance_3.EmissiveStrength
                    else
                        EmissiveStrength_3 = 0
                    end

                    v10 = v6 * EmissiveStrength_3 / getFIntUGCValidationMaxEmissiveStrengthForAreaChecks()
                end

                v2 = getFIntUGCValidateMaxEmissivePercentageBody()

                if v13.uploadCategory == ValidationEnums.UploadCategory.DYNAMIC_HEAD then
                    v2 = getFIntUGCValidateMaxEmissivePercentageDynamicHead()
                end

                if v2 / 100 < v10 then
                    v1:fail(
                        ErrorSourceStrings.Keys.EmissiveArea_AboveThreshold,
                        {
                            meshName = i,
                            emissivePercentage = string.format("%.2f", v10 * 100),
                            maxEmissivePercentage = tostring(v2),
                        }
                    )
                end
            end
        end
    end
end

return v1