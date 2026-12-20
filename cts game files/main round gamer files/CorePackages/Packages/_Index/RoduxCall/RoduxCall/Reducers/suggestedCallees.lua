-- Script path: game:GetService("CorePackages").Packages._Index.RoduxCall.RoduxCall.Reducers.suggestedCallees
-- Decompile time: 1.55 ms

local RoduxCall = script:FindFirstAncestor("RoduxCall")
local Parent = RoduxCall.Parent
local Rodux = require(Parent.Rodux)
local SuggestedCalleeModel = require(RoduxCall.Models).SuggestedCalleeModel
local ClearSuggestedCallees = require(RoduxCall.Actions).ClearSuggestedCallees

require(script.Parent.Parent.roduxCallTypes)

local u23 = {suggestedCallees = {}}

return function(a1)
    -- Line: 11
    -- upvalues: Rodux (val), u23 (val), SuggestedCalleeModel (val), ClearSuggestedCallees (val)
    local NetworkingCall = a1.NetworkingCall
    local createReducer = Rodux.createReducer
    local v1 = u23
    local v2 = {}

    v2[NetworkingCall.GetSuggestedCallees.Succeeded.name] = function(a1, a2)
        -- Line: 14
        -- upvalues: SuggestedCalleeModel (upval)
        local v1
        local v2 = {}

        for i, v in ipairs(a2.responseBody.suggestedCallees) do
            assert((SuggestedCalleeModel.isValid(v)))

            v1 = SuggestedCalleeModel.format(v)
            v2[#v2 + 1] = v1
        end

        return {suggestedCallees = v2}
    end

    v2[ClearSuggestedCallees.name] = function(a1, a2) -- Line: 29; upvalues: u23 (upval)
        return u23
    end

    return createReducer(v1, v2)
end