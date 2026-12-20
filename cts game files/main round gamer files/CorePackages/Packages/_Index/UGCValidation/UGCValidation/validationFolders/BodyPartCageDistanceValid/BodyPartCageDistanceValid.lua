-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.BodyPartCageDistanceValid.BodyPartCageDistanceValid
-- Decompile time: 3.30 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local AssetCalculator = require(Parent.util.AssetCalculator)
local GetFStringUGCValidationMaxCageDistance = require(Parent.flags.GetFStringUGCValidationMaxCageDistance)

return {
    categories = {ValidationEnums.UploadCategory.FULL_BODY},
    requiredData = {
        ValidationEnums.SharedDataMember.renderMeshesData,
        ValidationEnums.SharedDataMember.outerCagesData,
    },
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 21
        -- upvalues: AssetCalculator (val), UGCValidationService (val), GetFStringUGCValidationMaxCageDistance (val)
        -- upvalues: ErrorSourceStrings (val)
        local v1, v2, v3
        local v4 = {}

        for i, j in a2.rootInstance:GetChildren() do
            v4[j.Name] = j
        end

        if next(v4) == nil then
            return
        end

        local v5 = AssetCalculator.calculateAllTransformsForFullBody(v4)
        local v6 = {}

        for k, n in v4 do
            v1 = a2.renderMeshesData[k]
            v2 = a2.outerCagesData[k]

            if v1 ~= nil and v2 ~= nil then
                v3 = n.Size / v1.originalSize
                table.insert(
                    v6,
                    {
                        renderMesh = v1.editable,
                        outerCage = v2.editable,
                        renderMeshTransform = v5[k],
                        outerCageLocalTransform = v2.origin,
                        scale = v3,
                        name = k,
                    }
                )
            end
        end

        if #v6 == 0 then
            return
        end

        local v7, v8 = UGCValidationService:CalculateBodyMaxCageDistance(v6)

        if GetFStringUGCValidationMaxCageDistance.asNumber() < v7 then
            a1:fail(
                ErrorSourceStrings.Keys.BodyPartCageDistanceValid_TooFar,
                {
                    partName = v8,
                    distance = string.format("%.2f", v7),
                    maxDistance = GetFStringUGCValidationMaxCageDistance.asString(),
                }
            )
        end
    end,
}