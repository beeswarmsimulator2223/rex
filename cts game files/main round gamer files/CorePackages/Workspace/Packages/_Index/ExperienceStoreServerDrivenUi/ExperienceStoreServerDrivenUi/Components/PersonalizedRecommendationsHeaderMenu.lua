-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Components.PersonalizedRecommendationsHeaderMenu
-- Decompile time: 3.98 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("ExperienceStoreServerDrivenUi").Parent
local AppBlox = require(Parent.AppBlox)
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local NavigateBack = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
local u38 = {
    [Enum.KeyCode.ButtonB] = NavigateBack,
    [Enum.KeyCode.Escape] = NavigateBack,
}

return React.memo(function()
    -- Line: 26
    -- upvalues: useLocalization (val), React (val), HttpService (val), AppBlox (val), NavigateBack (val)
    -- upvalues: InputHandlers (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u38 (val)
    -- upvalues: Foundation (val), Parent (val)
    local label = (useLocalization({label = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"})).label
    local u7 = React.useState(function() -- Line: 30; upvalues: HttpService (upval)
        return (("dev-store-see-all-personalized-recommendations-%*"):format((HttpService:GenerateGUID(false))))
    end)
    local v1 = {u7}
    local u13 = React.useCallback(
        function() -- Line: 34; upvalues: AppBlox (upval), u7 (val)
            AppBlox.getOverflowMenuSignalStore().closeMenu(u7)
        end,
        v1
    )
    local v2 = {u13}

    React.useEffect(
        function() -- Line: 38; upvalues: u13 (val)
            return u13
        end,
        v2
    )

    v2 = {u13}
    local u31 = useFocusRoot({
        isAutoFocusRoot = true,
        shouldRestoreFocus = false,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        eventMap = u38,
        eventHandlers = React.useMemo(
            function() -- Line: 42; upvalues: NavigateBack (upval), InputHandlers (upval), u13 (val)
                local v1 = {}
                local v2 = NavigateBack
                v1[v2] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 45; upvalues: u13 (upval)
                        u13()
                        a1:cancel()
                    end),
                }

                return v1
            end,
            v2
        ),
    })

    return React.createElement(
        AppBlox.OverflowMenu,
        {
            hasOverflowButton = true,
            shouldShowAnchor = true,
            menuKey = u7,
            setFocusRef = React.useCallback(
                function(a1) -- Line: 62; upvalues: u31 (val); types: a1: userdata?
                    if type(u31) == "function" then
                        u31(a1)
                    end
                end,
                {u31}
            ),
            menuItems = {
                {
                    id = "personalizedRecommendations",
                    icon = Foundation.Enums.IconName.Gear,
                    text = label,
                    onActivated = function() -- Line: 78; upvalues: Parent (upval)
                        local AccountSettingsEntryPoints = require(Parent.AccountSettingsEntryPoints)
                        AccountSettingsEntryPoints.openAccountSettings(
                            AccountSettingsEntryPoints.Page.PersonalizedRecommendations,
                            {surfaceKey = "ExperienceDetails_Store"}
                        )
                    end,
                },
            },
        }
    )
end)