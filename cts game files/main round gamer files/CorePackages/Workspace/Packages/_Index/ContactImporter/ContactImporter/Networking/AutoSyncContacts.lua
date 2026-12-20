-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Networking.AutoSyncContacts
-- Decompile time: 2.95 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local NetworkingContacts = (require(Parent_2.dependencies)).NetworkingContacts
local contactImporterSync = require(Parent_2.Utils.contactImporterSync)
local formatContacts = require(Parent_2.Utils.formatContacts)
local UploadContactsSources = require(Parent_2.Analytics.Enums.UploadContactsSources)
local PermissionsProtocol = require(Parent.PermissionsProtocol).PermissionsProtocol
local default = PermissionsProtocol.default
local u26 = {PermissionsProtocol.Permissions.CONTACTS_ACCESS}

return function(a1, a2, a3, a4)
    -- Line: 14
    -- upvalues: default (val), u26 (val), PermissionsProtocol (val), contactImporterSync (val), formatContacts (val)
    -- upvalues: UploadContactsSources (val), NetworkingContacts (val)
    -- types: a1: string, a4: boolean?
    return function(a1_2)
        -- Line: 15
        -- upvalues: default (upval), u26 (upval), PermissionsProtocol (upval), contactImporterSync (upval), a3 (val)
        -- upvalues: a1 (val), a4 (val), a2 (val), formatContacts (upval), UploadContactsSources (upval)
        -- upvalues: NetworkingContacts (upval)
        ((default:hasPermissions(u26)):andThen(function(a1_3)
            -- Line: 18
            -- upvalues: PermissionsProtocol (upval), contactImporterSync (upval), a3 (upval), a1 (upval), a4 (upval)
            -- upvalues: a2 (upval), formatContacts (upval), UploadContactsSources (upval), a1_2 (val)
            -- upvalues: NetworkingContacts (upval)
            if not a1_3 or not (a1_3.status == PermissionsProtocol.Status.AUTHORIZED) then
                return
            end

            local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
            local v1 = contactImporterSync:shouldSyncContacts(a3, a1, UnixTimestampMillis)

            if not a4 and not v1 then
                return
            end

            return (((a2:getContacts()):andThen(function(a1)
                -- Line: 27
                -- upvalues: formatContacts (upval), UploadContactsSources (upval), a1_2 (upval)
                -- upvalues: NetworkingContacts (upval)
                local v1 = formatContacts(a1)
                v1.source = UploadContactsSources.AutoSync

                return a1_2:dispatch((NetworkingContacts.UploadContactsByUser.API(v1)))
            end)):andThen(function()
                -- Line: 32
                -- upvalues: contactImporterSync (upval), a3 (upval), a1 (upval), UnixTimestampMillis (val)
                return contactImporterSync:updateSyncTimestamp(a3, a1, UnixTimestampMillis)
            end)):catch(function() -- Line: 35
            end)
        end)):catch(function() -- Line: 39
        end)
    end
end