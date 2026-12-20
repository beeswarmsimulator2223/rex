-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.openSduiWebLink
-- Decompile time: 3.63 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local AppPage = (require(Parent.RobloxAppEnums)).AppPage
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local DeepLinkSource = require(Parent.LinkingProtocol).Enums.DeepLinkSource
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiCounterName = SduiCoreSystem.SduiErrors.SduiCounterName

local function isWebViewSupported() -- Line: 16; upvalues: getAppFeaturePolicies (val)
    return getAppFeaturePolicies().getWebViewSupport()
end

return function(a1, a2, a3, a4)
    -- Line: 22
    -- upvalues: UrlBuilder (val), SduiErrorType (val), DeepLinkSource (val), getAppFeaturePolicies (val), AppPage (val)
    -- upvalues: SduiCounterName (val)
    -- types: a2: string, a3: string?, a4: function?
    local u10
    local success, err = pcall(function() -- Line: 25; upvalues: UrlBuilder (upval), a2 (val)
        return UrlBuilder.fromString(if string.find(a2, "/") ~= 1 then a2 else a2:gsub("/", "www:", 1))()
    end)

    if not success then
        u10 = a2
        a1.dependencies.logger.reportError(
            SduiErrorType.FailedtoParseUrl,
            {
                name = a2,
                message = if typeof(err) ~= "string" then "Unknown reason" else err,
            },
            a1.appPage
        )
    else
        u10 = err
    end

    local linkingProtocol = a1.dependencies.linkingProtocol
    local success_2, err_2 = pcall(function()
        -- Line: 40
        -- upvalues: linkingProtocol (val), u10 (ref), DeepLinkSource (upval), getAppFeaturePolicies (upval), a1 (val)
        -- upvalues: a3 (val), a4 (val), AppPage (upval), SduiCounterName (upval)
        (linkingProtocol:isURLRegistered(u10)):andThen(function(a1_2)
            -- Line: 41
            -- upvalues: linkingProtocol (upval), u10 (upval), DeepLinkSource (upval), getAppFeaturePolicies (upval)
            -- upvalues: a1 (upval), a3 (upval), a4 (upval), AppPage (upval), SduiCounterName (upval)
            local v1

            if a1_2 then
                if not linkingProtocol:isInternalDlicEnabled() then
                    linkingProtocol:detectURL(u10)
                    return
                end

                v1 = linkingProtocol:createInternalDlic(u10, DeepLinkSource.LuaInternal)
                linkingProtocol:detectDeeplinkIntent(v1)

                return
            end

            if not getAppFeaturePolicies().getWebViewSupport() then
                a1.dependencies.logger.reportCounter(
                    SduiCounterName.WebViewNotSupportedForLink,
                    {name = u10}
                )
                return
            end

            v1 = a1.dependencies.getNavigation()
            local v2 = {titleKey = a3}

            if a4 then
                function v2.onClose() -- Line: 53; upvalues: a4 (upval)
                    a4()
                end
            end

            v1.navigate(
                AppPage.GenericWebPage,
                {detail = u10, extraProps = v2}
            )
        end)
    end)

    if not success_2 then
        a1.dependencies.logger.reportError(
            SduiErrorType.FailedToOpenLink,
            {
                name = a2,
                message = if typeof(err_2) ~= "string" then "Unknown reason" else err_2,
            },
            a1.appPage
        )
    end
end