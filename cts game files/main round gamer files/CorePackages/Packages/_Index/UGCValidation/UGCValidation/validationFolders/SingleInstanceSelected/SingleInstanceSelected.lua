-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.SingleInstanceSelected.SingleInstanceSelected
-- Decompile time: 3.02 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local v1 = {}
local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getEngineFeatureEngineUGCValidateInstanceTreesEquivalent = require(Parent.flags.getEngineFeatureEngineUGCValidateInstanceTreesEquivalent)
local UGCValidationService = game:GetService("UGCValidationService")
v1.categories = Constants.AllAssetUploadCategories
v1.requiredData = {
    ValidationEnums.SharedDataMember.entrypointInput,
    ValidationEnums.SharedDataMember.consumerConfig,
    ValidationEnums.SharedDataMember.uploadEnum,
}

local function deepEquals(a1, a2, a3)
    -- Line: 20
    -- upvalues: getEngineFeatureEngineUGCValidateInstanceTreesEquivalent (val), ValidationEnums (val)
    -- upvalues: UGCValidationService (val)
    -- types: a1: userdata, a2: userdata
    if getEngineFeatureEngineUGCValidateInstanceTreesEquivalent()
        and a3 == ValidationEnums.ConsumerEnv.Backend then
        return UGCValidationService:AreInstanceTreesEquivalent(a1, a2)
    end

    return true
end

local function getFoldersMapping(a1) -- Line: 33; types: a1: table
    local v1 = {R15ArtistIntent = true, R15Fixed = true, R6 = true}
    local v2 = {}

    for i, j in a1 do
        if j:IsA("Folder") and v1[j.Name] then
            v2[j.Name] = j
        end
    end

    return v2
end

function v1.run(a1, a2)
    -- Line: 50
    -- upvalues: Constants (val), ErrorSourceStrings (val), getFoldersMapping (val)
    -- upvalues: getEngineFeatureEngineUGCValidateInstanceTreesEquivalent (val), ValidationEnums (val)
    -- upvalues: UGCValidationService (val)
    local entrypointInput = a2.entrypointInput
    local consumerConfig = a2.consumerConfig

    if Constants.AssetUploadsWithFolderStructure[a2.uploadEnum.assetType]
        and consumerConfig.enforceR15FolderStructure then
        if #entrypointInput ~= 3 then
            a1:fail(ErrorSourceStrings.Keys.FolderStructureMismatch)
            return
        end

        local v1 = getFoldersMapping(entrypointInput)

        if v1.R15ArtistIntent
            and v1.R15Fixed
            and v1.R6
            and #v1.R6:GetChildren() == 0 then
            local R15ArtistIntent = v1.R15ArtistIntent
            local R15Fixed = v1.R15Fixed
            local consumerEnv = consumerConfig.consumerEnv

            if if not getEngineFeatureEngineUGCValidateInstanceTreesEquivalent() then
                true
            else
                if consumerEnv ~= ValidationEnums.ConsumerEnv.Backend then
                    true
                else
                    UGCValidationService:AreInstanceTreesEquivalent(R15ArtistIntent, R15Fixed) then
                return
            end
        end

        a1:fail(ErrorSourceStrings.Keys.FolderStructureMismatch)

        return
    end

    if #entrypointInput ~= 1 then
        a1:fail(ErrorSourceStrings.Keys.SelectionCountNotOne)
    end
end

return v1