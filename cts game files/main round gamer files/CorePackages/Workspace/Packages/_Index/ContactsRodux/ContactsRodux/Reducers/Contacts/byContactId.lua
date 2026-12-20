-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsRodux.ContactsRodux.Reducers.Contacts.byContactId
-- Decompile time: 1.16 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Types = Parent_2.Types
local Rodux = require(Parent.Rodux)
local setContactsInStore = require(script.Parent.utils.setContactsInStore)
local updateContactsInStore = require(script.Parent.utils.updateContactsInStore)

require(Types.ActionTypes)
require(Types.ReducerTypes)

local u27 = {}

return function(a1)
    -- Line: 13
    -- upvalues: Rodux (val), u27 (val), setContactsInStore (val), updateContactsInStore (val)
    local networkingContacts = a1.networkingContacts
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[networkingContacts.FindContactFriends.Succeeded.name] = function(a1, a2)
        -- Line: 17
        -- upvalues: setContactsInStore (upval)
        return setContactsInStore(a2)
    end

    v1[networkingContacts.GetContactEntitiesByContactId.Succeeded.name] = function(a1, a2)
        -- Line: 27
        -- upvalues: updateContactsInStore (upval)
        return updateContactsInStore(a1, a2)
    end

    return createReducer(u27, v1)
end