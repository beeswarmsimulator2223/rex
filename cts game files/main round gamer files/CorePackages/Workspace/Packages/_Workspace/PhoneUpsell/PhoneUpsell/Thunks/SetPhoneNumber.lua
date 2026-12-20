-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Thunks.SetPhoneNumber
-- Decompile time: 2.18 ms

local HttpService = game:GetService("HttpService")
local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local Promise = require(Parent.Promise)
local PostSetPhone = require(PhoneUpsell.Http.Requests.PostSetPhone)
local isStringPhone = require(Parent.AuthCommon).Utils.isStringPhone

return function(a1, a2, a3, a4, a5)
    -- Line: 16
    -- upvalues: isStringPhone (val), Promise (val), PostSetPhone (val), HttpService (val)
    -- types: a2: string, a3: string, a4: string, a5: string?
    return function()
        -- Line: 17
        -- upvalues: isStringPhone (upval), a3 (val), a4 (val), Promise (upval), PostSetPhone (upval), a1 (val)
        -- upvalues: a2 (val), a5 (val), HttpService (upval)
        if not isStringPhone(a3 .. a4) then
            return Promise.reject({PhoneRegexFailed = true})
        end

        return (PostSetPhone(a1, a2, a3, a4, a5)):andThen(
            function(a1) -- Line: 23; upvalues: Promise (upval)
                return Promise.resolve()
            end,
            function(a1) -- Line: 25; upvalues: HttpService (upval), Promise (upval)
                local code = 0

                if a1.Body then
                    code = HttpService:JSONDecode(a1.Body).errors[1].code
                end

                return Promise.reject({PhoneRegexFailed = false, ErrorCode = code})
            end
        )
    end
end