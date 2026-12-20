-- Script path: game:GetService("CorePackages").Packages._Index.RoduxCall.RoduxCall.Reducers.currentCall
-- Decompile time: 0.63 ms

local RoduxCall = script:FindFirstAncestor("RoduxCall")
local Parent = RoduxCall.Parent
local Rodux = require(Parent.Rodux)
local CallStateModel = require(RoduxCall.Models).CallStateModel
local UpdateCall = require(RoduxCall.Actions).UpdateCall

require(script.Parent.Parent.roduxCallTypes)

return function() -- Line: 11; upvalues: Rodux (val), UpdateCall (val), CallStateModel (val)
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[UpdateCall.name] = function(a1, a2) -- Line: 13; upvalues: CallStateModel (upval)
        return CallStateModel.format(a2.payload.call)
    end

    return createReducer(nil, v1)
end