-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppStartup.AppStartup.Reducers.LaunchContext
-- Decompile time: 1.03 ms

local AppStartup = script:FindFirstAncestor("AppStartup")
local Parent = AppStartup.Parent
local SetLaunchContext = require(AppStartup.Actions.SetLaunchContext)
local Rodux = require(Parent.Rodux)

require(AppStartup.Enums)

local createReducer = Rodux.createReducer
local v1 = {}

v1[SetLaunchContext.name] = function(a1, a2) -- Line: 8; types: a2: table
    return a2.launchContext
end

return createReducer(nil, v1)