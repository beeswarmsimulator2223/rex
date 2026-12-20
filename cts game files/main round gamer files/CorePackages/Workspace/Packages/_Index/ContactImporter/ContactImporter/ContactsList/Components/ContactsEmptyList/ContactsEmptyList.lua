-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsEmptyList.ContactsEmptyList
-- Decompile time: 1.18 ms

local Parent = script.Parent.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local withLocalization = dependencies.withLocalization
local Images = UIBlox.App.ImageSet.Images
local TextKeys = require(Parent.Common.TextKeys)
local ContactsInformationModal = require(Parent.ContactsList.Components.ContactsInformationModal)
local v1 = Roact.PureComponent:extend("ContactsEmptyList")
v1.defaultProps = {errorTextKey = TextKeys.EMPTY_STATE}

function v1.render(a1)
    -- Line: 23
    -- upvalues: withLocalization (val), Roact (val), ContactsInformationModal (val), Images (val)
    local props = a1.props
    return withLocalization({emptyState = props.errorTextKey})(function(a1)
        -- Line: 28
        -- upvalues: Roact (upval), ContactsInformationModal (upval), Images (upval), props (val)
        return Roact.createElement(
            ContactsInformationModal,
            {
                image = Images["icons/status/oof_xlarge"],
                layoutOrder = props.layoutOrder,
                text = a1.emptyState,
            }
        )
    end)
end

return v1