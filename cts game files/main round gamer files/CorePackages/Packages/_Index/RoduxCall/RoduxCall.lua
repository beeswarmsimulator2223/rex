-- Script path: game:GetService("CorePackages").Packages._Index.RoduxCall.RoduxCall
-- Decompile time: 1.36 ms

local Actions = require(script.Actions)
local Enums = require(script.Enums)
local Reducers = require(script.Reducers)
local Models = require(script.Models)
local Parent = script.Parent
local Cryo = require(Parent.Cryo)
local RoduxNetworking = require(Parent.RoduxNetworking)
local NetworkingCall = require(Parent.NetworkingCall)

return {
    config = function(a1)
        -- Line: 12
        -- upvalues: Cryo (val), NetworkingCall (val), RoduxNetworking (val), Reducers (val), Actions (val), Enums (val)
        -- upvalues: Models (val)
        local u14 = Cryo.Dictionary.join(
            a1,
            {
                NetworkingCall = NetworkingCall.config({roduxNetworking = RoduxNetworking.mock()}),
            }
        )
        return {
            installReducer = function() -- Line: 20; upvalues: Reducers (upval), u14 (ref)
                return Reducers(u14)
            end,
            Actions = Actions,
            Enums = Enums,
            Models = Models,
        }
    end,
}