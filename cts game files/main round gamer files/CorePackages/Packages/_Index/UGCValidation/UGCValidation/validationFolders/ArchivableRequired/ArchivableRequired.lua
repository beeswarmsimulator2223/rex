-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.ArchivableRequired.ArchivableRequired
-- Decompile time: 2.15 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getEngineFeatureEngineUGCValidateInstanceTreesEquivalent = require(Parent.flags.getEngineFeatureEngineUGCValidateInstanceTreesEquivalent)
local v1 = {
    categories = Constants.AllUploadCategories,
    requiredData = {ValidationEnums.SharedDataMember.entrypointInput},
    fflag = getEngineFeatureEngineUGCValidateInstanceTreesEquivalent,
}

local function collectAllInstances(a1) -- Line: 23
    local allSelectedInstances, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        allSelectedInstances = {}

        if typeof(j) == "Instance" then
            table.insert(allSelectedInstances, j)
        elseif typeof(j) == "table" and j.allSelectedInstances ~= nil then
            allSelectedInstances = j.allSelectedInstances
        end

        v2 = nil
        v1 = nil

        for k, n in allSelectedInstances, v2, v1 do
            table.insert(v3, n)

            for m, i5 in n:GetDescendants() do
                table.insert(v3, i5)
            end
        end
    end

    return v3
end

function v1.run(a1, a2) -- Line: 44; upvalues: collectAllInstances (val), ErrorSourceStrings (val), Constants (val)
    for i, j in collectAllInstances(a2.entrypointInput) do
        if j.Archivable == false then
            a1:fail(
                ErrorSourceStrings.Keys.PropertyValueInvalid,
                {
                    PropertyName = "Archivable",
                    ExpectedValue = "true",
                    InstancePath = j:GetFullName(),
                    ComparisonMethod = Constants.COMPARISON_METHODS.EXACT_EQ,
                }
            )
        end
    end
end

return v1