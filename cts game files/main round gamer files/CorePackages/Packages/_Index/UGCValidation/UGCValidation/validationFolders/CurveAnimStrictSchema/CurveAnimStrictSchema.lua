-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimStrictSchema.CurveAnimStrictSchema
-- Decompile time: 2.28 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local buildStaticCurveAnimationSchema = require(Parent.util.buildStaticCurveAnimationSchema)
local validateInstanceTreeAgainstSchema = require(Parent.util.validateInstanceTreeAgainstSchema)
local CurveAnimationHierarchyUtils = require(Parent.util.CurveAnimationHierarchyUtils)
local getFFlagUGCValidateCurveAnimStrictSchema = require(Parent.flags.getFFlagUGCValidateCurveAnimStrictSchema)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {ValidationEnums.SharedDataMember.curveAnimations},
    fflag = getFFlagUGCValidateCurveAnimStrictSchema,
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
}

local function validateNoBodyPartDuplicates(a1, a2)
    -- Line: 27
    -- upvalues: CurveAnimationHierarchyUtils (val), ErrorSourceStrings (val)
    -- types: a1: userdata
    local v1 = {}

    for i, j in a1:GetDescendants() do
        if j:IsA("Folder") and CurveAnimationHierarchyUtils.isBodyPartFolderNameValid(j.Name) then
            if v1[j.Name] then
                a2:fail(
                    ErrorSourceStrings.Keys.CurveAnim_DuplicateBodyPartFolder,
                    {bodyPartName = j.Name, instancePath = j:GetFullName()}
                )
            end

            v1[j.Name] = true
        end
    end
end

function v1.run(a1, a2)
    -- Line: 42
    -- upvalues: buildStaticCurveAnimationSchema (val), validateInstanceTreeAgainstSchema (val)
    -- upvalues: ErrorSourceStrings (val), validateNoBodyPartDuplicates (val)
    local v1

    for i, j in a2.curveAnimations do
        v1 = {
            skipRootClassCheck = true,
            skipInstanceContext = true,
            missingErrorKey = ErrorSourceStrings.Keys.CurveAnim_StrictSchemaViolation,
            unauthorizedErrorKey = ErrorSourceStrings.Keys.CurveAnim_StrictSchemaViolation,
        }
        validateInstanceTreeAgainstSchema(j, buildStaticCurveAnimationSchema, a1, v1)
        validateNoBodyPartDuplicates(j, a1)
    end
end

return v1