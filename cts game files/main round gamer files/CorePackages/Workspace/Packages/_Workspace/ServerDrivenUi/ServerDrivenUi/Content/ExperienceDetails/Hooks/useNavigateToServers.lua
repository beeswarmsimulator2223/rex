-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.ExperienceDetails.Hooks.useNavigateToServers
-- Decompile time: 5.09 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local UrlBuilder_2 = require(Parent.UrlBuilder)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local Navigation = require(Parent.Navigation)
local LinkingProtocol = require(Parent.LinkingProtocol)
local AppPage = RobloxAppEnums.AppPage
local UrlBuilder = UrlBuilder_2.UrlBuilder
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local useNavigation = Navigation.useNavigation
local default = LinkingProtocol.LinkingProtocol.default
local DeepLinkSource = LinkingProtocol.Enums.DeepLinkSource
local FFlagEnableBlackbirdPageCloseCallback = require(Parent.SharedFlags).FFlagEnableBlackbirdPageCloseCallback
local getSubscriptionPurchaseCloseCallback = (require(Parent.RobloxSubscriptionPurchaseApp)).Utils.getSubscriptionPurchaseCloseCallback

return function(a1)
    -- Line: 25
    -- upvalues: useAppPolicy (val), useNavigation (val), FFlagEnableBlackbirdPageCloseCallback (val), React (val)
    -- upvalues: getSubscriptionPurchaseCloseCallback (val), UrlBuilder (val), default (val), DeepLinkSource (val)
    -- upvalues: AppPage (val)
    -- types: a1: string
    local u3 = useAppPolicy(function(a1) -- Line: 26
        return a1.getWebViewSupport()
    end)
    local u5 = useNavigation()
    local u13 = nil

    if FFlagEnableBlackbirdPageCloseCallback then
        u13 = React.useMemo(
            function() -- Line: 33; upvalues: getSubscriptionPurchaseCloseCallback (upval)
                if getSubscriptionPurchaseCloseCallback then
                    return (getSubscriptionPurchaseCloseCallback())
                end

                return nil
            end,
            {}
        )
    end

    return (React.useCallback(
        function()
            -- Line: 38
            -- upvalues: UrlBuilder (upval), a1 (val), default (upval), DeepLinkSource (upval), u3 (val), u5 (val)
            -- upvalues: AppPage (upval), FFlagEnableBlackbirdPageCloseCallback (upval), u13 (ref)
            local u6 = UrlBuilder.game.info.servers({universeId = a1})
            pcall(function()
                -- Line: 43
                -- upvalues: default (upval), u6 (val), DeepLinkSource (upval), u3 (upval), u5 (upval), AppPage (upval)
                -- upvalues: FFlagEnableBlackbirdPageCloseCallback (upval), u13 (upval)
                (default:isURLRegistered(u6)):andThen(function(a1)
                    -- Line: 44
                    -- upvalues: default (upval), u6 (upval), DeepLinkSource (upval), u3 (upval), u5 (upval)
                    -- upvalues: AppPage (upval), FFlagEnableBlackbirdPageCloseCallback (upval), u13 (upval)
                    if a1 then
                        if not default:isInternalDlicEnabled() then
                            default:detectURL(u6)
                            return
                        end

                        local v1 = default:createInternalDlic(u6, DeepLinkSource.LuaInternal)
                        default:detectDeeplinkIntent(v1)

                        return
                    end

                    if u3 then
                        u5.navigate(
                            AppPage.GenericWebPage,
                            {
                                detail = u6,
                                extraProps = if not FFlagEnableBlackbirdPageCloseCallback then nil else {onClose = u13},
                            }
                        )
                    end
                end)
            end)
        end,
        {a1, u3, u5, default, u13}
    ))
end