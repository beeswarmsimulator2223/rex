-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsSyncWarningMessage.ContactsSyncWarningMessage
-- Decompile time: 0.79 ms

local Parent = script:FindFirstAncestor("ContactImporter").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local View = Foundation.View
local useLocalization = require(Parent.Localization).Hooks.useLocalization

return function(a1)
    -- Line: 16
    -- upvalues: useLocalization (val), React (val), View (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "size-full-0 auto-y margin-y-small", LayoutOrder = a1.layoutOrder},
        {
            text = React.createElement(
                Text,
                {
                    tag = "auto-y size-full-0 text-align-x-left text-wrap radius-medium bg-action-alert padding-medium stroke-emphasis",
                    Text = (useLocalization({message = "Feature.Contacts.Message.ContactsSyncWarning"})).message,
                }
            ),
        }
    )
end