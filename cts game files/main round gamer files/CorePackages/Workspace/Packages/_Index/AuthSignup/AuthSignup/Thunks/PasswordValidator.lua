-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Thunks.PasswordValidator
-- Decompile time: 5.61 ms

local u31
local Parent = script:FindFirstAncestor("AuthSignup").Parent
local AuthCommon = require(Parent.AuthCommon)
local PostPasswordValid = AuthCommon.Http.Requests.PostPasswordValid
local Promise = require(Parent.Promise)
local PasswordIssue = AuthCommon.Enums.PasswordIssue
local IssueCondition = AuthCommon.Enums.IssueCondition
local SharedFlags = require(Parent.SharedFlags)
local FFlagSignUpPasswordCopyV2 = SharedFlags.FFlagSignUpPasswordCopyV2
local GetFFlagPasswordErrorLength = SharedFlags.GetFFlagPasswordErrorLength

if not FFlagSignUpPasswordCopyV2 then
    u31 = {}
    local Length = PasswordIssue.Length
    u31[Length] = if not GetFFlagPasswordErrorLength() then
        "Authentication.SignUp.Label.PasswordError1"
    else
        "Authentication.SignUp.PasswordErrorLength"
    u31[PasswordIssue.UsernameMatch] = "Authentication.SignUp.Label.PasswordError2"
    u31[PasswordIssue.Simple] = "Authentication.SignUp.Label.PasswordError3"
else
    u31 = {
        [PasswordIssue.Length] = "Authentication.SignUp.Label.PasswordPlaceholder",
        [PasswordIssue.UsernameMatch] = "Authentication.SignUp.Label.PasswordError2.V2",
        [PasswordIssue.Simple] = "Authentication.SignUp.Label.PasswordError3.V2",
    }
end

local function validateFunction(a1, a2, a3, a4)
    -- Line: 42
    -- upvalues: PasswordIssue (val), IssueCondition (val), Promise (val), PostPasswordValid (val)
    return function(a1_2)
        -- Line: 43
        -- upvalues: PasswordIssue (upval), IssueCondition (upval), a4 (val), a2 (val), a3 (val), Promise (upval)
        -- upvalues: PostPasswordValid (upval), a1 (val)
        local u1 = {}
        u1[PasswordIssue.Length] = IssueCondition.Resolved
        u1[PasswordIssue.UsernameMatch] = IssueCondition.Resolved
        local Simple = PasswordIssue.Simple
        local Resolved = not (a4[PasswordIssue.Simple] == IssueCondition.Hidden)
            and IssueCondition.Resolved
            or IssueCondition.Hidden
        u1[Simple] = Resolved

        if a2 ~= nil
            and a3 ~= nil
            and a2 ~= ""
            and a3 ~= ""
            and string.match(a3, "%S") ~= nil then
            return (PostPasswordValid(a1, a2, a3)):andThen(
                function(a1)
                    -- Line: 72
                    -- upvalues: u1 (val), PasswordIssue (upval), IssueCondition (upval), a3 (upval), Promise (upval)
                    local v1 = {}
                    local responseBody = a1 and a1.responseBody and a1.responseBody.code

                    if type(responseBody) ~= "number" then
                        warn("JSON failure")
                    elseif responseBody == 2 then
                        u1[PasswordIssue.Length] = IssueCondition.Problematic
                    elseif responseBody == 3 then
                        u1[PasswordIssue.UsernameMatch] = IssueCondition.Problematic
                    elseif responseBody == 4 or responseBody == 5 then
                        u1[PasswordIssue.Simple] = IssueCondition.Problematic
                    end

                    v1.Input = a3
                    v1.InputValid = responseBody == 0
                    v1.IssueCondition = u1

                    return Promise.resolve(v1)
                end,
                function(a1) -- Line: 94; upvalues: Promise (upval), a3 (upval), u1 (val)
                    return Promise.resolve({InputValid = true, Input = a3, IssueCondition = u1})
                end
            )
        end

        for k in pairs(u1) do
            if u1[k] == IssueCondition.Resolved then
                u1[k] = IssueCondition.Problematic
            end
        end

        return Promise.resolve({InputValid = false, Input = a3, IssueCondition = u1})
    end
end

return {
    validateFunction = function(a1, a2, a3, a4)
        -- Line: 105
        -- upvalues: PasswordIssue (val), IssueCondition (val), Promise (val), PostPasswordValid (val)
        local username = (a4 or {}).username
        return function(a1_2)
            -- Line: 43
            -- upvalues: PasswordIssue (upval), IssueCondition (upval), a3 (val), username (val), a2 (val)
            -- upvalues: Promise (upval), PostPasswordValid (upval), a1 (val)
            local u1 = {}
            u1[PasswordIssue.Length] = IssueCondition.Resolved
            u1[PasswordIssue.UsernameMatch] = IssueCondition.Resolved
            local Simple = PasswordIssue.Simple
            local Resolved = not (a3[PasswordIssue.Simple] == IssueCondition.Hidden)
                and IssueCondition.Resolved
                or IssueCondition.Hidden
            u1[Simple] = Resolved

            if username ~= nil
                and a2 ~= nil
                and username ~= ""
                and a2 ~= ""
                and string.match(a2, "%S") ~= nil then
                return (PostPasswordValid(a1, username, a2)):andThen(
                    function(a1)
                        -- Line: 72
                        -- upvalues: u1 (val), PasswordIssue (upval), IssueCondition (upval), a2 (upval)
                        -- upvalues: Promise (upval)
                        local v1 = {}
                        local responseBody = a1 and a1.responseBody and a1.responseBody.code

                        if type(responseBody) ~= "number" then
                            warn("JSON failure")
                        elseif responseBody == 2 then
                            u1[PasswordIssue.Length] = IssueCondition.Problematic
                        elseif responseBody == 3 then
                            u1[PasswordIssue.UsernameMatch] = IssueCondition.Problematic
                        elseif responseBody == 4 or responseBody == 5 then
                            u1[PasswordIssue.Simple] = IssueCondition.Problematic
                        end

                        v1.Input = a2
                        v1.InputValid = responseBody == 0
                        v1.IssueCondition = u1

                        return Promise.resolve(v1)
                    end,
                    function(a1) -- Line: 94; upvalues: Promise (upval), a2 (upval), u1 (val)
                        return Promise.resolve({InputValid = true, Input = a2, IssueCondition = u1})
                    end
                )
            end

            for k in pairs(u1) do
                if u1[k] == IssueCondition.Resolved then
                    u1[k] = IssueCondition.Problematic
                end
            end

            return Promise.resolve({InputValid = false, Input = a2, IssueCondition = u1})
        end
    end,
    getIssueMessageList = function() -- Line: 28; upvalues: u31 (val)
        return u31
    end,
    getDefaultIssues = function() -- Line: 32; upvalues: u31 (val), IssueCondition (val)
        local v1 = {}

        for k in pairs(u31) do
            v1[k] = IssueCondition.Problematic
        end

        return v1
    end,
}