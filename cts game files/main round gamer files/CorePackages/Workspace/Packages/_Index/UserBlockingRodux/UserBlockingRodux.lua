-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserBlockingRodux.UserBlockingRodux
-- Decompile time: 1.71 ms

local _script = script
local Parent = _script.Parent
local Cryo = require(Parent.Cryo)
local RoduxNetworking = require(Parent.RoduxNetworking)
local UserBlockingNetworking = require(Parent.UserBlockingNetworking)
local UserBlockingReducer = require(_script.Reducers.UserBlockingReducer)

return {
    ["jest.config"] = script["jest.config"],
    config = function(a1)
        -- Line: 11
        -- upvalues: Cryo (val), UserBlockingNetworking (val), RoduxNetworking (val), UserBlockingReducer (val)
        local u14 = Cryo.Dictionary.join(
            a1,
            {
                userBlockingNetworking = UserBlockingNetworking.config({roduxNetworking = RoduxNetworking.mock()}),
            }
        )
        return {
            installReducer = function() -- Line: 19; upvalues: UserBlockingReducer (upval), u14 (ref)
                return UserBlockingReducer(u14)
            end,
        }
    end,
}