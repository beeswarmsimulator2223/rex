-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Components.AccountUpsell
-- Decompile time: 6.87 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent

require(Parent.Chrome)

local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local useTokens = Foundation.Hooks.useTokens
local useLocalization = Localization.Hooks.useLocalization
local AnalyticsConstants = require(InExperienceSideSheet.Analytics.AnalyticsConstants)
local SidesheetAnalytics = require(InExperienceSideSheet.Analytics.SidesheetAnalytics)
local closePeoplePageOpenedWithSideSheet = require(InExperienceSideSheet.Utils.closePeoplePageOpenedWithSideSheet)
local toggleSideSheet = require(InExperienceSideSheet.Utils.toggleSideSheet)
local FFlagSideSheetOpenPeoplePage = (require(InExperienceSideSheet.Flags)).FFlagSideSheetOpenPeoplePage

return React.memo(function(a1)
    -- Line: 31
    -- upvalues: useTokens (val), useLocalization (val), React (val), FFlagSideSheetOpenPeoplePage (val)
    -- upvalues: closePeoplePageOpenedWithSideSheet (val), toggleSideSheet (val), SidesheetAnalytics (val)
    -- upvalues: AnalyticsConstants (val), View (val), Icon (val), IconName (val), IconVariant (val), Text (val)
    local v1 = useTokens()
    local v2 = useLocalization({
        title = "CoreScripts.InGameMenu.UnlockMore.Title",
        description = "CoreScripts.InGameMenu.UnlockMore.Description",
    })

    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y padding-bottom-medium padding-top-small",
            testId = "account-upsell-container",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Card = React.createElement(
                View,
                {
                    tag = "row align-y-center size-full-0 auto-y padding-medium radius-medium bg-shift-200",
                    testId = "account-upsell-card",
                    onActivated = React.useCallback(
                        function()
                            -- Line: 37
                            -- upvalues: a1 (val), FFlagSideSheetOpenPeoplePage (upval)
                            -- upvalues: closePeoplePageOpenedWithSideSheet (upval), toggleSideSheet (upval)
                            -- upvalues: SidesheetAnalytics (upval), AnalyticsConstants (upval)
                            a1.onActivated()

                            if FFlagSideSheetOpenPeoplePage then
                                closePeoplePageOpenedWithSideSheet()
                            end

                            toggleSideSheet(false)
                            SidesheetAnalytics.logSidesheetClosed(AnalyticsConstants.Source.AccountUpsell)
                        end,
                        {a1.onActivated}
                    ),
                },
                {
                    LeadingAccessory = React.createElement(
                        View,
                        {
                            LayoutOrder = 1,
                            tag = "row align-x-center align-y-center size-1200-1200 radius-medium clip bg-system-emphasis",
                        },
                        {
                            Logo = React.createElement(
                                Icon,
                                {
                                    testId = "account-upsell-logo",
                                    name = IconName.Tilt,
                                    size = v1.Size.Size_1000,
                                    style = v1.DarkMode.Content.Emphasis,
                                    variant = IconVariant.Filled,
                                }
                            ),
                        }
                    ),
                    Content = React.createElement(
                        View,
                        {LayoutOrder = 2, tag = "col fill auto-y padding-left-medium"},
                        {
                            Title = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 1,
                                    tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-emphasis",
                                    Text = v2.title,
                                }
                            ),
                            Description = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 2,
                                    tag = "size-full-0 auto-y text-body-small text-align-x-left text-truncate-end content-emphasis",
                                    Text = v2.description,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end)