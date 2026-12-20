-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.NoMeshBelowFeet.NoMeshBelowFeet
-- Decompile time: 3.35 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local BoundsCalculator = require(Parent.util.BoundsCalculator)
local getFFlagUGCValidateNoMeshBelowFeet = require(Parent.flags.getFFlagUGCValidateNoMeshBelowFeet)

game:DefineFastString("UGCValidateMaxMeshBelowFeet", "0.1")

local v1 = {
    categories = {ValidationEnums.UploadCategory.FULL_BODY},
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.renderMeshesData,
    },
    fflag = getFFlagUGCValidateNoMeshBelowFeet,
    expectedFailures = {},
}
local u43 = {
    Constants.NAMED_R15_BODY_PARTS.LeftUpperLeg,
    Constants.NAMED_R15_BODY_PARTS.LeftLowerLeg,
    Constants.NAMED_R15_BODY_PARTS.LeftFoot,
    Constants.NAMED_R15_BODY_PARTS.RightUpperLeg,
    Constants.NAMED_R15_BODY_PARTS.RightLowerLeg,
    Constants.NAMED_R15_BODY_PARTS.RightFoot,
}
local u56 = {
    Constants.NAMED_R15_BODY_PARTS.Head,
    Constants.NAMED_R15_BODY_PARTS.UpperTorso,
    Constants.NAMED_R15_BODY_PARTS.LowerTorso,
    Constants.NAMED_R15_BODY_PARTS.LeftUpperArm,
    Constants.NAMED_R15_BODY_PARTS.LeftLowerArm,
    Constants.NAMED_R15_BODY_PARTS.LeftHand,
    Constants.NAMED_R15_BODY_PARTS.RightUpperArm,
    Constants.NAMED_R15_BODY_PARTS.RightLowerArm,
    Constants.NAMED_R15_BODY_PARTS.RightHand,
}

local function getMeshBottom(a1, a2) -- Line: 53; types: a1: table, a2: string
    local v1 = a1[a2]
    local minMeshCorner = v1 and v1.boundsData.minMeshCorner

    if minMeshCorner then
        return minMeshCorner.Y
    end

    return nil
end

function v1.run(a1, a2) -- Line: 59; upvalues: BoundsCalculator (val), u43 (val), u56 (val), ErrorSourceStrings (val)
    local Y, Y_2, minMeshCorner, minMeshCorner_2, v1, v2, v3, v4
    local v5 = {}

    for i, j in a2.rootInstance:GetChildren() do
        if j:IsA("MeshPart") then
            v5[j.Name] = j
        end
    end

    v3, _, v4 = BoundsCalculator.calculateIndividualFullBodyPartsDataFromData(v5, a2.renderMeshesData)

    if not v3 then
        a1:fetchError("Failed to calculate full body part bounds")
        return
    end

    local v6 = nil
    local v7 = nil
    local v8 = nil

    for k, n in u43, v7, v8 do
        v1 = v4[n]
        minMeshCorner_2 = v1 and v1.boundsData.minMeshCorner
        Y_2 = if not minMeshCorner_2 then nil else minMeshCorner_2.Y

        if Y_2 then
            if v6 == nil or Y_2 < v6 then
                v6 = Y_2
            end
        end
    end

    if v6 == nil then
        return
    end

    local v9 = tonumber((game:GetFastString("UGCValidateMaxMeshBelowFeet")))
    v8 = nil
    local v10 = nil

    for m, i5 in u56, v8, v10 do
        v2 = v4[i5]
        minMeshCorner = v2 and v2.boundsData.minMeshCorner
        Y = if not minMeshCorner then nil else minMeshCorner.Y

        if Y ~= nil then
            v2 = v6 - Y

            if v9 < v2 then
                a1:fail(
                    ErrorSourceStrings.Keys.NoMeshBelowFeet_PartBelowFeet,
                    {
                        partName = i5,
                        distance = string.format("%.2f", v2),
                        maxDistance = string.format("%.2f", v9),
                    },
                    v5[i5]
                )
            end
        end
    end
end

return v1