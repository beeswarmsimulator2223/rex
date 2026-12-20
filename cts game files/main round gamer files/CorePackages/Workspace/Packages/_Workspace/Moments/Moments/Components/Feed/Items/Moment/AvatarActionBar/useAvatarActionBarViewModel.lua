-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.AvatarActionBar.useAvatarActionBarViewModel
-- Decompile time: 10.55 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Localization = require(Parent.Localization)
local SharedFlags = require(Parent.SharedFlags)
local SignalsReact = require(Parent.SignalsReact)
local LocalizationService = game:GetService("LocalizationService")
local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState
local createAppActiveDurationTimer = require(Moments.Analytics.createAppActiveDurationTimer)
local useAvatarLook = require(Moments.Hooks.useAvatarLook)
local FeedContext = require(Moments.Components.Feed.FeedContext)
local MomentContext = require(script.Parent.Parent.MomentContext)
local SignalActionType = require(Moments.Enums.SignalActionType)
local useMomentsHost = require(Moments.MomentsHostContext).useMomentsHost

require(script.Parent.AvatarActionBar)

local FFlagAXEnableUnifiedLoggingAvatarMoment = SharedFlags.FFlagAXEnableUnifiedLoggingAvatarMoment
local FFlagMomentsAvatarRecommendationActions = SharedFlags.FFlagMomentsAvatarRecommendationActions
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsHideUnavailableAvatarActionBar = require(Moments.Flags.FFlagMomentsHideUnavailableAvatarActionBar)
local FFlagMomentsAvatarActionBarOutfitThumbnail = require(Moments.Flags.FFlagMomentsAvatarActionBarOutfitThumbnail)

local function getLookThumbnail(a1) -- Line: 36; types: a1: string
    return (("rbxthumb://type=Look&id=%*&w=%*&h=%*"):format(a1, 150, 150))
end

local function getOutfitThumbnail(a1) -- Line: 41; types: a1: number
    return (("rbxthumb://type=Outfit&id=%*&w=%*&h=%*&includeBackground=true"):format(a1, 150, 150))
end

return function(a1)
    -- Line: 52
    -- upvalues: MomentContext (val), FFlagMomentsRenderAvatarPostsInFeed (val), useMomentsHost (val)
    -- upvalues: FFlagMomentsAvatarRecommendationActions (val), FeedContext (val), useAvatarLook (val)
    -- upvalues: useSignalState (val), useLocalization (val), FFlagMomentsHideUnavailableAvatarActionBar (val)
    -- upvalues: FFlagMomentsAvatarActionBarOutfitThumbnail (val), Localization (val), LocalizationService (val)
    -- upvalues: FFlagAXEnableUnifiedLoggingAvatarMoment (val), createAppActiveDurationTimer (val)
    -- upvalues: SignalActionType (val)
    -- types: a1: table
    local store = MomentContext.useMoment().store
    local u7 = store.getData(false)
    local outfit = if not FFlagMomentsRenderAvatarPostsInFeed then
        nil
    else
        if u7.kind ~= "avatar" then nil else u7.outfit
    local outfitId = if u7.kind ~= "experience" then
        if outfit == nil then
            nil
        else
            if outfit.source.type ~= "outfit" then nil else outfit.source.id
    else
        u7.outfitId
    local openAvatarLookTryOn = useMomentsHost().openAvatarLookTryOn
    local u29 = if not FFlagMomentsAvatarRecommendationActions then nil else FeedContext.useFeedOptional()
    local v1 = useAvatarLook(outfitId)
    local v2 = useSignalState(store.getIsModerated)
    local v3 = if outfit == nil or outfit.source.type ~= "look" then
        nil
    else
        {
            lookId = outfit.source.id,
            totalPrice = outfit.price,
            itemCount = outfit.itemCount,
        }
    local look = v3 or v1.look
    local v4 = useLocalization({
        shop = "Feature.Avatar.Action.Shop",
        itemCount = {
            "Feature.Catalog.Label.TotalItemsParenthesis",
            itemCount = if look == nil then 0 else look.itemCount,
        },
    })
    local lookId = if look == nil then nil else look.lookId
    local v5 = {LayoutOrder = a1.LayoutOrder}
    local v6 = FFlagMomentsHideUnavailableAvatarActionBar

    if v6 then
        v6 = false

        if u7.kind == "avatar" then
            v6 = false

            if v3 == nil then
                v6 = v1.status == "Unavailable"
            end
        end
    end

    v5.hasLookError = v6
    v5.isLoading = if v3 == nil then v1.status ~= "Ready" else false
    v5.thumbnailImage = if not FFlagMomentsAvatarActionBarOutfitThumbnail then
        if lookId == nil then nil else ("rbxthumb://type=Look&id=%*&w=%*&h=%*"):format(lookId, 150, 150)
    else
        if outfitId == nil then
            if lookId == nil then nil else ("rbxthumb://type=Look&id=%*&w=%*&h=%*"):format(lookId, 150, 150)
        else
            ("rbxthumb://type=Outfit&id=%*&w=%*&h=%*&includeBackground=true"):format(outfitId, 150, 150)
    v5.priceText = if look == nil then
        nil
    else
        if look.totalPrice == nil then
            nil
        else
            Localization.NumberLocalization.localize(look.totalPrice, LocalizationService.RobloxLocaleId)
    v5.itemCountText = v4.itemCount
    v5.shopText = v4.shop
    v5.showShopButton = openAvatarLookTryOn ~= nil
    v5.isShopDisabled = v2

    function v5.onShop()
        -- Line: 101
        -- upvalues: openAvatarLookTryOn (val), lookId (val), FFlagMomentsAvatarRecommendationActions (upval), u7 (val)
        -- upvalues: u29 (val), FFlagAXEnableUnifiedLoggingAvatarMoment (upval), outfitId (val)
        -- upvalues: createAppActiveDurationTimer (upval), SignalActionType (upval)
        if openAvatarLookTryOn ~= nil and lookId ~= nil then
            if FFlagMomentsAvatarRecommendationActions then
                local function logAvatarAction(a1, a2)
                    -- Line: 104
                    -- upvalues: u7 (upval), u29 (upval)
                    -- types: a2: table
                    local feedItemId = u7.feedItemId

                    if u29 ~= nil and feedItemId ~= nil and feedItemId ~= "" then
                        local success, err = pcall(function()
                            -- Line: 112
                            -- upvalues: u29 (upval), a1 (val), feedItemId (val), u7 (upval), a2 (val)
                            u29.logAction(
                                a1,
                                {
                                    itemId = feedItemId,
                                    tracingId = u7.feedSessionId,
                                    contentType = u7.contentType,
                                },
                                a2
                            )
                        end)

                        if not success then
                            warn("Failed to log avatar recommendation action event", err)
                        end
                    end
                end

                openAvatarLookTryOn(
                    lookId,
                    {
                        feedItemId = if not FFlagAXEnableUnifiedLoggingAvatarMoment then nil else u7.feedItemId,
                        feedSessionId = if not FFlagAXEnableUnifiedLoggingAvatarMoment then nil else u7.feedSessionId,
                        outfitId = if not FFlagAXEnableUnifiedLoggingAvatarMoment then nil else outfitId,
                        startDurationTimer = createAppActiveDurationTimer,
                        onAvatarOutfitTryOn = function(a1)
                            -- Line: 129
                            -- upvalues: logAvatarAction (val), SignalActionType (upval)
                            -- types: a1: number
                            logAvatarAction(
                                SignalActionType.AvatarOutfitTryOn,
                                {avatarOutfitTryOnDurationSeconds = a1}
                            )
                        end,
                        onAvatarOutfitBuyScreenOpen = function(a1)
                            -- Line: 134
                            -- upvalues: logAvatarAction (val), SignalActionType (upval)
                            -- types: a1: number
                            logAvatarAction(
                                SignalActionType.AvatarOutfitBuyScreenOpen,
                                {avatarOutfitBuyScreenOpenDurationSeconds = a1}
                            )
                        end,
                        onPurchase = function(a1)
                            -- Line: 139
                            -- upvalues: logAvatarAction (val), SignalActionType (upval)
                            -- types: a1: number?
                            logAvatarAction(
                                SignalActionType.Purchase,
                                if a1 == nil then {} else {robuxSpent = a1}
                            )
                        end,
                    }
                )

                return
            end

            if FFlagAXEnableUnifiedLoggingAvatarMoment then
                openAvatarLookTryOn(
                    lookId,
                    {
                        feedItemId = u7.feedItemId,
                        feedSessionId = u7.feedSessionId,
                        outfitId = outfitId,
                    }
                )
                return
            end

            openAvatarLookTryOn(lookId)
        end
    end

    return v5
end