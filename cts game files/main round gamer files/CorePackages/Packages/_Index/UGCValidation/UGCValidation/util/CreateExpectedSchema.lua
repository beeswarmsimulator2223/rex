-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.CreateExpectedSchema
-- Decompile time: 4.61 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local Constants = require(Parent.Constants)
local createIndividualBodyPartSchema = require(Parent.util.createIndividualBodyPartSchema)
local createLayeredClothingSchema = require(Parent.util.createLayeredClothingSchema)
local createEyebrowEyelashSchema = require(Parent.util.createEyebrowEyelashSchema)
local createMeshPartAccessorySchema = require(Parent.util.createMeshPartAccessorySchema)
local createMakeupSchema = require(Parent.util.createMakeupSchema)
local createDynamicHeadMeshPartSchema = require(Parent.util.createDynamicHeadMeshPartSchema)
local createAccessorySchema = require(Parent.util.createAccessorySchema)
local createEmoteSchema = require(Parent.util.createEmoteSchema)
local createAnimationSchema = require(Parent.util.createAnimationSchema)
local getUploadCategory = require(Parent.util.getUploadCategory)
local getFFlagUGCValidationEyebrowEyelashCategory = require(Parent.flags.getFFlagUGCValidationEyebrowEyelashCategory)
local u54 = {}

local function getRootInstance(a1) -- Line: 19; upvalues: Constants (val); types: a1: table
    for i, j in a1 do
        if j.Name == Constants.FOLDER_NAMES.R15ArtistIntent then
            return j
        end
    end

    return a1[1]
end

function u54.generateBundleSchema(a1) -- Line: 30; upvalues: Constants (val), getUploadCategory (val), u54 (val)
    local allSelectedInstances, v1, v2
    local v3 = {ClassName = "Folder", _children = {}}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        allSelectedInstances = j.allSelectedInstances
        v2 = allSelectedInstances

        for k, n in v2 do
            if n.Name == Constants.FOLDER_NAMES.R15ArtistIntent then
                v1 = n
                v2 = u54.generateAssetSchema(getUploadCategory(v1, j.assetTypeEnum, nil), j.assetTypeEnum, v1)

                if v2.ClassName ~= "Folder" then
                    table.insert(v3._children, v2)
                else
                    for m, i5 in v2._children do
                        table.insert(v3._children, i5)
                    end
                end

                break
            end
        end

        v2 = u54.generateAssetSchema(getUploadCategory(allSelectedInstances[1], j.assetTypeEnum, nil), j.assetTypeEnum, v1)

        if v2.ClassName ~= "Folder" then
            table.insert(v3._children, v2)
        else
            for i6, i7 in v2._children do
                table.insert(v3._children, i7)
            end
        end
    end

    return v3
end

local function createBodyPartSchema(a1) -- Line: 56; upvalues: Constants (val), createIndividualBodyPartSchema (val)
    local v1 = Constants.ASSET_TYPE_INFO[a1]
    local v2 = {ClassName = "Folder", _children = {}}

    for k in pairs(v1.subParts) do
        table.insert(v2._children, (createIndividualBodyPartSchema(a1, k)))
    end

    return v2
end

local u58 = {}

function u58.EMOTE_ANIMATION(a1, a2) -- Line: 72; upvalues: createEmoteSchema (val); types: a2: userdata
    return createEmoteSchema()
end

function u58.DYNAMIC_HEAD(a1, a2) -- Line: 75; upvalues: createDynamicHeadMeshPartSchema (val); types: a2: userdata
    return createDynamicHeadMeshPartSchema()
end

function u58.TORSO_AND_LIMBS(a1, a2) -- Line: 78; upvalues: createBodyPartSchema (val); types: a2: userdata
    return (createBodyPartSchema(a1))
end

function u58.LAYERED_CLOTHING(a1, a2)
    -- Line: 81
    -- upvalues: getFFlagUGCValidationEyebrowEyelashCategory (val), createEyebrowEyelashSchema (val), Constants (val)
    -- upvalues: createLayeredClothingSchema (val)
    -- types: a2: userdata
    if getFFlagUGCValidationEyebrowEyelashCategory() then
        return createLayeredClothingSchema(Constants.ASSET_TYPE_INFO[a1].attachmentNames)
    end

    if a1 ~= Enum.AssetType.EyebrowAccessory and a1 ~= Enum.AssetType.EyelashAccessory then
        return createLayeredClothingSchema(Constants.ASSET_TYPE_INFO[a1].attachmentNames)
    end

    return createEyebrowEyelashSchema(Constants.ASSET_TYPE_INFO[a1].attachmentNames)
end

function u58.EYEBROW_EYELASH(a1, a2)
    -- Line: 91
    -- upvalues: createEyebrowEyelashSchema (val), Constants (val)
    -- types: a2: userdata
    return createEyebrowEyelashSchema(Constants.ASSET_TYPE_INFO[a1].attachmentNames)
end

function u58.RIGID_ACCESSORY(a1, a2)
    -- Line: 94
    -- upvalues: Constants (val), createMeshPartAccessorySchema (val), createAccessorySchema (val)
    -- types: a2: userdata
    local v1 = Constants.ASSET_TYPE_INFO[a1]

    if a2:FindFirstChildOfClass("MeshPart") then
        return createMeshPartAccessorySchema(v1.attachmentNames)
    end

    return createAccessorySchema(v1.attachmentNames)
end

function u58.MAKEUP(a1, a2) -- Line: 103; upvalues: createMakeupSchema (val); types: a2: userdata
    return createMakeupSchema()
end

function u58.ANIMATION(a1, a2) -- Line: 108; upvalues: createAnimationSchema (val); types: a2: userdata
    return createAnimationSchema(a1)
end

function u54.generateAssetSchema(a1, a2, a3) -- Line: 112; upvalues: u58 (val); types: a1: string, a3: userdata
    return u58[a1](a2, a3)
end

function u54.generateAnimationPackBundleSchema() -- Line: 120; upvalues: Constants (val)
    local v1 = {ClassName = "Model", _children = {}}

    for i in Constants.ANIMATION_ASSET_INFO do
        table.insert(
            v1._children,
            {ClassName = "Folder", Name = "R15Anim", _ignoreDescendants = true}
        )
    end

    return v1
end

return u54