-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimNoScripts.CurveAnimNoScripts
-- Decompile time: 1.07 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {ValidationEnums.SharedDataMember.curveAnimations},
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
    run = function(a1, a2) -- Line: 17; upvalues: ErrorSourceStrings (val)
        local CurveAnim_ContainsScripts
        local v1 = nil
        local v2 = nil

        for i, j in a2.curveAnimations, v1, v2 do
            for k, n in j:GetDescendants() do
                if not n:IsA("Script") and not n:IsA("ModuleScript") then
                    continue
                end

                CurveAnim_ContainsScripts = ErrorSourceStrings.Keys.CurveAnim_ContainsScripts
                v3:fail(CurveAnim_ContainsScripts)

                return
            end
        end
    end,
}