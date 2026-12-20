-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppStartup.AppStartup.Components.PlatformAccountRouter
-- Decompile time: 2.93 ms

local Parent = script:FindFirstAncestor("AppStartup").Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local AppPage = require(Parent.RobloxAppEnums).AppPage
local ThirdPartyUserService = game:GetService("ThirdPartyUserService")
local default = require(Parent.LoggingProtocol).default
local useProperty = require(Parent.GuiObjectUtils).useProperty
local isPlatformSingleSignOnSupported = (require(Parent.AppCommonLib)).isPlatformSingleSignOnSupported
local FFlagLuaAppSkipStartupRouteHop = require(Parent.SharedFlags).FFlagLuaAppSkipStartupRouteHop

if FFlagLuaAppSkipStartupRouteHop and isPlatformSingleSignOnSupported(ThirdPartyUserService) then
    return function(a1)
        -- Line: 25
        -- upvalues: useNavigation (val), useProperty (val), ThirdPartyUserService (val), React (val), default (val)
        -- upvalues: AppPage (val)
        -- types: a1: table
        local u2 = useNavigation()
        local u6 = useProperty(ThirdPartyUserService, "HasActiveUser")

        React.useEffect(
            function() -- Line: 29; upvalues: default (upval)
                default:logEventOnce("platform_account_router_page_did_mount")
            end,
            {}
        )

        local v1 = {u6, u2}
        React.useEffect(
            function() -- Line: 33; upvalues: u6 (val), default (upval), u2 (val), AppPage (upval)
                if u6 then
                    default:logEventOnce("platform_account_router_page_did_continue")
                    u2.replace(AppPage.SingleSignOnContainer)
                end
            end,
            v1
        )

        return nil
    end
end

if not FFlagLuaAppSkipStartupRouteHop
    and ThirdPartyUserService
    and ThirdPartyUserService.IsSingleSignOnSupported
    and ThirdPartyUserService:IsSingleSignOnSupported() then
    return function(a1)
        -- Line: 25
        -- upvalues: useNavigation (val), useProperty (val), ThirdPartyUserService (val), React (val), default (val)
        -- upvalues: AppPage (val)
        -- types: a1: table
        local u2 = useNavigation()
        local u6 = useProperty(ThirdPartyUserService, "HasActiveUser")

        React.useEffect(
            function() -- Line: 29; upvalues: default (upval)
                default:logEventOnce("platform_account_router_page_did_mount")
            end,
            {}
        )

        local v1 = {u6, u2}
        React.useEffect(
            function() -- Line: 33; upvalues: u6 (val), default (upval), u2 (val), AppPage (upval)
                if u6 then
                    default:logEventOnce("platform_account_router_page_did_continue")
                    u2.replace(AppPage.SingleSignOnContainer)
                end
            end,
            v1
        )

        return nil
    end
end

return function(a1)
    -- Line: 42
    -- upvalues: useNavigation (val), React (val), default (val), AppPage (val)
    -- types: a1: table
    local u2 = useNavigation()
    local v1 = {u2}

    React.useEffect(
        function() -- Line: 44; upvalues: default (upval), u2 (val), AppPage (upval)
            default:logEventOnce("platform_account_router_page_did_mount")
            default:logEventOnce("platform_account_router_page_did_continue")
            u2.replace(AppPage.Startup)
        end,
        v1
    )

    return nil
end