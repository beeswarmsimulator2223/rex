-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiSystemBanner
-- Decompile time: 2.31 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ViewportVisibilityImpressionsDetector = (require(Parent.Impressions)).ViewportVisibilityImpressionsDetector
local SystemBanner = Foundation.SystemBanner

return React.memo(function(a1)
    -- Line: 37
    -- upvalues: React (val), SystemBanner (val), ViewportVisibilityImpressionsDetector (val)
    -- types: a1: table
    local v1
    local v2 = React.useRef(nil)
    local v3 = React.createElement(
        SystemBanner,
        {
            severity = a1.severity,
            variant = a1.variant,
            title = a1.title,
            description = a1.description,
            actions = a1.actions,
            onClose = a1.onClose,
            AnchorPoint = a1.anchorPoint,
            LayoutOrder = a1.layoutOrder,
            Position = a1.position,
            Visible = a1.visible,
            ZIndex = a1.zIndex,
            testId = a1.testId,
            ref = if not (a1.onView ~= nil) then nil else v2,
        }
    )

    if not v1 then
        return v3
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            Banner = v3,
            OnViewDetector = React.createElement(
                ViewportVisibilityImpressionsDetector,
                {targetRef = v2, onImpression = a1.onView}
            ),
        }
    )
end)