-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.DesktopOfferBanner
-- Decompile time: 2.42 ms

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local function escapeRichText(a1) -- Line: 21; types: a1: string
    return (a1:gsub(
        "[&<>\"']",
        {
            ["&"] = "&amp;",
            ["<"] = "&lt;",
            [">"] = "&gt;",
            ["\""] = "&quot;",
            ["'"] = "&apos;",
        }
    ))
end

return function(a1)
    -- Line: 53
    -- upvalues: IconName (val), IconName (val), React (val), View (val), Icon (val), IconSize (val), IconVariant (val)
    -- upvalues: Text (val), StateLayerAffordance (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-medium size-full-0 auto-y padding-x-large padding-y-medium radius-medium bg-shift-200",
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
        },
        {
            BannerIcon = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    testId = "DesktopOfferBanner_Icon",
                    name = a1.icon and IconName[a1.icon] or IconName.Tag,
                    size = IconSize.Medium,
                    variant = IconVariant.Filled,
                }
            ),
            Message = React.createElement(
                Text,
                {
                    tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
                    LayoutOrder = 2,
                    testId = "DesktopOfferBanner_Text",
                    Text = a1.text,
                }
            ),
            Link = if not a1.link then
                nil
            else
                React.createElement(
                    Text,
                    {
                        RichText = true,
                        tag = "auto-xy text-body-medium text-align-x-left content-emphasis",
                        LayoutOrder = 3,
                        testId = "DesktopOfferBanner_Link",
                        Text = ("<u>%*</u>"):format(
                            (a1.link.text:gsub(
                                "[&<>\"']",
                                {
                                    ["&"] = "&amp;",
                                    ["<"] = "&lt;",
                                    [">"] = "&gt;",
                                    ["\""] = "&quot;",
                                    ["'"] = "&apos;",
                                }
                            ))
                        ),
                        stateLayer = {affordance = StateLayerAffordance.None},
                        onActivated = a1.link.onActivated,
                    }
                ),
        }
    )
end