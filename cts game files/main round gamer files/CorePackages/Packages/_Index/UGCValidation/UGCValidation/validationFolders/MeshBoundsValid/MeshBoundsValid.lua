-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.MeshBoundsValid.MeshBoundsValid
-- Decompile time: 15.67 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getAccessoryScale = require(Parent.util.getAccessoryScale)
local getAttachment = require(Parent.util.getAttachment)
local getMeshMinMax = require(Parent.util.getMeshMinMax)
local isMeshPartAccessory = require(Parent.util.isMeshPartAccessory)
local valueToString = require(Parent.util.valueToString)
local getFFlagUGCValidateMeshMaxScale = require(Parent.flags.getFFlagUGCValidateMeshMaxScale)
local getFFlagUGCValidateMeshScaleErrorMessage = require(Parent.flags.getFFlagUGCValidateMeshScaleErrorMessage)
local getFIntUGCValidateMeshCenteringHundredsThreshold = require(Parent.flags.getFIntUGCValidateMeshCenteringHundredsThreshold)
local u61 = game:DefineFastFlag("LegacyAccessoryCheckAvatarPartScaleType", false)
local u67 = game:DefineFastFlag("MeshpartAccessoryCheckAvatarPartScaleType", false)
local u73 = game:DefineFastInt("UGCValidationScaleMinimumThousandths", 10)
local u79 = game:DefineFastInt("FIntUGCValidationScaleMaximumThousandths", 10000)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
    },
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    expectedFailures = {},
}

local function pointInBounds(a1, a2, a3) -- Line: 39; types: a1: vector, a2: userdata, a3: vector
    local v1 = a2:PointToObjectSpace(a1)
    local v2 = false
    local X = v1.X

    if -a3.X / 2 <= X then
        v2 = false

        if v1.X <= a3.X / 2 then
            v2 = false
            local Y = v1.Y

            if -a3.Y / 2 <= Y then
                v2 = false

                if v1.Y <= a3.Y / 2 then
                    v2 = false
                    local Z = v1.Z

                    if -a3.Z / 2 <= Z then
                        v2 = v1.Z <= a3.Z / 2
                    end
                end
            end
        end
    end

    return v2
end

local function truncate(a1) -- Line: 49; types: a1: number
    return math.floor(a1 * 100) / 100
end

function v1.run(a1, a2)
    -- Line: 53
    -- upvalues: ValidationEnums (val), Constants (val), getAttachment (val), isMeshPartAccessory (val), u67 (val)
    -- upvalues: u61 (val), getAccessoryScale (val), ErrorSourceStrings (val), u73 (val)
    -- upvalues: getFFlagUGCValidateMeshScaleErrorMessage (val), valueToString (val)
    -- upvalues: getFFlagUGCValidateMeshMaxScale (val), u79 (val), UGCValidationService (val), pointInBounds (val)
    -- upvalues: getMeshMinMax (val), getFIntUGCValidateMeshCenteringHundredsThreshold (val)
    local v1
    local rootInstance = a2.rootInstance
    local assetType = a2.uploadEnum.assetType
    local v2 = a2.consumerConfig.validationEnv == ValidationEnums.ValidationEnv.Backend
    local v3 = Constants.ASSET_TYPE_INFO[assetType]

    if not v3 then
        return
    end

    local Handle = rootInstance:FindFirstChild("Handle")

    if not Handle then
        return
    end

    local Handle_2 = a2.renderMeshesData.Handle

    if not Handle_2 then
        return
    end

    local v4 = getAttachment(Handle, v3.attachmentNames)

    if not v4 then
        return
    end

    local v5 = v3.bounds[v4.Name]

    if not v5 then
        return
    end

    local scale = Handle_2.scale
    local size = v5.size
    local v6 = v5.offset or Vector3.new(0, 0, 0)

    if a2.uploadCategory == ValidationEnums.UploadCategory.RIGID_ACCESSORY
        and (if not isMeshPartAccessory(rootInstance) then u61 else u67)
        and Handle:FindFirstChild("AvatarPartScaleType") then
        v1 = getAccessoryScale(Handle, v4)
        size = size / v1
        v6 = if not v5.offset then Vector3.new(0, 0, 0) else v5.offset / v1
    end

    local v7 = Handle.CFrame * v4.CFrame * CFrame.new(v6)

    if not (10000 < Handle.Position.X)
        and not (Handle.Position.X < -10000)
        and not (10000 < Handle.Position.Y)
        and not (Handle.Position.Y < -10000)
        and not (10000 < Handle.Position.Z)
        and not (Handle.Position.Z < -10000) then
        if not (10000 < v7.Position.X)
            and not (v7.Position.X < -10000)
            and not (10000 < v7.Position.Y)
            and not (v7.Position.Y < -10000)
            and not (10000 < v7.Position.Z)
            and not (v7.Position.Z < -10000) then
            local v8, v9

            if not (scale.X < u73 / 1000)
                and not (scale.Y < u73 / 1000)
                and not (scale.Z < u73 / 1000) then
                local v10, v11, v12, v13

                if not getFFlagUGCValidateMeshMaxScale() then
                    for k2, i in pairs((UGCValidationService:GetEditableMeshVerts(Handle_2.editable))) do
                        if not pointInBounds(Handle.CFrame:PointToWorldSpace(i * scale), v7, size) then
                            a1:fail(
                                ErrorSourceStrings.Keys.MeshGeometry_ExceedsBounds,
                                {
                                    meshName = rootInstance.Name,
                                    assetTypeName = assetType.Name,
                                    maxSizeX = string.format("%.2f", math.floor(size.X * 100) / 100),
                                    maxSizeY = string.format("%.2f", math.floor(size.Y * 100) / 100),
                                    maxSizeZ = string.format("%.2f", math.floor(size.Z * 100) / 100),
                                }
                            )
                            return
                        end
                    end

                    v9 = (v4.CFrame.Rotation * Handle.Size):Abs()

                    if v9.X <= size.X
                        and v9.Y <= size.Y
                        and v9.Z <= size.Z then
                        if not (a2.consumerConfig.consumerEnv == ValidationEnums.ConsumerEnv.IEC) then
                            v10, _, v11, v12 = getMeshMinMax(
                                {
                                    fieldName = "MeshId",
                                    fullName = Handle:GetFullName(),
                                    editableMesh = Handle_2.editable,
                                    scale = scale,
                                    context = rootInstance.Name,
                                },
                                {shouldYield = false, isServer = v2}
                            )

                            if not v10 then
                                a1:fetchError((string.format("Failed to compute mesh min/max for %s", (Handle:GetFullName()))))
                            end

                            if v11 and v12 then
                                v13 = (v11 + v12) / 2

                                if getFIntUGCValidateMeshCenteringHundredsThreshold() / 100 < v13.Magnitude then
                                    a1:fail(
                                        ErrorSourceStrings.Keys.MeshGeometry_NotCentered,
                                        {fieldName = "MeshId", meshName = Handle:GetFullName()}
                                    )
                                end
                            end
                        end

                        return
                    end

                    a1:fail(
                        ErrorSourceStrings.Keys.MeshGeometry_ExceedsBounds,
                        {
                            meshName = Handle:GetFullName(),
                            assetTypeName = assetType.Name,
                            maxSizeX = string.format("%.2f", math.floor(size.X * 100) / 100),
                            maxSizeY = string.format("%.2f", math.floor(size.Y * 100) / 100),
                            maxSizeZ = string.format("%.2f", math.floor(size.Z * 100) / 100),
                        }
                    )

                    return
                end

                local X = scale.X

                if not (u79 / 1000 < X) then
                    local Y = scale.Y

                    if not (u79 / 1000 < Y) then
                        local Z = scale.Z

                        if not (u79 / 1000 < Z) then
                            for k, v in pairs((UGCValidationService:GetEditableMeshVerts(Handle_2.editable))) do
                                if not pointInBounds(Handle.CFrame:PointToWorldSpace(v * scale), v7, size) then
                                    a1:fail(
                                        ErrorSourceStrings.Keys.MeshGeometry_ExceedsBounds,
                                        {
                                            meshName = rootInstance.Name,
                                            assetTypeName = assetType.Name,
                                            maxSizeX = string.format("%.2f", math.floor(size.X * 100) / 100),
                                            maxSizeY = string.format("%.2f", math.floor(size.Y * 100) / 100),
                                            maxSizeZ = string.format("%.2f", math.floor(size.Z * 100) / 100),
                                        }
                                    )
                                    return
                                end
                            end

                            v9 = (v4.CFrame.Rotation * Handle.Size):Abs()

                            if v9.X <= size.X
                                and v9.Y <= size.Y
                                and v9.Z <= size.Z then
                                if not (a2.consumerConfig.consumerEnv
                                    == ValidationEnums.ConsumerEnv.IEC) then
                                    v10, _, v11, v12 = getMeshMinMax(
                                        {
                                            fieldName = "MeshId",
                                            fullName = Handle:GetFullName(),
                                            editableMesh = Handle_2.editable,
                                            scale = scale,
                                            context = rootInstance.Name,
                                        },
                                        {shouldYield = false, isServer = v2}
                                    )

                                    if not v10 then
                                        a1:fetchError((string.format("Failed to compute mesh min/max for %s", (Handle:GetFullName()))))
                                    end

                                    if v11 and v12 then
                                        v13 = (v11 + v12) / 2

                                        if getFIntUGCValidateMeshCenteringHundredsThreshold() / 100
                                            < v13.Magnitude then
                                            a1:fail(
                                                ErrorSourceStrings.Keys.MeshGeometry_NotCentered,
                                                {fieldName = "MeshId", meshName = Handle:GetFullName()}
                                            )
                                        end
                                    end
                                end

                                return
                            end

                            a1:fail(
                                ErrorSourceStrings.Keys.MeshGeometry_ExceedsBounds,
                                {
                                    meshName = Handle:GetFullName(),
                                    assetTypeName = assetType.Name,
                                    maxSizeX = string.format("%.2f", math.floor(size.X * 100) / 100),
                                    maxSizeY = string.format("%.2f", math.floor(size.Y * 100) / 100),
                                    maxSizeZ = string.format("%.2f", math.floor(size.Z * 100) / 100),
                                }
                            )

                            return
                        end
                    end
                end

                v1 = math.max(scale.X, scale.Y, scale.Z)

                if getFFlagUGCValidateMeshScaleErrorMessage() and v1 < (1 / 0) then
                    v8 = u79 / 1000
                    v9 = math.max(math.round(v1 * 100) / 100, v8 + 0.01)

                    a1:fail(
                        ErrorSourceStrings.Keys.MeshGeometry_ScaleAboveMaximum,
                        {
                            meshName = Handle:GetFullName(),
                            scaleMultiple = valueToString(v9),
                            maxScaleMultiple = valueToString(v8),
                        }
                    )

                    return
                end

                a1:fail(
                    ErrorSourceStrings.Keys.MeshGeometry_ScaleTooLarge,
                    {meshName = Handle.Name}
                )

                return
            end

            v1 = math.min(scale.X, scale.Y, scale.Z)

            if getFFlagUGCValidateMeshScaleErrorMessage() and v1 == v1 then
                if v1 <= 0 then
                    a1:fail(
                        ErrorSourceStrings.Keys.MeshGeometry_ScaleNotPositive,
                        {meshName = Handle:GetFullName()}
                    )
                    return
                end

                v8 = u73 / 10
                v9 = math.clamp(math.round(v1 * 10000) / 100, 0.01, v8 - 0.01)

                a1:fail(
                    ErrorSourceStrings.Keys.MeshGeometry_ScaleBelowMinimum,
                    {
                        meshName = Handle:GetFullName(),
                        scalePercent = valueToString(v9),
                        minScalePercent = valueToString(v8),
                    }
                )

                return
            end

            a1:fail(
                ErrorSourceStrings.Keys.MeshGeometry_ScaleTooSmall,
                {}
            )

            return
        end

        a1:fail(
            ErrorSourceStrings.Keys.MeshGeometry_PositionOutOfBounds,
            {}
        )

        return
    end

    a1:fail(
        ErrorSourceStrings.Keys.MeshGeometry_PositionOutOfBounds,
        {}
    )
end

return v1