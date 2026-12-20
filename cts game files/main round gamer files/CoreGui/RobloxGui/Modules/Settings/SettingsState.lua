-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.SettingsState
-- Decompile time: 0.88 ms

local CorePackages = game:GetService("CorePackages")
local SettingsReducer = require(script.Parent.Reducers.SettingsReducer)
local Rodux = require(CorePackages.Packages.Rodux)
local Store = Rodux.Store

return {
    Destruct = function(a1) -- Line: 10
        a1.store:destruct()
    end,
    store = Store.new(
        SettingsReducer,
        nil,
        {Rodux.thunkMiddleware}
    ),
}