-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.CreatorEarlyAccessBanner
-- Decompile time: 1.21 ms

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local FeedbackAlert = Foundation.FeedbackAlert
local AlertSeverity = Foundation.Enums.AlertSeverity
local u20 = {message = "Feature.InExperienceShop.Label.PreviewBanner"}

return function(a1)
    -- Line: 19
    -- upvalues: useLocalization (val), u20 (val), React (val), FeedbackAlert (val), AlertSeverity (val)
    -- types: a1: table
    return React.createElement(
        FeedbackAlert,
        {
            testId = "CreatorEarlyAccessBanner",
            severity = AlertSeverity.Info,
            title = (useLocalization(u20)).message,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end