-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsRevokedAccessDialog
-- Decompile time: 0.97 ms

local Parent_3 = script.Parent.Parent.Parent
local getFFlagPassNavigationToContactsRevoked = require(Parent_3.Flags.getFFlagPassNavigationToContactsRevoked)

require(script.ContactsRevokedAccessDialog)

if getFFlagPassNavigationToContactsRevoked() then
    return (require(script.ContactsRevokedAccessDialogEntryPoint))
end

return (require(script.ContactsRevokedAccessDialog))