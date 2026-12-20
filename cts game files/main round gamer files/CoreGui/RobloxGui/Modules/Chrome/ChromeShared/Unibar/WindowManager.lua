-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.WindowManager
-- Decompile time: 0.94 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Service = require(ChromeShared.Service)
local useChromeWindowItems = require(ChromeShared.Hooks.useChromeWindowItems)
local WindowHost = require(ChromeShared.Unibar.ComponentHosts.WindowHost)

return function(a1) -- Line: 13; upvalues: useChromeWindowItems (val), React (val), WindowHost (val), Service (val)
    local v1
    local v2 = {}

    for i, j in (useChromeWindowItems()) do
        v1 = "window_" .. j.integration.id
        v2[v1] = (React.createElement(
            WindowHost,
            {position = Service:windowPosition(j.integration.id), integration = j}
        ))
    end

    return v2
end