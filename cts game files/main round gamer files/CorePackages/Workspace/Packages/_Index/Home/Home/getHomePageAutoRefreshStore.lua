-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.getHomePageAutoRefreshStore
-- Decompile time: 0.59 ms

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local Signals = require(Parent.Signals)
local createHomePageAutoRefreshStore = require(Home.createHomePageAutoRefreshStore)

return Signals.createComputed(function() -- Line: 7; upvalues: createHomePageAutoRefreshStore (val)
    return createHomePageAutoRefreshStore()
end)