-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsRodux.ContactsRodux.Reducers.ContactsReducer
-- Decompile time: 1.47 ms

local Parent = script.Parent.Parent
local Types = Parent.Types
local byContactId = require(Parent.Reducers.Contacts.byContactId)
local byDeviceContactId = require(Parent.Reducers.Contacts.byDeviceContactId)
local hasSentRequest = require(Parent.Reducers.Contacts.hasSentRequest)

require(Types.ReducerTypes)

local deviceContactToRobloxContact = require(Parent.Reducers.Contacts.deviceContactToRobloxContact)
local u27 = {byContactId = {}, byDeviceContactId = {}, hasSentRequest = {}, deviceContactToRobloxContact = {}}

return function(a1)
    -- Line: 16
    -- upvalues: byContactId (val), byDeviceContactId (val), hasSentRequest (val), deviceContactToRobloxContact (val)
    -- upvalues: u27 (val)
    local u3 = byContactId(a1)
    local u6 = byDeviceContactId(a1)
    local u9 = hasSentRequest(a1)
    local u12 = deviceContactToRobloxContact(a1)

    return function(a1, a2) -- Line: 22; upvalues: u27 (upval), u3 (val), u6 (val), u9 (val), u12 (val)
        local v1 = a1 or u27
        return {
            byContactId = u3(v1.byContactId, a2),
            byDeviceContactId = u6(v1.byDeviceContactId, a2),
            hasSentRequest = u9(v1.hasSentRequest, a2),
            deviceContactToRobloxContact = u12(v1.deviceContactToRobloxContact, a2),
        }
    end
end