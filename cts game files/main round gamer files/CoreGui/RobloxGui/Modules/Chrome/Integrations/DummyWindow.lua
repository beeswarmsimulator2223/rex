-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.DummyWindow
-- Decompile time: 3.22 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Service = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local WindowSizeSignal = require(Chrome.ChromeShared.Service.WindowSizeSignal)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local IconButton = UIBlox.App.Button.IconButton
local GetFFlagDebugEnableUnibarDummyIntegrations = (require(CorePackages.Workspace.Packages.SharedFlags)).GetFFlagDebugEnableUnibarDummyIntegrations
local u47 = Images["icons/navigation/cycleUp"]
local u48 = false
local u52 = WindowSizeSignal.new(Constants.DEFAULT_WIDTH, Constants.DEFAULT_HEIGHT)
local v1 = UDim2.new(1, -95, 0, 165)
local v2 = {
    id = "dummy_window",
    label = "CoreScripts.TopBar.Menu",
    draggable = true,
    cachePosition = true,
    persistWindowState = true,
}
local Available = if not GetFFlagDebugEnableUnibarDummyIntegrations() then
    Service.AvailabilitySignal.Unavailable
else
    Service.AvailabilitySignal.Available
v2.initialAvailability = Available
v2.startingWindowPosition = v1
v2.windowSize = u52
v2.components = {
    Icon = function(a1) -- Line: 35; upvalues: CommonIcon (val)
        return CommonIcon("icons/menu/avatar_on")
    end,
    Window = function(a1)
        -- Line: 38
        -- upvalues: React (val), Constants (val), IconButton (val), u47 (val), u48 (ref), u52 (val)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 0, Size = UDim2.new(1, 0, 1, 0)},
            {
                Corner = React.createElement(
                    "UICorner",
                    {CornerRadius = Constants.CORNER_RADIUS}
                ),
                SizeIcon = React.createElement(
                    IconButton,
                    {
                        backgroundTransparency = 0.5,
                        icon = u47,
                        iconSize = Constants.CLOSE_ICON_SIZE,
                        anchorPoint = Vector2.new(0.5, 1),
                        position = UDim2.new(0.5, 0, 1, 0),
                        onActivated = function() -- Line: 52; upvalues: u48 (upval), u52 (upval), Constants (upval)
                            if u48 then
                                u52:requestSize(Constants.DEFAULT_WIDTH, Constants.DEFAULT_HEIGHT)

                                u48 = false

                                return
                            end

                            u52:requestSize(Constants.DEFAULT_WIDTH_LARGE, Constants.DEFAULT_HEIGHT_LARGE)

                            u48 = true
                        end,
                    }
                ),
            }
        )
    end,
}

return (Service:register(v2))