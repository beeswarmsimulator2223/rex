-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.GetUserByUsername
-- Decompile time: 1.19 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Promise = require(Parent.Promise)
local PostGetUserByUsername = require(AuthCommon.Http.Requests.PostGetUserByUsername)

return function(a1, a2) -- Line: 7; upvalues: PostGetUserByUsername (val), Promise (val); types: a2: string
    return function() -- Line: 8; upvalues: PostGetUserByUsername (upval), a1 (val), a2 (val), Promise (upval)
        return (PostGetUserByUsername(a1, a2)):andThen(function(a1) -- Line: 9; upvalues: Promise (upval)
            if a1 and a1.responseBody then
                local data = a1.responseBody.data

                if data ~= nil and #data ~= 0 then
                    return Promise.resolve(data[1])
                end

                return Promise.reject()
            end

            return Promise.reject()
        end)
    end
end