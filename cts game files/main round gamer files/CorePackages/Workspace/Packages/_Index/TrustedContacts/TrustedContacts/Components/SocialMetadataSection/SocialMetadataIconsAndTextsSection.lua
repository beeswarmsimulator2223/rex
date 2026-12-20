-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.SocialMetadataSection.SocialMetadataIconsAndTextsSection
-- Decompile time: 5.66 ms

local Parent = script:FindFirstAncestor("TrustedContacts").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local IconVariant = (require(Parent.BuilderIcons)).IconVariant
local useDesignTokens = require(Parent.Style).useDesignTokens
local useProfileInsightsToIconsAndTexts = require(script.Parent.useProfileInsightsToIconsAndTexts)

return function(a1)
    -- Line: 28
    -- upvalues: useProfileInsightsToIconsAndTexts (val), useDesignTokens (val), useTokens (val), React (val)
    -- upvalues: View (val), Icon (val), IconSize (val), IconVariant (val), Text (val)
    -- types: a1: table
    local v1 = useProfileInsightsToIconsAndTexts(a1.profileInsightIconItems)
    local v2 = {useDesignTokens(), (useTokens())}
    local v3 = React.useCallback(
        function(a1, a2)
            -- Line: 34
            -- upvalues: React (upval), View (upval), Icon (upval), IconSize (upval), IconVariant (upval), Text (upval)
            -- types: a1: table
            return React.createElement(
                View,
                {
                    tag = "auto-xy size-0 row align-y-center gap-xsmall padding-x-xsmall",
                    LayoutOrder = a2,
                },
                {
                    Icon = React.createElement(
                        Icon,
                        {
                            LayoutOrder = 1,
                            name = a1.icon,
                            size = IconSize.XSmall,
                            variant = IconVariant.Filled,
                        }
                    ),
                    Text = React.createElement(
                        Text,
                        {
                            tag = "auto-xy size-0 text-align-x-left text-truncate-end text-body-medium",
                            LayoutOrder = 2,
                            Text = a1.text,
                        }
                    ),
                }
            )
        end,
        v2
    )
    local u15 = {}

    for k, v in pairs(v1) do
        table.insert(u15, (v3(v, k)))
    end

    return React.useMemo(
        function() -- Line: 59; upvalues: React (upval), View (upval), a1 (val), u15 (val)
            return React.createElement(
                View,
                {
                    tag = {
                        ["row auto-y size-full-0 wrap align-x-left"] = true,
                        ["gap-xsmall"] = a1.isVerticallyConstrained,
                        ["gap-small"] = not a1.isVerticallyConstrained,
                    },
                    LayoutOrder = a1.layoutOrder,
                },
                u15
            )
        end,
        {a1.profileInsightIconItems, u15}
    )
end