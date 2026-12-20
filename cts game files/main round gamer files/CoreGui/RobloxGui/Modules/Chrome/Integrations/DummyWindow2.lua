-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.DummyWindow2
-- Decompile time: 1.67 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Service = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local v1 = {id = "dummy_window_2", label = "CoreScripts.TopBar.Menu", persistWindowState = true}
local Available = if not require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagDebugEnableUnibarDummyIntegrations() then
    Service.AvailabilitySignal.Unavailable
else
    Service.AvailabilitySignal.Available
v1.initialAvailability = Available
v1.startingWindowPosition = UDim2.new(1, -245, 0, 95)
v1.components = {
    Icon = function(a1) -- Line: 22; upvalues: CommonIcon (val)
        return CommonIcon("icons/menu/home_on")
    end,
    Window = function(a1) -- Line: 25; upvalues: React (val), Constants (val)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 0, Size = UDim2.new(1, 0, 1, 0)},
            {
                Corner = React.createElement(
                    "UICorner",
                    {CornerRadius = Constants.CORNER_RADIUS}
                ),
            }
        )
    end,
}

return Service:register(v1)