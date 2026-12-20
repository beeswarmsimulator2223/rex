-- Script path: game:GetService("CorePackages").Packages._Index.RoduxUserPermissions.RoduxUserPermissions.Reducers.userSettings
-- Decompile time: 1.25 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)

require(Parent_2.Types.ReducerTypes)

local u11 = {}

return function(a1) -- Line: 10; upvalues: Rodux (val), u11 (val)
    local networkingUserSettings = a1.networkingUserSettings
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[networkingUserSettings.GetUserSettings.Succeeded.name] = function(a1, a2) -- Line: 14
        local v1 = {}
        local responseBody = a2.responseBody and a2.responseBody.canUploadContacts
        v1.canUploadContacts = responseBody

        return v1
    end

    v1[networkingUserSettings.UpdateUserSettings.Succeeded.name] = function(a1, a2) -- Line: 22
        if a2.postBody and a2.postBody.canUploadContacts ~= nil then
            return {canUploadContacts = a2.postBody.canUploadContacts}
        end

        return a1
    end

    return createReducer(u11, v1)
end