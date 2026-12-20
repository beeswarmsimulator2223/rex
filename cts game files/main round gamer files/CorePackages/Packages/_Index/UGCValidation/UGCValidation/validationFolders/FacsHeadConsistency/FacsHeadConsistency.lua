-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.FacsHeadConsistency.FacsHeadConsistency
-- Decompile time: 2.26 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local UGCValidationService = game:GetService("UGCValidationService")
local u26 = game:DefineFastInt("UGCValidationMinimumHeadSizePercentAcrossFacs", 95)
local u32 = game:DefineFastInt("UGCValidationMaximumHeadSizePercentAcrossFacs", 120)

return {
    fflag = require(Parent.flags.getEngineFeatureEngineUGCValidateMinMaxMeshSizeAcrossAllFacs),
    categories = {ValidationEnums.UploadCategory.DYNAMIC_HEAD},
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    expectedFailures = {"Asset_EF_HeadWithExpandingFacs", "Asset_EF_HeadWithShrinkingFacs"},
    run = function(a1, a2) -- Line: 16; upvalues: UGCValidationService (val), u26 (val), ErrorSourceStrings (val), u32 (val)
        local Head = a2.renderMeshesData.Head
        local MinAndMaxMeshSizeAcrossAllFacs = UGCValidationService:GetMinAndMaxMeshSizeAcrossAllFacs(Head.editable)
        local v1, v2 = unpack(MinAndMaxMeshSizeAcrossAllFacs)
        local v3 = 100 * v1 / Head.originalSize
        local v4 = math.floor((math.min(v3.X, v3.Y, v3.Z)))

        if v4 < u26 then
            a1:fail(
                ErrorSourceStrings.Keys.FacsShrinksHead,
                {modPercent = v4}
            )
        end

        local v5 = 100 * v2 / Head.originalSize
        local v6 = math.ceil((math.max(v5.X, v5.Y, v5.Z)))

        if u32 < v6 then
            a1:fail(
                ErrorSourceStrings.Keys.FacsExpandsHead,
                {modPercent = v6}
            )
        end
    end,
}