-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Utils.contactImporterSync
-- Decompile time: 3.62 ms

local Constants = require(script.Parent.Parent.Parent.ContactImporter.Common.Constants)
local EngineFeature = game:GetEngineFeature(Constants.UNIVERSAL_APP_CONTACT_IMPORTER_STORAGE_KEYS)
local getFIntContactImporterSyncMinHours = require(script.Parent.Parent.Flags.getFIntContactImporterSyncMinHours)

return {
    updateSyncTimestamp = function(a1, a2, a3, a4)
        -- Line: 11
        -- upvalues: EngineFeature (val), Constants (val)
        -- types: a1: table, a3: string, a4: number
        if not EngineFeature then
            return
        end

        local success, err = pcall(function() -- Line: 15; upvalues: a2 (val), Constants (upval)
            return a2:GetItem(Constants.LOCAL_STORAGE_KEY_CONTACTS_SYNC)
        end)

        if success then
            local u40 = ""

            if err ~= "" then
                local v1, v2, v3, v4
                local v5 = false
                local v6, v7 = a3, a4

                for i in string.gmatch(err or "", "([^,]+)") do
                    v1 = string.split(i, ":")
                    v2 = v1[1]
                    v3 = tonumber(v1[2]) or 0

                    if v2 == v6 then
                        v5 = true
                        v3 = v7
                    end

                    v4 = v2 .. ":" .. tostring(v3)
                    u40 = if u40 == "" then v4 else u40 .. "," .. v4
                end

                if not v5 then
                    u40 = u40 .. "," .. v6 .. ":" .. tostring(v7)
                end
            else
                u40 = a3 .. ":" .. tostring(a4)
            end

            pcall(function() -- Line: 46; upvalues: a2 (val), Constants (upval), u40 (ref)
                local v1 = u40
                a2:SetItem(Constants.LOCAL_STORAGE_KEY_CONTACTS_SYNC, v1)
                a2:Flush()
            end)
        end
    end,
    shouldSyncContacts = function(a1, a2, a3, a4)
        -- Line: 53
        -- upvalues: EngineFeature (val), Constants (val), getFIntContactImporterSyncMinHours (val)
        -- types: a1: table, a3: string, a4: number
        local v1

        if not EngineFeature then
            return true
        end

        local success, err = pcall(function() -- Line: 57; upvalues: a2 (val), Constants (upval)
            return a2:GetItem(Constants.LOCAL_STORAGE_KEY_CONTACTS_SYNC)
        end)

        if not success then
            return true
        end

        local v2 = 0

        for i in string.gmatch(err or "", "([^,]+)") do
            v1 = string.split(i, ":")

            if v1[1] == a3 then
                v2 = tonumber(v1[2])
                break
            end
        end

        if getFIntContactImporterSyncMinHours() * 3600000 <= a4 - v2 then
            return true
        end

        return false
    end,
}