-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiViewportVisibility
-- Decompile time: 1.98 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ViewportVisibilityImpressionsDetector = (require(Parent.Impressions)).ViewportVisibilityImpressionsDetector
local View = Foundation.View

return React.memo(function(a1)
    -- Line: 23
    -- upvalues: React (val), View (val), ViewportVisibilityImpressionsDetector (val)
    -- types: a1: table
    local v1 = React.useRef(nil)
    local v2 = a1.onView ~= nil
    local v3 = math.clamp(a1.visibilityThreshold or 0.5, 0.01, 1)
    local v4 = React.createElement(
        View,
        {
            tag = a1.tag or "size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
            Visible = a1.visible,
            ref = if not v2 then nil else v1,
        },
        {Content = a1.contentComponent}
    )

    if not v2 then
        return v4
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            Content = v4,
            Detector = React.createElement(
                ViewportVisibilityImpressionsDetector,
                {targetRef = v1, onImpression = a1.onView, threshold = v3}
            ),
        }
    )
end)