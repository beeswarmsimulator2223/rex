-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.NoExtraTags.NoExtraTags
-- Decompile time: 3.21 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local CollectionService = game:GetService("CollectionService")
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateNoExtraTagsRequireHsrAssets = require(Parent.flags.getFFlagUGCValidateNoExtraTagsRequireHsrAssets)
local v1 = {
    categories = Constants.AllAssetUploadCategories,
    requiredData = if not getFFlagUGCValidateNoExtraTagsRequireHsrAssets() then
        {ValidationEnums.SharedDataMember.rootInstance}
    else
        {
            ValidationEnums.SharedDataMember.rootInstance,
            ValidationEnums.SharedDataMember.hsrAssets,
        },
    expectedFailures = {"Asset_EF_TaggedJacket", "Bundle_EF_BodyWithLLLTagged.LeftLeg"},
}

local function collectTaggedPaths(a1, a2)
    -- Line: 22
    -- upvalues: CollectionService (val)
    -- types: a1: userdata, a2: table
    local Descendants = a1:GetDescendants()
    table.insert(Descendants, a1)

    for i, j in Descendants do
        if #CollectionService:GetTags(j) > 0 then
            table.insert(a2, (j:GetFullName()))
        end
    end
end

function v1.run(a1, a2)
    -- Line: 32
    -- upvalues: collectTaggedPaths (val), getFFlagUGCValidateNoExtraTagsRequireHsrAssets (val)
    -- upvalues: ErrorSourceStrings (val)
    local v1
    local v2 = {}

    collectTaggedPaths(a2.rootInstance, v2)

    if not getFFlagUGCValidateNoExtraTagsRequireHsrAssets() then
        local hsrAssets_2 = a2.hsrAssets

        if type(hsrAssets_2) == "table" then
            v1 = nil
            local v3 = nil

            for i, j in hsrAssets_2, v1, v3 do
                if type(j) == "table" then
                    for k, n in j do
                        collectTaggedPaths(n, v2)
                    end
                end
            end
        end
    else
        local v4 = nil
        v1 = nil

        for m, i5 in a2.hsrAssets, v4, v1 do
            for i6, i7 in i5 do
                collectTaggedPaths(i7, v2)
            end
        end
    end

    if #v2 > 0 then
        a1:fail(
            ErrorSourceStrings.Keys.InstanceTagsFound,
            {ProblematicDescendantPaths = table.concat(v2, ", ")}
        )
    end
end

return v1