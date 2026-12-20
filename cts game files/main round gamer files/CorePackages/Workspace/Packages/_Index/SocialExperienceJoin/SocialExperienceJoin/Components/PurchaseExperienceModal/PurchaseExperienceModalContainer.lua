-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialExperienceJoin.SocialExperienceJoin.Components.PurchaseExperienceModal.PurchaseExperienceModalContainer
-- Decompile time: 6.97 ms

local SocialExperienceJoin = script:FindFirstAncestor("SocialExperienceJoin")
local Parent = SocialExperienceJoin.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local Navigation = require(Parent.Navigation)
local RobloxAppNavigation = require(Parent.RobloxAppNavigation)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local Promise = require(Parent.Promise)
local PurchaseExperienceModal = require(script.Parent.PurchaseExperienceModal)
local PurchaseProductById = require(SocialExperienceJoin.Networking.PurchaseProductById)
local Constants = require(SocialExperienceJoin.Common.Constants)
local initializeSocialExperienceJoinAnalytics = require(SocialExperienceJoin.Analytics.initializeSocialExperienceJoinAnalytics)
local EventNames = require(SocialExperienceJoin.Analytics.EventNames)
local RODUX_KEY = Constants.RODUX_KEY
local useNavigation = Navigation.useNavigation
local useNavigationProps = RobloxAppNavigation.useNavigationProps
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useScreenSize = RobloxAppHooks.useScreenSize
local PurchaseExperienceStatus = require(SocialExperienceJoin.Analytics.PurchaseExperienceStatus)

return function()
    -- Line: 38
    -- upvalues: useNavigation (val), useDispatch (val), useNavigationProps (val), useScreenSize (val), React (val)
    -- upvalues: initializeSocialExperienceJoinAnalytics (val), useSelector (val), RODUX_KEY (val), EventNames (val)
    -- upvalues: PurchaseExperienceStatus (val), PurchaseProductById (val), Constants (val), Promise (val)
    -- upvalues: PurchaseExperienceModal (val)
    local u1 = useNavigation()
    local u3 = useDispatch()
    local u6 = useNavigationProps(function(a1, a2) -- Line: 41; types: a1: string, a2: table
        return {
            universeId = a1,
            userId = a2.userId,
            openGameDetailsPeekView = a2.openGameDetailsPeekView,
            analyticProps = a2.analyticProps,
        }
    end)
    local v1 = useScreenSize()
    local useMemo = React.useMemo
    local v2 = {u6.analyticProps}
    local u14 = useMemo(
        function() -- Line: 51; upvalues: initializeSocialExperienceJoinAnalytics (upval), u6 (val)
            return initializeSocialExperienceJoinAnalytics(u6.analyticProps)
        end,
        v2
    )
    local u17 = useSelector(function(a1) -- Line: 56; upvalues: RODUX_KEY (upval), u6 (val)
        return a1[RODUX_KEY].Games.productInfoByGameId[u6.universeId]
    end)
    v2 = useSelector(function(a1) -- Line: 59; upvalues: RODUX_KEY (upval), u6 (val)
        return a1[RODUX_KEY].Games.byGameId[u6.universeId]
    end)

    local function v3()
        -- Line: 63
        -- upvalues: u14 (val), EventNames (upval), PurchaseExperienceStatus (upval), u6 (val)
        u14.fireAnalyticsEvent(
            EventNames.PurchaseExperienceAttempt,
            {
                status = PurchaseExperienceStatus.Success,
                universeId = u6.universeId,
                profileUserId = u6.userId,
            }
        )
    end

    local function v4(a1)
        -- Line: 72
        -- upvalues: u14 (val), EventNames (upval), PurchaseExperienceStatus (upval), u6 (val)
        u14.fireAnalyticsEvent(
            EventNames.PurchaseExperienceAttempt,
            {
                status = PurchaseExperienceStatus.PurchaseError,
                universeId = u6.universeId,
                profileUserId = u6.userId,
            }
        )
    end

    local function v5(a1)
        -- Line: 81
        -- upvalues: u14 (val), EventNames (upval), PurchaseExperienceStatus (upval), u6 (val)
        u14.fireAnalyticsEvent(
            EventNames.PurchaseExperienceAttempt,
            {
                status = PurchaseExperienceStatus.NetworkError,
                universeId = u6.universeId,
                profileUserId = u6.userId,
            }
        )
    end

    local v6 = {u1}
    local u29 = React.useCallback(
        function() -- Line: 90; upvalues: u1 (val)
            u1.pop()
        end,
        v6
    )

    return React.createElement(
        PurchaseExperienceModal,
        {
            cancelPurchase = React.useCallback(
                function() -- Line: 94; upvalues: u14 (val), EventNames (upval), u6 (val), u29 (val)
                    u14.fireAnalyticsEvent(
                        EventNames.CancelPurchaseExperience,
                        {universeId = u6.universeId, profileUserId = u6.userId}
                    )

                    u29()
                end,
                {u29, u14, u6.universeId}
            ),
            experienceName = v2.name,
            price = u17.price,
            purchaseExperience = React.useCallback(
                function()
                    -- Line: 103
                    -- upvalues: u14 (val), EventNames (upval), u6 (val), u3 (val), PurchaseProductById (upval)
                    -- upvalues: u17 (val), Constants (upval), Promise (upval), u29 (val)
                    -- upvalues: PurchaseExperienceStatus (upval)
                    u14.fireAnalyticsEvent(
                        EventNames.PurchaseExperience,
                        {universeId = u6.universeId, profileUserId = u6.userId}
                    )

                    local function v1()
                        -- Line: 109
                        -- upvalues: u3 (upval), PurchaseProductById (upval), u17 (upval), Constants (upval)
                        return u3(
                            PurchaseProductById.API(
                                u17.productId,
                                {
                                    expectedCurrency = Constants.RobuxCurrency,
                                    expectedPrice = u17.price,
                                    expectedSellerId = u17.sellerId,
                                }
                            )
                        )
                    end

                    ;(((u3(
                        (PurchaseProductById.API(
                            u17.productId,
                            {
                                expectedCurrency = Constants.RobuxCurrency,
                                expectedPrice = u17.price,
                                expectedSellerId = u17.sellerId,
                            }
                        ))
                    )):andThen(function(a1) -- Line: 118; upvalues: Promise (upval)
                        local responseBody = a1.responseBody
                        return not (type(responseBody) ~= "table") and responseBody
                            or Promise.reject()
                    end)):andThen(function(a1)
                        -- Line: 122
                        -- upvalues: u29 (upval), u14 (upval), EventNames (upval), PurchaseExperienceStatus (upval)
                        -- upvalues: u6 (upval)
                        u29()

                        if a1.purchased then
                            u14.fireAnalyticsEvent(
                                EventNames.PurchaseExperienceAttempt,
                                {
                                    status = PurchaseExperienceStatus.Success,
                                    universeId = u6.universeId,
                                    profileUserId = u6.userId,
                                }
                            )
                            return
                        end

                        u14.fireAnalyticsEvent(
                            EventNames.PurchaseExperienceAttempt,
                            {
                                status = PurchaseExperienceStatus.PurchaseError,
                                universeId = u6.universeId,
                                profileUserId = u6.userId,
                            }
                        )
                    end)):catch(function(a1)
                        -- Line: 131
                        -- upvalues: u29 (upval), u14 (upval), EventNames (upval), PurchaseExperienceStatus (upval)
                        -- upvalues: u6 (upval)
                        u29()

                        u14.fireAnalyticsEvent(
                            EventNames.PurchaseExperienceAttempt,
                            {
                                status = PurchaseExperienceStatus.NetworkError,
                                universeId = u6.universeId,
                                profileUserId = u6.userId,
                            }
                        )
                    end)
                end,
                {u3, u17.productId, u17.price, u17.sellerId, u29}
            ),
            screenSize = v1,
        }
    )
end