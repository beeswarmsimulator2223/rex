-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.Player.useInterstitialAdPlayerViewModel
-- Decompile time: 48.34 ms

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local VideoPlayer = require(Parent.VideoPlayer)
local React = require(Parent.React)
local AdSession = require(InterstitialAdPlayer.AdSession)

require(InterstitialAdPlayer.Environment)
require(InterstitialAdPlayer.InterstitialAdPlayerTelemetry)
require(InterstitialAdPlayer.Player.InterstitialAdPlayerView)
require(InterstitialAdPlayer.PlusUpsell)
require(InterstitialAdPlayer.types)

local useIconFontLoaded = require(InterstitialAdPlayer.Components.useIconFontLoaded)
local FFlagLuaAppInterstitialAdCreativeFields = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdCreativeFields)
local FFlagLuaAppInterstitialAdEndCard = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCard)
local FFlagLuaAppInterstitialAdEndCardImage = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCardImage)
local FFlagLuaAppInterstitialAdPlayerR1 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR1)
local FFlagLuaAppInterstitialAdPlayerR5 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local FFlagLuaAppInterstitialAdPlayerEvents = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerEvents)
local FFlagLuaAppInterstitialAdPlusUpsell = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsell)
local FFlagLuaAppInterstitialAdPlusUpsellForAll = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsellForAll)
local FFlagLuaAppStudioPrerollAdSimulation = require(InterstitialAdPlayer.Flags.FFlagLuaAppStudioPrerollAdSimulation)

local function fieldsOf(a1) -- Line: 39
    return a1
end

local function sameView(a1, a2) -- Line: 44
    local v1 = a1
    local v2 = a2

    for i, j in v1 do
        if v2[i] ~= j then
            return false
        end
    end

    for k, n in v2 do
        if v1[k] ~= n then
            return false
        end
    end

    return true
end

local function useGameName(a1, a2) -- Line: 60; upvalues: React (val); types: a1: function?, a2: number
    local v1, u6 = React.useState(nil)
    local v2 = {a1, a2}

    React.useEffect(
        function() -- Line: 62; upvalues: a1 (val), a2 (val), u6 (val)
            local u0 = a1

            if u0 == nil then
                return nil
            end

            local u2 = true
            task.spawn(function() -- Line: 68; upvalues: u0 (val), a2 (upval), u2 (ref), u6 (upval)
                local v1 = u0(a2)

                if u2 then
                    u6(v1)
                end
            end)

            return function() -- Line: 74; upvalues: u2 (ref)
                u2 = false
            end
        end,
        v2
    )

    return v1
end

return function(a1)
    -- Line: 81
    -- upvalues: React (val), AdSession (val), FFlagLuaAppInterstitialAdPlayerR5 (val)
    -- upvalues: FFlagLuaAppInterstitialAdEndCard (val), FFlagLuaAppInterstitialAdPlusUpsell (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (val), sameView (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlusUpsellForAll (val), useIconFontLoaded (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlayerR1 (val), FFlagLuaAppInterstitialAdEndCardImage (val), useGameName (val)
    -- upvalues: FFlagLuaAppInterstitialAdCreativeFields (val), FFlagLuaAppStudioPrerollAdSimulation (val)
    -- upvalues: VideoPlayer (val)
    -- types: a1: table
    local u66, v1, v2, v3, v4, v5
    local host = a1.host
    local environment = a1.environment
    local config = host.config
    local v6 = React.useRef(nil)

    if v6.current == nil then
        v6.current = AdSession.new(config)
    end

    local current = v6.current
    local u18 = React.useRef(nil)
    local u22 = React.useRef(Vector2.zero)
    local u26 = React.useRef(Vector2.zero)
    local u30, u31 = React.useState(function() -- Line: 95; upvalues: current (val)
        return current:view()
    end)
    local v7, u36 = React.useBinding(0)
    local v8, u41 = React.useBinding(0)
    local v9 = nil
    local u51 = nil

    if FFlagLuaAppInterstitialAdPlayerR5 then
        local v10
        v1, v10 = React.useBinding(0)
        v9 = v1
        u51 = v10
    end

    v1 = nil
    local u61 = nil

    if FFlagLuaAppInterstitialAdEndCard then
        local v11
        v2, v11 = React.useBinding(0)
        v1 = v2
        u61 = v11
    end

    v2, u66 = React.useState(1.7777777777777777)
    local v12, u71 = React.useState(nil)
    local u77 = if not FFlagLuaAppInterstitialAdPlusUpsell then nil else React.useRef(nil)
    local u83 = if not FFlagLuaAppInterstitialAdPlusUpsell then nil else React.useRef(false)
    local interstitialAdPlayerTelemetry = if not FFlagLuaAppInterstitialAdPlayerEvents then
        nil
    else
        environment.interstitialAdPlayerTelemetry
    local useCallback = React.useCallback
    local v13 = {}
    local experience = host.experience
    local sink = environment.sink
    local closeBrowser = environment.closeBrowser
    local reportResult = host.reportResult
    local reportReadyToEnter = host.reportReadyToEnter
    v13[1] = current
    v13[2] = config
    v13[3] = experience
    v13[4] = sink
    v13[5] = closeBrowser
    v13[6] = reportResult
    v13[7] = reportReadyToEnter
    v13[8] = if not FFlagLuaAppInterstitialAdPlayerEvents then nil else interstitialAdPlayerTelemetry
    local u163 = useCallback(
        function(a1)
            -- Line: 125
            -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (upval), interstitialAdPlayerTelemetry (val)
            -- upvalues: config (val), host (val), environment (val), current (val)
            -- upvalues: FFlagLuaAppInterstitialAdPlusUpsell (upval), u77 (val), u36 (val), u41 (val)
            -- upvalues: FFlagLuaAppInterstitialAdPlayerR5 (upval), u51 (ref), FFlagLuaAppInterstitialAdEndCard (upval)
            -- upvalues: u61 (ref), u31 (val), sameView (upval)
            -- types: a1: table
            local current_2, err, success
            local v1 = nil
            local v2 = nil

            for i, j in a1, v1, v2 do
                if j.kind == "Measure" then
                    if FFlagLuaAppInterstitialAdPlayerEvents
                        and interstitialAdPlayerTelemetry
                        and j.event.name == "ImmersiveAdVideoProgress"
                        and j.event.fields.video_progress == 0 then
                        interstitialAdPlayerTelemetry.logShown(config, host.experience)
                    end

                    success, err = pcall(function()
                        -- Line: 138
                        -- upvalues: environment (upval), j (val), config (upval), host (upval)
                        environment.sink(j.event, config, host.experience)
                    end)

                    if not success then
                        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(j.event.name, err)))
                    end
                elseif j.kind == "Result" then
                    if FFlagLuaAppInterstitialAdPlayerEvents and interstitialAdPlayerTelemetry then
                        interstitialAdPlayerTelemetry.logClosed(config, host.experience, current.closeReason)
                    end

                    host.reportResult(j.result, j.watchedSeconds)
                elseif j.kind == "ReadyToEnter" then
                    host.reportReadyToEnter()
                elseif j.kind == "CloseBrowser" then
                    environment.closeBrowser()
                elseif FFlagLuaAppInterstitialAdPlusUpsell and j.kind == "ClosePlusUpsell" then
                    current_2 = u77.current
                    u77.current = nil

                    if current_2 then
                        current_2()
                    end
                end
            end

            u36(current:progress())
            u41(current:enterFadeProgress())

            if FFlagLuaAppInterstitialAdPlayerR5 then
                u51(current:pauseButtonFade())
            end

            if FFlagLuaAppInterstitialAdEndCard then
                u61(current:endCardTime())
            end

            local u40 = current:view()
            u31(function(a1) -- Line: 171; upvalues: sameView (upval), u40 (val)
                if sameView(a1, u40) then
                    return a1
                end

                return u40
            end)
        end,
        v13
    )

    local function togglePause()
        -- Line: 188
        -- upvalues: current (val), u163 (val), interstitialAdPlayerTelemetry (val), config (val), host (val)
        local userPaused = current.userPaused
        u163(current:togglePause())

        if interstitialAdPlayerTelemetry
            and current.userPaused ~= userPaused
            and current.result == nil then
            interstitialAdPlayerTelemetry.logPause(config, host.experience, current.userPaused)
        end
    end

    local function toggleMute()
        -- Line: 195
        -- upvalues: current (val), u163 (val), interstitialAdPlayerTelemetry (val), config (val), host (val)
        local muted = current.muted
        u163(current:toggleMute())

        if interstitialAdPlayerTelemetry and current.muted ~= muted then
            interstitialAdPlayerTelemetry.logMute(config, host.experience, current.muted)
        end
    end

    local function toggleMenu()
        -- Line: 202
        -- upvalues: current (val), u163 (val), interstitialAdPlayerTelemetry (val), config (val), host (val)
        if current.overlay == "Menu" then
            u163(current:closeOverlay())
            return
        end

        u163(current:openOverlay("Menu"))

        if interstitialAdPlayerTelemetry and current.overlay == "Menu" then
            interstitialAdPlayerTelemetry.logOverflowMenu(config, host.experience, "Clicked")
        end
    end

    local function setVisible(a1)
        -- Line: 213
        -- upvalues: current (val), u163 (val), environment (val), interstitialAdPlayerTelemetry (val), config (val)
        -- upvalues: host (val)
        -- types: a1: boolean
        local backgrounded = current.backgrounded
        u163(current:setVisible(a1, (environment.nowMs())))

        if interstitialAdPlayerTelemetry and current.backgrounded ~= backgrounded then
            if current.backgrounded then
                interstitialAdPlayerTelemetry.logAppBackgrounded(config, host.experience)
                return
            end

            interstitialAdPlayerTelemetry.logAppForegrounded(config, host.experience)
        end
    end

    local function endingTap(a1, a2)
        -- Line: 225
        -- upvalues: current (val), interstitialAdPlayerTelemetry (val), u163 (val)
        -- types: a1: function, a2: function
        local v1 = current.result == nil
        local v2 = a1()

        if interstitialAdPlayerTelemetry and v1 and current.result ~= nil then
            a2()
        end

        u163(v2)
    end

    local function reportAd(a1, a2)
        -- Line: 233
        -- upvalues: environment (val), config (val), host (val), interstitialAdPlayerTelemetry (val)
        -- types: a1: string, a2: string
        local v1 = environment.reportAd(config, host.userId, a1, a2)

        if interstitialAdPlayerTelemetry and v1 then
            interstitialAdPlayerTelemetry.logReportAd(config, host.experience, "Submitted")
        end

        return v1
    end

    local useEffect = React.useEffect
    local v14 = {
        u163,
        current,
        environment.heartbeat,
        environment.nowMs,
        environment.inputBegan,
        environment.isTypingText,
        environment.leaveRequested,
        host.subscribeVisibility,
    }

    useEffect(
        function()
            -- Line: 242
            -- upvalues: environment (val), u18 (val), u163 (val), current (val), u26 (val), u22 (val)
            -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (upval), interstitialAdPlayerTelemetry (val)
            -- upvalues: config (val), host (val), setVisible (val)
            local u0 = {}
            local v1 = environment.heartbeat:Connect(function(a1)
                -- Line: 244
                -- upvalues: u18 (upval), u163 (upval), current (upval), environment (upval), u26 (upval), u22 (upval)
                -- types: a1: number
                local current_2 = u18.current
                local v1 = if not current_2 then nil else current_2()
                local v2 = u163
                local v3 = {dt = a1}
                v3.position = if not v1 then 0 else v1.playbackPositionMs / 1000
                v3.length = if not v1 then
                    0
                else
                    if not v1.videoLengthMs then 0 else v1.videoLengthMs / 1000
                v3.audioLevel = if not v1 then 0 else v1.audioLevel
                v3.nowMs = environment.nowMs()
                v3.screenSize = u26.current
                v3.adSize = u22.current

                v2(current:advance(v3))
            end)
            local v2 = environment.inputBegan:Connect(function(a1, a2)
                -- Line: 257
                -- upvalues: current (upval), u163 (upval), environment (upval)
                -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (upval), interstitialAdPlayerTelemetry (upval)
                -- upvalues: config (upval), host (upval)
                -- types: a1: userdata, a2: boolean
                if a1.KeyCode == Enum.KeyCode.Escape then
                    if a2 and current.overlay == "ReportAd" then
                        return
                    end

                    u163(current:back("Device"))

                    return
                end

                if a1.KeyCode == Enum.KeyCode.ButtonB then
                    if environment.isTypingText() then
                        return
                    end

                    u163(current:back("Device"))

                    return
                end

                if a1.KeyCode == Enum.KeyCode.Space and not a2 then
                    if not FFlagLuaAppInterstitialAdPlayerEvents then
                        u163(current:togglePause())
                    else
                        local userPaused = current.userPaused
                        u163(current:togglePause())

                        if interstitialAdPlayerTelemetry
                            and current.userPaused ~= userPaused
                            and current.result == nil then
                            interstitialAdPlayerTelemetry.logPause(config, host.experience, current.userPaused)
                        end
                    end
                end
            end)
            local leaveRequested = environment.leaveRequested
            u0[1] = v1
            u0[2] = v2
            u0[3] = leaveRequested:Connect(function() -- Line: 278; upvalues: u163 (upval), current (upval)
                u163(current:back("Device"))
            end)
            local u22_2 = host.subscribeVisibility(function(a1)
                -- Line: 282
                -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (upval), setVisible (upval), u163 (upval)
                -- upvalues: current (upval), environment (upval)
                -- types: a1: boolean
                if FFlagLuaAppInterstitialAdPlayerEvents then
                    setVisible(a1)
                    return
                end

                u163(current:setVisible(a1, (environment.nowMs())))
            end)

            return function() -- Line: 289; upvalues: u22_2 (val), u0 (val)
                u22_2()

                for i, j in u0 do
                    j:Disconnect()
                end
            end
        end,
        v14
    )

    if FFlagLuaAppInterstitialAdPlusUpsell then
        local useEffect_2 = React.useEffect
        v14 = {
            u163,
            current,
            environment.offersPlusUpsell,
            host.userId,
            config.shouldShowSubscriptionUpsell,
        }

        useEffect_2(
            function()
                -- Line: 312
                -- upvalues: environment (val), FFlagLuaAppInterstitialAdPlusUpsellForAll (upval), config (val)
                -- upvalues: host (val), u163 (val), current (val)
                local offersPlusUpsell = environment.offersPlusUpsell
                local v1 = if not FFlagLuaAppInterstitialAdPlusUpsellForAll then
                    config.shouldShowSubscriptionUpsell == true
                else
                    config.shouldShowSubscriptionUpsell ~= false

                if offersPlusUpsell ~= nil and v1 then
                    local u15 = true
                    task.spawn(function()
                        -- Line: 321
                        -- upvalues: offersPlusUpsell (val), host (upval), u15 (ref), u163 (upval), current (upval)
                        local v1 = offersPlusUpsell(host.userId)

                        if u15 then
                            u163(current:setOffersPlusUpsell(v1))
                        end
                    end)

                    return function() -- Line: 327; upvalues: u15 (ref)
                        u15 = false
                    end
                end

                return nil
            end,
            v14
        )

        React.useEffect(
            function() -- Line: 341; upvalues: u77 (val)
                return function() -- Line: 342; upvalues: u77 (upval)
                    local v1 = u77
                    local current = v1.current
                    v1.current = nil

                    if current then
                        current()
                    end
                end
            end,
            {}
        )
    end

    local u226 = useIconFontLoaded(environment.preloadFonts)

    if FFlagLuaAppInterstitialAdPlayerEvents then
        local u240 = true

        if u30.showsEndCard ~= true then
            u240 = u226

            if u240 then
                u240 = u30.showsBackButton == true
            end
        end

        local u244 = React.useRef(false)
        local u248 = React.useRef(nil)
        local useEffect_4 = React.useEffect
        v4 = {
            u30.overlay,
            config,
            host.experience,
            interstitialAdPlayerTelemetry,
            current.result,
        }

        useEffect_4(
            function()
                -- Line: 363
                -- upvalues: u248 (val), u30 (val), interstitialAdPlayerTelemetry (val), current (val), config (val)
                -- upvalues: host (val)
                local current_2 = u248.current
                u248.current = u30.overlay

                if interstitialAdPlayerTelemetry ~= nil
                    and current_2 ~= nil
                    and current_2 ~= u30.overlay
                    and current.result == nil then
                    if current_2 == "Menu" and u30.overlay ~= nil then
                        return
                    end

                    if current_2 == "Menu" then
                        interstitialAdPlayerTelemetry.logOverflowMenu(config, host.experience, "Closed")
                        return
                    end

                    if current_2 == "WhyThisAd" then
                        interstitialAdPlayerTelemetry.logWhyThisAd(config, host.experience, "Closed")
                        return
                    end

                    if current_2 == "ReportAd" then
                        interstitialAdPlayerTelemetry.logReportAd(config, host.experience, "Closed")
                        return
                    end

                    if current_2 == "PlusUpsell" then
                        interstitialAdPlayerTelemetry.logPlusUpsell(config, host.experience, "Closed")
                        return
                    end

                    if current_2 == "Browser" then
                        interstitialAdPlayerTelemetry.logClickout(config, host.experience, "Closed")
                    end
                end
            end,
            v4
        )

        local useEffect_5 = React.useEffect
        v4 = {u30.canSkip, u226, config, host.experience, interstitialAdPlayerTelemetry}

        useEffect_5(
            function()
                -- Line: 387
                -- upvalues: interstitialAdPlayerTelemetry (val), u226 (val), u30 (val), config (val), host (val)
                if interstitialAdPlayerTelemetry and u226 and u30.canSkip then
                    interstitialAdPlayerTelemetry.logSkip(config, host.experience, "Shown")
                end
            end,
            v4
        )

        local useEffect_6 = React.useEffect
        v4 = {
            u240,
            config,
            host.experience,
            interstitialAdPlayerTelemetry,
            current.result,
        }

        useEffect_6(
            function()
                -- Line: 392
                -- upvalues: interstitialAdPlayerTelemetry (val), u240 (val), u244 (val), current (val), config (val)
                -- upvalues: host (val)
                if interstitialAdPlayerTelemetry
                    and u240 ~= u244.current
                    and current.result == nil then
                    interstitialAdPlayerTelemetry.logBack(config, host.experience, if not u240 then "Hidden" else "Shown")
                end

                u244.current = u240
            end,
            v4
        )

        local useEffect_7 = React.useEffect
        v4 = {u30.showsEndCard, config, host.experience, interstitialAdPlayerTelemetry}

        useEffect_7(
            function()
                -- Line: 398
                -- upvalues: interstitialAdPlayerTelemetry (val), u30 (val), config (val), host (val)
                if interstitialAdPlayerTelemetry and u30.showsEndCard then
                    interstitialAdPlayerTelemetry.logEndCard(config, host.experience)
                    interstitialAdPlayerTelemetry.logSkip(config, host.experience, "Shown")
                end
            end,
            v4
        )
    end

    if FFlagLuaAppInterstitialAdPlayerR1
        and FFlagLuaAppInterstitialAdEndCard
        and not FFlagLuaAppInterstitialAdPlayerR5 then
        local advertiserLogo = config.advertiserLogo
        local u314 = false

        if type(advertiserLogo) == "string" then
            u314 = false

            if advertiserLogo ~= "" then
                u314 = false

                if u30.showsEndCardAfterVideo == true then
                    u314 = u30.videoShown == true
                end
            end
        end

        local useEffect_8 = React.useEffect
        v3 = {u314, advertiserLogo, environment.preloadImage}

        useEffect_8(
            function() -- Line: 419; upvalues: u314 (val), environment (val), advertiserLogo (val)
                if u314 and environment.preloadImage then
                    environment.preloadImage(advertiserLogo)
                end
            end,
            v3
        )
    end

    local endCardImage = if not FFlagLuaAppInterstitialAdEndCardImage then
        nil
    else
        if type(config.endCardImage) ~= "string" then
            nil
        else
            if config.endCardImage == "" then nil else config.endCardImage

    if FFlagLuaAppInterstitialAdEndCardImage then
        local u348 = false

        if endCardImage ~= nil then
            u348 = false

            if u30.showsEndCardAfterVideo == true then
                u348 = u30.videoShown == true
            end
        end

        local useEffect_9 = React.useEffect
        v3 = {u348, endCardImage, environment.preloadImage}

        useEffect_9(
            function() -- Line: 439; upvalues: u348 (val), environment (val), endCardImage (val)
                if u348 and environment.preloadImage then
                    environment.preloadImage(endCardImage)
                end
            end,
            v3
        )
    end

    v14 = if not FFlagLuaAppInterstitialAdEndCard then
        nil
    else
        if FFlagLuaAppInterstitialAdPlayerR1 then
            nil
        else
            useGameName(environment.gameName, host.experience.placeId)
    local v15 = u30.overlay == "ReportAd"
    local useMemo = React.useMemo
    v4 = {
        environment.illegalContentReportingUrl,
        config.creativeAssetId,
        host.userId,
        v15,
    }
    local v16 = useMemo(
        function() -- Line: 452; upvalues: environment (val), config (val), host (val)
            return environment.illegalContentReportingUrl(config.creativeAssetId, host.userId)
        end,
        v4
    )

    if not FFlagLuaAppInterstitialAdPlayerEvents then
        v3 = nil
    else
        local useCallback_2 = React.useCallback
        v5 = {
            interstitialAdPlayerTelemetry,
            config,
            host.experience,
            environment.openExternally,
            current.overlay,
        }
        v3 = useCallback_2(
            function(a1)
                -- Line: 457
                -- upvalues: interstitialAdPlayerTelemetry (val), current (val), config (val), host (val)
                -- upvalues: environment (val)
                -- types: a1: string
                if interstitialAdPlayerTelemetry and current.overlay == "WhyThisAd" then
                    interstitialAdPlayerTelemetry.logLearnMore(config, host.experience)
                end

                environment.openExternally(a1)
            end,
            v5
        )
    end

    v4 = {
        view = u30,
        progress = v7,
        enterFade = v8,
        pauseButtonFade = if not FFlagLuaAppInterstitialAdPlayerR5 then nil else v9,
        videoAspect = v2,
        videoSize = v12,
        controlsVisible = u226,
        advertiserLogo = config.advertiserLogo,
        endCardImage = endCardImage,
        ctaButtonType = config.ctaButtonType,
        advertiserName = config.advertiserName or "",
        endCardTitle = if not FFlagLuaAppInterstitialAdCreativeFields then nil else config.endCardTitle,
        displayUrl = if not FFlagLuaAppInterstitialAdCreativeFields then nil else config.displayUrl,
        payerName = config.payerName or "",
        learnMoreUrl = environment.learnMoreUrl,
        reportAbuse = function(a1, a2)
            -- Line: 493
            -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (upval), environment (val), config (val), host (val)
            -- upvalues: interstitialAdPlayerTelemetry (val)
            -- types: a1: string, a2: string
            if not FFlagLuaAppInterstitialAdPlayerEvents then
                return (environment.reportAd(config, host.userId, a1, a2))
            end

            local v1 = environment.reportAd(config, host.userId, a1, a2)

            if interstitialAdPlayerTelemetry and v1 then
                interstitialAdPlayerTelemetry.logReportAd(config, host.experience, "Submitted")
                return v1
            end

            return v1
        end,
        reportAnalytics = if not FFlagLuaAppStudioPrerollAdSimulation then nil else environment.reportAdAnalytics,
        illegalContentReportingUrl = v16,
    }
    v5 = {Component = environment.VideoDisplay, content = config.video}
    local isActive = u30.isActive and not u30.isHeld
    v5.shouldPlay = isActive
    v5.muted = u30.muted
    v5.playbackStateRef = u18

    function v5.onLoadingStateChanged(a1) -- Line: 506; upvalues: VideoPlayer (upval), u163 (val), current (val)
        if a1 == VideoPlayer.VideoLoadingState.Loaded then
            u163(current:videoLoaded())
            return
        end

        if a1 == VideoPlayer.VideoLoadingState.Failed then
            u163(current:videoFailed())
        end
    end

    function v5.onVideoEnded() -- Line: 513; upvalues: u163 (val), current (val)
        u163(current:videoEnded())
    end

    function v5.onAspectRatioChanged(a1)
        -- Line: 516
        -- upvalues: u66 (val), current (val), host (val)
        -- types: a1: number
        u66(a1)

        if current:isActive() then
            host.requestScreenOrientation(if not (a1 > 1) then "Portrait" else "Landscape")
        end
    end

    v4.video = v5

    function v4.onScreenSize(a1) -- Line: 525; upvalues: u26 (val); types: a1: userdata
        u26.current = a1.AbsoluteSize
    end

    function v4.onVideoSize(a1) -- Line: 528; upvalues: u22 (val), u71 (val); types: a1: userdata
        u22.current = a1.AbsoluteSize
        u71(a1.AbsoluteSize)
    end

    function v4.onTogglePause()
        -- Line: 532
        -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (upval), current (val), u163 (val)
        -- upvalues: interstitialAdPlayerTelemetry (val), config (val), host (val)
        if not FFlagLuaAppInterstitialAdPlayerEvents then
            u163(current:togglePause())
            return
        end

        local userPaused = current.userPaused
        u163(current:togglePause())

        if interstitialAdPlayerTelemetry
            and current.userPaused ~= userPaused
            and current.result == nil then
            interstitialAdPlayerTelemetry.logPause(config, host.experience, current.userPaused)
        end
    end

    function v4.onToggleMute()
        -- Line: 539
        -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (upval), current (val), u163 (val)
        -- upvalues: interstitialAdPlayerTelemetry (val), config (val), host (val)
        if not FFlagLuaAppInterstitialAdPlayerEvents then
            u163(current:toggleMute())
            return
        end

        local muted = current.muted
        u163(current:toggleMute())

        if interstitialAdPlayerTelemetry and current.muted ~= muted then
            interstitialAdPlayerTelemetry.logMute(config, host.experience, current.muted)
        end
    end

    function v4.onToggleMenu()
        -- Line: 546
        -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (upval), toggleMenu (val), u163 (val), current (val)
        if FFlagLuaAppInterstitialAdPlayerEvents then
            toggleMenu()
            return
        end

        u163(if current.overlay ~= "Menu" then current:openOverlay("Menu") else current:closeOverlay())
    end

    function v4.onOpenOverlay(a1)
        -- Line: 553
        -- upvalues: u163 (val), current (val), FFlagLuaAppInterstitialAdPlayerEvents (upval)
        -- upvalues: interstitialAdPlayerTelemetry (val), config (val), host (val)
        u163(current:openOverlay(a1))

        if FFlagLuaAppInterstitialAdPlayerEvents
            and interstitialAdPlayerTelemetry
            and current.overlay == a1 then
            if a1 == "WhyThisAd" then
                interstitialAdPlayerTelemetry.logWhyThisAd(config, host.experience, "Clicked")
                return
            end

            if a1 == "ReportAd" then
                interstitialAdPlayerTelemetry.logReportAd(config, host.experience, "Clicked")
            end
        end
    end

    function v4.onClickOut()
        -- Line: 567
        -- upvalues: current (val), environment (val), config (val), u163 (val)
        -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (upval), interstitialAdPlayerTelemetry (val), host (val)
        if not current:canOpenOverlay("Browser") then
            return
        end

        if environment.openBrowser(
            config.clickThroughUrl,
            function() -- Line: 574; upvalues: current (upval), u163 (upval)
                if current.overlay == "Browser" then
                    u163(current:closeOverlay())
                end
            end
        ) then
            u163(current:openOverlay("Browser"))

            if FFlagLuaAppInterstitialAdPlayerEvents
                and interstitialAdPlayerTelemetry
                and current.overlay == "Browser" then
                interstitialAdPlayerTelemetry.logClickout(config, host.experience, "Clicked")
            end
        end
    end

    function v4.onCloseOverlay() -- Line: 590; upvalues: u163 (val), current (val)
        u163(current:closeOverlay())
    end

    function v4.onSkip()
        -- Line: 593
        -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (upval), current (val), interstitialAdPlayerTelemetry (val)
        -- upvalues: config (val), host (val), u163 (val)
        if not FFlagLuaAppInterstitialAdPlayerEvents then
            u163(current:skip())
            return
        end

        local function v1() -- Line: 595; upvalues: current (upval)
            return current:skip()
        end

        local function v2()
            -- Line: 597
            -- upvalues: interstitialAdPlayerTelemetry (upval), config (upval), host (upval)
            interstitialAdPlayerTelemetry.logSkip(config, host.experience, "Clicked")
        end

        local v3 = current.result == nil
        local v4 = current:skip()

        if interstitialAdPlayerTelemetry and v3 and current.result ~= nil then
            interstitialAdPlayerTelemetry.logSkip(config, host.experience, "Clicked")
        end

        u163(v4)
    end

    function v4.onBack()
        -- Line: 608
        -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (upval), current (val), interstitialAdPlayerTelemetry (val)
        -- upvalues: config (val), host (val), u163 (val)
        if not FFlagLuaAppInterstitialAdPlayerEvents then
            u163(current:back("Button"))
            return
        end

        local function v1() -- Line: 610; upvalues: current (upval)
            return current:back("Button")
        end

        local function v2()
            -- Line: 612
            -- upvalues: interstitialAdPlayerTelemetry (upval), config (upval), host (upval)
            interstitialAdPlayerTelemetry.logBack(config, host.experience, "Clicked")
        end

        local v3 = current.result == nil
        local v4 = current:back("Button")

        if interstitialAdPlayerTelemetry and v3 and current.result ~= nil then
            interstitialAdPlayerTelemetry.logBack(config, host.experience, "Clicked")
        end

        u163(v4)
    end

    v4.onOpenPlusUpsell = if not FFlagLuaAppInterstitialAdPlusUpsell then
        nil
    else
        function(a1)
            -- Line: 624
            -- upvalues: environment (val), u77 (val), current (val), u163 (val), host (val)
            -- upvalues: FFlagLuaAppInterstitialAdPlayerR1 (upval), FFlagLuaAppInterstitialAdPlayerEvents (upval)
            -- upvalues: interstitialAdPlayerTelemetry (val), config (val)
            local openPlusUpsell = environment.openPlusUpsell
            local u3 = u77

            if environment.countPlusUpsell then
                environment.countPlusUpsell("tapped", a1)
            end

            if openPlusUpsell ~= nil and current:canOpenOverlay("PlusUpsell") then
                u163(current:openOverlay("PlusUpsell"))

                local v1 = openPlusUpsell(
                    host.experience.universeId,
                    a1,
                    {
                        onClosed = function(a1)
                            -- Line: 637
                            -- upvalues: u3 (val), u163 (upval), current (upval)
                            -- upvalues: FFlagLuaAppInterstitialAdPlayerR1 (upval)
                            -- types: a1: boolean
                            u3.current = nil

                            if a1 then
                                u163(current:setOffersPlusUpsell(false))
                            end

                            if current.overlay == "PlusUpsell" then
                                u163(current:closeOverlay())
                            end

                            if FFlagLuaAppInterstitialAdPlayerR1 and a1 and current.phase == "EndCard" then
                                u163(current:setAwaitingPlusGrant(true))
                            end
                        end,
                        onGrantChecksEnded = if not FFlagLuaAppInterstitialAdPlayerR1 then
                            nil
                        else
                            function() -- Line: 652; upvalues: u163 (upval), current (upval)
                                u163(current:setAwaitingPlusGrant(false))
                            end,
                        onSubscribed = function()
                            -- Line: 656
                            -- upvalues: u3 (val), FFlagLuaAppInterstitialAdPlayerR1 (upval), current (upval)
                            -- upvalues: u163 (upval)
                            u3.current = nil

                            if not FFlagLuaAppInterstitialAdPlayerR1 then
                                if current:isActive() then
                                    u163(current:subscribedToPlus())
                                end

                                return
                            end

                            if not current:isActive() and current.phase ~= "EndCard" then
                                return
                            end

                            u163(current:subscribedToPlus())
                        end,
                    }
                )

                if not v1 then
                    u163(current:closeOverlay())
                    return
                end

                u3.current = v1

                if FFlagLuaAppInterstitialAdPlayerEvents
                    and interstitialAdPlayerTelemetry
                    and current.overlay == "PlusUpsell" then
                    interstitialAdPlayerTelemetry.logPlusUpsell(config, host.experience, "Clicked", a1)
                end
            end
        end
    v4.onPlusUpsellChipShown = if not FFlagLuaAppInterstitialAdPlusUpsell then
        nil
    else
        function()
            -- Line: 686
            -- upvalues: u83 (val), environment (val), FFlagLuaAppInterstitialAdPlayerEvents (upval)
            -- upvalues: interstitialAdPlayerTelemetry (val), config (val), host (val)
            if not u83.current and environment.countPlusUpsell then
                u83.current = true
                environment.countPlusUpsell("shown", "chip")

                if FFlagLuaAppInterstitialAdPlayerEvents and interstitialAdPlayerTelemetry then
                    interstitialAdPlayerTelemetry.logPlusUpsell(config, host.experience, "Shown", "chip")
                end
            end
        end
    v4.onEndCardPlay = if not FFlagLuaAppInterstitialAdEndCard then
        nil
    else
        function()
            -- Line: 698
            -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (upval), current (val)
            -- upvalues: interstitialAdPlayerTelemetry (val), config (val), host (val), u163 (val)
            if not FFlagLuaAppInterstitialAdPlayerEvents then
                u163(current:playFromEndCard())
                return
            end

            local function v1() -- Line: 700; upvalues: current (upval)
                return current:playFromEndCard()
            end

            local function v2()
                -- Line: 702
                -- upvalues: interstitialAdPlayerTelemetry (upval), config (upval), host (upval)
                interstitialAdPlayerTelemetry.logSkip(config, host.experience, "Clicked")
            end

            local v3 = current.result == nil
            local v4 = current:playFromEndCard()

            if interstitialAdPlayerTelemetry and v3 and current.result ~= nil then
                interstitialAdPlayerTelemetry.logSkip(config, host.experience, "Clicked")
            end

            u163(v4)
        end
    v4.onEndCardImage = if not FFlagLuaAppInterstitialAdEndCardImage then
        nil
    else
        function(a1) -- Line: 715; upvalues: environment (val)
            if environment.countEndCardImage then
                environment.countEndCardImage(a1)
            end
        end
    v4.gameName = if not FFlagLuaAppInterstitialAdEndCard then nil else v14
    v4.universeId = if not FFlagLuaAppInterstitialAdEndCard then nil else host.experience.universeId
    v4.endCardTime = if not FFlagLuaAppInterstitialAdEndCard then nil else v1
    v4.onOpenExternally = if not FFlagLuaAppInterstitialAdPlayerEvents then
        environment.openExternally
    else
        v3

    return v4
end