-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsUploadErrorModal.ContactsUploadErrorModal
-- Decompile time: 0.75 ms

local Parent = script.Parent.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local withLocalization = dependencies.withLocalization
local Images = UIBlox.App.ImageSet.Images
local TextKeys = require(Parent.Common.TextKeys)
local ContactsInformationModal = require(Parent.ContactsList.Components.ContactsInformationModal)
local v1 = Roact.PureComponent:extend("ContactsUploadErrorModal")

function v1.render(a1)
    -- Line: 14
    -- upvalues: withLocalization (val), TextKeys (val), Roact (val), ContactsInformationModal (val), Images (val)
    return withLocalization({hasUploadError = TextKeys.UPLOAD_CONTACTS_FAILURE})(function(a1)
        -- Line: 17
        -- upvalues: Roact (upval), ContactsInformationModal (upval), Images (upval)
        return Roact.createElement(
            ContactsInformationModal,
            {image = Images["icons/status/error_large"], text = a1.hasUploadError}
        )
    end)
end

return v1