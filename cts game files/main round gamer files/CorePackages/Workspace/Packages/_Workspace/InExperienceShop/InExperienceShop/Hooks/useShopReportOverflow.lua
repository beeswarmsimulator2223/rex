-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Hooks.useShopReportOverflow
-- Decompile time: 3.56 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)

require(Parent.GenericAbuseReporting.AbuseVector)

local shopOverflowConstants = require(InExperienceShop.Components.Shared.shopOverflowConstants)
local FFlagEnableContentPersonalizationForExperienceShop = require(InExperienceShop.Flags.FFlagEnableContentPersonalizationForExperienceShop)

return {
    useShopReportOverflow = function(a1)
        -- Line: 38
        -- upvalues: React (val), FFlagEnableContentPersonalizationForExperienceShop (val), shopOverflowConstants (val)
        -- upvalues: Parent (val)
        -- types: a1: table
        local v1, u5 = React.useState(false)
        local v2, u10 = React.useState(nil)
        local v3 = React.useCallback(
            function() -- Line: 43; upvalues: u5 (val)
                u5(function(a1) -- Line: 44
                    return not a1
                end)
            end,
            {}
        )
        local v4 = React.useCallback(
            function() -- Line: 49; upvalues: u5 (val)
                u5(false)
            end,
            {}
        )
        local useCallback_3 = React.useCallback
        local v5 = {
            a1.isReportingEnabled,
            a1.buildReportSession,
            if not FFlagEnableContentPersonalizationForExperienceShop then
                nil
            else
                a1.isContentPersonalizationEnabled,
        }
        v5 = {
            isOverflowMenuOpen = v1,
            reportSession = v2,
            isReportingEnabled = a1.isReportingEnabled,
            onOverflowActivated = v3,
            onOverflowMenuClosed = v4,
            onMenuItemActivated = useCallback_3(
                function(a1_2)
                    -- Line: 54
                    -- upvalues: u5 (val), FFlagEnableContentPersonalizationForExperienceShop (upval), a1 (val)
                    -- upvalues: shopOverflowConstants (upval), Parent (upval), u10 (val)
                    u5(false)

                    if FFlagEnableContentPersonalizationForExperienceShop
                        and a1.isContentPersonalizationEnabled
                        and (tostring(a1_2)) == shopOverflowConstants.CONTENT_PERSONALIZATION_MENU_ITEM_ID then
                        local AccountSettingsEntryPoints = require(Parent.AccountSettingsEntryPoints)
                        AccountSettingsEntryPoints.openAccountSettings(
                            AccountSettingsEntryPoints.Page.PersonalizedRecommendations,
                            {surfaceKey = "InExperience_Shop_RecommendedItems"}
                        )

                        return
                    end

                    if (tostring(a1_2)) ~= shopOverflowConstants.REPORT_MENU_ITEM_ID
                        or not a1.isReportingEnabled then
                        return
                    end

                    u10(a1.buildReportSession())
                end,
                v5
            ),
            onReportClose = React.useCallback(
                function() -- Line: 90; upvalues: u10 (val)
                    u10(nil)
                end,
                {}
            ),
        }

        if FFlagEnableContentPersonalizationForExperienceShop then
            v5.isContentPersonalizationEnabled = a1.isContentPersonalizationEnabled == true
        end

        return v5
    end,
}