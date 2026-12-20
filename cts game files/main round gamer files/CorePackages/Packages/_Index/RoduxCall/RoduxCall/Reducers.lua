-- Script path: game:GetService("CorePackages").Packages._Index.RoduxCall.RoduxCall.Reducers
-- Decompile time: 1.08 ms

local Parent = (script:FindFirstAncestor("RoduxCall")).Parent
local Rodux = require(Parent.Rodux)
local currentCall = require(script.currentCall)
local suggestedCallees = require(script.suggestedCallees)

return function(a1) -- Line: 8; upvalues: Rodux (val), currentCall (val), suggestedCallees (val)
    return Rodux.combineReducers({currentCall = currentCall(), suggestedCallees = suggestedCallees(a1)})
end