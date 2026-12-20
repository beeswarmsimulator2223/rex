-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.EventReceivers.PreAuthDeepLinkMap
-- Decompile time: 2.93 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local GetFFlagEnableUnifiedWebViews = require(Parent.SharedFlags).GetFFlagEnableUnifiedWebViews
local HttpService = game:GetService("HttpService")
local BrowserService = game:GetService("BrowserService")
local WebViewService = if not GetFFlagEnableUnifiedWebViews() then nil else game:GetService("WebViewService")
local NavigateSideways = require(Parent.NavigationRodux).Thunks.NavigateSideways
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local HandleAuthTicket = require(AuthCommon.Thunks.HandleAuthTicket)
local LaunchContext = require(Parent.AppStartup).Enums.LaunchContext
local AppPage = require(Parent.RobloxAppEnums).AppPage
local v1 = game:DefineFastFlag("EnableJoinV2PreAuthDeepLink", false)
local v2 = game:DefineFastFlag("EnableAccountRecoveryPreAuthDeepLink2", true)
local u76 = game:DefineFastInt("WaitAfterCloseChallengeWebViewSeconds", 500)
local v3 = {
    {
        regexPattern = "roblox.*//testing/preauth.*",
        preauthOnly = false,
        handler = function(a1, a2) -- Line: 62
            print("preauth deeplink example called with query params:")

            for k, v in pairs(a1) do
                print(k, "=", v)
            end

            print("context:")

            for k2, i in pairs(a2) do
                print(k2, "=", i)
            end

            return true
        end,
    },
}

if v1 then
    table.insert(
        v3,
        {
            regexPattern = "roblox.*://join_v2/join.*",
            preauthOnly = false,
            handler = function(a1, a2) -- Line: 82; upvalues: LaunchContext (val), HandleAuthTicket (val)
                return HandleAuthTicket(
                    a2.networking,
                    a1.ticket,
                    a1.placelauncherurl,
                    function() -- Line: 83; upvalues: a2 (val), LaunchContext (upval)
                        return a2.dispatch(a2.launchApp(a2.networking, a2.omniRecommendationsRequest, a2.analytics, a2.appPolicy, LaunchContext.Login))
                    end,
                    function() -- Line: 95; upvalues: a2 (val)
                        return a2.dispatch(a2.resetAppState())
                    end
                )
            end,
        }
    )
end

if v2 then
    table.insert(
        v3,
        {
            regexPattern = "roblox.*://navigation/account_recovery.*",
            preauthOnly = false,
            handler = function(a1, a2)
                -- Line: 114
                -- upvalues: GetFFlagEnableUnifiedWebViews (val), WebViewService (val), BrowserService (val), u76 (val)
                -- upvalues: AppPage (val), HttpService (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
                -- upvalues: NavigateSideways (val)
                local origin = a1.origin
                local v1 = {}

                if origin == "login2SV" then
                    v1 = {
                        continuingRecovery = false,
                        recover2sv = true,
                        recoverPassword = false,
                        identifier = a1.username,
                    }
                elseif origin == "passwordReset2SV" then
                    v1 = {
                        continuingRecovery = true,
                        recover2sv = true,
                        recoverPassword = true,
                        recoverySessionID = a1.recoverysessionid,
                        identifier = a1.username,
                    }
                end

                if not GetFFlagEnableUnifiedWebViews() then
                    BrowserService:CloseBrowserWindow()
                else
                    WebViewService:CloseWindow()
                end

                if origin == "login2SV" then
                    task.wait(u76 / 1000)
                end

                local v2 = {
                    name = AppPage.AccountRecovery,
                    detail = HttpService:GenerateGUID(false):lower(),
                    extraProps = v1,
                }

                if FFlagSignalsNavP3Dispatch then
                    return NavigationCommands.sideways(NavigationCommands.fromLegacyPage(v2))
                end

                return a2.dispatch(NavigateSideways(v2))
            end,
        }
    )
end

return v3