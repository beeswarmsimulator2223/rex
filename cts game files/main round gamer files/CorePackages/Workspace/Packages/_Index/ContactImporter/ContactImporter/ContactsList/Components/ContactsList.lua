-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsList
-- Decompile time: 0.73 ms

local Parent_3 = script.Parent.Parent.Parent
local dependencies = require(Parent_3.dependencies)
local ContactsListContainer = require(script.ContactsListContainer)
local Dash = dependencies.Dash
local Roact = dependencies.Roact
local useNavigation = dependencies.useNavigation

function ContactsList(a1)
    -- Line: 11
    -- upvalues: useNavigation (val), Roact (val), ContactsListContainer (val), Dash (val)
    return Roact.createElement(
        ContactsListContainer,
        Dash.join(
            {navigation = useNavigation()},
            a1 or {}
        )
    )
end

return ContactsList