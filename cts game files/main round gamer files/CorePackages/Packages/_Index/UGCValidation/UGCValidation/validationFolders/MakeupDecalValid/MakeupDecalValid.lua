-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.MakeupDecalValid.MakeupDecalValid
-- Decompile time: 14.50 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)
local ConstantsInterface = require(Parent.ConstantsInterface)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local createEditableInstancesForContext = require(Parent.util.createEditableInstancesForContext)
local getFFlagUGCValidateDecalTextureLimits = require(Parent.flags.getFFlagUGCValidateDecalTextureLimits)
local getFFlagUGCValidationAllowFullVaas = require(Parent.flags.getFFlagUGCValidationAllowFullVaas)
local u44 = game:DefineFastInt("ValidateMakeupZoneIncludeToleranceHundredthsPercent", 100)
local u50 = game:DefineFastInt("ValidateMakeupZoneExcludeHundredthsPercent", 200)
local u51 = {Publish = true, Backend = true, Internal = true, InExpServer = true}
local u52 = {InExpServer = true, InExpClient = true}
local v1 = {
    categories = {ValidationEnums.UploadCategory.MAKEUP},
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.consumerConfig,
        ValidationEnums.SharedDataMember.uploadEnum,
    },
    expectedFailures = {},
}

local function validateTextureSize(a1, a2, a3, a4, a5, a6)
    -- Line: 49
    -- upvalues: UGCValidationService (val), ErrorSourceStrings (val)
    -- types: a2: userdata, a3: string, a4: string, a5: number, a6: boolean
    local success, err = pcall(function() -- Line: 57; upvalues: UGCValidationService (upval), a2 (val)
        return UGCValidationService:GetEditableImageSize(a2)
    end)

    if not success then
        if a6 then
            a1:forceError((string.format("Failed to load texture data for '%s'. Make sure the texture exists and try again.", a3)))
        end

        a1:fail(
            ErrorSourceStrings.Keys.MakeupDecal_FailedToLoadTextureData,
            {fullName = a3}
        )

        return
    end

    if a5 < err.X or a5 < err.Y then
        a1:fail(
            ErrorSourceStrings.Keys.MakeupDecal_TextureTooBig,
            {
                sizeX = tostring(err.X),
                sizeY = tostring(err.Y),
                fullName = a3,
                maxSize = tostring(a5),
                fieldName = a4,
            }
        )
    end
end

local function validateCoverageOutsideIncludeBounds(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 88
    -- upvalues: u44 (val), ErrorSourceStrings (val)
    -- types: a2: userdata, a3: userdata, a4: userdata, a5: userdata, a7: string
    local v1, v2, v3, v4
    local v5 = (a5.X - a4.X) * (a5.Y - a4.Y) * u44 / 10000 * 255
    local v6 = 0
    local v7 = a3:ReadPixelsBuffer(Vector2.new(0, 0), a3.Size)
    local v8 = 0
    local v9 = a3.Size.Y - 1
    local v10 = buffer.len(v7) - 1

    for i = 0, v10, 4 do
        if v8 == a3.Size.X then
            v8 = 0
            v9 = v9 - 1
        end

        v2 = i + 3
        v1 = buffer.readu8(v7, v2)

        if v1 > 0 then
            if v8 < v3.X or v9 < v3.Y or v4.X < v8 or v4.Y < v9 then
                v6 = v6 + v1
            end
        end

        v8 = v8 + 1
    end

    if v5 < v6 then
        a1:fail(
            ErrorSourceStrings.Keys.MakeupDecal_UVZoneIncludeViolation,
            {
                instanceName = a2.Name,
                minBound = tostring(a6.MinBound),
                maxBound = tostring(a6.MaxBound),
                assetTypeName = a7,
            }
        )
    end
end

local function validateCoverageInsideExcludeBounds(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 134
    -- upvalues: u50 (val), ErrorSourceStrings (val)
    -- types: a2: userdata, a3: userdata, a4: userdata, a5: userdata, a7: string
    local v1, v2
    local v3 = (a5.X - a4.X) * (a5.Y - a4.Y) * u50 / 10000 * 255
    local v4 = 0
    local v5 = a3:ReadPixelsBuffer(Vector2.new(0, 0), a3.Size)
    local v6 = 0
    local v7 = a3.Size.Y - 1
    local v8 = buffer.len(v5) - 1

    for i = 0, v8, 4 do
        if v6 == a3.Size.X then
            v6 = 0
            v7 = v7 - 1
        end

        v2 = i + 3
        v1 = buffer.readu8(v5, v2)

        if v1 > 0
            and v9.X < v6
            and v9.Y < v7
            and v6 < v10.X
            and v7 < v10.Y then
            v4 = v4 + v1
        end

        v6 = v6 + 1
    end

    if v3 < v4 then
        a1:fail(
            ErrorSourceStrings.Keys.MakeupDecal_UVZoneExcludeViolation,
            {
                instanceName = a2.Name,
                minBound = tostring(a6.MinBound),
                maxBound = tostring(a6.MaxBound),
                assetTypeName = a7,
            }
        )
    end
end

local function validateUVZones(a1, a2, a3, a4, a5, a6)
    -- Line: 180
    -- upvalues: validateCoverageOutsideIncludeBounds (val), validateCoverageInsideExcludeBounds (val)
    -- types: a2: userdata, a3: userdata, a4: userdata, a6: string
    local v1, v2, v3, v4
    local v5 = a4.UVMaxBound - a4.UVMinBound

    for i, j in a5 do
        v1 = (j.MinBound - a4.UVMinBound) / v5
        v2 = (j.MaxBound - a4.UVMinBound) / v5
        v3 = v1 * a3.Size
        v4 = v2 * a3.Size

        if not j.isIncludeBound then
            validateCoverageInsideExcludeBounds(a1, a2, a3, v3, v4, j, a6)
        else
            validateCoverageOutsideIncludeBounds(a1, a2, a3, v3, v4, j, a6)
        end
    end
end

function v1.run(a1, a2)
    -- Line: 221
    -- upvalues: getFFlagUGCValidationAllowFullVaas (val), ValidationEnums (val), u51 (val), u52 (val), Constants (val)
    -- upvalues: createEditableInstancesForContext (val), ErrorSourceStrings (val)
    -- upvalues: getFFlagUGCValidateDecalTextureLimits (val), ConstantsInterface (val), validateTextureSize (val)
    -- upvalues: validateUVZones (val)
    local MAX_TEXTURE_SIZE, Name, format, instance, v1, v2, v3
    local rootInstance = a2.rootInstance
    local assetType = a2.uploadEnum.assetType
    local consumerConfig = a2.consumerConfig
    local isVaaS = getFFlagUGCValidationAllowFullVaas() and consumerConfig.isVaaS
    local v4 = if not isVaaS then
        u51[consumerConfig.source] == true
    else
        consumerConfig.validationEnv == ValidationEnums.ValidationEnv.Backend
    local WrapTextureTransfer = rootInstance:FindFirstChildOfClass("WrapTextureTransfer")

    if WrapTextureTransfer == nil then
        error(string.format("WrapTextureTransfer child not found for %s", rootInstance.Name))
    end

    a1:setReportingInstance(rootInstance)

    local preloadedEditableImages = a2.consumerConfig.preloadedEditableImages
    local v5 = u52[consumerConfig.source] == true
    local Decal = Constants.TEXTURE_CONTENT_ID_FIELDS.Decal

    if not Decal then
        error("No texture content ID fields defined for Decal class")
    end

    local v6 = nil
    local v7 = nil
    local v8 = nil
    local v9 = a1

    for i, j in Decal, v7, v8 do
        v1 = rootInstance[j .. "Content"]

        if not v1 or v1.Uri == nil then
            if v5 and v1 and v1.Object then
                v2, v3 = createEditableInstancesForContext.getEditableInstanceInfo(v1, preloadedEditableImages, "EditableImage", v5)

                if not v2 or not v3 then
                    if v4 then
                        format = string.format
                        Name = rootInstance.Name

                        v9:forceError((format("Failed to load %s for Decal %s", j, Name)))
                    end

                    v9:fail(
                        ErrorSourceStrings.Keys.MakeupDecal_FailedToLoadTexture,
                        {fieldName = j, instanceName = rootInstance.Name}
                    )
                elseif v3.instance then
                    instance = v3.instance

                    if j == "ColorMap" then
                        v6 = instance
                    end

                    MAX_TEXTURE_SIZE = Constants.MAX_TEXTURE_SIZE

                    if getFFlagUGCValidateDecalTextureLimits() and assetType then
                        MAX_TEXTURE_SIZE = ConstantsInterface.getTextureLimit(assetType, rootInstance, j)
                    end

                    validateTextureSize(v9, instance, (rootInstance:GetFullName()) .. "." .. j, j, MAX_TEXTURE_SIZE, v4)
                else
                    if v4 then
                        format = string.format
                        Name = rootInstance.Name

                        v9:forceError((format("Failed to load %s for Decal %s", j, Name)))
                    end

                    v9:fail(
                        ErrorSourceStrings.Keys.MakeupDecal_FailedToLoadTexture,
                        {fieldName = j, instanceName = rootInstance.Name}
                    )
                end
            end
        elseif v1.Uri ~= "" or v5 and v1 and v1.Object then
            v2, v3 = createEditableInstancesForContext.getEditableInstanceInfo(v1, preloadedEditableImages, "EditableImage", v5)

            if not v2 or not v3 then
                if v4 then
                    format = string.format
                    Name = rootInstance.Name

                    v9:forceError((format("Failed to load %s for Decal %s", j, Name)))
                end

                v9:fail(
                    ErrorSourceStrings.Keys.MakeupDecal_FailedToLoadTexture,
                    {fieldName = j, instanceName = rootInstance.Name}
                )
            elseif v3.instance then
                instance = v3.instance

                if j == "ColorMap" then
                    v6 = instance
                end

                MAX_TEXTURE_SIZE = Constants.MAX_TEXTURE_SIZE

                if getFFlagUGCValidateDecalTextureLimits() and assetType then
                    MAX_TEXTURE_SIZE = ConstantsInterface.getTextureLimit(assetType, rootInstance, j)
                end

                validateTextureSize(v9, instance, (rootInstance:GetFullName()) .. "." .. j, j, MAX_TEXTURE_SIZE, v4)
            else
                if v4 then
                    format = string.format
                    Name = rootInstance.Name

                    v9:forceError((format("Failed to load %s for Decal %s", j, Name)))
                end

                v9:fail(
                    ErrorSourceStrings.Keys.MakeupDecal_FailedToLoadTexture,
                    {fieldName = j, instanceName = rootInstance.Name}
                )
            end
        end
    end

    if not v6 then
        v9:fail(
            ErrorSourceStrings.Keys.MakeupDecal_NoColorMap,
            {instanceName = rootInstance.Name}
        )
        return
    end

    local v10 = Constants.MAKEUP_INFO.AssetUVBounds[assetType]

    if v10 then
        validateUVZones(v9, rootInstance, v6, WrapTextureTransfer, v10, assetType.Name)
    end
end

return v1