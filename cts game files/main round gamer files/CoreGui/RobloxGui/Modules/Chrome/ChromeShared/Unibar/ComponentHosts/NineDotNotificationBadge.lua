-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.ComponentHosts.NineDotNotificationBadge
-- Decompile time: 1.15 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Service = require(ChromeShared.Service)

require(CorePackages.Workspace.Packages.Chrome)

local useObservableValue = require(ChromeShared.Hooks.useObservableValue)

return function(a1) -- Line: 27; upvalues: useObservableValue (val), Service (val), React (val); types: a1: table
    local v1 = table.clone(a1.iconHostProps)
    v1.showNineDotActivityIndicator = useObservableValue(Service:nineDotActivityIndicatorVisible()) == true

    return React.createElement(a1.NotificationBadge, v1)
end