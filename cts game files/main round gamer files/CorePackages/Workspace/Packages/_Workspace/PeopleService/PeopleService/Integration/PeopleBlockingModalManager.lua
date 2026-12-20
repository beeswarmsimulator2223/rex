-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService.Integration.PeopleBlockingModalManager
-- Decompile time: 6.78 ms

local Parent = script:FindFirstAncestor("PeopleService").Parent
local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Signals = require(Parent.Signals)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local onPersonBlockButtonActivated = require(script.Parent.Parent.onPersonBlockButtonActivated)
local PeopleAnalyticsManager = require(script.Parent.Parent.Analytics.PeopleAnalyticsManager)
local FocusNavigationService = require(script.Parent.Parent.FocusNavigationService)
local SettingsHubService = require(script.Parent.SettingsHubService)

return ((function()
    -- Line: 32
    -- upvalues: Players (val), Signals (val), FocusNavigationService (val), ContextActionService (val)
    -- upvalues: onPersonBlockButtonActivated (val), PeopleAnalyticsManager (val), useSignalState (val), React (val)
    -- upvalues: ReactFocusNavigation (val), SettingsHubService (val)
    local LocalPlayer = Players.LocalPlayer
    local u5, u6 = Signals.createSignal(false)
    local u10, u11 = Signals.createSignal(nil)
    local u12 = nil

    return {
        closeModal = function()
            -- Line: 44
            -- upvalues: FocusNavigationService (upval), u6 (val), u11 (val), ContextActionService (upval)
            FocusNavigationService.setBlockingModalRestoreMode(true)
            u6(false)
            u11(nil)
            ContextActionService:UnbindCoreAction("BlockingModalScreen")
        end,
        openModal = function(a1, a2, a3)
            -- Line: 51
            -- upvalues: FocusNavigationService (upval), onPersonBlockButtonActivated (upval)
            -- upvalues: PeopleAnalyticsManager (upval), LocalPlayer (val), u12 (ref), u6 (val), u11 (val)
            -- upvalues: ContextActionService (upval)
            FocusNavigationService.saveScrollPosition()

            local u14 = onPersonBlockButtonActivated(a1, PeopleAnalyticsManager, LocalPlayer.UserId, a2, u12, a3)

            function u14.modalProps.closeModal()
                -- Line: 63
                -- upvalues: u14 (val), FocusNavigationService (upval), u6 (upval), u11 (upval)
                -- upvalues: ContextActionService (upval)
                u14.resolvePromise()
                FocusNavigationService.setBlockingModalRestoreMode(true)
                u6(false)
                u11(nil)
                ContextActionService:UnbindCoreAction("BlockingModalScreen")
            end

            u11(u14.modalProps)
            u6(true)

            return u14.promise
        end,
        getModalManager = function(a1, a2)
            -- Line: 74
            -- upvalues: u12 (ref), useSignalState (upval), u5 (val), React (upval), ReactFocusNavigation (upval)
            -- upvalues: u10 (val), ContextActionService (upval), FocusNavigationService (upval), u6 (val), u11 (val)
            -- upvalues: SettingsHubService (upval)
            u12 = a2
            return function()
                -- Line: 78
                -- upvalues: useSignalState (upval), u5 (upval), React (upval), ReactFocusNavigation (upval)
                -- upvalues: u10 (upval), ContextActionService (upval), FocusNavigationService (upval), u6 (upval)
                -- upvalues: u11 (upval), SettingsHubService (upval), a1 (val)
                local u2 = useSignalState(u5)
                local u10_2 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
                local u15 = React.useRef(false)
                local v1 = {u2}
                local v2 = React.useMemo(
                    function() -- Line: 85; upvalues: u10 (upval)
                        return u10(false)
                    end,
                    v1
                )
                local v3 = {u2}

                React.useEffect(
                    function()
                        -- Line: 90
                        -- upvalues: u2 (val), ContextActionService (upval), FocusNavigationService (upval), u6 (upval)
                        -- upvalues: u11 (upval)
                        if not u2 then
                            ContextActionService:UnbindCoreAction("BlockingModalScreen")
                        else
                            local v1 = ContextActionService
                            local ButtonB = Enum.KeyCode.ButtonB
                            local Escape = Enum.KeyCode.Escape

                            v1:BindCoreAction(
                                "BlockingModalScreen",
                                function()
                                    -- Line: 92
                                    -- upvalues: FocusNavigationService (upval), u6 (upval), u11 (upval)
                                    -- upvalues: ContextActionService (upval)
                                    FocusNavigationService.setBlockingModalRestoreMode(true)
                                    u6(false)
                                    u11(nil)
                                    ContextActionService:UnbindCoreAction("BlockingModalScreen")
                                end,
                                false,
                                ButtonB,
                                Escape
                            )
                        end

                        return function() -- Line: 99; upvalues: ContextActionService (upval)
                            ContextActionService:UnbindCoreAction("BlockingModalScreen")
                        end
                    end,
                    v3
                )

                v3 = {u2, u10_2}
                React.useEffect(
                    function() -- Line: 108; upvalues: u15 (ref), u2 (val), SettingsHubService (upval), u10_2 (ref)
                        if u15.current and not u2 then
                            local v1 = SettingsHubService.pageRef()

                            if u10_2 and v1 then
                                u10_2:focusGuiObject(v1, true)
                            end
                        end

                        u15.current = u2
                    end,
                    v3
                )

                if u2 and v2 then
                    return (React.createElement(a1, v2))
                end

                return nil
            end
        end,
    }
end)())