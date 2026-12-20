-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiLinkAction
-- Decompile time: 9.92 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local AppPage = (require(Parent.RobloxAppEnums)).AppPage
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local DeepLinkSource = require(Parent.LinkingProtocol).Enums.DeepLinkSource
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiCounterName = SduiCoreSystem.SduiErrors.SduiCounterName
local openSduiWebLink = require(ServerDrivenUi.Actions.openSduiWebLink)
local FFlagSduiLinkActionSharedWebLink = (require(Parent.SharedFlags)).FFlagSduiLinkActionSharedWebLink

local function isWebViewSupported() -- Line: 25; upvalues: getAppFeaturePolicies (val)
    return getAppFeaturePolicies().getWebViewSupport()
end

return function(a1, a2, a3)
    -- Line: 29
    -- upvalues: SduiErrorType (val), SduiActionType (val), FFlagSduiLinkActionSharedWebLink (val)
    -- upvalues: openSduiWebLink (val), UrlBuilder (val), DeepLinkSource (val), getAppFeaturePolicies (val)
    -- upvalues: AppPage (val), SduiCounterName (val)
    local actionParams, u55

    if not a1 then
        actionParams = nil
    else
        actionParams = a1.actionParams

        if not actionParams then
            actionParams = nil
        end
    end

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.Link},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local url = actionParams.url
    local titleKey = actionParams.titleKey

    if typeof(url) ~= "string" then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "url",
                name = SduiActionType.Link,
                message = ("Invalid or missing url: %*"):format(url),
            },
            a3.appPage
        )
        return
    end

    if FFlagSduiLinkActionSharedWebLink then
        openSduiWebLink(a3, url, titleKey, actionParams.onWebviewClose)
        return
    end

    local success, err = pcall(function() -- Line: 62; upvalues: UrlBuilder (upval), url (val)
        return UrlBuilder.fromString(if string.find(url, "/") ~= 1 then url else url:gsub("/", "www:", 1))()
    end)

    if not success then
        u55 = url
        a3.dependencies.logger.reportError(
            SduiErrorType.FailedtoParseUrl,
            {
                name = url,
                message = if typeof(err) ~= "string" then "Unknown reason" else err,
            },
            a3.appPage
        )
    else
        u55 = err
    end

    local linkingProtocol = a3.dependencies.linkingProtocol
    local success_2, err_2 = pcall(function()
        -- Line: 77
        -- upvalues: linkingProtocol (val), u55 (ref), DeepLinkSource (upval), getAppFeaturePolicies (upval), a3 (val)
        -- upvalues: titleKey (val), actionParams (val), AppPage (upval), SduiCounterName (upval)
        (linkingProtocol:isURLRegistered(u55)):andThen(function(a1)
            -- Line: 78
            -- upvalues: linkingProtocol (upval), u55 (upval), DeepLinkSource (upval), getAppFeaturePolicies (upval)
            -- upvalues: a3 (upval), titleKey (upval), actionParams (upval), AppPage (upval), SduiCounterName (upval)
            local v1

            if a1 then
                if not linkingProtocol:isInternalDlicEnabled() then
                    linkingProtocol:detectURL(u55)
                    return
                end

                v1 = linkingProtocol:createInternalDlic(u55, DeepLinkSource.LuaInternal)
                linkingProtocol:detectDeeplinkIntent(v1)

                return
            end

            if not getAppFeaturePolicies().getWebViewSupport() then
                a3.dependencies.logger.reportCounter(
                    SduiCounterName.WebViewNotSupportedForLink,
                    {name = u55}
                )
                return
            end

            v1 = a3.dependencies.getNavigation()
            local v2 = {titleKey = titleKey}
            local onWebviewClose = actionParams.onWebviewClose

            if onWebviewClose then
                function v2.onClose() -- Line: 91; upvalues: onWebviewClose (val)
                    onWebviewClose()
                end
            end

            v1.navigate(
                AppPage.GenericWebPage,
                {detail = u55, extraProps = v2}
            )
        end)
    end)

    if not success_2 then
        a3.dependencies.logger.reportError(
            SduiErrorType.FailedToOpenLink,
            {
                name = url,
                message = if typeof(err_2) ~= "string" then "Unknown reason" else err_2,
            },
            a3.appPage
        )
    end
end