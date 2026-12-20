-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsRodux.ContactsRodux.Selectors.sortContacts
-- Decompile time: 0.99 ms

local Parent = script.Parent.Parent.Parent
local getDeepValue = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue

return function(a1) -- Line: 6; upvalues: getDeepValue (val)
    local keyPath = a1.keyPath
    return function(a1) -- Line: 8; upvalues: getDeepValue (upval), keyPath (val)
        local v1 = getDeepValue(a1, keyPath .. ".byContactId") or {}
        local v2 = {}

        for k, v in pairs(v1) do
            table.insert(
                v2,
                {
                    contactId = k,
                    contactName = v.contactName,
                    headshotThumbnailUrl = v.headshotThumbnailUrl,
                    avatarThumbnailUrl = v.avatarThumbnailUrl,
                }
            )
        end

        table.sort(
            v2,
            function(a1, a2) -- Line: 20
                if a1.contactName and a2.contactName and a1.contactName ~= a2.contactName then
                    return a1.contactName < a2.contactName
                end

                return a1.contactId < a2.contactId
            end
        )

        return v2
    end
end