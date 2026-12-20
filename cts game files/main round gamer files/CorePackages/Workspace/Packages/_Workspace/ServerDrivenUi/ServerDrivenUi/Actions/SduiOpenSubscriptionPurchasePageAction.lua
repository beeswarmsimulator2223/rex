-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenSubscriptionPurchasePageAction
-- Decompile time: 6.85 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local AppPage = (require(Parent.RobloxAppEnums)).AppPage
local DataHydration = require(Parent.DataHydration)
local FFlagSduiSubscriptionCellPostPurchaseSync = require(Parent.SharedFlags).FFlagSduiSubscriptionCellPostPurchaseSync
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

local function buildSubscriptionProductInfo(a1) -- Line: 20
    return {
        isForSale = true,
        name = a1.name or "",
        description = a1.description or "",
        iconImageAssetId = tonumber(a1.imageAssetId) or 0,
        subscriptionPeriod = a1.periodType or "",
        displayPrice = a1.priceDisplay or "",
        priceInRobux = tonumber(a1.priceInRobux),
        priceTier = tonumber(a1.priceTier) or 0,
        subscriptionProviderName = a1.creatorName or "",
        subscriptionProviderId = a1.universeId,
        subscriptionTargetKey = a1.subscriptionId,
    }
end

return function(a1, a2, a3)
    -- Line: 36
    -- upvalues: SduiErrorType (val), SduiActionType (val), buildSubscriptionProductInfo (val)
    -- upvalues: FFlagSduiSubscriptionCellPostPurchaseSync (val), DataHydration (val), AppPage (val)
    local logger = a3.dependencies.logger
    local appPage = a3.appPage
    local actionParams = a1 and a1.actionParams

    if actionParams == nil then
        logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParams",
                name = SduiActionType.OpenSubscriptionPurchasePage,
            },
            appPage
        )
        return
    end

    local subscriptionId = actionParams.subscriptionId
    local universeId = actionParams.universeId

    if typeof(subscriptionId) == "string" and subscriptionId ~= "" then
        if typeof(universeId) == "string" and universeId ~= "" then
            local v1 = actionParams.thumbnailString or ""
            local v2 = actionParams.isSubscribed == true
            local v3 = {
                subscriptionPurchaseProductInfo = buildSubscriptionProductInfo(actionParams),
                thumbnailString = v1,
                isSubScribed = v2,
                isSubscribed = v2,
                creatorName = actionParams.creatorName,
                creatorVerified = actionParams.creatorVerified,
                onPurchaseSuccess = if not FFlagSduiSubscriptionCellPostPurchaseSync then
                    nil
                else
                    function() -- Line: 86; upvalues: DataHydration (upval), subscriptionId (val)
                        DataHydration.Game.getGameSubscriptionStore(false).updateGameSubscriptionInfo(
                            subscriptionId,
                            {isSubscribed = true}
                        )
                    end,
            }

            ;(a3.dependencies.getNavigation()).push(
                AppPage.SubscriptionPurchase,
                {extraProps = v3}
            )

            return
        end

        logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing or invalid universeId",
                propName = "universeId",
                name = SduiActionType.OpenSubscriptionPurchasePage,
            },
            appPage
        )

        return
    end

    logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            message = "Missing or invalid subscriptionId",
            propName = "subscriptionId",
            name = SduiActionType.OpenSubscriptionPurchasePage,
        },
        appPage
    )
end