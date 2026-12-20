-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredTiles.SponsoredTiles.openAdClickoutUrl
-- Decompile time: 2.38 ms

local Parent = script:FindFirstAncestor("SponsoredTiles").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local LinkingProtocol = require(Parent.LinkingProtocol)
local DeepLinkSource = LinkingProtocol.Enums.DeepLinkSource
local default = LinkingProtocol.LinkingProtocol.default

local function openWebView(a1, a2) -- Line: 21; upvalues: AppPage (val); types: a1: table, a2: string
    a1.navigate(
        AppPage.GenericWebPage,
        {detail = a2, extraProps = {showDomainAsTitle = true}}
    )
end

return function(a1, a2)
    -- Line: 30
    -- upvalues: default (val), DiscoveryEventErrorLogger (val), openWebView (val), DeepLinkSource (val)
    -- types: a1: table, a2: string
    (((default:isURLRegistered(a2)):catch(function(a1) -- Line: 32; upvalues: DiscoveryEventErrorLogger (upval)
        DiscoveryEventErrorLogger.reportError("AdClickout_IsUrlRegisteredFailed", (tostring(a1)))
        return false
    end)):andThen(function(a1_2)
        -- Line: 36
        -- upvalues: openWebView (upval), a1 (val), a2 (val), default (upval), DeepLinkSource (upval)
        -- upvalues: DiscoveryEventErrorLogger (upval)
        if not a1_2 then
            openWebView(a1, a2)
            return
        end

        if default:isInternalDlicEnabled() then
            local v1 = default:createInternalDlic(a2, DeepLinkSource.LuaInternal)

            if v1 ~= nil and v1 ~= "" then
                default:detectDeeplinkIntent(v1)
                return
            end

            DiscoveryEventErrorLogger.reportError("AdClickout_CreateInternalDlicFailed", a2)
        end

        default:detectURL(a2)
    end)):catch(function(a1) -- Line: 53; upvalues: DiscoveryEventErrorLogger (upval)
        DiscoveryEventErrorLogger.reportError("AdClickout_DeeplinkFailed", (tostring(a1)))
    end)
end