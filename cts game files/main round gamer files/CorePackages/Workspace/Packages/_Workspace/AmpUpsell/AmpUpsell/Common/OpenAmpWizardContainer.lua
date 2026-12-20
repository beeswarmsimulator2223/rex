-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Common.OpenAmpWizardContainer
-- Decompile time: 4.82 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage

require(AmpUpsell.Common.Types)

local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local NavigateFromWebView = require(Parent.NavigationRodux).Thunks.NavigateFromWebView
local NavigateBack = require(Parent.NavigationRodux).Thunks.NavigateBack
local Selectors = require(Parent.NavigationRodux).Selectors
local SharedFlags = require(Parent.SharedFlags)
local FFlagAmpWizardDeepLinkReplaceOnlyWebView = require(AmpUpsell.Flags.FFlagAmpWizardDeepLinkReplaceOnlyWebView)
local FFlagEnableAmpWizardDeepLink = SharedFlags.FFlagEnableAmpWizardDeepLink
local FFlagLuaAppWizardContainerBypassNavigationLock = require(Parent.SharedFlags).FFlagLuaAppWizardContainerBypassNavigationLock
local FFlagLuaAppPlayButtonWizardCloseDelay = SharedFlags.FFlagLuaAppPlayButtonWizardCloseDelay
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local GetLegacyNavigationStore = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.NavigationRodux).GetLegacyNavigationStore

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 24
    -- upvalues: FFlagEnableAmpWizardDeepLink (val), AppPage (val), FFlagLuaAppPlayButtonWizardCloseDelay (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: FFlagLuaAppWizardContainerBypassNavigationLock (val), NavigateBack (val)
    -- upvalues: FFlagAmpWizardDeepLinkReplaceOnlyWebView (val), GetLegacyNavigationStore (val), Selectors (val)
    -- upvalues: NavigateFromWebView (val), NavigateDown (val)
    -- types: a6: string?, a7: boolean?, a9: function?, a10: boolean?
    local u15 = FFlagEnableAmpWizardDeepLink

    if u15 then
        u15 = false

        if a8 ~= nil then
            u15 = a8.returnPage ~= nil
        end
    end

    return function(a1_2)
        -- Line: 39
        -- upvalues: AppPage (upval), a1 (val), a3 (val), a4 (val), a6 (val), a5 (val), a8 (val)
        -- upvalues: FFlagLuaAppPlayButtonWizardCloseDelay (upval), a9 (val), FFlagSignalsNavP3Dispatch (upval)
        -- upvalues: NavigationCommands (upval), FFlagLuaAppWizardContainerBypassNavigationLock (upval)
        -- upvalues: NavigateBack (upval), a2 (val), a7 (val), a10 (val), a11 (val)
        -- upvalues: FFlagAmpWizardDeepLinkReplaceOnlyWebView (upval), u15 (ref), GetLegacyNavigationStore (upval)
        -- upvalues: Selectors (upval), NavigateFromWebView (upval), NavigateDown (upval)
        local v1 = {name = AppPage.AmpWizardContainer}
        local v2 = {
            featureName = a1,
            recourseData = a3,
            entryPointEventCtx = a4,
            nameSpace = a6,
            extraParameters = a5,
            metadata = a8,
            completionCallback = function(a1, a2_2)
                -- Line: 49
                -- upvalues: FFlagLuaAppPlayButtonWizardCloseDelay (upval), a9 (upval), a1_2 (val)
                -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
                -- upvalues: FFlagLuaAppWizardContainerBypassNavigationLock (upval), NavigateBack (upval), a2 (upval)
                if FFlagLuaAppPlayButtonWizardCloseDelay and a9 then
                    a9(a1_2, a1, a2_2)
                    return
                end

                if not FFlagSignalsNavP3Dispatch then
                    a1_2:dispatch((NavigateBack(if not FFlagLuaAppWizardContainerBypassNavigationLock then nil else true)))
                else
                    local v1 = if not FFlagLuaAppWizardContainerBypassNavigationLock then nil else true
                    NavigationCommands.back(v1)
                end

                a2(a1, a2_2)
            end,
            skipFacialAgeEstimationWebLinkModal = a7,
            usePrologue = a10,
            prologueOptions = a11,
        }
        v1.extraProps = v2

        if FFlagAmpWizardDeepLinkReplaceOnlyWebView and u15 then
            v2 = if not FFlagSignalsNavP3Dispatch then
                Selectors.selectCurrentPageName(a1_2:getState())
            else
                GetLegacyNavigationStore(false).getCurrentPageName(false)
            local v3 = v2 == AppPage.GenericWebPage
            u15 = u15 and v3
        end

        if u15 then
            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.fromWebView(NavigationCommands.fromLegacyPage(v1), true)
                return
            end

            a1_2:dispatch((NavigateFromWebView(v1, true)))

            return
        end

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1), true)
            return
        end

        a1_2:dispatch((NavigateDown(v1, true)))
    end
end