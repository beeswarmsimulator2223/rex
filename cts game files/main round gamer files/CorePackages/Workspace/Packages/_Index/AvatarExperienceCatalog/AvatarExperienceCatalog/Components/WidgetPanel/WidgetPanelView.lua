-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.WidgetPanel.WidgetPanelView
-- Decompile time: 1.05 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View

require(Parent.AppCommonLib)

local AvatarExperienceScreenSizeImpressionsDetector = (require(Parent.AvatarExperienceAnalytics)).AvatarExperienceScreenSizeImpressionsDetector

return function(a1)
    -- Line: 36
    -- upvalues: React (val), View (val), AvatarExperienceScreenSizeImpressionsDetector (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a1.LayoutOrder,
        ref = a1.panelRef,
    }
    v1[React.Change.AbsoluteSize] = a1.onAbsoluteSizeChanged

    return createElement(
        "Frame",
        v1,
        {
            Panel = React.createElement(
                View,
                {tag = "col size-full-0 auto-y"},
                a1.children
            ),
            WidgetImpressionsDetector = React.createElement(
                AvatarExperienceScreenSizeImpressionsDetector,
                {
                    parentRef = a1.panelRef,
                    onRequestImpressionsSignal = a1.onRequestImpressionsSignal,
                    pageFilter = a1.pageFilter,
                    onImpressionsDetected = a1.onImpressionsDetected,
                    collectObjectsFunc = a1.collectObjectsFunc,
                }
            ),
        }
    )
end