-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Thunks.VerifyPhoneCode
-- Decompile time: 1.50 ms

local HttpService = game:GetService("HttpService")
local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local Promise = require(Parent.Promise)
local PostVerifyPhoneCode = require(PhoneUpsell.Http.Requests.PostVerifyPhoneCode)

return function(a1, a2)
    -- Line: 14
    -- upvalues: PostVerifyPhoneCode (val), Promise (val), HttpService (val)
    -- types: a2: string
    return function()
        -- Line: 15
        -- upvalues: PostVerifyPhoneCode (upval), a1 (val), a2 (val), Promise (upval), HttpService (upval)
        return (PostVerifyPhoneCode(a1, a2)):andThen(
            function(a1) -- Line: 16; upvalues: Promise (upval)
                return Promise.resolve()
            end,
            function(a1) -- Line: 18; upvalues: HttpService (upval), Promise (upval)
                local code = 0

                if a1.Body then
                    code = HttpService:JSONDecode(a1.Body).errors[1].code
                end

                return Promise.reject({ErrorCode = code})
            end
        )
    end
end