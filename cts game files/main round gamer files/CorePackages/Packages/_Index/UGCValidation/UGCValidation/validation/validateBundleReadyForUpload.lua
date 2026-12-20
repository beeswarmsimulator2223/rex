-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateBundleReadyForUpload
-- Decompile time: 8.79 ms

local Parent = script.Parent.Parent
local Promise = require(Parent.Parent.Promise)
local ConstantsInterface = require(Parent.ConstantsInterface)

require(Parent.util.BundlesMetadata)
require(Parent.util.Types)

local createEditableInstancesForContext = require(Parent.util.createEditableInstancesForContext)
local destroyEditableInstances = require(Parent.util.destroyEditableInstances)
local createUGCBodyPartFolders = require(Parent.util.createUGCBodyPartFolders)
local fixUpPreValidation = require(Parent.util.fixUpPreValidation)
local validateInternal = require(Parent.validation.validateInternal)
local validateFullBody = require(Parent.validation.validateFullBody)
local LegacyValidationAdapter = require(Parent.util.LegacyValidationAdapter)
local HttpService = game:GetService("HttpService")
local u51 = {
    Enum.AssetType.DynamicHead,
    Enum.AssetType.Torso,
    Enum.AssetType.LeftArm,
    Enum.AssetType.RightArm,
    Enum.AssetType.LeftLeg,
    Enum.AssetType.RightLeg,
    Enum.AssetType.HairAccessory,
    Enum.AssetType.EyebrowAccessory,
    Enum.AssetType.EyelashAccessory,
}

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 56
    -- upvalues: Promise (val), fixUpPreValidation (val), createUGCBodyPartFolders (val), u51 (val), HttpService (val)
    -- upvalues: createEditableInstancesForContext (val), validateInternal (val), LegacyValidationAdapter (val)
    -- upvalues: destroyEditableInstances (val), ConstantsInterface (val), validateFullBody (val)
    -- types: a1: userdata, a4: function?, a5: boolean?
    local v1, v2, v3
    local u165 = a4
        or function() -- Line: 64
        end

    assert(u165 ~= nil, "Luau")

    if not a1:IsA("Model") then
        return (Promise.resolve({
            errors = {{error = {type = "message", message = "Invalid root instance, must be a model"}}},
            pieces = {},
        }))
    end

    local v4 = createUGCBodyPartFolders(fixUpPreValidation(a1), a2, a3, false)
    local v5 = {}
    local v6 = {}
    local allowedAssetTypeSettings = a2[a3].allowedAssetTypeSettings
    local v7 = nil
    local v8 = nil

    for i, j in allowedAssetTypeSettings, v7, v8 do
        v1 = assert(Enum.AssetType[i], "Asset type name doesn't map to an enum item")

        if j.isEligibleForUpload then
            v3 = true

            if j.minimumQuantity ~= 0 then
                v3 = j.minimumQuantity == 1
            end

            assert(v3, "Invalid minimum quantity, createUGCBodyParts folder is a dictionary and will only ever give one.")

            v3 = true

            if j.maximumQuantity ~= 0 then
                v3 = j.maximumQuantity == 1
            end

            assert(v3, "Invalid maximum quantity, createUGCBodyParts folder is a dictionary and will only ever give one.")

            v2 = v4[v1]
            v3 = v2 and v2[1]

            if j.minimumQuantity ~= 0 or v3 ~= nil then
                table.insert(
                    v6,
                    {
                        assetType = v1,
                        instance = v3,
                        settings = j,
                        status = if v3 ~= nil then "pending" else "finished",
                    }
                )

                if v3 == nil then
                    table.insert(
                        v5,
                        {assetType = v1, error = {type = "notFound"}}
                    )
                end
            end
        end
    end

    table.sort(
        v6,
        function(a1, a2) -- Line: 141; upvalues: u51 (upval)
            return (table.find(u51, a1.assetType) or (1 / 0))
                < (table.find(u51, a2.assetType) or (1 / 0))
        end
    )

    local u63 = {errors = v5, pieces = v6}
    u165(u63)

    local u72 = HttpService:GenerateGUID()

    return (((Promise.each(
        v6,
        function(a1, a2)
            -- Line: 157
            -- upvalues: a5 (val), a6 (val), createEditableInstancesForContext (upval), validateInternal (upval)
            -- upvalues: LegacyValidationAdapter (upval), u72 (val), destroyEditableInstances (upval), u63 (ref)
            -- upvalues: u165 (ref)
            -- types: a1: table, a2: number
            local v1, v2, v3

            if a1.status == "finished" then
                return
            end

            assert(a1.instance ~= nil, "Unfinished piece doesn't have an instnace")

            local v4 = {a1.instance}
            local v5 = {
                allowUnreviewedAssets = false,
                isServer = false,
                isAsync = false,
                validateMeshPartAccessories = true,
                requireAllFolders = false,
                instances = v4,
                assetTypeEnum = a1.assetType,
                allowEditableInstances = a5,
                bypassFlags = a6,
            }
            local v6, v7 = createEditableInstancesForContext.processAll(v4, a5)

            if v6 then
                local v8
                v5.editableMeshes = v7.editableMeshes
                v5.editableImages = v7.editableImages
                v3, v8 = validateInternal(v5)
                v3, v8 = LegacyValidationAdapter.studioRFUAssetValidation(v5, u72, v3, v8)
                v1 = v3
                v2 = v8

                destroyEditableInstances(v5.editableMeshes, v5.editableImages)
            else
                v2 = v7
                v1 = false
            end

            u63 = table.clone(u63)
            u63.errors = table.clone(u63.errors)

            if not v1 then
                assert(v2 ~= nil, "Failure without errors")

                for i, j in v2 do
                    table.insert(
                        u63.errors,
                        {assetType = a1.assetType, error = {type = "message", message = j}}
                    )
                end
            end

            u63.pieces = table.clone(u63.pieces)
            v3 = u63.pieces[a2]
            v3.status = "finished"

            u165(u63)
        end
    )):andThen(function()
        -- Line: 222
        -- upvalues: a3 (val), ConstantsInterface (upval), u63 (ref), a5 (val), a6 (val)
        -- upvalues: createEditableInstancesForContext (upval), validateFullBody (upval)
        -- upvalues: LegacyValidationAdapter (upval), u72 (val), destroyEditableInstances (upval), u165 (ref)
        if a3 == "Body" then
            local v1, v2, v3
            local v4 = (function(a1) -- Line: 224; upvalues: ConstantsInterface (upval); types: a1: table
                local v1 = {}
                local v2 = nil
                local v3 = nil

                for i, j in a1, v2, v3 do
                    if ConstantsInterface.isBodyPart(j.assetType) then
                        table.insert(
                            v1,
                            {
                                assetTypeEnum = j.assetType,
                                allSelectedInstances = if not j.instance then {} else {j.instance},
                            }
                        )
                    end
                end

                return v1
            end)(u63.pieces)
            local v5 = {
                isServer = false,
                validateMeshPartAccessories = false,
                requireAllFolders = false,
                fullBodyData = v4,
                allowEditableInstances = a5,
                bypassFlags = a6,
            }
            local v6 = {}
            local v7 = nil
            local v8 = nil

            for i, j in v4, v7, v8 do
                for k, n in j.allSelectedInstances do
                    table.insert(v6, n)
                end
            end

            v3, v7 = createEditableInstancesForContext.processAll(v6, a5)

            if v3 then
                local v9
                v5.editableMeshes = v7.editableMeshes
                v5.editableImages = v7.editableImages
                v8, v9 = validateFullBody(v5)
                v8, v9 = LegacyValidationAdapter.studioRFUBundleValidation(v4, Enum.BundleType.BodyParts, v5, u72, v8, v9)
                v1 = v8
                v2 = v9

                destroyEditableInstances(v5.editableMeshes, v5.editableImages)
            else
                v2 = v7
                v1 = false
            end

            if not v1 then
                u63 = table.clone(u63)
                u63.errors = table.clone(u63.errors)

                assert(v2 and #v2 > 0, "There should always be a reason for failure")

                for m, i5 in v2 do
                    table.insert(
                        u63.errors,
                        {error = {type = "message", message = i5}}
                    )
                end
            end

            u165(u63)
        end
    end)):andThen(function() -- Line: 303; upvalues: u63 (ref)
        return u63
    end))
end