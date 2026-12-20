-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Utils.contactImporterModalInfo
-- Decompile time: 3.38 ms

local Constants = require(script.Parent.Parent.Parent.ContactImporter.Common.Constants)
local getFIntContactImporterModalDisplayMaxCount = require(script.Parent.Parent.Flags.getFIntContactImporterModalDisplayMaxCount)
local getFIntContactImporterModalDisplayMinDays = require(script.Parent.Parent.Flags.getFIntContactImporterModalDisplayMinDays)
local EngineFeature = game:GetEngineFeature(Constants.UNIVERSAL_APP_CONTACT_IMPORTER_STORAGE_KEYS)

return {
    isUserOptedInLocalStorage = function(a1, a2, a3) -- Line: 18; upvalues: EngineFeature (val), Constants (val)
        if not EngineFeature then
            return false
        end

        local success, err = pcall(function() -- Line: 29; upvalues: a2 (val), Constants (upval)
            return a2:GetItem(Constants.LOCAL_STORAGE_KEY_OPTED_IN_USERS)
        end)

        if success then
            for i in string.gmatch(err or "", "([^,]+)") do
                if a3 == i then
                    return true
                end
            end
        end

        return false
    end,
    shouldUserSeeModalPotentiallyAgain = function(a1, a2, a3)
        -- Line: 43
        -- upvalues: EngineFeature (val), Constants (val), getFIntContactImporterModalDisplayMaxCount (val)
        -- upvalues: getFIntContactImporterModalDisplayMinDays (val)
        local v1, v2

        if not EngineFeature then
            return true
        end

        local success, err = pcall(function() -- Line: 49; upvalues: a2 (val), Constants (upval)
            return a2:GetItem(Constants.LOCAL_STORAGE_KEY_MODAL_DISPLAY_COUNT)
        end)

        if not success then
            return true
        end

        local v3 = 0

        for i in string.gmatch(err or "", "([^,]+)") do
            v1 = string.split(i, ":")

            if v1[1] == a3 then
                v3 = tonumber(v1[2]) or 0
                break
            end
        end

        if v3 <= getFIntContactImporterModalDisplayMaxCount() then
            return true
        end

        local success_2, err_2 = pcall(function() -- Line: 69; upvalues: a2 (val), Constants (upval)
            return a2:GetItem(Constants.LOCAL_STORAGE_KEY_MODAL_TIMESTAMP)
        end)

        if not success_2 then
            return true
        end

        local v4 = 0

        for j in string.gmatch(err_2 or "", "([^,]+)") do
            v2 = string.split(j, ":")

            if v2[1] == a3 then
                v4 = tonumber(v2[2]) or 0
                break
            end
        end

        local v5 = getFIntContactImporterModalDisplayMinDays() * 86400000
        local UnixTimestampMillis = (DateTime.now()).UnixTimestampMillis

        return v4 + v5 <= UnixTimestampMillis
    end,
}