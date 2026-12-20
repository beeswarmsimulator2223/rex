-- Script path: game:GetService("CorePackages").Packages._Index.RoduxPresence.RoduxPresence
-- Decompile time: 1.24 ms

local Parent = script.Parent
local Cryo = require(Parent.Cryo)
local RoduxNetworking = require(Parent.RoduxNetworking)
local NetworkingPresence = require(Parent.NetworkingPresence)
local Reducer = require(script.Reducer)
local Actions = require(script.Actions)
local Selectors = require(script.Selectors)
local Models = require(script.Models)
local Enums = require(script.Enums)

return {
    config = function(a1)
        -- Line: 13
        -- upvalues: Cryo (val), NetworkingPresence (val), RoduxNetworking (val), Reducer (val), Actions (val)
        -- upvalues: Selectors (val), Models (val), Enums (val)
        local u14 = Cryo.Dictionary.join(
            a1,
            {
                presenceNetworking = NetworkingPresence.config({roduxNetworking = RoduxNetworking.mock()}),
            }
        )
        return {
            installReducer = function() -- Line: 21; upvalues: Reducer (upval), u14 (ref)
                return Reducer(u14)
            end,
            Actions = Actions(u14),
            Selectors = Selectors(u14),
            Models = Models,
            Enums = Enums,
        }
    end,
}