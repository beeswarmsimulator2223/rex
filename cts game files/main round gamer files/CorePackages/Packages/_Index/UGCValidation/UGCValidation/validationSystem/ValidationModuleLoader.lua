-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationSystem.ValidationModuleLoader
-- Decompile time: 7.93 ms

local Name, Name_2, _error, _error_2, _error_3, categories, conditionalData, expectedFailures, knownAqsUserErrors,
    prereqTests, requiredData, v1, v2, v3, v4, v5
local Parent = script.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local getFFlagUGCValidateAQSRequiresOnlySummary = require(Parent.flags.getFFlagUGCValidateAQSRequiresOnlySummary)
local validationFolders = Parent.validationFolders
local assetQualityFolders = Parent.assetQualityFolders
local v6 = {}
local v7 = {
    ValidationEnums.SharedDataMember.aqsSummaryData,
    ValidationEnums.SharedDataMember.renderMeshesData,
    ValidationEnums.SharedDataMember.innerCagesData,
    ValidationEnums.SharedDataMember.outerCagesData,
    ValidationEnums.SharedDataMember.meshTextures,
}
local v8 = {}

for i, j in ValidationEnums.ValidationModule do
    v8[j] = validationFolders
end

for k, n in ValidationEnums.AssetQualityCheck do
    v8[n] = assetQualityFolders
end

local u522 = {}
local v9 = nil
local v10 = nil

for m, i5 in ValidationEnums, v9, v10 do
    u522[m] = {}

    if typeof(i5) == "table" then
        for i6, i7 in i5 do
            u522[m][i6] = true
        end
    end
end

local function tableOnlyHasExistingEnums(a1, a2, a3)
    -- Line: 51
    -- upvalues: u522 (val)
    -- types: a1: string, a2: table, a3: string
    if typeof(a2) ~= "table" then
        error((("Invalid config option %* inside of %* - expected to be table"):format(a3, a1)))
    end

    for i, j in a2 do
        if not u522[a3][j] then
            error((("Invalid config option %* in %* inside of %*"):format(j, a3, a1)))
        end
    end
end

local function defaultFlagCheck() -- Line: 63
    return true
end

local function defaultShadowCheck() -- Line: 67
    return false
end

local u573 = {}
local v11 = nil
local v12 = nil

for i8, i9 in v8, v11, v12 do
    v1 = i9:FindFirstChild(i8)

    if v1 == nil then
        _error = error
        Name = i9.Name

        _error((("%* validation folder is missing from %*"):format(i8, Name)))
    end

    v2 = v1:FindFirstChild(i8)

    if v2 == nil or not v2:IsA("ModuleScript") then
        _error_2 = error
        Name_2 = i9.Name

        _error_2((("%*.lua validation file is missing from %*/%*"):format(i8, Name_2, i8)))
    end

    v3 = require(v2)

    for i10, i11 in v3 do
        if typeof(i10) ~= "string" then
            _error_3 = error
            v5 = tostring(i10)

            _error_3((("%*.lua contains non-string key %*"):format(i8, v5)))
        elseif not u522.ValidationConfig[i10] then
            error((("%*.lua contains unexpected member %*. Check for typos or add an extra ValidationEnums.ValidationConfig"):format(i8, i10)))
        end
    end

    v3.fflag = v3.fflag or defaultFlagCheck
    v3.shadowFlag = v3.shadowFlag or defaultShadowCheck
    categories = v3.categories or {}
    v3.categories = categories
    requiredData = v3.requiredData or {}
    v3.requiredData = requiredData
    conditionalData = v3.conditionalData or {}
    v3.conditionalData = conditionalData
    prereqTests = v3.prereqTests or {}
    v3.prereqTests = prereqTests
    expectedFailures = v3.expectedFailures or {}
    v3.expectedFailures = expectedFailures
    knownAqsUserErrors = v3.knownAqsUserErrors or {}
    v3.knownAqsUserErrors = knownAqsUserErrors
    v3.isAssetQualityModule = i9 == assetQualityFolders

    if v3.isAssetQualityModule then
        for i12, i13 in if not getFFlagUGCValidateAQSRequiresOnlySummary() then
            v7
        else
            {ValidationEnums.SharedDataMember.aqsSummaryData} do
            if not table.find(v3.requiredData, i13) then
                table.insert(v3.requiredData, i13)
            end
        end
    end

    if v3.run == nil or typeof(v3.run) ~= "function" then
        error((("Missing module run function in %*"):format(i8)))
    end

    v4 = {
        __index = function(a1, a2) -- Line: 127; upvalues: i8 (val)
            error((("Invalid ValidationConfig %* used on the module %*"):format(a2, i8)))
        end,
    }
    setmetatable(v3, v4)

    if typeof(v3.fflag) ~= "function" or typeof((v3.fflag())) ~= "boolean" then
        error((("Invalid FFlag config in %*"):format(i8)))
    end

    if typeof(v3.shadowFlag) ~= "function" or typeof((v3.shadowFlag())) ~= "boolean" then
        error((("Invalid shadowFlag config in %*"):format(i8)))
    end

    tableOnlyHasExistingEnums(i8, v3.categories, "UploadCategory")
    tableOnlyHasExistingEnums(i8, v3.requiredData, "SharedDataMember")
    tableOnlyHasExistingEnums(i8, v3.conditionalData, "SharedDataMember")
    tableOnlyHasExistingEnums(i8, v3.prereqTests, "ValidationModule")

    u573[i8] = v3
end

v6.allModules = u573

function v6.getValidationModule(a1) -- Line: 150; upvalues: u573 (val); types: a1: string
    if u573[a1] == nil then
        error((("%* does not exist in the preload table."):format(a1)))
    end

    return u573[a1]
end

return v6