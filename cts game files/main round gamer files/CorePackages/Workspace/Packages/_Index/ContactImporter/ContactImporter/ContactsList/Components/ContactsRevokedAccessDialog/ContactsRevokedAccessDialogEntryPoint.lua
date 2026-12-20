-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsRevokedAccessDialog.ContactsRevokedAccessDialogEntryPoint
-- Decompile time: 0.58 ms

local Parent = script.Parent.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local useNavigation = require(Parent.Navigation).useNavigation
local ContactsRevokedAccessDialog = require(script.Parent.ContactsRevokedAccessDialog)

return function(a1)
    -- Line: 14
    -- upvalues: useNavigation (val), React (val), ContactsRevokedAccessDialog (val), Dash (val)
    -- types: a1: table
    return React.createElement(
        ContactsRevokedAccessDialog,
        Dash.join(
            a1,
            {navigation = useNavigation()}
        )
    )
end