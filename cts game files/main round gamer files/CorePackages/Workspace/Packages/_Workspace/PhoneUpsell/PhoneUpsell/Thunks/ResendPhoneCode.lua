-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Thunks.ResendPhoneCode
-- Decompile time: 2.07 ms

local HttpService = game:GetService("HttpService")
local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local Promise = require(Parent.Promise)
local PostResendPhoneCode = require(PhoneUpsell.Http.Requests.PostResendPhoneCode)

return function(a1) -- Line: 14; upvalues: PostResendPhoneCode (val), Promise (val), HttpService (val)
    return function()
        -- Line: 15
        -- upvalues: PostResendPhoneCode (upval), a1 (val), Promise (upval), HttpService (upval)
        return (PostResendPhoneCode(a1)):andThen(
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