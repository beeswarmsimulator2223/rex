-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.AppState
-- Decompile time: 1.10 ms

local CorePackages = game:GetService("CorePackages")
game:GetService("CoreGui")

local AppShellReducer = require(script.Parent.Reducers.AppShellReducer)
local Rodux = require(CorePackages.Packages.Rodux)

return {
    Destruct = function(a1) -- Line: 12
        a1.store:destruct()
    end,
    store = Rodux.Store.new(
        AppShellReducer,
        {},
        {Rodux.thunkMiddleware},
        nil
    ),
}