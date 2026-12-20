-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ShareLinksRodux.ShareLinksRodux
-- Decompile time: 0.98 ms

local Reducers = require(script.Reducers)
local Actions = require(script.Actions)
local Models = require(script.Models)
local Enums = require(script.Enums)
local Parent = script.Parent
local Cryo = require(Parent.Cryo)
local RoduxNetworking = require(Parent.RoduxNetworking)
local ShareLinksNetworking = require(Parent.ShareLinksNetworking)

return {
    ["jest.config"] = script["jest.config"],
    config = function(a1)
        -- Line: 13
        -- upvalues: Cryo (val), ShareLinksNetworking (val), RoduxNetworking (val), Reducers (val), Actions (val)
        -- upvalues: Models (val), Enums (val)
        local u14 = Cryo.Dictionary.join(
            a1,
            {
                shareLinksNetworking = ShareLinksNetworking.config({roduxNetworking = RoduxNetworking.mock()}),
            }
        )
        return {
            installReducer = function() -- Line: 21; upvalues: Reducers (upval), u14 (ref)
                return Reducers(u14)
            end,
            Actions = Actions,
            Models = Models,
            Enums = Enums,
        }
    end,
}