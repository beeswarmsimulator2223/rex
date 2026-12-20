-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MonetizationPage.MonetizationPageContainer
-- Decompile time: 58.76 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.DataHydration.DeveloperProduct)

local DeveloperSubscription = require(Parent.DataHydration.DeveloperSubscription)
local GamePassConfig = require(Parent.DataHydration.GamePassConfig)
local GamePermissions = require(Parent.DataHydration.GamePermissions)

require(Parent.DataHydration.MonetizationOptions)

local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local Localization = require(Parent.Localization)
local Promise = require(Parent.Promise)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local createManageDevProductStore = require(BuildExperience.Chat.createManageDevProductStore)
local createManageMonetizationOptionsStore = require(BuildExperience.Chat.createManageMonetizationOptionsStore)
local MonetizationPageView = require(script.Parent.MonetizationPageView)
local getProductKindCapabilities = require(script.Parent.getProductKindCapabilities)
local mapDeveloperProductsToMonetizationProducts = require(script.Parent.mapDeveloperProductsToMonetizationProducts)
local mapMonetizationCatalog = require(script.Parent.mapMonetizationCatalog)
local useMonetizationPageViewModel = require(script.Parent.useMonetizationPageViewModel)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local useGamePermissions = require(BuildExperience.useGamePermissions)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceManageDevProduct = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceMonetizationMultiKind = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationMultiKind)
local FFlagBuildExperienceMonetizationProductEditing = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationProductEditing)
local FFlagBuildExperienceMonetizationManageKinds = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationManageKinds)
local FFlagBuildExperienceMonetizationKindRegionalPricing = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationKindRegionalPricing)
local FFlagBuildExperienceDevProductModerationReadback = require(BuildExperience.Flags.FFlagBuildExperienceDevProductModerationReadback)
local u120 = FFlagBuildExperienceManageDevProduct or FFlagBuildExperienceMonetizationNativeUI

local function normalizeSourceStatus(a1, a2) -- Line: 93; types: a1: string, a2: boolean
    if not a2 and a1 ~= "Failed" then
        if a1 == "Ready" then
            return "Ready"
        end

        return "NotReady"
    end

    return "Failed"
end

local u124 = Signals.createSignal(nil)
local u127 = Signals.createSignal(nil)
local u130 = Signals.createSignal(nil)
local u133 = Signals.createSignal(nil)
local u136 = Signals.createSignal(nil)
local u139 = Signals.createSignal(nil)
local u142 = Signals.createSignal(nil)
local Ready = Signals.createSignal("Ready")
local NotReady = Signals.createSignal("NotReady")
local u151 = Signals.createComputed(function() -- Line: 111; upvalues: createManageDevProductStore (val)
    return createManageDevProductStore()
end)
local u154 = Signals.createComputed(function() -- Line: 114; upvalues: createManageMonetizationOptionsStore (val)
    return createManageMonetizationOptionsStore()
end)

local function combineCatalogStatus(a1) -- Line: 118; types: a1: table
    local v1 = "Ready"

    for i, j in a1 do
        if j.status == "Failed" then
            return "Failed"
        end

        if j.status ~= "Ready" then
            v1 = "NotReady"
        end
    end

    return v1
end

local function useMixedCatalog(a1, a2, a3, a4, a5, a6)
    -- Line: 130
    -- upvalues: SignalsReact (val), GamePassConfig (val), DeveloperSubscription (val), React (val), u127 (val)
    -- upvalues: Ready (val), u130 (val), sendBuildExperienceEvent (val), getProductKindCapabilities (val)
    -- upvalues: Promise (val), FFlagBuildExperienceMonetizationManageKinds (val)
    -- upvalues: FFlagBuildExperienceMonetizationKindRegionalPricing (val)
    -- types: a5: table
    local v1, v2
    local u10 = SignalsReact.useSignalState(GamePassConfig.getGamePassConfigStore)
    local u15 = SignalsReact.useSignalState(DeveloperSubscription.getDeveloperSubscriptionStore)
    local v3 = SignalsReact.useSignalState(u10.getAccountResetGeneration)
    local v4 = SignalsReact.useSignalState(u15.getAccountResetGeneration)
    local useMemo = React.useMemo
    local v5 = {}
    local v6 = a1.products ~= nil
    v5[1] = v3
    v5[2] = u10
    v5[3] = v6
    v5[4] = a1.universeId or 0
    local v7 = useMemo(
        function() -- Line: 143; upvalues: a1 (val), u10 (val)
            if a1.products == nil and a1.universeId ~= nil then
                return u10.fetchGamePasses(a1.universeId)
            end

            return nil
        end,
        v5
    )
    local useMemo_2 = React.useMemo
    local v8 = {a1.products ~= nil, a1.universeId or 0, v4, u15}
    local v9 = useMemo_2(
        function() -- Line: 157; upvalues: a1 (val), u15 (val)
            if a1.products == nil and a1.universeId ~= nil then
                return u15.fetchSubscriptions(a1.universeId)
            end

            return nil
        end,
        v8
    )
    local u71 = SignalsReact.useSignalState(if v7 == nil then u127 else v7.data)
    v8 = SignalsReact.useSignalState(if v7 == nil then Ready else v7.status)
    local u88 = SignalsReact.useSignalState(if v9 == nil then u130 else v9.data)
    v6 = SignalsReact.useSignalState(if v9 == nil then Ready else v9.status)
    local u106 = false

    if a3 ~= nil then
        u106 = a3.nextPageToken ~= nil
    end

    local u114 = false

    if u71 ~= nil then
        u114 = u71.isIncomplete == true
    end

    local u121 = false

    if u88 ~= nil then
        u121 = u88.isIncomplete == true
    end

    local u135 = if u106 then
        "Failed"
    else
        if a4 ~= "Failed" then if a4 ~= "Ready" then "NotReady" else "Ready" else "Failed"
    local u149 = if u114 then
        "Failed"
    else
        if v8 ~= "Failed" then if v8 ~= "Ready" then "NotReady" else "Ready" else "Failed"
    local u164 = if u121 then
        "Failed"
    else
        if v6 ~= "Failed" then if v6 ~= "Ready" then "NotReady" else "Ready" else "Failed"
    local useMemo_3 = React.useMemo
    local v10 = {}
    local v11 = if a3 == nil then 0 else #a3.developerProducts
    local v12 = if u71 == nil then 0 else #u71.gamePasses
    local v13 = if u88 == nil then 0 else #u88.developerSubscriptions
    local gamePassSection = a5.gamePassSection
    local productSection = a5.productSection
    local subscriptionSection = a5.subscriptionSection
    local v14 = a1.products ~= nil
    v10[1] = u135
    v10[2] = u149
    v10[3] = v11
    v10[4] = v12
    v10[5] = v13
    v10[6] = u106
    v10[7] = u114
    v10[8] = u121
    v10[9] = gamePassSection
    v10[10] = productSection
    v10[11] = subscriptionSection
    v10[12] = v14
    v10[13] = u164
    local u322 = useMemo_3(
        function()
            -- Line: 188
            -- upvalues: a1 (val), a5 (val), u149 (val), u71 (val), u114 (val), u135 (val), a3 (val), u106 (val)
            -- upvalues: u164 (val), u88 (val), u121 (val)
            if a1.products ~= nil then
                return {}
            end

            local v1 = {}
            local v2 = {kind = "GamePass", label = a5.gamePassSection, status = u149}
            local v3 = false

            if u71 ~= nil then
                v3 = #u71.gamePasses > 0
            end

            v2.hasCachedProducts = v3
            v2.isIncomplete = u114
            v3 = {kind = "DeveloperProduct", label = a5.productSection, status = u135}
            local v4 = false

            if a3 ~= nil then
                v4 = #a3.developerProducts > 0
            end

            v3.hasCachedProducts = v4
            v3.isIncomplete = u106
            v4 = {kind = "Subscription", label = a5.subscriptionSection, status = u164}
            local v5 = false

            if u88 ~= nil then
                v5 = #u88.developerSubscriptions > 0
            end

            v4.hasCachedProducts = v5
            v4.isIncomplete = u121
            v1[1] = v2
            v1[2] = v3
            v1[3] = v4

            return v1
        end,
        v10
    )
    local u326 = React.useRef({})
    local u330 = React.useRef(nil)
    local useEffect = React.useEffect
    v11 = {u322, a1.placeId, a1.sessionId, a1.universeId}

    useEffect(
        function()
            -- Line: 235
            -- upvalues: u330 (val), a1 (val), u326 (val), u322 (val), sendBuildExperienceEvent (upval)
            if u330.current ~= a1.universeId then
                u330.current = a1.universeId
                table.clear(u326.current)
            end

            local v1 = nil
            local v2 = nil

            for i, j in u322, v1, v2 do
                if j.status == "NotReady" then
                    u326.current[j.kind] = nil
                elseif u326.current[j.kind] ~= j.status then
                    u326.current[j.kind] = j.status
                    sendBuildExperienceEvent(
                        if j.status ~= "Ready" then "MONETIZATION_CATALOG_LOAD_FAILURE" else "MONETIZATION_CATALOG_LOAD_SUCCESS",
                        {
                            universeId = a1.universeId,
                            placeId = a1.placeId,
                            conversationId = a1.sessionId,
                        },
                        {
                            catalogKind = tostring(j.kind),
                            hasCachedProducts = tostring(j.hasCachedProducts),
                            isIncomplete = tostring(j.isIncomplete),
                        }
                    )
                end
            end
        end,
        v11
    )

    local useCallback = React.useCallback
    v11 = {a2, u10, a1.products, a1.universeId, u15}
    local v15 = useCallback(
        function() -- Line: 264; upvalues: a1 (val), a2 (val), u10 (val), u15 (val)
            if a1.products == nil and a1.universeId ~= nil then
                a2.fetchProducts(a1.universeId)
                u10.fetchGamePasses(a1.universeId)
                u15.fetchSubscriptions(a1.universeId)
            end
        end,
        v11
    )
    local useCallback_2 = React.useCallback
    v12 = {a2, u10, a1.products, a1.universeId, u15}
    local v16 = useCallback_2(
        function(a1_2) -- Line: 280; upvalues: a1 (val), a2 (val), u10 (val), u15 (val)
            if a1.products == nil and a1.universeId ~= nil then
                if a1_2 == "DeveloperProduct" then
                    a2.fetchProducts(a1.universeId)
                    return
                end

                if a1_2 == "GamePass" then
                    u10.fetchGamePasses(a1.universeId)
                    return
                end

                if a1_2 == "Subscription" then
                    u15.fetchSubscriptions(a1.universeId)
                end
            end
        end,
        v12
    )
    local useCallback_3 = React.useCallback
    v13 = {}
    local v17 = a1.universeId or 0
    v13[1] = u10
    v13[2] = a6
    v13[3] = v17
    v13[4] = u15
    local u444 = useCallback_3(
        function(a1_2, a2, a3)
            -- Line: 301
            -- upvalues: a1 (val), getProductKindCapabilities (upval), Promise (upval), u10 (val), a6 (val), u15 (val)
            -- types: a2: string, a3: table
            local universeId = a1.universeId
            local v1 = getProductKindCapabilities(a1_2)

            if universeId ~= nil and v1 ~= nil then
                if a1_2 ~= "GamePass" then
                    if a3.isForSale == nil then
                        return Promise.reject("This product cannot be changed from here")
                    end

                    if a3.isForSale then
                        return (u15.activate(universeId, a2))
                    end

                    return (u15.deactivate(universeId, a2, false))
                end

                local u10_2 = tonumber(a2)

                if u10_2 == nil then
                    return Promise.reject("This product cannot be changed from here")
                end

                if a3.isForSale ~= nil then
                    if a3.isForSale then
                        return (u10.activate(universeId, u10_2))
                    end

                    return (u10.deactivate(universeId, u10_2))
                end

                if a3.isManagedPricingEnabled == true then
                    return (a6.ensureManagedPricingAccepted(universeId):andThen(function()
                        -- Line: 317
                        -- upvalues: u10 (upval), universeId (val), u10_2 (val), a3 (val)
                        return u10.update(
                            universeId,
                            u10_2,
                            {isManagedPricingEnabled = a3.isManagedPricingEnabled}
                        )
                    end))
                end

                return (u10.update(
                    universeId,
                    u10_2,
                    {isManagedPricingEnabled = a3.isManagedPricingEnabled}
                ))
            end

            return Promise.reject("This product cannot be changed from here")
        end,
        v13
    )
    v12 = nil

    if FFlagBuildExperienceMonetizationManageKinds then
        local useCallback_4 = React.useCallback
        v1 = {}
        v2 = a1.universeId or 0
        v1[1] = u10
        v1[2] = v2
        v1[3] = u15
        v12 = useCallback_4(
            function(a1_2, a2, a3)
                -- Line: 351
                -- upvalues: a1 (val), Promise (upval), u10 (val), u15 (val), DeveloperSubscription (upval)
                -- types: a2: string
                local universeId = a1.universeId

                if universeId == nil then
                    return Promise.reject("This product cannot be changed from here")
                end

                if a1_2 ~= "GamePass" then
                    if a1_2 == "Subscription" then
                        return (u15.update(
                            universeId,
                            a2,
                            {description = a3.description},
                            {acceptModeratedText = true}
                        )):andThen(function(a1) -- Line: 376; upvalues: DeveloperSubscription (upval)
                            return {
                                name = a1.name,
                                description = a1.description,
                                priceInformation = if a1.currencyType ~= DeveloperSubscription.CurrencyType.Robux then
                                    nil
                                else
                                    {defaultPriceInRobux = a1.priceInRobux},
                            }
                        end)
                    end

                    return Promise.reject("This product cannot be changed from here")
                end

                local v1 = tonumber(a2)

                if v1 == nil then
                    return Promise.reject("This product cannot be changed from here")
                end

                return u10.update(
                    universeId,
                    v1,
                    {
                        name = a3.name,
                        description = a3.description,
                        priceInRobux = a3.priceInRobux,
                    },
                    {acceptModeratedText = true}
                )
            end,
            v1
        )
    end

    v13 = nil
    local v18 = nil

    if FFlagBuildExperienceMonetizationManageKinds then
        v2 = {u444}
        v13 = React.useCallback(
            function(a1, a2, a3) -- Line: 399; upvalues: u444 (val); types: a2: string, a3: boolean
                return u444(
                    a1,
                    a2,
                    {isForSale = a3}
                )
            end,
            v2
        )
    end

    if FFlagBuildExperienceMonetizationKindRegionalPricing then
        v2 = {u444}
        v18 = React.useCallback(
            function(a1, a2, a3) -- Line: 408; upvalues: u444 (val); types: a2: string, a3: boolean
                return u444(
                    a1,
                    a2,
                    {isManagedPricingEnabled = a3}
                )
            end,
            v2
        )
    end

    v1 = {gamePassCatalog = u71, subscriptionCatalog = u88, catalogSources = u322}
    v2 = "Ready"

    for i, j in u322 do
        if j.status ~= "Failed" then
            if j.status ~= "Ready" then
                v2 = "NotReady"
            end

            continue
        else
            v17 = "Failed"
        end

        v1.status = v17
        v1.onRetryAll = v15
        v1.onRetrySource = v16
        v1.onUpdateSaleStatus = v13
        v1.onUpdateManagedPricing = v18
        v1.onUpdateProductDetails = v12

        return v1
    end

    v1.status = v2
    v1.onRetryAll = v15
    v1.onRetrySource = v16
    v1.onUpdateSaleStatus = v13
    v1.onUpdateManagedPricing = v18
    v1.onUpdateProductDetails = v12

    return v1
end

local function getProductLocalizationKeys()
    -- Line: 427
    -- upvalues: LocalizationStrings (val), FFlagBuildExperienceMonetizationMultiKind (val)
    return {
        priceUnavailable = LocalizationStrings.MONETIZATION_PRICE_UNAVAILABLE,
        productType = LocalizationStrings.AGENT_DEV_PRODUCT_TITLE,
        productSection = if not FFlagBuildExperienceMonetizationMultiKind then
            nil
        else
            LocalizationStrings.MONETIZATION_DEVELOPER_PRODUCTS,
        gamePassType = if not FFlagBuildExperienceMonetizationMultiKind then
            nil
        else
            LocalizationStrings.MONETIZATION_GAME_PASS,
        gamePassSection = if not FFlagBuildExperienceMonetizationMultiKind then
            nil
        else
            LocalizationStrings.MONETIZATION_PASSES,
        subscriptionType = if not FFlagBuildExperienceMonetizationMultiKind then
            nil
        else
            LocalizationStrings.AGENT_SUBSCRIPTION_TITLE,
        subscriptionSection = if not FFlagBuildExperienceMonetizationMultiKind then
            nil
        else
            LocalizationStrings.MONETIZATION_SUBSCRIPTIONS,
        onSale = LocalizationStrings.MONETIZATION_ON_SALE,
        offSale = LocalizationStrings.MONETIZATION_OFF_SALE,
    }
end

local function useResultState(a1, a2)
    -- Line: 451
    -- upvalues: SignalsReact (val), NotReady (val)
    -- types: a1: table?, a2: function
    local v1 = SignalsReact.useSignalState(if a1 == nil then a2 else a1.data)
    local useSignalState_2 = SignalsReact.useSignalState

    return v1, (useSignalState_2(if a1 == nil then NotReady else a1.status))
end

return function(a1)
    -- Line: 457
    -- upvalues: React (val), Localization (val), getProductLocalizationKeys (val), u151 (val)
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), u154 (val), SignalsReact (val)
    -- upvalues: UniverseConfiguration (val), u133 (val), NotReady (val), FFlagBuildCheckGamePermissions (val)
    -- upvalues: GamePermissions (val), Signals (val), u136 (val), u139 (val), u142 (val)
    -- upvalues: sendBuildExperienceEvent (val), FFlagBuildExperienceMonetizationMultiKind (val), u120 (val), u124 (val)
    -- upvalues: Ready (val), useMixedCatalog (val), LocalizationStrings (val), mapMonetizationCatalog (val)
    -- upvalues: mapDeveloperProductsToMonetizationProducts (val)
    -- upvalues: FFlagBuildExperienceDevProductModerationReadback (val), Promise (val), useGamePermissions (val)
    -- upvalues: FFlagBuildExperienceMonetizationProductEditing (val), FFlagBuildExperienceMonetizationManageKinds (val)
    -- upvalues: FFlagBuildExperienceMonetizationKindRegionalPricing (val), useMonetizationPageViewModel (val)
    -- upvalues: MonetizationPageView (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local u5 = React.useContext(Localization.LocalizationRoactContext)
    local u11 = Localization.Hooks.useLocalization((getProductLocalizationKeys()))
    local u13 = u151()
    local u19 = nil
    local u25 = nil

    if FFlagBuildExperienceMonetizationNativeUI then
        u19 = u154()
        u25 = SignalsReact.useSignalState(UniverseConfiguration.getUniverseConfigurationStore)
    end

    if not FFlagBuildExperienceMonetizationNativeUI then
        v8 = nil
    else
        local useMemo = React.useMemo
        local v10 = {a1.universeId, u25}
        v8 = useMemo(
            function() -- Line: 472; upvalues: u25 (ref), a1 (val)
                if u25 ~= nil and a1.universeId ~= nil then
                    return u25.getAndFetchSummary(a1.universeId)
                end

                return nil
            end,
            v10
        )
    end

    local u60 = nil
    local u61 = "NotReady"

    if FFlagBuildExperienceMonetizationNativeUI then
        v1 = SignalsReact.useSignalState(if v8 == nil then u133 else v8.data)
        local useSignalState_2 = SignalsReact.useSignalState
        u60 = v1
        u61 = useSignalState_2(if v8 == nil then NotReady else v8.status)
    end

    if not FFlagBuildExperienceMonetizationNativeUI then
        v9 = nil
    else
        local useMemo_2 = React.useMemo
        local v11 = {u19, a1.universeId, u60}
        v9 = useMemo_2(
            function()
                -- Line: 487
                -- upvalues: a1 (val), FFlagBuildCheckGamePermissions (upval), GamePermissions (upval), Signals (upval)
                -- upvalues: u19 (ref), u60 (ref)
                if a1.universeId == nil then
                    return nil
                end

                if FFlagBuildCheckGamePermissions then
                    local u10 = GamePermissions.getGamePermissionsStore().getAndFetchUniversePermissions(a1.universeId)
                    return {
                        data = Signals.createComputed(function(a1) -- Line: 495; upvalues: u10 (val)
                            local v1 = u10.data(a1)

                            if v1 ~= nil then
                                return {canMonetize = v1.canMonetize}
                            end

                            return nil
                        end),
                        status = u10.status,
                    }
                end

                if u19 ~= nil and u60 ~= nil then
                    return u19.getAndFetchPermission(a1.universeId, u60.creatorType, u60.creatorTargetId)
                end

                return nil
            end,
            v11
        )
    end

    local v12 = nil
    local u112 = "NotReady"

    if FFlagBuildExperienceMonetizationNativeUI then
        v12 = (SignalsReact.useSignalState(if v9 == nil then u136 else v9.data))
        u112 = SignalsReact.useSignalState(if v9 == nil then NotReady else v9.status)

        if not FFlagBuildCheckGamePermissions and u61 == "Failed" then
            u112 = "Failed"
        end
    end

    if not FFlagBuildExperienceMonetizationNativeUI then
        v1 = nil
    else
        local useMemo_3 = React.useMemo
        v3 = {u19, a1.universeId}
        v1 = useMemo_3(
            function() -- Line: 523; upvalues: u19 (ref), a1 (val)
                if u19 ~= nil and a1.universeId ~= nil then
                    return u19.getAndFetchManagedPricing(a1.universeId)
                end

                return nil
            end,
            v3
        )
    end

    if not FFlagBuildExperienceMonetizationNativeUI then
        v2 = nil
    else
        local useMemo_4 = React.useMemo
        v4 = {u19, a1.universeId}
        v2 = useMemo_4(
            function() -- Line: 532; upvalues: u19 (ref), a1 (val)
                if u19 ~= nil and a1.universeId ~= nil then
                    return u19.getAndFetchShops(a1.universeId)
                end

                return nil
            end,
            v4
        )
    end

    v3 = nil
    v4 = nil
    local u168 = "NotReady"
    local u192 = "NotReady"

    if FFlagBuildExperienceMonetizationNativeUI then
        v3 = (SignalsReact.useSignalState(if v1 == nil then u139 else v1.data))
        u168 = SignalsReact.useSignalState(if v1 == nil then NotReady else v1.status)
        v4 = (SignalsReact.useSignalState(if v2 == nil then u142 else v2.data))
        u192 = SignalsReact.useSignalState(if v2 == nil then NotReady else v2.status)
    end

    if FFlagBuildExperienceMonetizationNativeUI then
        local u197 = React.useRef({})
        local u201 = React.useRef(nil)
        local useEffect = React.useEffect
        v7 = {u168, u112, a1.placeId, a1.sessionId, a1.universeId, u192}

        useEffect(
            function()
                -- Line: 556
                -- upvalues: a1 (val), u201 (val), u197 (val), sendBuildExperienceEvent (upval), u112 (ref), u168 (ref)
                -- upvalues: u192 (ref)
                if a1.universeId == nil then
                    return
                end

                if u201.current ~= a1.universeId then
                    u201.current = a1.universeId
                    table.clear(u197.current)
                end

                local function reportStatus(a1_2, a2)
                    -- Line: 564
                    -- upvalues: u197 (upval), sendBuildExperienceEvent (upval), a1 (upval)
                    -- types: a1_2: string
                    if a2 ~= "NotReady" and u197.current[a1_2] ~= a2 then
                        u197.current[a1_2] = a2
                        local v1 = sendBuildExperienceEvent
                        local v2 = {
                            universeId = a1.universeId,
                            placeId = a1.placeId,
                            conversationId = a1.sessionId,
                        }
                        local v3 = {resource = a1_2}

                        v1(if a2 ~= "Ready" then "MONETIZATION_OPTIONS_LOAD_FAILURE" else "MONETIZATION_OPTIONS_LOAD_SUCCESS", v2, v3)
                    end
                end

                reportStatus("permission", u112)
                reportStatus("managed_pricing", u168)
                reportStatus("shops", u192)
            end,
            v7
        )
    end

    if not FFlagBuildExperienceMonetizationMultiKind then
        v5 = not FFlagBuildExperienceMonetizationNativeUI

        if not v5 then
            v5 = true

            if u112 == "Ready" then
                v5 = true

                if v12 ~= nil then
                    v5 = v12.canMonetize == true
                end
            end
        end
    else
        v5 = false

        if u112 == "Ready" then
            v5 = false

            if v12 ~= nil then
                v5 = v12.canMonetize == true
            end
        end
    end

    local v13 = 0

    if FFlagBuildExperienceMonetizationMultiKind then
        v13 = SignalsReact.useSignalState(u13.getAccountResetGeneration)
    end

    if not FFlagBuildExperienceMonetizationMultiKind then
        v6 = {}
        v7 = a1.products ~= nil
        v6[1] = u13
        v6[2] = v7
        v6[3] = a1.universeId or 0
    else
        v6 = {}
        local v14 = a1.products ~= nil
        v6[1] = v13
        v6[2] = u13
        v6[3] = v14
        v6[4] = a1.universeId or 0
    end

    local u320 = React.useMemo(
        function() -- Line: 616; upvalues: a1 (val), u120 (upval), u13 (val)
            if a1.products == nil and a1.universeId ~= nil then
                if u120 then
                    return (u13.fetchProducts(a1.universeId))
                end

                return (u13.getAndFetchProducts(a1.universeId))
            end

            return nil
        end,
        v6
    )
    local u327 = SignalsReact.useSignalState(if u320 == nil then u124 else u320.data)
    local u335 = SignalsReact.useSignalState(if u320 == nil then Ready else u320.status)
    local v15 = nil

    if FFlagBuildExperienceMonetizationMultiKind then
        v15 = useMixedCatalog(
            a1,
            u13,
            u327,
            u335,
            {
                productSection = u11.productSection,
                gamePassSection = u11.gamePassSection,
                subscriptionSection = u11.subscriptionSection,
            },
            u19
        )
    end

    local gamePassCatalog = if v15 == nil then nil else v15.gamePassCatalog
    local subscriptionCatalog = if v15 == nil then nil else v15.subscriptionCatalog
    local useMemo_6 = React.useMemo
    local v16 = {u327, u11, u5, a1.products, gamePassCatalog, subscriptionCatalog}
    local v17 = useMemo_6(
        function()
            -- Line: 641
            -- upvalues: a1 (val), u5 (val), LocalizationStrings (upval)
            -- upvalues: FFlagBuildExperienceMonetizationMultiKind (upval), mapMonetizationCatalog (upval), u327 (val)
            -- upvalues: gamePassCatalog (val), subscriptionCatalog (val), u11 (val)
            -- upvalues: mapDeveloperProductsToMonetizationProducts (upval)
            if a1.products ~= nil then
                return a1.products
            end

            local function v1(a1) -- Line: 645; upvalues: u5 (upval), LocalizationStrings (upval); types: a1: number
                return u5:Format(
                    LocalizationStrings.MONETIZATION_DEFAULT_PRODUCT_NAME,
                    {PRODUCT_ID = a1}
                )
            end

            if FFlagBuildExperienceMonetizationMultiKind then
                return mapMonetizationCatalog(
                    {
                        developerProducts = u327,
                        gamePasses = gamePassCatalog,
                        subscriptions = subscriptionCatalog,
                    },
                    {
                        formatDefaultProductName = v1,
                        priceUnavailable = u11.priceUnavailable,
                        developerProductType = u11.productType,
                        gamePassType = u11.gamePassType,
                        subscriptionType = u11.subscriptionType,
                        onSale = u11.onSale,
                        offSale = u11.offSale,
                    }
                )
            end

            return mapDeveloperProductsToMonetizationProducts(
                u327,
                {
                    formatDefaultProductName = v1,
                    priceUnavailable = u11.priceUnavailable,
                    productType = u11.productType,
                    onSale = u11.onSale,
                    offSale = u11.offSale,
                }
            )
        end,
        v16
    )
    local u455 = React.useRef(nil)
    local useEffect_2 = React.useEffect
    local v18 = {u320, u335, a1.placeId, a1.sessionId, a1.universeId}

    useEffect_2(
        function()
            -- Line: 684
            -- upvalues: FFlagBuildExperienceMonetizationMultiKind (upval), u320 (val), u335 (val), u455 (val)
            -- upvalues: sendBuildExperienceEvent (upval), a1 (val)
            if not FFlagBuildExperienceMonetizationMultiKind and u320 ~= nil then
                if u335 == "NotReady" then
                    u455.current = nil
                    return
                end

                if u455.current == u335 then
                    return
                end

                u455.current = u335
                local v1 = sendBuildExperienceEvent
                local v2 = {
                    universeId = a1.universeId,
                    placeId = a1.placeId,
                    conversationId = a1.sessionId,
                }

                v1(if u335 ~= "Ready" then "MONETIZATION_CATALOG_LOAD_FAILURE" else "MONETIZATION_CATALOG_LOAD_SUCCESS", v2)
            end
        end,
        v18
    )

    local useCallback = React.useCallback
    v18 = {u13, a1.products, a1.universeId}
    v16 = useCallback(
        function() -- Line: 715; upvalues: a1 (val), u13 (val)
            if a1.products == nil and a1.universeId ~= nil then
                u13.fetchProducts(a1.universeId)
            end
        end,
        v18
    )
    local onRetryAll = if v15 == nil then v16 else v15.onRetryAll
    local onRetrySource = if v15 == nil then nil else v15.onRetrySource
    local useCallback_2 = React.useCallback
    local v19 = {u13, u19, a1.universeId}
    local v20 = useCallback_2(
        function(a1_2, a2)
            -- Line: 722
            -- upvalues: u13 (val), a1 (val), FFlagBuildExperienceMonetizationNativeUI (upval), u19 (ref)
            -- types: a1_2: number, a2: boolean
            local function v1() -- Line: 723; upvalues: u13 (upval), a1 (upval), a1_2 (val), a2 (val)
                return u13.update(
                    a1.universeId,
                    a1_2,
                    {isManagedPricingEnabled = a2}
                )
            end

            if FFlagBuildExperienceMonetizationNativeUI and a2 then
                return u19.ensureManagedPricingAccepted(a1.universeId):andThen(v1)
            end

            return v1()
        end,
        v19
    )
    local useCallback_3 = React.useCallback
    local v21 = {u13, a1.universeId}
    local v22 = useCallback_3(
        function(a1_2, a2) -- Line: 735; upvalues: u13 (val), a1 (val); types: a1_2: number, a2: boolean
            return u13.update(
                a1.universeId,
                a1_2,
                {isForSale = a2}
            )
        end,
        v21
    )
    local useCallback_4 = React.useCallback
    local v23 = {u13, a1.universeId}
    v19 = useCallback_4(
        function(a1_2, a2)
            -- Line: 741
            -- upvalues: u13 (val), a1 (val), FFlagBuildExperienceDevProductModerationReadback (upval)
            -- types: a1_2: number
            return u13.update(a1.universeId, a1_2, a2, FFlagBuildExperienceDevProductModerationReadback)
        end,
        v23
    )
    v21 = nil
    v23 = nil
    local v24 = nil
    local v25 = nil

    if FFlagBuildExperienceMonetizationNativeUI then
        local useCallback_5 = React.useCallback
        local v26 = {u19, a1.universeId}
        v21 = useCallback_5(
            function() -- Line: 757; upvalues: u19 (ref), a1 (val)
                return u19.acceptManagedPricing(a1.universeId)
            end,
            v26
        )
        local useCallback_6 = React.useCallback
        v26 = {u13, u19, a1.universeId}
        v23 = useCallback_6(
            function(a1_2, a2)
                -- Line: 763
                -- upvalues: u13 (val), a1 (val), u19 (ref), Promise (upval)
                -- types: a1_2: table, a2: boolean
                local function refreshProducts() -- Line: 764; upvalues: u13 (upval), a1 (upval)
                    return u13.list(a1.universeId):catch(function() -- Line: 765
                        return nil
                    end)
                end

                return (u19.updateDeveloperProductsManagedPricing(a1.universeId, a1_2, a2)):andThen(
                    function(a1_2) -- Line: 771; upvalues: u13 (upval), a1 (upval)
                        return (u13.list(a1.universeId):catch(function() -- Line: 765
                            return nil
                        end)):andThen(function() -- Line: 772; upvalues: a1_2 (val)
                            return a1_2
                        end)
                    end,
                    function(a1_2) -- Line: 775; upvalues: u13 (upval), a1 (upval), Promise (upval)
                        return (u13.list(a1.universeId):catch(function() -- Line: 765
                            return nil
                        end)):andThen(function() -- Line: 776; upvalues: Promise (upval), a1_2 (val)
                            return Promise.reject(a1_2)
                        end)
                    end
                )
            end,
            v26
        )
        local useCallback_7 = React.useCallback
        v26 = {u19, a1.universeId}
        v24 = useCallback_7(
            function(a1_2) -- Line: 782; upvalues: u19 (ref), a1 (val); types: a1_2: boolean
                return u19.setShopGlobalIcon(a1.universeId, a1_2)
            end,
            v26
        )
        local useCallback_8 = React.useCallback
        v26 = {u19, a1.universeId, u60, u61, u25}
        v25 = useCallback_8(
            function()
                -- Line: 790
                -- upvalues: u19 (ref), a1 (val), FFlagBuildCheckGamePermissions (upval), GamePermissions (upval)
                -- upvalues: u60 (ref), u61 (ref), u25 (ref)
                local v1 = u19
                v1.fetchManagedPricing(a1.universeId)
                v1.fetchShops(a1.universeId)

                if FFlagBuildCheckGamePermissions then
                    GamePermissions.getGamePermissionsStore().fetchUniversePermissions(a1.universeId)
                    return
                end

                if u60 ~= nil and u61 ~= "Failed" then
                    v1.fetchPermission(a1.universeId, u60.creatorType, u60.creatorTargetId)
                    return
                end

                u25.fetchSummary(a1.universeId)
            end,
            v26
        )
    end

    local v27 = table.clone(a1)
    v27.products = v17

    if FFlagBuildCheckGamePermissions then
        v27.canEditOnBuild = useGamePermissions({universeId = a1.universeId}).canEditOnBuild
    end

    local v28 = FFlagBuildExperienceMonetizationNativeUI

    if v28 then
        v28 = true

        if a1.showOptions ~= true then
            v28 = a1.universeId ~= nil
        end
    end

    v27.showOptions = v28

    if FFlagBuildExperienceMonetizationNativeUI and a1.universeId ~= nil then
        v27.managedPricingStatus = if v3 == nil then nil else v3.status
        v27.shops = if v4 == nil then nil else v4.shops
        v27.permissionCanMonetize = if v12 == nil then nil else v12.canMonetize
        v27.managedPricingLoadStatus = u168
        v27.shopsLoadStatus = u192
        v27.permissionLoadStatus = u112
        v27.onAcceptManagedPricing = v21
        v27.onUpdateManagedPricing = v23
        v27.onSetShopButton = v24
        v27.onRetryOptions = v25
    end

    if FFlagBuildExperienceMonetizationMultiKind then
        v28 = v15
        v27.catalogSources = if a1.products ~= nil then nil else v28.catalogSources
        v27.onRetryCatalogSource = onRetrySource
        v27.catalogStatus = v28.status
    elseif u335 == "Ready" then
        v27.catalogStatus = "Ready"
    elseif u335 ~= "Failed" then
        v27.catalogStatus = "NotReady"
    else
        v27.catalogStatus = "Failed"
    end

    v27.onRetryCatalog = onRetryAll
    v27.onUpdateProductManagedPricing = if a1.universeId == nil then
        nil
    else
        if not v5 then nil else v20

    if FFlagBuildExperienceMonetizationProductEditing and a1.universeId ~= nil and v5 then
        v27.onUpdateProductSaleStatus = v22
        v27.onUpdateProduct = v19

        if FFlagBuildExperienceMonetizationManageKinds then
            v27.onUpdateProductKindSaleStatus = v15.onUpdateSaleStatus
            v27.onUpdateProductKind = v15.onUpdateProductDetails
        end

        if FFlagBuildExperienceMonetizationKindRegionalPricing then
            v27.onUpdateProductKindManagedPricing = v15.onUpdateManagedPricing
        end
    end

    return (React.createElement(MonetizationPageView, (useMonetizationPageViewModel(v27))))
end