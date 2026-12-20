-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends
-- Decompile time: 1.10 ms

local Parent = script.Parent
local llama = require(Parent.llama)
local RoduxNetworking = require(Parent.RoduxNetworking)
local FriendsNetworking = require(Parent.FriendsNetworking)
local NetworkingBlocking = require(Parent.NetworkingBlocking)
local FriendsReducer = require(script.Reducers.FriendsReducer)
local Actions = require(script.Actions)
local Selectors = require(script.Selectors)
local Models = require(script.Models)
local Enums = require(script.Enums)

return {
    config = function(a1)
        -- Line: 14
        -- upvalues: llama (val), FriendsNetworking (val), RoduxNetworking (val), NetworkingBlocking (val)
        -- upvalues: FriendsReducer (val), Actions (val), Selectors (val), Models (val), Enums (val)
        local u21 = llama.Dictionary.join(
            a1,
            {
                friendsNetworking = FriendsNetworking.config({roduxNetworking = RoduxNetworking.mock()}),
                networkingBlocking = NetworkingBlocking.config({roduxNetworking = RoduxNetworking.mock()}),
            }
        )
        return {
            installReducer = function() -- Line: 25; upvalues: FriendsReducer (upval), u21 (ref)
                return FriendsReducer(u21)
            end,
            Actions = Actions(u21),
            Selectors = Selectors(u21),
            Models = Models,
            Enums = Enums,
        }
    end,
}