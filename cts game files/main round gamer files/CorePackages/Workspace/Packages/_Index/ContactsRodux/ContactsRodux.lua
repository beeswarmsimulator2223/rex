-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsRodux.ContactsRodux
-- Decompile time: 1.46 ms

local Parent = script.Parent
local Dash = require(Parent.Dash)
local RoduxNetworking = require(Parent.LuaSocialLibrariesDeps).RoduxNetworking
local NetworkingContacts = require(Parent.LuaSocialLibrariesDeps).NetworkingContacts
local ContactsReducer = require(script.Reducers.ContactsReducer)
local Selectors = require(script.Selectors)

return {
    ["jest.config"] = script["jest.config"],
    config = function(a1)
        -- Line: 11
        -- upvalues: Dash (val), NetworkingContacts (val), RoduxNetworking (val), ContactsReducer (val), Selectors (val)
        local u13 = Dash.join(
            a1,
            {
                networkingContacts = NetworkingContacts.config({roduxNetworking = RoduxNetworking.mock()}),
            }
        )
        return {
            installReducer = function() -- Line: 19; upvalues: ContactsReducer (upval), u13 (ref)
                return ContactsReducer(u13)
            end,
            Selectors = Selectors(u13),
            Models = require(script.Models),
            Actions = require(script.Actions),
        }
    end,
}