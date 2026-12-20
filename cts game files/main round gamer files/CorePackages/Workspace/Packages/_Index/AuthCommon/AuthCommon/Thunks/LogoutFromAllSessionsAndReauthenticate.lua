-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.LogoutFromAllSessionsAndReauthenticate
-- Decompile time: 1.26 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Promise = require(Parent.Promise)
local LogoutFromAllSessionsAndReauthenticateRequest = require(AuthCommon.Http.Requests.LogoutFromAllSessionsAndReauthenticateRequest)

return function(a1) -- Line: 11; upvalues: LogoutFromAllSessionsAndReauthenticateRequest (val), Promise (val)
    return ((LogoutFromAllSessionsAndReauthenticateRequest(a1)):andThen(function(a1)
        -- Line: 12
        -- upvalues: Promise (upval)
        return Promise.resolve(a1.responseBody)
    end)):catch(function(a1) -- Line: 14; upvalues: Promise (upval)
        if a1.data then
            return Promise.reject(a1.data.errorCode)
        end

        if not a1.StatusCode then
            return Promise.reject()
        end

        return Promise.reject({a1.StatusCode})
    end)
end