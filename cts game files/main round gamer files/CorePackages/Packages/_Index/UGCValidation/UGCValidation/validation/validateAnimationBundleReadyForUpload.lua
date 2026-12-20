-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateAnimationBundleReadyForUpload
-- Decompile time: 10.95 ms

local Parent = script.Parent.Parent
local Promise = require(Parent.Parent.Promise)
local Constants = require(Parent.Constants)

require(Parent.util.BundlesMetadata)
require(Parent.util.Types)

local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local createEditableInstancesForContext = require(Parent.util.createEditableInstancesForContext)
local destroyEditableInstances = require(Parent.util.destroyEditableInstances)

require(Parent.validation.validateBundleReadyForUpload)

local LegacyValidationAdapter = require(Parent.util.LegacyValidationAdapter)
local HttpService = game:GetService("HttpService")

local function hasExactStringValueNames(a1, a2) -- Line: 21; types: a1: userdata, a2: table
    local v1 = {}

    for i, j in a2 do
        v1[j] = true
    end

    local v2 = {}

    for k, n in a1:GetChildren() do
        if n:IsA("StringValue") then
            if v1[n.Name] and not v2[n.Name] then
                v2[n.Name] = true
                continue
            end

            return false
        end
    end

    for m, i5 in a2 do
        if not v2[i5] then
            return false
        end
    end

    return true
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 46
    -- upvalues: Promise (val), Constants (val), hasExactStringValueNames (val), ErrorSourceStrings (val)
    -- upvalues: HttpService (val), createEditableInstancesForContext (val), LegacyValidationAdapter (val)
    -- upvalues: destroyEditableInstances (val)
    -- types: a1: userdata, a3: string, a4: function?, a5: boolean?
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local u308 = a4
        or function() -- Line: 54
        end

    assert(u308 ~= nil, "Luau")

    if not a1:IsA("Model") then
        return (Promise.resolve({
            errors = {{error = {type = "message", message = "Invalid root instance, must be a model"}}},
            pieces = {},
        }))
    end

    local v11 = {}

    if not Constants.ANIMATION_ASSET_INFO then
        v1, v7 = a2, a3
    else
        local v12, v13
        v8 = {}
        v9 = {}
        v10 = {}
        local ANIMATION_ASSET_INFO = Constants.ANIMATION_ASSET_INFO
        v2 = nil
        v3 = nil
        v12, v1, v7 = a1, a2, a3

        for i, j in ANIMATION_ASSET_INFO, v2, v3 do
            v4 = false

            for k, n in v12:GetChildren() do
                v13 = false

                if n.Name == "R15Anim" then
                    v13 = n:IsA("Folder") and hasExactStringValueNames(n, j.stringValueNames)
                end

                if not v10[n] and v13 then
                    v11[i] = {n}
                    v10[n] = true
                    v4 = true
                    break
                end
            end

            if not v4 then
                table.insert(v9, i.Name)
            end
        end

        for m, i5 in v12:GetChildren() do
            if not v10[i5] and i5.Name ~= "R15Anim" then
                table.insert(v8, i5.Name)
            end
        end

        if #v9 > 0 then
            return (Promise.resolve({
                errors = {
                    {
                        error = {
                            type = "message",
                            message = string.gsub(ErrorSourceStrings.Values.AnimationPack_InvalidR15AnimChildren, "{missingAnimationTypes}", table.concat(v9, ", ")),
                        },
                    },
                },
                pieces = {},
            }))
        end

        if #v8 > 0 then
            return (Promise.resolve({
                errors = {
                    {
                        error = {
                            type = "message",
                            message = string.gsub(ErrorSourceStrings.Values.AnimationPack_UnexpectedBundleChildren, "{unexpectedNames}", table.concat(v8, ", ")),
                        },
                    },
                },
                pieces = {},
            }))
        end
    end

    v8 = {}
    v9 = {}
    v10 = {}
    local allowedAssetTypeSettings = v1[v7].allowedAssetTypeSettings
    v2 = nil
    v3 = nil

    for i6, i7 in allowedAssetTypeSettings, v2, v3 do
        v4 = assert(Enum.AssetType[i6], "Asset type name doesn't map to an enum item")

        if i7.isEligibleForUpload then
            v5 = v11[v4]
            v6 = v5 and v5[1]
            v8[v4] = {
                assetType = v4,
                instance = v6,
                settings = i7,
                status = if v6 ~= nil then "pending" else "finished",
            }

            if v6 == nil then
                table.insert(
                    v9,
                    {assetType = v4, error = {type = "notFound"}}
                )
            end
        end
    end

    if Constants.ANIMATION_ASSET_INFO then
        for i8, i9 in Constants.ANIMATION_ASSET_INFO do
            if v8[i8] then
                table.insert(v10, v8[i8])
            end
        end
    end

    local u237 = {errors = v9, pieces = v10}
    u308(u237)

    local u251 = HttpService:GenerateGUID()

    return (((Promise.each(
        v10,
        function(a1, a2)
            -- Line: 208
            -- upvalues: a5 (val), a6 (val), createEditableInstancesForContext (upval), LegacyValidationAdapter (upval)
            -- upvalues: u251 (val), destroyEditableInstances (upval), u237 (ref), u308 (ref)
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
                v3, v8 = LegacyValidationAdapter.studioRFUAssetValidation(v5, u251, true, nil)
                v1 = v3
                v2 = v8

                destroyEditableInstances(v5.editableMeshes, v5.editableImages)
            else
                v2 = v7
                v1 = false
            end

            u237 = table.clone(u237)
            u237.errors = table.clone(u237.errors)

            if not v1 then
                assert(v2 ~= nil, "Failure without errors")

                for i, j in v2 do
                    table.insert(
                        u237.errors,
                        {assetType = a1.assetType, error = {type = "message", message = j}}
                    )
                end
            end

            u237.pieces = table.clone(u237.pieces)
            v3 = u237.pieces[a2]
            v3.status = "finished"

            u308(u237)
        end
    )):andThen(function()
        -- Line: 267
        -- upvalues: u237 (ref), a5 (val), a6 (val), createEditableInstancesForContext (upval)
        -- upvalues: LegacyValidationAdapter (upval), u251 (val), destroyEditableInstances (upval), u308 (ref)
        local v1, v2, v3
        local v4 = (function(a1) -- Line: 268; types: a1: table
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
        end)(u237.pieces)
        local v5 = {isServer = false, fullBodyData = v4, allowEditableInstances = a5, bypassFlags = a6}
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
            v8, v9 = LegacyValidationAdapter.studioRFUBundleValidation(v4, Enum.BundleType.Animations, v5, u251, true, nil)
            v1 = v8
            v2 = v9

            destroyEditableInstances(v5.editableMeshes, v5.editableImages)
        else
            v2 = v7
            v1 = false
        end

        if not v1 then
            u237 = table.clone(u237)
            u237.errors = table.clone(u237.errors)

            assert(v2 and #v2 > 0, "There should always be a reason for failure")

            for m, i5 in v2 do
                table.insert(
                    u237.errors,
                    {error = {type = "message", message = i5}}
                )
            end
        end

        u308(u237)
    end)):andThen(function() -- Line: 339; upvalues: u237 (ref)
        return u237
    end))
end