-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Cage_Part_Placement.Measure_Cage_Part_Placement
-- Decompile time: 2.49 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local v1 = {
    categories = {ValidationEnums.UploadCategory.LAYERED_CLOTHING},
    fflag = require(Parent.flags.getFFlagUGCValidateAQCagePartPlacement),
}

local function collectViolationDetails(a1) -- Line: 13; types: a1: table
    local v1
    local v2 = {}
    local v3 = 0
    local v4 = a1

    while true do
        v1 = v4[("violation_%*_type"):format(v3)]

        if v1 == nil then
            break
        end

        if v1 ~= "part_vertex_count_mismatch" then
            table.insert(
                v2,
                {
                    violationType = v1,
                    upperPart = v4[("violation_%*_upper_part"):format(v3)] or "unknown",
                    lowerPart = v4[("violation_%*_lower_part"):format(v3)] or "unknown",
                }
            )
        else
            table.insert(
                v2,
                {
                    violationType = v1,
                    partName = v4[("violation_%*_upper_part"):format(v3)] or "unknown",
                    expectedCount = v4[("violation_%*_expected_vertex_count"):format(v3)] or "?",
                    actualCount = v4[("violation_%*_actual_vertex_count"):format(v3)] or "?",
                }
            )
        end

        v3 = v3 + 1
    end

    return v2
end

function v1.run(a1, a2) -- Line: 40; upvalues: ErrorSourceStrings (val), collectViolationDetails (val)
    local Measure_Cage_Part_Placement = a2.aqsSummaryData.Measure_Cage_Part_Placement

    if Measure_Cage_Part_Placement == nil then
        a1:warn(
            ErrorSourceStrings.Keys.AQSWarn_MissingData,
            {measureName = "Measure_Cage_Part_Placement"}
        )
        return
    end

    local v1 = nil
    local v2 = nil
    local v3 = a1

    for i, j in Measure_Cage_Part_Placement, v1, v2 do
        if i ~= "measurement_score" then
            if j ~= nil and j.score ~= nil then
                if tonumber(j.score) ~= 100 then
                    for k, n in (collectViolationDetails(j)) do
                        if n.violationType ~= "part_vertex_count_mismatch" then
                            v3:fail(
                                ErrorSourceStrings.Keys.AQSFail_CagePartPlacement,
                                {
                                    cageName = i,
                                    upperPart = n.upperPart,
                                    lowerPart = n.lowerPart,
                                }
                            )
                        else
                            v3:fail(
                                ErrorSourceStrings.Keys.AQSFail_CagePartVertexCount,
                                {
                                    cageName = i,
                                    partName = n.partName,
                                    expectedCount = n.expectedCount,
                                    actualCount = n.actualCount,
                                }
                            )
                        end
                    end
                end

                continue
            end

            v3:warn(
                ErrorSourceStrings.Keys.AQSWarn_MissingData,
                {measureName = "Measure_Cage_Part_Placement"}
            )

            return
        end
    end
end

return v1