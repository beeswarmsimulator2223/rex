-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateShoesBundleReadyForUpload
-- Decompile time: 8.08 ms

local Parent = script.Parent.Parent
local Promise = require(Parent.Parent.Promise)

require(Parent.util.BundlesMetadata)
require(Parent.util.Types)

local createEditableInstancesForContext = require(Parent.util.createEditableInstancesForContext)
local destroyEditableInstances = require(Parent.util.destroyEditableInstances)

require(Parent.util.createUGCBodyPartFolders)

local fixUpPreValidation = require(Parent.util.fixUpPreValidation)
local validateInternal = require(Parent.validation.validateInternal)
local validateShoes = require(Parent.validation.validateShoes)

require(Parent.validation.validateBundleReadyForUpload)

local u48 = game:DefineFastFlag("ValidateFullShoesBundleStudio", false)
local LegacyValidationAdapter = require(Parent.util.LegacyValidationAdapter)
local HttpService = game:GetService("HttpService")

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 25
    -- upvalues: Promise (val), fixUpPreValidation (val), HttpService (val), createEditableInstancesForContext (val)
    -- upvalues: validateInternal (val), LegacyValidationAdapter (val), destroyEditableInstances (val), u48 (val)
    -- upvalues: validateShoes (val)
    -- types: a1: userdata, a4: function?, a5: boolean?
    local u144 = a4
        or function() -- Line: 33
        end
    assert(u144 ~= nil, "Luau")

    if not a1:IsA("Model") then
        return (Promise.resolve({
            errors = {{error = {type = "message", message = "Invalid root instance, must be a model"}}},
            pieces = {},
        }))
    end

    local LeftShoeAccessory = a1:FindFirstChild("LeftShoeAccessory")
    local RightShoeAccessory = a1:FindFirstChild("RightShoeAccessory")

    if LeftShoeAccessory
        and LeftShoeAccessory:IsA("Accessory")
        and RightShoeAccessory
        and RightShoeAccessory:IsA("Accessory") then
        local v1, v2, v3, v4
        local v5 = {}
        local LeftShoeAccessory_2 = Enum.AssetType.LeftShoeAccessory
        v5[LeftShoeAccessory_2] = {fixUpPreValidation(LeftShoeAccessory)}
        local RightShoeAccessory_2 = Enum.AssetType.RightShoeAccessory
        v5[RightShoeAccessory_2] = {fixUpPreValidation(RightShoeAccessory)}
        local v6 = {}
        local v7 = {}
        local allowedAssetTypeSettings = a2[a3].allowedAssetTypeSettings
        local v8 = nil
        local v9 = nil

        for i, j in allowedAssetTypeSettings, v8, v9 do
            v2 = assert(Enum.AssetType[i], "Asset type name doesn't map to an enum item")

            if j.isEligibleForUpload then
                v3 = v5[v2]
                v4 = v3 and v3[1]
                v6[v2] = {
                    assetType = v2,
                    instance = v4,
                    settings = j,
                    status = if v4 ~= nil then "pending" else "finished",
                }

                if v4 == nil then
                    table.insert(
                        v7,
                        {assetType = v2, error = {type = "notFound"}}
                    )
                end
            end
        end

        table.insert(
            {},
            v6[Enum.AssetType.LeftShoeAccessory]
        )

        table.insert(v1, v6[Enum.AssetType.RightShoeAccessory])

        local u88 = {errors = v7, pieces = v1}
        u144(u88)

        local u97 = HttpService:GenerateGUID()

        return (((Promise.each(
            v1,
            function(a1, a2)
                -- Line: 124
                -- upvalues: a5 (val), a6 (val), createEditableInstancesForContext (upval), validateInternal (upval)
                -- upvalues: LegacyValidationAdapter (upval), u97 (val), destroyEditableInstances (upval), u88 (ref)
                -- upvalues: u144 (ref)
                -- types: a2: number
                local v1, v2, v3

                if a1.status == "finished" then
                    return
                end

                assert(a1.instance ~= nil, "Unfinished piece doesn't have an instance")

                local v4 = {a1.instance}
                local v5 = {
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
                    v3, v8 = LegacyValidationAdapter.studioRFUAssetValidation(v5, u97, v3, v8)
                    v1 = v3
                    v2 = v8

                    destroyEditableInstances(v5.editableMeshes, v5.editableImages)
                else
                    v2 = v7
                    v1 = false
                end

                u88 = table.clone(u88)
                u88.errors = table.clone(u88.errors)

                if not v1 then
                    assert(v2 ~= nil, "Failure without errors")

                    for i, j in v2 do
                        table.insert(
                            u88.errors,
                            {assetType = a1.assetType, error = {type = "message", message = j}}
                        )
                    end
                end

                u88.pieces = table.clone(u88.pieces)
                v3 = u88.pieces[a2]
                v3.status = "finished"

                u144(u88)
            end
        )):andThen(function()
            -- Line: 184
            -- upvalues: u48 (upval), u88 (ref), a5 (val), a6 (val), createEditableInstancesForContext (upval)
            -- upvalues: validateShoes (upval), LegacyValidationAdapter (upval), u97 (val)
            -- upvalues: destroyEditableInstances (upval), u144 (ref)
            if u48 then
                local v1, v2, v3
                local v4 = (function(a1) -- Line: 186; types: a1: table
                    local v1 = {}
                    local v2 = nil
                    local v3 = nil

                    for i, j in a1, v2, v3 do
                        table.insert(
                            v1,
                            {
                                assetTypeEnum = j.assetType,
                                allSelectedInstances = if not j.instance then {} else {j.instance},
                            }
                        )
                    end

                    return v1
                end)(u88.pieces)
                local v5 = {
                    isServer = false,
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
                    v8, v9 = validateShoes(v5)
                    v8, v9 = LegacyValidationAdapter.studioRFUBundleValidation(v4, Enum.BundleType.Shoes, v5, u97, v8, v9)
                    v1 = v8
                    v2 = v9

                    destroyEditableInstances(v5.editableMeshes, v5.editableImages)
                else
                    v2 = v7
                    v1 = false
                end

                if not v1 then
                    u88 = table.clone(u88)
                    u88.errors = table.clone(u88.errors)

                    assert(v2 and #v2 > 0, "There should always be a reason for failure")

                    for m, i5 in v2 do
                        table.insert(
                            u88.errors,
                            {error = {type = "message", message = i5}}
                        )
                    end
                end
            end

            u144(u88)
        end)):andThen(function() -- Line: 259; upvalues: u88 (ref)
            return u88
        end))
    end

    return (Promise.resolve({
        errors = {
            {
                error = {
                    type = "message",
                    message = "Shoes must of type 'Accessory' and names must be 'LeftShoeAccessory' and 'RightShoeAccessory'",
                },
            },
        },
        pieces = {},
    }))
end