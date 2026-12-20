-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux
-- Decompile time: 1.61 ms

local Parent = script.Parent
local llama = require(Parent.llama)
local RoduxNetworking = require(Parent.RoduxNetworking)
local NetworkingBlocking = (require(Parent.LuaSocialLibrariesDeps)).NetworkingBlocking
local UserBlockingNetworking = require(Parent.UserBlockingNetworking)
local FriendsReducer = require(script.Reducers.FriendsReducer)
local Actions = require(script.Actions)
local Selectors = require(script.Selectors)
local Models = require(script.Models)
local Enums = require(script.Enums)

return {
    ["jest.config"] = script["jest.config"],
    config = function(a1)
        -- Line: 16
        -- upvalues: llama (val), Parent (val), RoduxNetworking (val), NetworkingBlocking (val)
        -- upvalues: UserBlockingNetworking (val), FriendsReducer (val), Actions (val), Selectors (val), Models (val)
        -- upvalues: Enums (val)
        local u31 = llama.Dictionary.join(
            a1,
            {
                friendsNetworking = (require(Parent.FriendsNetworking)).config({roduxNetworking = RoduxNetworking.mock()}),
                networkingBlocking = NetworkingBlocking.config({roduxNetworking = RoduxNetworking.mock()}),
                userBlockingNetworking = UserBlockingNetworking.config({roduxNetworking = RoduxNetworking.mock()}),
            }
        )
        return {
            installReducer = function() -- Line: 30; upvalues: FriendsReducer (upval), u31 (ref)
                return FriendsReducer(u31)
            end,
            Actions = Actions(u31),
            Selectors = Selectors(u31),
            Models = Models,
            Enums = Enums,
        }
    end,
}