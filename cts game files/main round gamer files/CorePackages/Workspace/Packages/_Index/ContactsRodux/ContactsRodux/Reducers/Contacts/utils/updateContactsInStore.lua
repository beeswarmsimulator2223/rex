-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsRodux.ContactsRodux.Reducers.Contacts.utils.updateContactsInStore
-- Decompile time: 0.68 ms

local Parent_2 = script.Parent.Parent.Parent.Parent
local Types = Parent_2.Types
local Parent = Parent_2.Parent

require(Types.ActionTypes)
require(Types.ReducerTypes)

local Dash = require(Parent.Dash)

return function(a1, a2) -- Line: 8; upvalues: Dash (val)
    local userContactsEntities = a2.responseBody.userContactsEntities
    local u4 = {}

    Dash.forEach(
        userContactsEntities,
        function(a1) -- Line: 12; upvalues: u4 (val)
            u4[a1.id] = {
                contactName = a1.name,
                mutualContacts = a1.mutualContacts,
                avatarAssetHashId = a1.avatarAssetHashId,
                headshotThumbnailUrl = a1.headshotThumbnailUrl,
                avatarThumbnailUrl = a1.avatarThumbnailUrl,
            }
        end
    )

    return Dash.join(a1, u4)
end