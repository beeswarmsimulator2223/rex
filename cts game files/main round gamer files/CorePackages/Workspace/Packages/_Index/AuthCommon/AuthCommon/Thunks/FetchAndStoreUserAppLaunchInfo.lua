-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.FetchAndStoreUserAppLaunchInfo
-- Decompile time: 1.82 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local Parent = AuthCommon.Parent
local GetUserAppLaunchInfo = require(AuthCommon.Http.Requests.GetUserAppLaunchInfo)
local Promise = require(Parent.Promise)
local AppStorageService = game:GetService("AppStorageService")

return function(a1)
    -- Line: 8
    -- upvalues: Promise (val), GetUserAppLaunchInfo (val), AppStorageUtilities (val), AppStorageService (val)
    local v1
    _, v1 = Promise.new(function(a1_2)
        -- Line: 9
        -- upvalues: GetUserAppLaunchInfo (upval), a1 (val), AppStorageUtilities (upval), AppStorageService (upval)
        ((GetUserAppLaunchInfo(a1)):andThen(function(a1)
            -- Line: 10
            -- upvalues: AppStorageUtilities (upval), AppStorageService (upval), a1_2 (val)
            if a1 and a1.responseBody then
                local name = a1.responseBody.name
                local v1 = tostring(a1.responseBody.id)

                AppStorageUtilities.setIncompleteSignupUserId(v1)
                AppStorageUtilities.setIncompleteSignupUsername(name)
                AppStorageService:Flush()
            end

            a1_2(true)
        end)):catch(function(a1) -- Line: 19; upvalues: a1_2 (val)
            a1_2(false)
        end)
    end):await()

    return v1
end