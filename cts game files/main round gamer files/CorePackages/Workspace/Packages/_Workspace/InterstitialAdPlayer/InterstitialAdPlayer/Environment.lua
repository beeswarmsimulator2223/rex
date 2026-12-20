-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.Environment
-- Decompile time: 28.15 ms

local u118
local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local VideoPlayer = require(Parent.VideoPlayer)
local Foundation = require(Parent.Foundation)
local Http = require(Parent.Http)

require(Parent.React)

local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local AbuseReport = require(InterstitialAdPlayer.AbuseReport)
local FFlagLuaAppInterstitialAdEndCard = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCard)
local FFlagLuaAppInterstitialAdPlayerEvents = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerEvents)
local InterstitialAdPlayerTelemetry = require(InterstitialAdPlayer.InterstitialAdPlayerTelemetry)
local MeasurementTelemetry = require(InterstitialAdPlayer.MeasurementTelemetry)
local PlusUpsell = require(InterstitialAdPlayer.PlusUpsell)

require(InterstitialAdPlayer.types)

local u44 = {}
local u50 = game:DefineFastString("LuaAppInterstitialAdLearnMoreUrl", "")
local FFlagLuaAppInterstitialAdEndCardImage = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCardImage)
local FFlagLuaAppInterstitialAdPlayerR1 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR1)
local FFlagLuaAppInterstitialAdPlusUpsell = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsell)
local FFlagLuaAppInterstitialAdPlusUpsellSheet = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsellSheet)
local u70 = Http.Url.APIS_URL .. "abuse-reporting/v1/abuse-report"
local u71 = {
    eventName = "InterstitialAdReportSentCounter",
    description = "\t\tCounts the interstitial ad's abuse reports the user submitted, so InterstitialAdReportFailedCounter gives a rate.\n\t",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 11, 17},
}
local u78 = {
    eventName = "InterstitialAdReportFailedCounter",
    description = "\t\tCounts the interstitial ad's abuse reports that could not be filed.\n\t\tCustom field \"stage\" is where it failed: user (not signed in), encode or http.\n\t",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 11, 19},
}
local u92 = if not FFlagLuaAppInterstitialAdEndCardImage then
    nil
else
    {
        eventName = "InterstitialAdEndCardImageCounter",
        description = "\t\t\tCounts the interstitial ad's end card images, the advertiser's own: shown, then how they loaded.\n\t\t\tCustom field \"outcome\": shown (the end card shows one), loaded, or failed (it failed or timed out, and the\n\t\t\tend card dims the last frame). shown less loaded and failed is the users who left before it settled.\n\t\t",
        backends = {"RobloxTelemetryCounter"},
        lastUpdated = {26, 12, 7},
    }
local u93 = {
    eventName = "InterstitialAdPlusUpsellCounter",
    description = "\t\tCounts what the interstitial ad's Plus upsell did, so each place it is offered gets its own rates.\n\t\tCustom field \"action\": shown (the chip, once per ad), tapped or subscribed.\n\t\tCustom field \"source\": where it was offered: chip, menu (the player's) or end_card (the end card's menu).\n\t",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 12, 4},
}
local u100 = {
    eventName = "InterstitialAdPlusUpsellUnexpectedCounter",
    description = "\t\tCounts what the interstitial ad's Plus upsell did that the player doesn't expect.\n\t\tCustom field \"outcome\": open_failed (the upsell couldn't open) or the flow's complete reason when it isn't one the\n\t\tplayer handles (UpsellPurchaseFailed, which skipping the purchase result rules out, or a new reason).\n\t",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 12, 2},
}

if not FFlagLuaAppInterstitialAdPlusUpsellSheet then
    u118 = nil
else
    u118 = {
        title = "Subscribe to Plus",
        showTitleIcon = false,
        description = "Subscribe to Plus to explore benefits like no pre-roll ads, and more.",
        showRobuxTransferBenefit = false,
        showPriceOnCta = true,
        compactLayout = true,
    }
    u118.leadingBenefits = {
        {
            text = "No pre-roll ads. You may see other ads on home or in-game.",
            iconName = Foundation.Enums.IconName.CirclePlay,
        },
    }
    u118.sheetSize = Foundation.Enums.DialogSize.Large
end

function u44.plusUpsellSheetOptions(a1) -- Line: 153; upvalues: u118 (val); types: a1: boolean
    if a1 then
        return u118
    end

    return nil
end

local function readAppPolicy(a1, a2, a3) -- Line: 158; types: a1: userdata, a2: userdata, a3: number
    local success, err = pcall(function() -- Line: 163; upvalues: a1 (val), a3 (val)
        return a1:GetItem((("GUAC:%*:app-policy"):format(a3)))
    end)

    if success and err ~= nil and err ~= "" then
        local success_2, err_2 = pcall(a2.JSONDecode, a2, err)

        if success_2 and typeof(err_2) == "table" then
            return err_2
        end

        return nil
    end

    return nil
end

local function plusUpsellDeps(a1, a2)
    -- Line: 175
    -- upvalues: Http (val), Parent (val), FFlagLuaAppInterstitialAdPlusUpsellSheet (val), u44 (val), u93 (val)
    -- upvalues: u100 (val)
    -- types: a1: userdata, a2: userdata
    local u6 = Http.NetworkLayers.requestInternalWrapper(a1)
    return {
        request = function(a1) -- Line: 178; upvalues: u6 (val), Http (upval); types: a1: string
            local v1, v2 = u6(Http.Url.APIS_URL .. a1, "GET"):await()

            if v1 then
                return v2
            end

            return nil
        end,
        openUpsell = function(a1, a2)
            -- Line: 182
            -- upvalues: Parent (upval), FFlagLuaAppInterstitialAdPlusUpsellSheet (upval), u44 (upval)
            -- types: a1: number, a2: function
            local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
            local RobloxSubscriptionFlowCompleteReason = RobloxSubscriptionPurchaseApp.RobloxSubscriptionFlowCompleteReason
            local u7 = {
                [RobloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded] = "Succeeded",
                [RobloxSubscriptionFlowCompleteReason.UpsellDismissed] = "Dismissed",
                [RobloxSubscriptionFlowCompleteReason.UpsellPurchaseAttempted] = "Attempted",
            }
            local v1 = if not FFlagLuaAppInterstitialAdPlusUpsellSheet then
                nil
            else
                u44.plusUpsellSheetOptions(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusSheetLayoutOptions)

            return RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase(
                v1,
                {
                    onFlowComplete = function(a1) -- Line: 198; upvalues: a2 (val), u7 (val)
                        a2(u7[a1] or tostring(a1))
                    end,
                },
                a1,
                if not v1 then RobloxSubscriptionPurchaseApp.SurfaceName.Unspecified else RobloxSubscriptionPurchaseApp.SurfaceName.InterstitialAd,
                RobloxSubscriptionPurchaseApp.SurfaceContext.InGame,
                {skipWaitingForPurchaseResult = true}
            )
        end,
        wait = function(a1) -- Line: 213; types: a1: number
            task.wait(a1)
        end,
        spawn = function(a1) -- Line: 216; types: a1: function
            task.spawn(a1)
        end,
        count = function(a1, a2_2) -- Line: 220; upvalues: a2 (val), u93 (upval)
            pcall(function() -- Line: 221; upvalues: a2 (upval), u93 (upval), a1 (val), a2_2 (val)
                a2:LogCounter(
                    u93,
                    {customFields = {action = a1, source = a2_2}},
                    1
                )
            end)
        end,
        countUnexpected = function(a1) -- Line: 229; upvalues: a2 (val), u100 (upval); types: a1: string
            pcall(function() -- Line: 230; upvalues: a2 (upval), u100 (upval), a1 (val)
                a2:LogCounter(
                    u100,
                    {customFields = {outcome = a1}},
                    1
                )
            end)
        end,
    }
end

local function nowMs() -- Line: 237
    return DateTime.now().UnixTimestampMillis
end

function u44.default()
    -- Line: 241
    -- upvalues: Http (val), FFlagLuaAppInterstitialAdPlusUpsell (val), plusUpsellDeps (val), u50 (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlayerR1 (val), FFlagLuaAppInterstitialAdEndCardImage (val), u92 (val)
    -- upvalues: u71 (val), u78 (val), AbuseReport (val), u70 (val), readAppPolicy (val), UniversalAppPolicy (val)
    -- upvalues: nowMs (val), PlusUpsell (val), FFlagLuaAppInterstitialAdEndCard (val), MeasurementTelemetry (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (val), InterstitialAdPlayerTelemetry (val), VideoPlayer (val)
    local BrowserService = game:GetService("BrowserService")
    local ContentProvider = game:GetService("ContentProvider")
    local GuiService = game:GetService("GuiService")
    local HttpService = game:GetService("HttpService")
    local LinkingService = game:GetService("LinkingService")
    local MemStorageService = game:GetService("MemStorageService")
    local RunService = game:GetService("RunService")
    local TelemetryService = game:GetService("TelemetryService")
    local UserInputService = game:GetService("UserInputService")
    local WebViewService = game:GetService("WebViewService")
    local u54 = Http.NetworkLayers.requestInternalWrapper(HttpService)
    local EngineFeature = game:GetEngineFeature("WebViewService")
    local u65 = if not FFlagLuaAppInterstitialAdPlusUpsell then
        nil
    else
        plusUpsellDeps(HttpService, TelemetryService)
    local v1 = {
        heartbeat = RunService.Heartbeat,
        inputBegan = UserInputService.InputBegan,
        isTypingText = function() -- Line: 261; upvalues: UserInputService (val)
            return UserInputService:GetFocusedTextBox() ~= nil
        end,
        leaveRequested = GuiService.ShowLeaveConfirmation,
        openBrowser = function(a1, a2)
            -- Line: 266
            -- upvalues: EngineFeature (val), WebViewService (val), BrowserService (val), HttpService (val)
            -- types: a1: string, a2: function
            return pcall(function()
                -- Line: 267
                -- upvalues: EngineFeature (upval), WebViewService (upval), a2 (val), a1 (val), BrowserService (upval)
                -- upvalues: HttpService (upval)
                if EngineFeature then
                    local u1 = nil
                    u1 = (WebViewService.OnWindowClosed:Connect(function()
                        -- Line: 270
                        -- upvalues: u1 (ref), WebViewService (upval), a2 (upval)
                        u1:Disconnect()
                        WebViewService:CloseWindow()
                        a2()
                    end))

                    WebViewService:OpenWindow(a1, nil, true, nil, nil, true)

                    return
                end

                local u19 = nil
                u19 = (BrowserService.BrowserWindowClosed:Connect(function()
                    -- Line: 279
                    -- upvalues: u19 (ref), a2 (upval)
                    u19:Disconnect()
                    a2()
                end))

                BrowserService:SendCommand(
                    (HttpService:JSONEncode({
                        command = "open",
                        visible = true,
                        isGenericWebview = true,
                        showDomainAsTitle = true,
                        url = a1,
                    }))
                )
            end)
        end,
        closeBrowser = function() -- Line: 293; upvalues: EngineFeature (val), WebViewService (val), BrowserService (val)
            pcall(function()
                -- Line: 294
                -- upvalues: EngineFeature (upval), WebViewService (upval), BrowserService (upval)
                if EngineFeature then
                    WebViewService:CloseWindow()
                    return
                end

                BrowserService:CloseBrowserWindow()
            end)
        end,
        openExternally = function(a1) -- Line: 302; upvalues: LinkingService (val); types: a1: string
            task.spawn(function() -- Line: 305; upvalues: LinkingService (upval), a1 (val)
                local v1 = LinkingService
                pcall(LinkingService.OpenUrl, v1, a1)
            end)
        end,
        learnMoreUrl = u50,
        preloadFonts = function(a1) -- Line: 310; upvalues: ContentProvider (val); types: a1: table
            ContentProvider:PreloadAsync(a1)
        end,
    }
    v1.preloadImage = if FFlagLuaAppInterstitialAdPlayerR1 then
        function(a1) -- Line: 314; upvalues: ContentProvider (val); types: a1: string
            task.spawn(function() -- Line: 315; upvalues: ContentProvider (upval), a1 (val)
                pcall(function() -- Line: 317; upvalues: ContentProvider (upval), a1 (upval)
                    ContentProvider:PreloadAsync({a1})
                end)
            end)
        end
    else
        if not FFlagLuaAppInterstitialAdEndCardImage then
            nil
        else
            function(a1) -- Line: 314; upvalues: ContentProvider (val); types: a1: string
                task.spawn(function() -- Line: 315; upvalues: ContentProvider (upval), a1 (val)
                    pcall(function() -- Line: 317; upvalues: ContentProvider (upval), a1 (upval)
                        ContentProvider:PreloadAsync({a1})
                    end)
                end)
            end
    v1.countEndCardImage = if not FFlagLuaAppInterstitialAdEndCardImage then
        nil
    else
        function(a1) -- Line: 324; upvalues: TelemetryService (val), u92 (upval)
            pcall(function() -- Line: 326; upvalues: TelemetryService (upval), u92 (upval), a1 (val)
                TelemetryService:LogCounter(
                    u92,
                    {customFields = {outcome = a1}},
                    1
                )
            end)
        end

    function v1.reportAd(a1, a2, a3, a4)
        -- Line: 335
        -- upvalues: TelemetryService (val), u71 (upval), u78 (upval), HttpService (val), AbuseReport (upval), u54 (val)
        -- upvalues: u70 (upval)
        -- types: a2: number, a3: string, a4: string
        TelemetryService:LogCounter(
            u71,
            {},
            1
        )

        local function failed(a1) -- Line: 338; upvalues: TelemetryService (upval), u78 (upval); types: a1: string
            TelemetryService:LogCounter(
                u78,
                {customFields = {stage = a1}},
                1
            )
        end

        if a2 <= 0 then
            failed("user")
            return false
        end

        local success, err = pcall(HttpService.JSONEncode, HttpService, (AbuseReport.request(a1, a2, a3, a4)))

        if not success then
            failed("encode")
            return false
        end

        ;(u54(
            u70,
            "POST",
            {postBody = err}
        )):catch(function() -- Line: 353; upvalues: failed (val)
            failed("http")
        end)

        return true
    end

    function v1.illegalContentReportingUrl(a1, a2)
        -- Line: 359
        -- upvalues: readAppPolicy (upval), MemStorageService (val), HttpService (val), UniversalAppPolicy (upval)
        -- upvalues: Http (upval)
        -- types: a1: string, a2: number
        local v1 = readAppPolicy(MemStorageService, HttpService, a2)

        if v1 ~= nil
            and not UniversalAppPolicy.AppFeaturePolicies(v1).getShowIllegalContentReportingUI() then
            return nil
        end

        local v2 = ("%*store/asset/%*"):format(Http.Url.CREATOR_HUB_URL, a1)

        return (("%*illegal-content-reporting?contentURL=%*"):format(Http.Url.BASE_URL, (HttpService:UrlEncode(v2))))
    end

    v1.nowMs = nowMs
    v1.offersPlusUpsell = if not FFlagLuaAppInterstitialAdPlusUpsell then
        nil
    else
        function(a1)
            -- Line: 374
            -- upvalues: readAppPolicy (upval), MemStorageService (val), HttpService (val), UniversalAppPolicy (upval)
            -- upvalues: PlusUpsell (upval), u65 (val)
            -- types: a1: number
            if a1 <= 0 then
                return false
            end

            local v1 = readAppPolicy(MemStorageService, HttpService, a1)

            if v1 ~= nil
                and UniversalAppPolicy.AppFeaturePolicies(v1).getDisableBlackbirdEntrypoints() then
                return false
            end

            return PlusUpsell.isSubscriber(u65) == false
        end
    v1.openPlusUpsell = if not FFlagLuaAppInterstitialAdPlusUpsell then
        nil
    else
        function(a1, a2, a3) -- Line: 388; upvalues: PlusUpsell (upval), u65 (val); types: a1: number
            return PlusUpsell.open(u65, a1, a2, a3)
        end
    v1.countPlusUpsell = if not FFlagLuaAppInterstitialAdPlusUpsell then nil else u65.count
    v1.gameName = if not FFlagLuaAppInterstitialAdEndCard then
        nil
    else
        function(a1) -- Line: 395; types: a1: number
            local success, err = pcall(function() -- Line: 396; upvalues: a1 (val)
                return (game:GetService("MarketplaceService")):GetProductInfoAsync(a1)
            end)

            if success and err and typeof(err.Name) == "string" and err.Name ~= "" then
                return err.Name
            end

            return nil
        end
    v1.sink = MeasurementTelemetry.createSink(TelemetryService, nowMs)
    v1.interstitialAdPlayerTelemetry = if not FFlagLuaAppInterstitialAdPlayerEvents then
        nil
    else
        InterstitialAdPlayerTelemetry
    v1.VideoDisplay = VideoPlayer.VideoDisplay

    return v1
end

return u44