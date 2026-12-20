-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfView.mountSelfViewOnOpenTooltip
-- Decompile time: 2.25 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local CoreGui = game:GetService("CoreGui")
local UIBlox = require(CorePackages.Packages.UIBlox)
local ColorMode = (require(CorePackages.Packages.Foundation)).Enums.ColorMode
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local Dark = ColorMode.Dark
local Promise = require(CorePackages.Packages.Promise)
local SelfViewTooltipFTUX = require(script.Parent.SelfViewTooltipFTUX)

return function(a1)
    -- Line: 15
    -- upvalues: CoreGui (val), Roact (val), AppStyleProvider (val), Dark (val), SelfViewTooltipFTUX (val)
    -- upvalues: Promise (val)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "SelfViewTooltipOnOpenGui"
    ScreenGui.DisplayOrder = -1
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = CoreGui
    local v1 = Roact.createElement(
        AppStyleProvider,
        {style = {themeName = Dark}},
        {
            frame = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 0,
                    Visible = false,
                    Position = a1.position,
                    Size = a1.size,
                    AnchorPoint = a1.anchorPoint,
                },
                {
                    aspectRatioConstraint = Roact.createElement(
                        "UIAspectRatioConstraint",
                        {
                            AspectType = "ScaleWithParentSize",
                            DominantAxis = "Width",
                            AspectRatio = a1.aspectRatio,
                        }
                    ),
                    sizeConstraint = Roact.createElement(
                        "UISizeConstraint",
                        {MaxSize = a1.maxSize, MinSize = a1.minSize}
                    ),
                    bottomButtonsMock = Roact.createElement(
                        "Frame",
                        {
                            Visible = false,
                            BackgroundTransparency = 0,
                            Position = a1.bottomButtonsFramePosition,
                            Size = a1.bottomButtonsFrameSize,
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
            ),
        }
    )
    local u59 = Roact.mount(v1, ScreenGui, "SelfViewTooltipOnOpenGui")

    ;(Promise.delay(a1.tooltipLifetime + 5)):andThen(function() -- Line: 64; upvalues: Roact (upval), u59 (val)
        pcall(function() -- Line: 60; upvalues: Roact (upval), u59 (upval)
            Roact.unmount(u59)
        end)
    end)

    return {
        instance = u59,
        unmount = function() -- Line: 59; upvalues: Roact (upval), u59 (val)
            pcall(function() -- Line: 60; upvalues: Roact (upval), u59 (upval)
                Roact.unmount(u59)
            end)
        end,
    }
end