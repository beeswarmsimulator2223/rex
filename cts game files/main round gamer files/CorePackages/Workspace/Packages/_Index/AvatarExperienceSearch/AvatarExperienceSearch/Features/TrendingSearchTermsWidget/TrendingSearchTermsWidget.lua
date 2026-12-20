-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Features.TrendingSearchTermsWidget.TrendingSearchTermsWidget
-- Decompile time: 1.81 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ChipGroup = Foundation.ChipGroup
local ChipGroupVariant = Foundation.Enums.ChipGroupVariant
local ChipSize = Foundation.Enums.ChipSize
local Text = Foundation.Text
local View = Foundation.View
local FFlagAXSearchTrendingChipLogging = (require(Parent.AvatarExperienceFlags)).FFlagAXSearchTrendingChipLogging

require(script.Parent.useTrendingSearchTermsWidgetProps)

local u33 = {title = "Feature.Catalog.Label.Trending"}

return function(a1)
    -- Line: 26
    -- upvalues: useLocalization (val), u33 (val), React (val), View (val), FFlagAXSearchTrendingChipLogging (val)
    -- upvalues: Text (val), ChipGroup (val), ChipSize (val), ChipGroupVariant (val)
    local v1 = useLocalization(u33)

    if a1.chips and #a1.chips ~= 0 then
        return React.createElement(
            View,
            {
                testId = "TrendingSearchTermsWidget",
                LayoutOrder = a1.LayoutOrder,
                tag = {
                    ["size-full-0 auto-y padding-y-small col gap-medium"] = true,
                    clip = FFlagAXSearchTrendingChipLogging,
                },
            },
            {
                Title = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-heading-small text-align-x-left text-truncate-end content-emphasis",
                        testId = "TrendingSearchTermsWidget--title",
                        Text = v1.title,
                    }
                ),
                ChipGroup = React.createElement(
                    ChipGroup,
                    {
                        LayoutOrder = 2,
                        testId = "TrendingSearchTermsWidget--chips",
                        chips = a1.chips,
                        size = ChipSize.Medium,
                        variant = ChipGroupVariant.Row,
                    }
                ),
            }
        )
    end

    return nil
end