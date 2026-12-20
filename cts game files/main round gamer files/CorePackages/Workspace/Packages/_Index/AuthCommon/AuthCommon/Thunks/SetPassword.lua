-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.SetPassword
-- Decompile time: 1.32 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local HttpService = game:GetService("HttpService")
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url

local function getChangePasswordUrl() -- Line: 10; upvalues: Url (val)
    return string.format("%sv2/user/passwords/change", Url.AUTH_URL)
end

return function(a1, a2) -- Line: 22; upvalues: HttpService (val), Url (val), Promise (val)
    local v1 = HttpService:JSONEncode({newPassword = a2})
    return (a1(
        string.format("%sv2/user/passwords/change", Url.AUTH_URL),
        "POST",
        {postBody = v1}
    )):andThen(
        function(a1) -- Line: 24; upvalues: Promise (upval)
            return Promise.resolve(a1)
        end,
        function(a1) -- Line: 26; upvalues: Promise (upval)
            return Promise.reject(a1)
        end
    )
end