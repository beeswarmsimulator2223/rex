-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsRodux.ContactsRodux.Models.DeviceContact
-- Decompile time: 1.30 ms

local Parent = script.Parent.Parent.Parent
local getMockName = require(script.Parent.getMockName)

require(script.Parent.Parent.Types.ContactTypes)

local Dash = require(Parent.Dash)
local u19 = {}

function u19.new(a1) -- Line: 9; upvalues: u19 (val)
    u19.__index = u19
    local v1 = {id = a1.id, phoneNumbers = a1.phoneNumbers, contactName = a1.contactName}

    setmetatable(v1, u19)

    return v1
end

function u19.mock(a1) -- Line: 23; upvalues: getMockName (val), Dash (val), u19 (val); types: a1: table?
    local v1 = getMockName()
    return u19.new(
        (Dash.join(
            {id = v1, contactName = v1, phoneNumbers = {"123456"}},
            a1
        ))
    )
end

function u19.formatFromDevice(a1) -- Line: 39; upvalues: u19 (val); types: a1: table
    return u19.new({
        id = u19.generateId(a1),
        contactName = (a1.firstname or "") .. " " .. (a1.lastname or ""),
        phoneNumbers = a1.phonenumber,
    })
end

function u19.generateId(a1) -- Line: 49; types: a1: table
    return (a1.firstname or "") .. (a1.lastname or "") .. tostring(a1.phonenumber[1])
end

return u19