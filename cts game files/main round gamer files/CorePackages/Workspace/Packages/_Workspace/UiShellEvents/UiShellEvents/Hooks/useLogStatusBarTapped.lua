-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UiShellEvents.UiShellEvents.Hooks.useLogStatusBarTapped
-- Decompile time: 4.04 ms

local UiShellEvents = script:FindFirstAncestor("UiShellEvents")
local Parent = UiShellEvents.Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local getCurrentRouteState = require(Parent.Navigation).getCurrentRouteState
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local AppUserInputService = require(Parent.RoactServiceTags).AppUserInputService
local uiStatusBarTappedEvent = require(UiShellEvents.Analytics.uiStatusBarTappedEvent)

return function(a1)
    -- Line: 11
    -- upvalues: useRoactService (val), AppEventIngestService (val), AppUserInputService (val), useNavigation (val)
    -- upvalues: getCurrentRouteState (val), React (val), uiStatusBarTappedEvent (val)
    -- types: a1: string?
    local u3 = useRoactService(AppEventIngestService)
    local u6 = useRoactService(AppUserInputService)
    local v1 = getCurrentRouteState((useNavigation())) or {}
    local name = a1

    if not name then
        name = v1.name

        if not name then
            name = "Unknown"
        end
    end

    local v2 = {u3, u6, name}
    React.useEffect(
        function() -- Line: 19; upvalues: u6 (val), uiStatusBarTappedEvent (upval), u3 (val), name (val)
            local u5 = u6.StatusBarTapped:Connect(function()
                -- Line: 20
                -- upvalues: uiStatusBarTappedEvent (upval), u3 (upval), name (upval)
                uiStatusBarTappedEvent(
                    u3,
                    "StatusBar",
                    {page = name}
                )
            end)
            return function() -- Line: 26; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v2
    )
end