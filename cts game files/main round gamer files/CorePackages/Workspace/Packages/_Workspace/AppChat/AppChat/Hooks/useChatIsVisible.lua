-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useChatIsVisible
-- Decompile time: 4.46 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Selectors = require(Parent.NavigationRodux).Selectors
local SharedFlags = require(Parent.SharedFlags)
local FFlagUseNavigationSelectors = SharedFlags.FFlagUseNavigationSelectors
local FFlagSignalsNavP3hMisc = SharedFlags.FFlagSignalsNavP3hMisc
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local GetLegacyNavigationStore = if not FFlagSignalsNavP3hMisc then
    nil
else
    require(Parent.NavigationRodux).GetLegacyNavigationStore
local isNavigationAvailable = if not FFlagSignalsNavP3hMisc then
    nil
else
    require(Parent.RobloxAppNavigation).isNavigationAvailable

return function()
    -- Line: 27
    -- upvalues: FFlagSignalsNavP3hMisc (val), GetLegacyNavigationStore (val), React (val), Signals (val)
    -- upvalues: isNavigationAvailable (val), AppPage (val), useSignalState (val), useSelector (val)
    -- upvalues: FFlagUseNavigationSelectors (val), Selectors (val)
    if not FFlagSignalsNavP3hMisc then
        return useSelector(function(a1)
            -- Line: 40
            -- upvalues: FFlagUseNavigationSelectors (upval), Selectors (upval), AppPage (upval)
            if not a1.Navigation then
                return true
            end

            if FFlagUseNavigationSelectors then
                return (Selectors.selectCurrentPageName(a1)) == AppPage.Chat
            end

            local history = a1.Navigation.history

            if not history then
                return false
            end

            local v1 = history[#history]
            local name = v1[#v1] and v1[#v1].name

            return name == AppPage.Chat
        end)
    end

    local u3 = GetLegacyNavigationStore(false)

    return useSignalState(
        (React.useMemo(
            function()
                -- Line: 30
                -- upvalues: Signals (upval), isNavigationAvailable (upval), u3 (val), AppPage (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 31
                    -- upvalues: isNavigationAvailable (upval), u3 (upval), AppPage (upval)
                    if not isNavigationAvailable() then
                        return true
                    end

                    return (u3.getCurrentPageName(a1)) == AppPage.Chat
                end)
            end,
            {}
        ))
    )
end