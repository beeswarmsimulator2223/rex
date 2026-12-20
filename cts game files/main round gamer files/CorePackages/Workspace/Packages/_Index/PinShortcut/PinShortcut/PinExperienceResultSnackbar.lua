-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PinShortcut.PinShortcut.PinExperienceResultSnackbar
-- Decompile time: 5.19 ms

local Parent = script:FindFirstAncestor("PinShortcut").Parent
local AppBlox = require(Parent.AppBlox)
local CentralOverlay = require(Parent.CentralOverlay)
local Localization = require(Parent.Localization)
local LoggingProtocol = require(Parent.LoggingProtocol)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SharedFlags = require(Parent.SharedFlags)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local Enums = Foundation.Enums
local getAppFeaturePolicies = UniversalAppPolicy.getAppFeaturePolicies
local SnackbarWrapper = AppBlox.SnackbarWrapper
local TelemetryCounters = require(script.Parent.TelemetryCounters)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = Localization.Hooks.useLocalization
local FFlagAddPinExperienceTargetDestinationGUACPolicy = SharedFlags.FFlagAddPinExperienceTargetDestinationGUACPolicy
local FFlagPinShortcutSnackbarTelemetryEnabled = require(script.Parent.Flags.FFlagPinShortcutSnackbarTelemetryEnabled)

return React.memo(function(a1)
    -- Line: 35
    -- upvalues: useDispatch (val), React (val), CloseCentralOverlay (val), useLocalization (val)
    -- upvalues: FFlagAddPinExperienceTargetDestinationGUACPolicy (val), getAppFeaturePolicies (val), Enums (val)
    -- upvalues: FFlagPinShortcutSnackbarTelemetryEnabled (val), LoggingProtocol (val), TelemetryCounters (val)
    -- upvalues: SnackbarWrapper (val)
    -- types: a1: table
    local successDesktop
    local u2 = useDispatch()
    local v1 = {u2}
    local u8 = React.useCallback(
        function() -- Line: 38; upvalues: u2 (val), CloseCentralOverlay (upval)
            u2(CloseCentralOverlay())
        end,
        v1
    )
    local u12 = a1.status == Enum.PinExperienceStatus.Success
    local u17 = a1.status == Enum.PinExperienceStatus.AlreadyExists
    local experienceName = a1.experienceName
    local v2 = {
        successDesktop = {
            "InstantApps.Shortcuts.Label.SuccessAddingExperienceToDesktop",
            experience_name = experienceName,
        },
        successHomeScreen = {
            "InstantApps.Shortcuts.Label.SuccessAddingExperienceToHomeScreen",
            experience_name = experienceName,
        },
        alreadyExists = {"InstantApps.Shortcuts.Label.ShortcutAlreadyExists", experience_name = experienceName},
        failedDesktop = {
            "InstantApps.Shortcuts.Label.FailedToAddExperienceToDesktop",
            experience_name = experienceName,
        },
        failedHomeScreen = {
            "InstantApps.Shortcuts.Label.FailedToAddExperienceToHomeScreen",
            experience_name = experienceName,
        },
        viewShortcut = {"InstantApps.Shortcuts.Label.ViewShortcut"},
    }
    local v3 = {"InstantApps.Shortcuts.Label.TryAgain"}
    v2.tryAgain = v3
    local v4 = useLocalization(v2)
    local v5 = if not FFlagAddPinExperienceTargetDestinationGUACPolicy then
        "HomeScreen"
    else
        getAppFeaturePolicies().getPinExperienceTargetDestination()

    if u12 then
        successDesktop = if v5 ~= "Desktop" then v4.successHomeScreen else v4.successDesktop
        v3 = {name = Enums.IconName.CircleCheck, variant = Enums.IconVariant.Filled}
    elseif not u17 then
        successDesktop = if v5 ~= "Desktop" then v4.failedHomeScreen else v4.failedDesktop
        v3 = {name = Enums.IconName.TriangleExclamation}
    else
        successDesktop = v4.alreadyExists
        v3 = {name = Enums.IconName.CircleI}
    end

    if FFlagPinShortcutSnackbarTelemetryEnabled then
        React.useEffect(
            function() -- Line: 88; upvalues: u12 (val), u17 (val), LoggingProtocol (upval), TelemetryCounters (upval)
                LoggingProtocol.default:logRobloxTelemetryCounter(
                    TelemetryCounters.SnackbarShown,
                    1,
                    {
                        action = if not u12 then if not u17 then "Failure" else "AlreadyExists" else "Success",
                    }
                )
            end,
            {}
        )
    end

    local viewShortcut = nil
    local v6 = nil

    if not u12 then
        if not u12 and not u17 and a1.onRetry then
            viewShortcut = v4.tryAgain

            function v6()
                -- Line: 112
                -- upvalues: FFlagPinShortcutSnackbarTelemetryEnabled (upval), LoggingProtocol (upval)
                -- upvalues: TelemetryCounters (upval), u8 (val), a1 (val)
                if FFlagPinShortcutSnackbarTelemetryEnabled then
                    LoggingProtocol.default:logRobloxTelemetryCounter(
                        TelemetryCounters.SnackbarButtonPressed,
                        1,
                        {action = "TryAgain"}
                    )
                end

                u8()
                a1.onRetry()
            end
        end
    elseif a1.onViewShortcut then
        viewShortcut = v4.viewShortcut

        function v6()
            -- Line: 99
            -- upvalues: FFlagPinShortcutSnackbarTelemetryEnabled (upval), LoggingProtocol (upval)
            -- upvalues: TelemetryCounters (upval), u8 (val), a1 (val)
            if FFlagPinShortcutSnackbarTelemetryEnabled then
                LoggingProtocol.default:logRobloxTelemetryCounter(
                    TelemetryCounters.SnackbarButtonPressed,
                    1,
                    {action = "ViewShortcut"}
                )
            end

            u8()
            a1.onViewShortcut()
        end
    elseif not u12 and not u17 and a1.onRetry then
        viewShortcut = v4.tryAgain

        function v6()
            -- Line: 112
            -- upvalues: FFlagPinShortcutSnackbarTelemetryEnabled (upval), LoggingProtocol (upval)
            -- upvalues: TelemetryCounters (upval), u8 (val), a1 (val)
            if FFlagPinShortcutSnackbarTelemetryEnabled then
                LoggingProtocol.default:logRobloxTelemetryCounter(
                    TelemetryCounters.SnackbarButtonPressed,
                    1,
                    {action = "TryAgain"}
                )
            end

            u8()
            a1.onRetry()
        end
    end

    local v7 = u12 or u17

    return React.createElement(
        SnackbarWrapper,
        {
            titleText = successDesktop,
            icon = v3,
            buttonText = viewShortcut,
            onButtonActivated = v6,
            closeSnackbar = u8,
            autoDismissDelaySeconds = if not v7 then nil else 5,
            hideCloseAffordance = not not v7,
        }
    )
end)