-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Utils.fetchOSPermissionsForContacts
-- Decompile time: 1.22 ms

local Parent_2 = script.Parent.Parent
local dependencies = require(Parent_2.dependencies)
local updateOptedInUsers = dependencies.SocialModalsCommon.Utils.updateOptedInUsers
local PermissionsProtocol = dependencies.PermissionsProtocol
local AppStorageService = dependencies.AppStorageService

return function(a1, a2)
    -- Line: 10
    -- upvalues: PermissionsProtocol (val), updateOptedInUsers (val), AppStorageService (val)
    -- types: a2: function?
    ((a1:hasPermissions({PermissionsProtocol.Permissions.CONTACTS_ACCESS})):andThen(function(a1)
        -- Line: 13
        -- upvalues: PermissionsProtocol (upval), updateOptedInUsers (upval), AppStorageService (upval), a2 (val)
        local v1 = a1 and a1.status == PermissionsProtocol.Status.AUTHORIZED

        if not v1 then
            updateOptedInUsers:clearLocalStorage(AppStorageService)
        end

        if a2 then
            a2(v1)
        end
    end)):catch(function(a1) -- Line: 24; upvalues: a2 (val)
        if a2 then
            a2(false)
        end
    end)
end