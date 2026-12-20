-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Utils.contactImporterOSPermissions
-- Decompile time: 1.58 ms

local Constants = require(script.Parent.Parent.Parent.ContactImporter.Common.Constants)
local EngineFeature = game:GetEngineFeature(Constants.UNIVERSAL_APP_CONTACT_IMPORTER_STORAGE_KEYS)

return {
    getLastOSPermissionSettings = function(a1, a2) -- Line: 8; upvalues: EngineFeature (val), Constants (val)
        if not EngineFeature then
            return true
        end

        local success, err = pcall(function() -- Line: 14; upvalues: a2 (val), Constants (upval)
            return a2:GetItem(Constants.LOCAL_STORAGE_KEY_LAST_CONTACTS_OS_PERMISSIONS)
        end)

        if success then
            return err == "true"
        end

        return false
    end,
    updateOSPermissionSettings = function(a1, a2, a3) -- Line: 25; upvalues: EngineFeature (val), Constants (val)
        if not EngineFeature then
            return
        end

        pcall(function() -- Line: 30; upvalues: a2 (val), Constants (upval), a3 (val)
            a2:SetItem(Constants.LOCAL_STORAGE_KEY_LAST_CONTACTS_OS_PERMISSIONS, (tostring(a3)))
            a2:Flush()
        end)
    end,
}