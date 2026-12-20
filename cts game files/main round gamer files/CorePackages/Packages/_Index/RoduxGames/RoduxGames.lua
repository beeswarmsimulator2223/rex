-- Script path: game:GetService("CorePackages").Packages._Index.RoduxGames.RoduxGames
-- Decompile time: 1.44 ms

local Parent = script.Parent
local RoduxNetworking = require(Parent.RoduxNetworking)
local Dash = require(Parent.Dash)
local NetworkingGames = require(Parent.NetworkingGames)
local Reducers = require(script.Reducers)
local Actions = require(script.Actions)
local Models = require(script.Models)
local Enums = require(script.Enums)

return {
    config = function(a1)
        -- Line: 12
        -- upvalues: Dash (val), NetworkingGames (val), RoduxNetworking (val), Reducers (val), Actions (val)
        -- upvalues: Models (val), Enums (val)
        local u13 = Dash.join(
            a1,
            {
                networkingGames = NetworkingGames.config({roduxNetworking = RoduxNetworking.mock()}),
            }
        )
        return {
            installReducer = function() -- Line: 20; upvalues: Reducers (upval), u13 (ref)
                return Reducers(u13)
            end,
            Actions = Actions,
            Models = Models,
            Enums = Enums,
        }
    end,
}