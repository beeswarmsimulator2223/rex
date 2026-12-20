-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Hooks.useIsStickyShortcutBarEnabled
-- Decompile time: 3.85 ms

local UserInputService = game:GetService("UserInputService")
local AppShortcutBar = script:FindFirstAncestor("AppShortcutBar")
local Parent = AppShortcutBar.Parent
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Responsive = require(Parent.Responsive)
local RoactUtils = require(Parent.RoactUtils)
local useProperty = require(Parent.GuiObjectUtils).useProperty
local useSignalState = require(Parent.SignalsReact).useSignalState
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local LoginStatus = RobloxAppEnums.LoginStatus
local AppPage = RobloxAppEnums.AppPage
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useIsTvRemoteDevice = RoactUtils.Hooks.useIsTvRemoteDevice
local useIsRealGamepadConnected = RoactUtils.Hooks.useIsRealGamepadConnected
local SharedFlags = require(Parent.SharedFlags)
local FFlagUseSignalsForAuthenticationStatus = SharedFlags.FFlagUseSignalsForAuthenticationStatus
local FFlagLuaSupportMicroGamepadPreferredInput = SharedFlags.FFlagLuaSupportMicroGamepadPreferredInput
local FFlagStickyShortcutBarTvRemoteWithGamepad = require(AppShortcutBar.Flags).FFlagStickyShortcutBarTvRemoteWithGamepad
local FFlagUnifyShortcutBarQA = SharedFlags.FFlagUnifyShortcutBarQA
local FFlagLuaAppSduiFullTakeoverEnabled = SharedFlags.FFlagLuaAppSduiFullTakeoverEnabled
local GetAuthenticationStatusStore = if not FFlagUseSignalsForAuthenticationStatus then
    nil
else
    require(Parent.AuthenticationStatus).GetAuthenticationStatusStore

local function selectUserLoggedIn(a1) -- Line: 29; upvalues: LoginStatus (val)
    return a1.AuthenticationStatus
        and a1.AuthenticationStatus.status == LoginStatus.LOGGED_IN
end

return function(a1)
    -- Line: 33
    -- upvalues: ReactFocusNavigation (val), Responsive (val), FFlagUnifyShortcutBarQA (val), useProperty (val)
    -- upvalues: UserInputService (val), FFlagStickyShortcutBarTvRemoteWithGamepad (val), useIsTvRemoteDevice (val)
    -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (val), useIsRealGamepadConnected (val)
    -- upvalues: FFlagUseSignalsForAuthenticationStatus (val), useSignalState (val), GetAuthenticationStatusStore (val)
    -- upvalues: LoginStatus (val), useSelector (val), selectUserLoggedIn (val), AppPage (val)
    -- upvalues: FFlagLuaAppSduiFullTakeoverEnabled (val)
    -- types: a1: string?
    local v1, v2
    local v3 = ReactFocusNavigation.useFocusedGuiObject() ~= nil
    local v4 = Responsive.usePreferredInput() == Responsive.Input.Directional
    local v5 = Responsive.useOrientation() == Responsive.Keys.Portrait

    if FFlagUnifyShortcutBarQA then
        v1 = useProperty(UserInputService, "TouchEnabled")
        v5 = v5 and v1
    end

    v1 = if FFlagStickyShortcutBarTvRemoteWithGamepad or not FFlagLuaSupportMicroGamepadPreferredInput then
        useIsTvRemoteDevice()
    else
        (useProperty(UserInputService, "PreferredInput")) == Enum.PreferredInput.MicroGamepad
    local v6 = if not FFlagStickyShortcutBarTvRemoteWithGamepad then false else useIsRealGamepadConnected()
    local v7 = if not FFlagUseSignalsForAuthenticationStatus then
        useSelector(selectUserLoggedIn)
    else
        (useSignalState(GetAuthenticationStatusStore(false).getStatus)) == LoginStatus.LOGGED_IN

    if v3 then
        v2 = v7

        if v2 then
            v2 = false

            if a1 ~= AppPage.AdjustScreen then
                v2 = not (FFlagLuaAppSduiFullTakeoverEnabled and a1 == AppPage.SduiFullTakeover)
                    and not v5 and (not v1 or v6)
            end
        end
    else
        v2 = v4

        if v2 then
            v2 = v7

            if v2 then
                v2 = false

                if a1 ~= AppPage.AdjustScreen then
                    v2 = not (FFlagLuaAppSduiFullTakeoverEnabled and a1 == AppPage.SduiFullTakeover)
                        and not v5 and (not v1 or v6)
                end
            end
        end
    end

    return v2
end