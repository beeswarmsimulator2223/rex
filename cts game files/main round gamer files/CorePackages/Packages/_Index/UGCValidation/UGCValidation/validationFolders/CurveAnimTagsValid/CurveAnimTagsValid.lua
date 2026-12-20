-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimTagsValid.CurveAnimTagsValid
-- Decompile time: 2.78 ms

local CollectionService = game:GetService("CollectionService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {ValidationEnums.SharedDataMember.curveAnimations},
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
}

local function isTimeStamp(a1) -- Line: 20; types: a1: string
    if #a1 > 30 then
        return false
    end

    return string.match(a1, "^[0-9]+$") ~= nil
end

function v1.run(a1, a2) -- Line: 28; upvalues: CollectionService (val), ErrorSourceStrings (val)
    local Descendants, Tags, v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in a2.curveAnimations, v4, v5 do
        for k, n in j:GetChildren() do
            Descendants = n:GetDescendants()
            table.insert(Descendants, n)

            v2 = {}

            for m, i5 in Descendants do
                if #CollectionService:GetTags(i5) > 0 then
                    table.insert(v2, (i5:GetFullName()))
                end
            end

            if #v2 > 0 then
                v6:fail(
                    ErrorSourceStrings.Keys.InstanceTagsFound,
                    {ProblematicDescendantPaths = table.concat(v2, ", ")}
                )
                return
            end
        end

        Tags = CollectionService:GetTags(j)
        v3 = #Tags

        if v3 > 0 then
            if not (v3 > 1) then
                v1 = Tags[1]

                if if not (#v1 > 30) then string.match(v1, "^[0-9]+$") ~= nil else false then
                    continue
                end
            end

            v6:fail(ErrorSourceStrings.Keys.CurveAnim_InvalidTags)

            return
        end
    end
end

return v1