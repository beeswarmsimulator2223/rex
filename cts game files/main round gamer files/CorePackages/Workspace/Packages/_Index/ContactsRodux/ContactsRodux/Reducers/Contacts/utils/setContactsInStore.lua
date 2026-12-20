-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsRodux.ContactsRodux.Reducers.Contacts.utils.setContactsInStore
-- Decompile time: 0.91 ms

local Parent = script.Parent.Parent.Parent.Parent
local Types = Parent.Types

require(Types.ReducerTypes)

local Parent_2 = Parent.Parent
require(Types.ActionTypes)

local Dash = require(Parent_2.Dash)

return function(a1) -- Line: 8; upvalues: Dash (val)
    local userContactIds = a1.responseBody.userContactIds
    local u3 = {}

    Dash.forEach(
        userContactIds,
        function(a1) -- Line: 12; upvalues: u3 (val)
            u3[a1] = {}
        end
    )

    return u3
end