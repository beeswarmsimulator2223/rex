-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Components.SocialSduiComponentWrapper.SocialSduiComponentWrapper
-- Decompile time: 1.39 ms

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local React = require(Parent.React)

require(Parent.AppCommonLib)

local Foundation = require(Parent.Foundation)
local getSduiComponentWrapper = (require(Parent.SduiCoreSystem)).getSduiComponentWrapper
local View = Foundation.View

return React.memo(function(a1)
    -- Line: 29
    -- upvalues: getSduiComponentWrapper (val), React (val), View (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
            onAbsoluteSizeChanged = a1.onFrameResized,
        },
        {
            SocialSduiComponentWrapper = React.createElement(
                getSduiComponentWrapper(a1.sduiComponentConfig),
                {
                    debugName = a1.debugName,
                    componentConfig = a1.sduiComponentConfig,
                    sduiContext = a1.sduiContext,
                    extraLocalProps = {
                        index = a1.layoutOrder,
                        pageSideMargin = a1.pageSideMargin,
                        verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
                        scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
                        testId = a1.testId,
                    },
                    localAnalyticsData = a1.analyticsContext,
                }
            ),
        }
    )
end)