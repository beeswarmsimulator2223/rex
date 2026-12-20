-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon
-- Decompile time: 0.76 ms

local Enums = require(script.Enums)
local Experiments = require(script.Experiments)

require(script.Utils.getPasskeyAssertion)

return {
    ["jest.config"] = script["jest.config"],
    Components = require(script.Components),
    Common = require(script.Common),
    Actions = require(script.Actions),
    Enums = Enums,
    Http = require(script.Http),
    Models = require(script.Models),
    Thunks = require(script.Thunks),
    Utils = require(script.Utils),
    Reducers = require(script.Reducers),
    Analytics = require(script.Analytics),
    installReducer = require(script.Reducers.installReducer),
    RoduxKey = require(script.Common.Constants).RODUX_KEY,
    Hooks = require(script.Hooks),
    EventReceivers = require(script.EventReceivers),
    Experiments = Experiments,
    Stores = require(script.Stores),
    DesignTokenMappers = require(script.DesignTokenMappers),
    Flags = {
        FFlagEnableCrossDeviceApproverDialog = require(script.Flags.FFlagEnableCrossDeviceApproverDialog),
    },
}