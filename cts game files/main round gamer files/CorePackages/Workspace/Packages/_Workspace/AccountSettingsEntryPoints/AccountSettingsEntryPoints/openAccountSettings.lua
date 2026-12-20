-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountSettingsEntryPoints.AccountSettingsEntryPoints.openAccountSettings
-- Decompile time: 11.34 ms

local Parent = script.Parent
local Parent_2 = Parent.Parent
local ArgCheck = require(Parent_2.ArgCheck)
local AppCommonLib = require(Parent_2.AppCommonLib)
local isTenFootInterface = AppCommonLib.isTenFootInterface
local IsVRAppBuild = AppCommonLib.IsVRAppBuild
local GetFFlagAccountSettingsEntryPointsXRLeaveConfirmation = require(Parent_2.SharedFlags).GetFFlagAccountSettingsEntryPointsXRLeaveConfirmation
local FFlagAccountSettingsEntryPointsOpenedCounter = require(Parent.Flags.FFlagAccountSettingsEntryPointsOpenedCounter)
local AccountSettingsPage = require(Parent.AccountSettingsPage)
local LeaveRobloxConfirmation = require(Parent.LeaveRobloxConfirmation)
local WebViewWindow = require(Parent.WebViewWindow)
local logOpened = require(Parent.logOpened)

local function supportsWebViews() -- Line: 64; upvalues: Parent_2 (val)
    return require(Parent_2.UniversalAppPolicy).getAppFeaturePolicies().getWebViewSupport()
end

local function isInApp() -- Line: 70
    return game.GameId == 0
end

local function getPresentation(a1)
    -- Line: 74
    -- upvalues: isTenFootInterface (val), IsVRAppBuild (val), supportsWebViews (val)
    -- types: a1: table?
    local internal = a1 and a1.internal

    if internal and internal.presentation then
        return internal.presentation
    end

    if (a1 and a1.isConsole or isTenFootInterface)() then
        return "QrCode"
    end

    if (a1 and a1.isXR or IsVRAppBuild)() then
        return "ExternalBrowser"
    end

    if (a1 and a1.supportsWebViews or supportsWebViews)() then
        return "Webview"
    end

    return "QrCode"
end

local function openExternalUrl(a1) -- Line: 94; upvalues: Parent_2 (val); types: a1: string
    local default = require(Parent_2.LinkingProtocol).LinkingProtocol.default
    ;(default:openURL(a1)):andThen(function(a1_2) -- Line: 96; upvalues: default (val), a1 (val)
        if a1_2 == false then
            default:openURL(a1)
        end
    end)
end

return function(a1, a2, a3)
    -- Line: 103
    -- upvalues: ArgCheck (val), getPresentation (val), FFlagAccountSettingsEntryPointsOpenedCounter (val)
    -- upvalues: logOpened (val), Parent (val), openExternalUrl (val)
    -- upvalues: GetFFlagAccountSettingsEntryPointsXRLeaveConfirmation (val), AccountSettingsPage (val)
    -- upvalues: LeaveRobloxConfirmation (val), WebViewWindow (val), isInApp (val)
    -- types: a2: table, a3: table?
    local openExternalUrl_2, v1
    ArgCheck.isType(a2, "table", "openAccountSettings options")

    ArgCheck.isNonEmptyString(
        (if type(a2) ~= "table" then {} else a2).surfaceKey,
        "options.surfaceKey"
    )

    local onClosed = v1.onClosed
    local v2 = getPresentation(a3)

    if FFlagAccountSettingsEntryPointsOpenedCounter then
        (a3 and a3.logOpened or logOpened)(a1, v1.surfaceKey, v2)
    end

    if v2 == "QrCode" then
        (a3 and a3.showQrCode or require(Parent.QrCodePresenter).show)(a1, onClosed)
        return
    end

    if v2 ~= "ExternalBrowser" then
        local webViewWindow = a3 and a3.webViewWindow or WebViewWindow.getDefault()
        webViewWindow.open(
            AccountSettingsPage.getUrl(a1),
            AccountSettingsPage.getTitle(a1),
            {
                windowType = if not (a3 and a3.isInApp or isInApp)() then "Dialog" else "Fullscreen",
                onClosed = onClosed,
            }
        )

        return
    end

    if not a3 then
        openExternalUrl_2 = openExternalUrl
    else
        openExternalUrl_2 = a3.openExternalUrl

        if not openExternalUrl_2 then
            openExternalUrl_2 = openExternalUrl
        end
    end

    local function close() -- Line: 121; upvalues: onClosed (val)
        if onClosed then
            onClosed()
        end
    end

    if (a3 and a3.isLeaveConfirmationEnabled or GetFFlagAccountSettingsEntryPointsXRLeaveConfirmation)() then
        (a3 and a3.confirmLeave or LeaveRobloxConfirmation.confirm)(
            function()
                -- Line: 135
                -- upvalues: openExternalUrl_2 (val), AccountSettingsPage (upval), a1 (val), onClosed (val)
                openExternalUrl_2(AccountSettingsPage.getUrl(a1))

                if onClosed then
                    onClosed()
                end
            end,
            close
        )
        return
    end

    openExternalUrl_2(AccountSettingsPage.getUrl(a1))

    if onClosed then
        onClosed()
    end
end