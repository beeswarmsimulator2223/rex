-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VirtualEventsState.VirtualEventsState.installReducer
-- Decompile time: 0.98 ms

local VirtualEventsState = script:FindFirstAncestor("VirtualEventsState")
local Rodux = require(VirtualEventsState.Parent.Rodux)
local RoduxNetworking = (require(VirtualEventsState.network)).RoduxNetworking

return function() -- Line: 7; upvalues: Rodux (val), RoduxNetworking (val), VirtualEventsState (val)
    return Rodux.combineReducers({
        networkStatus = RoduxNetworking.installReducer(),
        events = require(VirtualEventsState.Reducers.events),
        media = require(VirtualEventsState.Reducers.media),
        experienceDetails = require(VirtualEventsState.Reducers.experienceDetails),
        rsvps = require(VirtualEventsState.Reducers.rsvps),
    })
end