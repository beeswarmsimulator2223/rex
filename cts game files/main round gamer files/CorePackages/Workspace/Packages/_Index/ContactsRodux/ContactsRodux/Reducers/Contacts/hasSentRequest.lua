-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsRodux.ContactsRodux.Reducers.Contacts.hasSentRequest
-- Decompile time: 1.14 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Types = Parent_2.Types
local Rodux = require(Parent.Rodux)

require(Types.ReducerTypes)
require(Types.ActionTypes)

local RequestSent = (require(Parent_2.Actions)).RequestSent
local Dash = require(Parent.Dash)
local u22 = {}

return function(a1) -- Line: 13; upvalues: Rodux (val), u22 (val), RequestSent (val), Dash (val)
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[RequestSent.name] = function(a1, a2) -- Line: 15; upvalues: Dash (upval)
        return Dash.join(
            a1,
            {[a2.payload.id] = true}
        )
    end

    return createReducer(u22, v1)
end