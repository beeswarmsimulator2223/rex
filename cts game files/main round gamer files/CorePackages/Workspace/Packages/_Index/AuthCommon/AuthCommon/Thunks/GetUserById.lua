-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.GetUserById
-- Decompile time: 1.07 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Promise = require(Parent.Promise)
local GetUserByIdRequest = require(AuthCommon.Http.Requests.GetUserByIdRequest)

return function(a1, a2) -- Line: 7; upvalues: GetUserByIdRequest (val), Promise (val); types: a2: string
    return (GetUserByIdRequest(a1, a2)):andThen(function(a1) -- Line: 8; upvalues: Promise (upval)
        if a1 and a1.responseBody then
            local responseBody = a1.responseBody

            if responseBody == nil then
                return Promise.reject()
            end

            return Promise.resolve(responseBody)
        end

        return Promise.reject()
    end)
end