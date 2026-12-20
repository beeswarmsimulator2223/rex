-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Utils.formatContacts
-- Decompile time: 2.46 ms

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local dependencies = require(ContactImporter.dependencies)
local Constants = require(ContactImporter.Common.Constants)
local getFIntContactImporterUploadContactsMax = require(ContactImporter.Flags.getFIntContactImporterUploadContactsMax)
local getFIntContactImporterUploadContactsMin = require(ContactImporter.Flags.getFIntContactImporterUploadContactsMin)
local DeviceContact = dependencies.RoduxContacts.Models.DeviceContact

return function(a1)
    -- Line: 12
    -- upvalues: getFIntContactImporterUploadContactsMax (val), getFIntContactImporterUploadContactsMin (val)
    -- upvalues: DeviceContact (val), Constants (val)
    local v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = getFIntContactImporterUploadContactsMax()
    local v8 = getFIntContactImporterUploadContactsMin()
    local v9 = a1

    for k, v in pairs(a1.contacts) do
        for k2, i in pairs(v.phonenumber) do
            if v7 <= #v6 then
                break
            end

            v1 = {idAssignedByFE = DeviceContact.generateId(v)}
            v2 = {}
            v3 = {
                name = Constants.LAST_NAME,
                value = if v.lastname ~= nil then tostring(v.lastname) else "",
            }
            v4 = {
                name = Constants.FIRST_NAME,
                value = if v.firstname ~= nil then tostring(v.firstname) else "",
            }
            v5 = {name = Constants.PHONE_NUMBER, value = tostring(i):gsub("%s+", "")}
            v2[1] = v3
            v2[2] = v4
            v2[3] = v5
            v1.fields = v2

            table.insert(v6, v1)
        end
    end

    local v10 = #v6

    if v8 <= v10 then
        return {
            countryCode = v9.countryCode,
            contacts = v6,
            contactsCount = v10,
            source = v9.source,
        }
    end

    if v10 < v8 then
        return {
            countryCode = v9.countryCode,
            contacts = {},
            contactsCount = v10,
            source = v9.source,
        }
    end

    return {
        countryCode = v9.countryCode,
        contacts = v6,
        contactsCount = v10,
        source = v9.source,
    }
end