-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.LogoutAllLoggedInUsers
-- Decompile time: 2.21 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Promise = require(Parent.Promise)
local LogoutAllLoggedInUsersRequest = require(AuthCommon.Http.Requests.LogoutAllLoggedInUsersRequest)
local GetLoggedInUsersMetadataRequest = require(AuthCommon.Http.Requests.GetLoggedInUsersMetadataRequest)
local FFlagEnableLuaAccountSwitch = require(Parent.SharedFlags).FFlagEnableLuaAccountSwitch
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local recordSignOut = require(AuthCommon.Utils.recordSignOut)

local function recordSignOutOnLogoutAll(a1, a2)
    -- Line: 11
    -- upvalues: GetLoggedInUsersMetadataRequest (val), recordSignOut (val)
    local v1, v2 = GetLoggedInUsersMetadataRequest(a1, a2):await()

    if v1 and v2 and v2.responseBody and v2.responseBody.logged_in_users_metadata then
        for i, v in ipairs(v2.responseBody.logged_in_users_metadata) do
            pcall(function() -- Line: 15; upvalues: recordSignOut (upval), v (val)
                recordSignOut(v, true)
            end)
        end
    end
end

return function(a1, a2)
    -- Line: 22
    -- upvalues: FFlagEnableLuaAccountSwitch (val), Promise (val), AppStorageUtilities (val)
    -- upvalues: recordSignOutOnLogoutAll (val), LogoutAllLoggedInUsersRequest (val)
    -- types: a2: boolean
    if not FFlagEnableLuaAccountSwitch then
        return Promise.resolve()
    end

    local v1 = AppStorageUtilities.getAccountBlob()
    pcall(recordSignOutOnLogoutAll, a1, v1)
    AppStorageUtilities.setAccountBlob("")
    AppStorageUtilities.flush()

    return ((LogoutAllLoggedInUsersRequest(a1, v1)):andThen(function(a1) -- Line: 33; upvalues: Promise (upval)
        return Promise.resolve(a1.responseBody)
    end)):catch(function(a1) -- Line: 35; upvalues: Promise (upval)
        if a1.data then
            return Promise.reject(a1.data.errorCode)
        end

        if not a1.StatusCode then
            return Promise.reject()
        end

        return Promise.reject({a1.StatusCode})
    end)
end