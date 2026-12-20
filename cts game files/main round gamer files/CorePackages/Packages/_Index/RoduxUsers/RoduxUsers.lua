-- Script path: game:GetService("CorePackages").Packages._Index.RoduxUsers.RoduxUsers
-- Decompile time: 1.43 ms

local Reducers = require(script.Reducers)
local Actions = require(script.Actions)
local Models = require(script.Models)
local Parent = script.Parent
local Cryo = require(Parent.Cryo)
local RoduxNetworking = require(Parent.RoduxNetworking)
local FriendsNetworking = require(Parent.FriendsNetworking)
local UsersNetworking = require(Parent.UsersNetworking)
local roduxUsersTypes = require(script.roduxUsersTypes)

return {
    config = function(a1)
        -- Line: 13
        -- upvalues: Cryo (val), UsersNetworking (val), RoduxNetworking (val), FriendsNetworking (val), Reducers (val)
        -- upvalues: Actions (val), Models (val), roduxUsersTypes (val)
        local u21 = Cryo.Dictionary.join(
            a1,
            {
                usersNetworking = UsersNetworking.config({roduxNetworking = RoduxNetworking.mock()}),
                friendsNetworking = FriendsNetworking.config({roduxNetworking = RoduxNetworking.mock()}),
            }
        )
        return {
            installReducer = function() -- Line: 24; upvalues: Reducers (upval), u21 (ref)
                return Reducers(u21)
            end,
            Actions = Actions,
            Models = Models,
            roduxUsersTypes = roduxUsersTypes,
        }
    end,
}