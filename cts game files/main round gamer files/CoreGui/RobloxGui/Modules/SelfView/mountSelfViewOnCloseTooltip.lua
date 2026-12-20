-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfView.mountSelfViewOnCloseTooltip
-- Decompile time: 2.65 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Constants = require(RobloxGui.Modules.TopBar.Constants)
local UIBlox = require(CorePackages.Packages.UIBlox)
local ColorMode = (require(CorePackages.Packages.Foundation)).Enums.ColorMode
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local Dark = ColorMode.Dark
local Promise = require(CorePackages.Packages.Promise)
local SelfViewTooltipFTUX = require(script.Parent.SelfViewTooltipFTUX)

return function(a1)
    -- Line: 17
    -- upvalues: CoreGui (val), Constants (val), Roact (val), AppStyleProvider (val), Dark (val)
    -- upvalues: SelfViewTooltipFTUX (val), Promise (val)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "SelfViewTooltipOnCloseGui"
    ScreenGui.DisplayOrder = -1
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = CoreGui
    local v1 = Constants.useDisplayScaleState(Constants.TopBarButtonHeight)
    local v2 = Constants.useDisplayScaleState(Constants.ScreenSideOffset)
    local v3 = Roact.createElement(
        AppStyleProvider,
        {style = {themeName = Dark}},
        {
            frame = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 0,
                    Visible = false,
                    Position = UDim2.fromOffset(v2, -v1),
                    Size = UDim2.fromOffset(v1, v1),
                },
                {
                    tooltip = Roact.createElement(
                        SelfViewTooltipFTUX,
                        {
                            fallbackText = a1.fallbackText,
                            translationKey = a1.translationKey,
                            tooltipLifetime = a1.tooltipLifetime,
                        }
                    ),
                }
            ),
        }
    )
    local u53 = Roact.mount(v3, ScreenGui, "SelfViewTooltipOnClose")

    ;(Promise.delay(a1.tooltipLifetime + 5)):andThen(function() -- Line: 48; upvalues: Roact (upval), u53 (val)
        pcall(function() -- Line: 49; upvalues: Roact (upval), u53 (upval)
            Roact.unmount(u53)
        end)
    end)
end