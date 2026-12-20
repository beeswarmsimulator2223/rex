-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Thunks.UsernameValidator
-- Decompile time: 10.52 ms

local AuthSignup = script:FindFirstAncestor("AuthSignup")
local Parent = AuthSignup.Parent
local AuthCommon = require(Parent.AuthCommon)
local Cryo = require(Parent.Cryo)
local ArgCheck = require(Parent.ArgCheck)
local Promise = require(Parent.Promise)
local UsernameIssue = AuthCommon.Enums.UsernameIssue
local IssueCondition = AuthCommon.Enums.IssueCondition
local PostUsernameValid = AuthCommon.Http.Requests.PostUsernameValid
local SharedFlags = require(Parent.SharedFlags)
local LocalSignUpUsernameValidator = require(AuthSignup.Util.LocalSignUpUsernameValidator)
local FFlagAllowCurrentUsernameOnSignup = SharedFlags.FFlagAllowCurrentUsernameOnSignup
local GetFFlagFixUsernameValidationAlreadyInUse = SharedFlags.GetFFlagFixUsernameValidationAlreadyInUse
local GetFFlagFixUsernameValidationBackendCriteria = SharedFlags.GetFFlagFixUsernameValidationBackendCriteria
local u35 = {
    [0] = UsernameIssue.None,
    UsernameIssue.AlreadyInUse,
    UsernameIssue.Inappropriate,
    UsernameIssue.LengthTooShortOrTooLong,
    UsernameIssue.BoundingUnderscore,
    UsernameIssue.MultipleUnderscores,
    UsernameIssue.ContainsSpaces,
    UsernameIssue.ContainsInvalidCharacter,
    [10] = UsernameIssue.ContainsPII,
}
local u46 = {
    [UsernameIssue.ContainsInvalidCharacter] = "Authentication.SignUp.Label.UsernameError1",
    [UsernameIssue.LengthTooShortOrTooLong] = "Authentication.SignUp.Label.UsernameError2",
    [UsernameIssue.AlreadyInUse] = "Authentication.SignUp.Label.UsernameError3",
    [UsernameIssue.Inappropriate] = "Authentication.SignUp.Label.UsernameError4",
    [UsernameIssue.BoundingUnderscore] = "Authentication.SignUp.Label.UsernameError5",
    [UsernameIssue.MultipleUnderscores] = "Authentication.SignUp.Label.UsernameError6",
    [UsernameIssue.ContainsPII] = "Authentication.SignUp.Label.UsernameError7",
}

local function resetNonHiddenIssuesToProblematic(a1) -- Line: 64; upvalues: Cryo (val), IssueCondition (val)
    local v1 = Cryo.Dictionary.join(a1)

    for k, v in pairs(v1) do
        if v ~= IssueCondition.Hidden then
            v1[k] = IssueCondition.Problematic
        end
    end

    return v1
end

local function validateFunction(a1, a2, a3, a4, a5)
    -- Line: 76
    -- upvalues: ArgCheck (val), Promise (val), resetNonHiddenIssuesToProblematic (val), Cryo (val)
    -- upvalues: LocalSignUpUsernameValidator (val), IssueCondition (val)
    -- upvalues: GetFFlagFixUsernameValidationBackendCriteria (val), GetFFlagFixUsernameValidationAlreadyInUse (val)
    -- upvalues: PostUsernameValid (val), u35 (val), UsernameIssue (val)
    return function(a1_2)
        -- Line: 77
        -- upvalues: ArgCheck (upval), a2 (val), a3 (val), a4 (val), Promise (upval)
        -- upvalues: resetNonHiddenIssuesToProblematic (upval), Cryo (upval), LocalSignUpUsernameValidator (upval)
        -- upvalues: IssueCondition (upval), GetFFlagFixUsernameValidationBackendCriteria (upval)
        -- upvalues: GetFFlagFixUsernameValidationAlreadyInUse (upval), PostUsernameValid (upval), a1 (val), a5 (val)
        -- upvalues: u35 (upval), UsernameIssue (upval)
        local Resolved, v1
        ArgCheck.isType(a2, "string", "username passed into UsernameValidator.validateFunction")
        ArgCheck.isType(a3, "string", "birthday passed into UsernameValidator.validateFunction")
        ArgCheck.isType(a4, "table", "previousIssues passed into UsernameValidator.validateFunction")

        if a2 == "" then
            return Promise.resolve({
                InputValid = false,
                Input = a2,
                IssueCondition = resetNonHiddenIssuesToProblematic(a4),
            })
        end

        local u161 = Cryo.Dictionary.join(a4)
        local v2 = LocalSignUpUsernameValidator:locallyValidateUsername(a2)
        local v3 = false

        for k, v in pairs(v2) do
            if v then
                v3 = true
                break
            end
        end

        if not v3 then
            local Hidden

            for k2, i in pairs(u161) do
                Hidden = not (i ~= IssueCondition.Hidden) and IssueCondition.Hidden
                    or IssueCondition.Resolved
                u161[k2] = Hidden
            end

            return (PostUsernameValid(a1, a2, a3, a5)):andThen(
                function(a1)
                    -- Line: 136
                    -- upvalues: u35 (upval), UsernameIssue (upval), u161 (val), IssueCondition (upval), Promise (upval)
                    -- upvalues: a2 (upval)
                    local responseBody = a1 and a1.responseBody and a1.responseBody.code
                    local v1 = u35[responseBody]

                    if not v1 then
                        warn("UsernameValidator.validateFunction() Received unrecognized response code: ", responseBody)
                    elseif v1 == UsernameIssue.ContainsSpaces then
                        u161[UsernameIssue.ContainsInvalidCharacter] = IssueCondition.Problematic
                    elseif v1 ~= UsernameIssue.None then
                        u161[v1] = IssueCondition.Problematic
                    end

                    return Promise.resolve({
                        Input = a2,
                        InputValid = v1 == UsernameIssue.None,
                        IssueCondition = u161,
                    })
                end,
                function(a1) -- Line: 158; upvalues: Promise (upval), a2 (upval), u161 (val)
                    return Promise.resolve({InputValid = true, Input = a2, IssueCondition = u161})
                end
            )
        end

        for k3, j in pairs(a4) do
            v1 = v2[k3]

            if j ~= IssueCondition.Hidden then
                if j ~= IssueCondition.Hidden then
                    if not GetFFlagFixUsernameValidationBackendCriteria() then
                        if not GetFFlagFixUsernameValidationAlreadyInUse() or v1 ~= nil then
                            Resolved = not (v1 ~= false) and IssueCondition.Resolved
                                or IssueCondition.Problematic
                            u161[k3] = Resolved
                        end
                    elseif v1 == nil then
                        u161[k3] = IssueCondition.Hidden
                    elseif not GetFFlagFixUsernameValidationAlreadyInUse() or v1 ~= nil then
                        Resolved = not (v1 ~= false) and IssueCondition.Resolved
                            or IssueCondition.Problematic
                        u161[k3] = Resolved
                    end
                end
            elseif v1 then
                u161[k3] = IssueCondition.Problematic
            elseif j ~= IssueCondition.Hidden then
                if not GetFFlagFixUsernameValidationBackendCriteria() then
                    if not GetFFlagFixUsernameValidationAlreadyInUse() or v1 ~= nil then
                        Resolved = not (v1 ~= false) and IssueCondition.Resolved
                            or IssueCondition.Problematic
                        u161[k3] = Resolved
                    end
                elseif v1 == nil then
                    u161[k3] = IssueCondition.Hidden
                elseif not GetFFlagFixUsernameValidationAlreadyInUse() or v1 ~= nil then
                    Resolved = not (v1 ~= false) and IssueCondition.Resolved
                        or IssueCondition.Problematic
                    u161[k3] = Resolved
                end
            end
        end

        return Promise.resolve({InputValid = false, Input = a2, IssueCondition = u161})
    end
end

local function isKeptCurrentUsername(a1, a2) -- Line: 169
    local v1 = false

    if a2 ~= nil then
        v1 = false

        if a2 ~= "" then
            v1 = (string.lower(a1)) == string.lower(a2)
        end
    end

    return v1
end

local function resolveAlreadyInUseIfKeptCurrentUsername(a1)
    -- Line: 175
    -- upvalues: UsernameIssue (val), IssueCondition (val), Cryo (val)
    if a1.IssueCondition[UsernameIssue.AlreadyInUse] ~= IssueCondition.Problematic then
        return a1
    end

    local v1 = Cryo.Dictionary.join(a1.IssueCondition)
    v1[UsernameIssue.AlreadyInUse] = IssueCondition.Resolved
    local v2 = true

    for k, v in pairs(v1) do
        if v == IssueCondition.Problematic then
            v2 = false
            break
        end
    end

    return Cryo.Dictionary.join(
        a1,
        {InputValid = v2, IssueCondition = v1}
    )
end

return {
    validateFunction = function(a1, a2, a3, a4)
        -- Line: 197
        -- upvalues: ArgCheck (val), Promise (val), resetNonHiddenIssuesToProblematic (val), Cryo (val)
        -- upvalues: LocalSignUpUsernameValidator (val), IssueCondition (val)
        -- upvalues: GetFFlagFixUsernameValidationBackendCriteria (val), GetFFlagFixUsernameValidationAlreadyInUse (val)
        -- upvalues: PostUsernameValid (val), u35 (val), UsernameIssue (val), FFlagAllowCurrentUsernameOnSignup (val)
        -- upvalues: resolveAlreadyInUseIfKeptCurrentUsername (val)
        local v1 = a4 or {}
        local birthday = v1.birthday
        local context = v1.context

        local function u10(a1_2)
            -- Line: 77
            -- upvalues: ArgCheck (upval), a2 (val), birthday (val), a3 (val), Promise (upval)
            -- upvalues: resetNonHiddenIssuesToProblematic (upval), Cryo (upval), LocalSignUpUsernameValidator (upval)
            -- upvalues: IssueCondition (upval), GetFFlagFixUsernameValidationBackendCriteria (upval)
            -- upvalues: GetFFlagFixUsernameValidationAlreadyInUse (upval), PostUsernameValid (upval), a1 (val)
            -- upvalues: context (val), u35 (upval), UsernameIssue (upval)
            local Resolved, v1
            ArgCheck.isType(a2, "string", "username passed into UsernameValidator.validateFunction")
            ArgCheck.isType(birthday, "string", "birthday passed into UsernameValidator.validateFunction")
            ArgCheck.isType(a3, "table", "previousIssues passed into UsernameValidator.validateFunction")

            if a2 == "" then
                return Promise.resolve({
                    InputValid = false,
                    Input = a2,
                    IssueCondition = resetNonHiddenIssuesToProblematic(a3),
                })
            end

            local u161 = Cryo.Dictionary.join(a3)
            local v2 = LocalSignUpUsernameValidator:locallyValidateUsername(a2)
            local v3 = false

            for k, v in pairs(v2) do
                if v then
                    v3 = true
                    break
                end
            end

            if not v3 then
                local Hidden

                for k2, i in pairs(u161) do
                    Hidden = not (i ~= IssueCondition.Hidden) and IssueCondition.Hidden
                        or IssueCondition.Resolved
                    u161[k2] = Hidden
                end

                return (PostUsernameValid(a1, a2, birthday, context)):andThen(
                    function(a1)
                        -- Line: 136
                        -- upvalues: u35 (upval), UsernameIssue (upval), u161 (val), IssueCondition (upval)
                        -- upvalues: Promise (upval), a2 (upval)
                        local responseBody = a1 and a1.responseBody and a1.responseBody.code
                        local v1 = u35[responseBody]

                        if not v1 then
                            warn("UsernameValidator.validateFunction() Received unrecognized response code: ", responseBody)
                        elseif v1 == UsernameIssue.ContainsSpaces then
                            u161[UsernameIssue.ContainsInvalidCharacter] = IssueCondition.Problematic
                        elseif v1 ~= UsernameIssue.None then
                            u161[v1] = IssueCondition.Problematic
                        end

                        return Promise.resolve({
                            Input = a2,
                            InputValid = v1 == UsernameIssue.None,
                            IssueCondition = u161,
                        })
                    end,
                    function(a1) -- Line: 158; upvalues: Promise (upval), a2 (upval), u161 (val)
                        return Promise.resolve({InputValid = true, Input = a2, IssueCondition = u161})
                    end
                )
            end

            for k3, j in pairs(a3) do
                v1 = v2[k3]

                if j ~= IssueCondition.Hidden then
                    if j ~= IssueCondition.Hidden then
                        if not GetFFlagFixUsernameValidationBackendCriteria() then
                            if not GetFFlagFixUsernameValidationAlreadyInUse() or v1 ~= nil then
                                Resolved = not (v1 ~= false) and IssueCondition.Resolved
                                    or IssueCondition.Problematic
                                u161[k3] = Resolved
                            end
                        elseif v1 == nil then
                            u161[k3] = IssueCondition.Hidden
                        elseif not GetFFlagFixUsernameValidationAlreadyInUse() or v1 ~= nil then
                            Resolved = not (v1 ~= false) and IssueCondition.Resolved
                                or IssueCondition.Problematic
                            u161[k3] = Resolved
                        end
                    end
                elseif v1 then
                    u161[k3] = IssueCondition.Problematic
                elseif j ~= IssueCondition.Hidden then
                    if not GetFFlagFixUsernameValidationBackendCriteria() then
                        if not GetFFlagFixUsernameValidationAlreadyInUse() or v1 ~= nil then
                            Resolved = not (v1 ~= false) and IssueCondition.Resolved
                                or IssueCondition.Problematic
                            u161[k3] = Resolved
                        end
                    elseif v1 == nil then
                        u161[k3] = IssueCondition.Hidden
                    elseif not GetFFlagFixUsernameValidationAlreadyInUse() or v1 ~= nil then
                        Resolved = not (v1 ~= false) and IssueCondition.Resolved
                            or IssueCondition.Problematic
                        u161[k3] = Resolved
                    end
                end
            end

            return Promise.resolve({InputValid = false, Input = a2, IssueCondition = u161})
        end

        if FFlagAllowCurrentUsernameOnSignup then
            local currentUsername = v1.currentUsername
            local v2 = false

            if currentUsername ~= nil then
                v2 = false

                if currentUsername ~= "" then
                    v2 = (string.lower(a2)) == string.lower(currentUsername)
                end
            end

            if v2 then
                return function(a1)
                    -- Line: 206
                    -- upvalues: u10 (val), resolveAlreadyInUseIfKeptCurrentUsername (upval)
                    return (u10(a1)):andThen(resolveAlreadyInUseIfKeptCurrentUsername)
                end
            end
        end

        return u10
    end,
    getIssueMessageList = function() -- Line: 42; upvalues: u46 (val)
        return u46
    end,
    getDefaultIssues = function() -- Line: 46; upvalues: u46 (val), UsernameIssue (val), IssueCondition (val)
        local v1 = {}

        for k in pairs(u46) do
            if k == UsernameIssue.ContainsInvalidCharacter
                or k == UsernameIssue.LengthTooShortOrTooLong then
                v1[k] = IssueCondition.Problematic
            elseif k ~= UsernameIssue.AlreadyInUse then
                v1[k] = IssueCondition.Hidden
            else
                v1[k] = IssueCondition.Problematic
            end
        end

        return v1
    end,
}