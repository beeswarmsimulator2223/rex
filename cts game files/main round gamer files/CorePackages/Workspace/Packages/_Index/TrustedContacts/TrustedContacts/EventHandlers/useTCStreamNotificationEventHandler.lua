-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.EventHandlers.useTCStreamNotificationEventHandler
-- Decompile time: 2.67 ms

local Parent = script:FindFirstAncestor("TrustedContacts").Parent
local React = require(Parent.React)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local Sources = require(Parent.SocialLuaAnalytics).Analytics.Enums.Sources
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function()
    -- Line: 22
    -- upvalues: useDispatch (val), useLocalization (val), React (val), AppPage (val), Sources (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- upvalues: SetCurrentToastMessage (val)
    local u1 = useDispatch()
    local u4 = useLocalization({somethingIsWrongToast = "Feature.Toast.NetworkingError.SomethingIsWrong"})

    return (React.useCallback(
        function(a1)
            -- Line: 30
            -- upvalues: AppPage (upval), Sources (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
            -- upvalues: u1 (val), NavigateDown (upval), SetCurrentToastMessage (upval), u4 (val)
            -- types: a1: table?
            local callback = a1 and a1.callback
            local clientEventsPayload = a1
                and a1.clientEventsPayload and a1.clientEventsPayload.sender_userid

            if not clientEventsPayload then
                u1(
                    SetCurrentToastMessage({isLocalized = true, toastMessage = u4.somethingIsWrongToast})
                )
                return
            end

            local v1 = {
                name = AppPage.TrustedContactsModal,
                props = {
                    userId = clientEventsPayload,
                    source = Sources.StreamNotification,
                    onRequestAccepted = callback,
                },
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1), true)
                return
            end

            u1(NavigateDown(v1, true))
        end,
        {u1, u4}
    ))
end