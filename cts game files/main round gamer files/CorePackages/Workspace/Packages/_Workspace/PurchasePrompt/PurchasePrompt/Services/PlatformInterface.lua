-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Services.PlatformInterface
-- Decompile time: 14.30 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local ContentProvider = game:GetService("ContentProvider")
local GuiService = game:GetService("GuiService")
local Base64 = require(PurchasePrompt.Utils.Base64)
local PurchaseFlow = require(PurchasePrompt.Enums.PurchaseFlow)
local Constants = require(PurchasePrompt.Misc.Constants)
local MarketplaceService = game:GetService("MarketplaceService")
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local u43 = nil

pcall(function() -- Line: 15; upvalues: u43 (ref)
    u43 = game:GetService("PlatformService")
end)

local SharedFlags = require(Parent.SharedFlags)
local GetFStringVNGWebshopUrl = SharedFlags.GetFStringVNGWebshopUrl

local function isInExperienceBuyRobuxRoutingEnabled() -- Line: 21; upvalues: SharedFlags (val)
    return SharedFlags.FFlagEnableBuyRobuxNewRouting
        and SharedFlags.FFlagEnableBuyRobuxNewRoutingInExperience
end

local UrlBuilder = require(Parent.PurchasePromptDeps).UrlBuilder.UrlBuilder
local u64 = string.gsub(ContentProvider.BaseUrl:lower(), "/m.", "/www.")
local v1 = {}

local function addContextToUrl(a1, a2) -- Line: 36; types: a1: string
    local v1 = a1

    for i, j in a2 do
        if j then
            v1 = if not v1:find("?") then
                v1 .. ("?%s=%s"):format(i, j)
            else
                v1 .. ("&%s=%s"):format(i, j)
        end
    end

    return v1
end

function v1.new()
    -- Line: 49
    -- upvalues: PurchaseFlow (val), GuiService (val), u64 (val), SharedFlags (val), Parent (val), addContextToUrl (val)
    -- upvalues: Base64 (val), UrlBuilder (val), HttpService (val), Constants (val), BrowserService (val)
    -- upvalues: MarketplaceService (val), u43 (ref), GetFStringVNGWebshopUrl (val)
    local v1 = {}
    local v2 = {
        __tostring = function() -- Line: 53
            return "Service(PlatformInterface)"
        end,
    }

    setmetatable(v1, v2)

    function v1.startRobuxUpsellWebByFlow(a1, a2)
        -- Line: 58
        -- upvalues: PurchaseFlow (upval), GuiService (upval), u64 (upval), SharedFlags (upval), Parent (upval)
        -- types: a2: string
        if a1 ~= PurchaseFlow.RobuxUpsellV2 and a1 ~= PurchaseFlow.LargeRobuxUpsell then
            local FFlagEnableBuyRobuxNewRouting = SharedFlags.FFlagEnableBuyRobuxNewRouting
                and SharedFlags.FFlagEnableBuyRobuxNewRoutingInExperience

            if FFlagEnableBuyRobuxNewRouting then
                (require(Parent.BuyRobuxInExperience)).openBuyRobux(
                    {productId = a2},
                    function(a1) -- Line: 65; upvalues: GuiService (upval); types: a1: string
                        GuiService:OpenBrowserWindow(a1)
                    end,
                    "PurchasePrompt.startRobuxUpsellWebByFlow"
                )
                return
            end

            GuiService:OpenBrowserWindow((("%sUpgrades/Robux.aspx?product_id=%s"):format(u64, a2)))

            return
        end

        GuiService:OpenBrowserWindow((("%supgrades/paymentmethods?ap=%s"):format(u64, a2)))
    end

    function v1.startRobuxUpsellWebByFlowWithContext(a1, a2, a3)
        -- Line: 73
        -- upvalues: PurchaseFlow (upval), SharedFlags (upval), Parent (upval), GuiService (upval), u64 (upval)
        -- upvalues: addContextToUrl (upval)
        -- types: a1: table, a3: string
        local v1 = true

        if a2 ~= PurchaseFlow.RobuxUpsellV2 then
            v1 = a2 == PurchaseFlow.LargeRobuxUpsell
        end

        local FFlagEnableBuyRobuxNewRouting = SharedFlags.FFlagEnableBuyRobuxNewRouting
            and SharedFlags.FFlagEnableBuyRobuxNewRoutingInExperience

        if FFlagEnableBuyRobuxNewRouting and not v1 then
            (require(Parent.BuyRobuxInExperience)).openBuyRobux(
                {productId = a3, analyticId = a1.analyticId},
                function(a1) -- Line: 81; upvalues: GuiService (upval); types: a1: string
                    GuiService:OpenBrowserWindow(a1)
                end,
                "PurchasePrompt.startRobuxUpsellWebByFlowWithContext"
            )
            return
        end

        local v2 = if not v1 then
            ("%sUpgrades/Robux.aspx?product_id=%s"):format(u64, a3)
        else
            ("%supgrades/paymentmethods?ap=%s"):format(u64, a3)
        v2 = addContextToUrl(v2, a1)

        GuiService:OpenBrowserWindow(v2)
    end

    function v1.openSecuritySettings(a1)
        -- Line: 95
        -- upvalues: Base64 (upval), u64 (upval), GuiService (upval)
        -- types: a1: string?
        local v1

        if not a1 then
            v1 = ("%smy/account#!/security"):format(u64)
            GuiService:OpenBrowserWindow(v1)

            return
        end

        v1 = Base64.Encode(a1)
        local v2 = ("%smy/account?challenge=%s#!/security"):format(u64, v1)

        GuiService:OpenBrowserWindow(v2)
    end

    function v1.openTermsOfUse() -- Line: 109; upvalues: UrlBuilder (upval), GuiService (upval)
        local v1 = UrlBuilder.static.about.terms()
        GuiService:OpenBrowserWindow(v1)
    end

    function v1.openTermsOfUseDMCCA()
        -- Line: 115
        -- upvalues: HttpService (upval), Constants (upval), BrowserService (upval)
        local v1 = HttpService:JSONEncode({command = "open", url = Constants.TermsOfUse.DMCCAUrl})
        BrowserService:SendCommand(v1)
    end

    function v1.openRobuxStore()
        -- Line: 123
        -- upvalues: SharedFlags (upval), Parent (upval), GuiService (upval), u64 (upval)
        local FFlagEnableBuyRobuxNewRouting = SharedFlags.FFlagEnableBuyRobuxNewRouting
            and SharedFlags.FFlagEnableBuyRobuxNewRoutingInExperience

        if FFlagEnableBuyRobuxNewRouting then
            (require(Parent.BuyRobuxInExperience)).openBuyRobux(
                {},
                function(a1) -- Line: 126; upvalues: GuiService (upval); types: a1: string
                    GuiService:OpenBrowserWindow(a1)
                end,
                "PurchasePrompt.openRobuxStore"
            )
            return
        end

        GuiService:OpenBrowserWindow((("%sUpgrades/Robux.aspx"):format(u64)))
    end

    function v1.openRobuxStoreWithContext(a1, a2)
        -- Line: 134
        -- upvalues: SharedFlags (upval), Parent (upval), GuiService (upval), u64 (upval), addContextToUrl (upval)
        -- types: a1: table, a2: string?
        local FFlagEnableBuyRobuxNewRouting = SharedFlags.FFlagEnableBuyRobuxNewRouting
            and SharedFlags.FFlagEnableBuyRobuxNewRoutingInExperience

        if FFlagEnableBuyRobuxNewRouting then
            (require(Parent.BuyRobuxInExperience)).openBuyRobux(
                {productId = a2, analyticId = a1.analyticId},
                function(a1) -- Line: 140; upvalues: GuiService (upval); types: a1: string
                    GuiService:OpenBrowserWindow(a1)
                end,
                "PurchasePrompt.openRobuxStoreWithContext"
            )
            return
        end

        local v1 = ("%sUpgrades/Robux.aspx"):format(u64)

        if a2 then
            v1 = v1 .. ("?product_id=%s"):format(a2)
        end

        v1 = addContextToUrl(v1, a1)
        GuiService:OpenBrowserWindow(v1)
    end

    function v1.openPaymentsPageWithContext(a1, a2)
        -- Line: 154
        -- upvalues: u64 (upval), addContextToUrl (upval), GuiService (upval)
        -- types: a1: table, a2: string
        local v1 = ("%supgrades/paymentmethods?ap=%s"):format(u64, a2)
        v1 = addContextToUrl(v1, a1)

        GuiService:OpenBrowserWindow(v1)
    end

    function v1.promptNativePurchaseWithLocalPlayer(a1) -- Line: 160; upvalues: MarketplaceService (upval)
        return MarketplaceService:PromptNativePurchaseWithLocalPlayer(a1)
    end

    function v1.promptNativePurchase(a1, a2) -- Line: 164; upvalues: MarketplaceService (upval)
        return MarketplaceService:PromptNativePurchase(a1, a2)
    end

    function v1.beginPlatformStorePurchase(a1) -- Line: 168; upvalues: u43 (upval)
        return u43:BeginPlatformStorePurchase(a1)
    end

    function v1.openVngStore(a1)
        -- Line: 172
        -- upvalues: GetFStringVNGWebshopUrl (upval), GuiService (upval)
        -- types: a1: string
        if not a1 or a1 == "" then
            a1 = GetFStringVNGWebshopUrl()
        end

        GuiService:OpenBrowserWindow(a1)
    end

    return v1
end

return v1