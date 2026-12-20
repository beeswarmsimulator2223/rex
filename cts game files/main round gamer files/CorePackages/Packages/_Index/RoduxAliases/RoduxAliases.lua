-- Script path: game:GetService("CorePackages").Packages._Index.RoduxAliases.RoduxAliases
-- Decompile time: 1.46 ms

local _script = script
local Parent = _script.Parent
local llama = require(Parent.llama)
local RoduxNetworking = require(Parent.RoduxNetworking)
local AliasNetworking = require(Parent.AliasNetworking)
local AliasesReducer = require(_script.Reducers.AliasesReducer)
local Actions = require(_script.Actions)
local Selectors = require(_script.Selectors)

require(_script.RoduxAliasesTypes)

return {
    config = function(a1)
        -- Line: 16
        -- upvalues: llama (val), AliasNetworking (val), RoduxNetworking (val), AliasesReducer (val), Actions (val)
        -- upvalues: Selectors (val)
        local u14 = llama.Dictionary.join(
            a1,
            {
                aliasNetworking = AliasNetworking.config({roduxNetworking = RoduxNetworking.mock()}),
            }
        )
        return {
            installReducer = function() -- Line: 24; upvalues: AliasesReducer (upval), u14 (ref)
                return AliasesReducer(u14)
            end,
            Actions = Actions,
            Selectors = Selectors(u14),
        }
    end,
}