-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Components.InExpOverlay
-- Decompile time: 9.38 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local Rodux = require(Parent.Rodux)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local SignalsReact = require(Parent.SignalsReact)
local ReactRoblox = require(Parent.ReactRoblox)
local RoactRodux = require(Parent.RoactRodux)
local createLazyComponent = require(Parent.RoactUtils).Components.createLazyComponent
local Localization = (require(Parent.InExperienceLocales)).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local u47 = Localization.new(LocalizationService.RobloxLocaleId)
local getOverlayStore = require(SocialUpsell.Store.getOverlayStore)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local Provider = FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local FoundationProvider = Foundation.FoundationProvider
local useOverlay = Foundation.Hooks.useOverlay
local OVERLAY_TYPES = (require(SocialUpsell.Constants)).OVERLAY_TYPES

require(SocialUpsell.Types)

local u73 = {}
u73[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u73[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

function OverlayContent(a1)
    -- Line: 52
    -- upvalues: useOverlay (val), SignalsReact (val), getOverlayStore (val), React (val), OVERLAY_TYPES (val)
    -- upvalues: createLazyComponent (val), SocialUpsell (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: ReactRoblox (val), FocusRoot (val), u73 (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- types: a1: table
    local v1 = useOverlay()
    local v2 = SignalsReact.useSignalState(getOverlayStore(false).getCurrentOverlay)
    local v3 = React.useMemo(
        function() -- Line: 57; upvalues: OVERLAY_TYPES (upval), createLazyComponent (upval), SocialUpsell (upval)
            local v1 = {}
            v1[OVERLAY_TYPES.SocialUpsell] = {
                Component = createLazyComponent(function() -- Line: 60; upvalues: SocialUpsell (upval)
                    return require(SocialUpsell.Components.InAppSocialUpsellOverlayWrapper)
                end),
            }

            return v1
        end,
        {}
    )
    local v4 = React.useMemo(
        function()
            -- Line: 67
            -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), getOverlayStore (upval)
            local v1 = {}
            v1[FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(a1) -- Line: 70; upvalues: getOverlayStore (upval)
                    getOverlayStore(false).dismissCurrentOverlay()
                    a1:cancel()
                end),
            }

            return v1
        end,
        {}
    )

    if v1 and v2 and v2.overlayType and v3[v2.overlayType] then
        return ReactRoblox.createPortal(
            React.createElement(
                FocusRoot,
                {
                    isAutoFocusRoot = true,
                    isIsolated = true,
                    shouldRestoreFocus = true,
                    eventHandlers = v4,
                    eventMap = u73,
                    surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                },
                {
                    Content = React.createElement(
                        v3[v2.overlayType].Component,
                        v2.overlayProps or {}
                    ),
                }
            ),
            v1
        )
    end

    return nil
end

return function(a1)
    -- Line: 99
    -- upvalues: React (val), ReactFocusNavigation (val), RoactRodux (val), Rodux (val), LocalizationProvider (val)
    -- upvalues: u47 (val), FoundationProvider (val), Provider (val)
    -- types: a1: table
    local u5 = React.useMemo(
        function() -- Line: 108; upvalues: ReactFocusNavigation (upval)
            return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
        end,
        {}
    )
    local v1 = {u5}

    React.useEffect(
        function() -- Line: 112; upvalues: u5 (val)
            return function() -- Line: 113; upvalues: u5 (upval)
                if u5 then
                    u5:teardown()
                end
            end
        end,
        v1
    )

    return React.createElement(
        RoactRodux.StoreProvider,
        {
            store = Rodux.Store.new(
                Rodux.createReducer(
                    {},
                    {}
                ),
                nil,
                {Rodux.thunkMiddleware}
            ),
        },
        {
            LocalizationProvider = React.createElement(
                LocalizationProvider,
                {localization = u47},
                {
                    FoundationProvider = React.createElement(
                        FoundationProvider,
                        nil,
                        {
                            FocusProvider = React.createElement(
                                ReactFocusNavigation.FocusNavigationContext.Provider,
                                {value = u5},
                                {
                                    FocusNavigationRegistryProvider = React.createElement(
                                        Provider,
                                        nil,
                                        {Content = React.createElement(OverlayContent)}
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end