-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsRodux.ContactsRodux.Reducers.Contacts.byDeviceContactId
-- Decompile time: 0.96 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Types = Parent_2.Types
local Rodux = require(Parent.Rodux)

require(Types.ReducerTypes)
require(Types.ActionTypes)

local DeviceContactsReceived = (require(Parent_2.Actions)).DeviceContactsReceived
local Dash = require(Parent.Dash)
local DeviceContact = require(Parent_2.Models.DeviceContact)
local u26 = {}

return function(a1)
    -- Line: 14
    -- upvalues: Rodux (val), u26 (val), DeviceContactsReceived (val), Dash (val), DeviceContact (val)
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[DeviceContactsReceived.name] = function(a1, a2) -- Line: 16; upvalues: Dash (upval), DeviceContact (upval)
        local payload = a2.payload
        local u3 = {}

        Dash.forEach(
            payload,
            function(a1) -- Line: 22; upvalues: DeviceContact (upval), u3 (val)
                local v1 = DeviceContact.formatFromDevice(a1)
                u3[v1.id] = v1
            end
        )

        return u3
    end

    return createReducer(u26, v1)
end