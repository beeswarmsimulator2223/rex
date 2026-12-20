-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Util.LocalSignUpDisplayNameValidator
-- Decompile time: 1.64 ms

local Parent = script:FindFirstAncestor("AuthSignup").Parent
local AuthCommon = require(Parent.AuthCommon)
local ArgCheck = require(Parent.ArgCheck)
local UsernameIssue = AuthCommon.Enums.UsernameIssue

return {
    isLengthTooShortOrTooLong = function(a1) -- Line: 10; upvalues: ArgCheck (val)
        ArgCheck.isType(a1, "string", "displayName passed into isLengthTooShortOrTooLong")

        local v1 = string.len(a1)
        local v2 = true

        if not (v1 < 3) then
            v2 = v1 > 20
        end

        return v2
    end,
    hasBoundingUnderscore = function(a1) -- Line: 17; upvalues: ArgCheck (val)
        ArgCheck.isType(a1, "string", "displayName passed into hasBoundingUnderscore")

        local v1 = true

        if string.sub(a1, 1, 1) ~= "_" then
            v1 = string.sub(a1, -1) == "_"
        end

        return v1
    end,
    hasMultipleUnderscores = function(a1) -- Line: 23; upvalues: ArgCheck (val)
        local v1
        ArgCheck.isType(a1, "string", "displayName passed into hasMultipleUnderscores")

        _, v1 = string.gsub(a1, "_", "")

        return v1 > 1
    end,
    containsInvalidCharacter = function(a1) -- Line: 30; upvalues: ArgCheck (val)
        ArgCheck.isType(a1, "string", "displayName passed into containsInvalidCharacter")
        return utf8.len(a1) == nil
    end,
    locallyValidateDisplayName = function(a1, a2) -- Line: 35; upvalues: ArgCheck (val), UsernameIssue (val)
        ArgCheck.isType(a2, "string", "username passed into locallyValidateDisplayName")

        local v1 = {}
        v1[UsernameIssue.LengthTooShortOrTooLong] = (a1.isLengthTooShortOrTooLong(a2))
        v1[UsernameIssue.BoundingUnderscore] = (a1.hasBoundingUnderscore(a2))
        v1[UsernameIssue.MultipleUnderscores] = (a1.hasMultipleUnderscores(a2))
        v1[UsernameIssue.ContainsInvalidCharacter] = (a1.containsInvalidCharacter(a2))

        return v1
    end,
}