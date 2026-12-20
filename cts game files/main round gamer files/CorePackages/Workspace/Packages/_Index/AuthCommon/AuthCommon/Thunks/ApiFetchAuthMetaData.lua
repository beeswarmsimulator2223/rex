-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.ApiFetchAuthMetaData
-- Decompile time: 0.72 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Promise = require(Parent.Promise)
local GetAuthMetaData = require(AuthCommon.Http.Requests.GetAuthMetaData)

return function(a1) -- Line: 6; upvalues: GetAuthMetaData (val), Promise (val)
    return (GetAuthMetaData(a1)):andThen(
        function(a1) -- Line: 7; upvalues: Promise (upval)
            if a1 and a1.responseBody then
                return Promise.resolve(a1.responseBody)
            end

            return Promise.reject()
        end,
        function(a1) -- Line: 13; upvalues: Promise (upval)
            return Promise.reject({a1.StatusCode})
        end
    )
end