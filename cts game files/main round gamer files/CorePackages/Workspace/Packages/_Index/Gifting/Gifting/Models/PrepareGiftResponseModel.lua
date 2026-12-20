-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Models.PrepareGiftResponseModel
-- Decompile time: 4.63 ms

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local t = require(Parent.t)
local GiftModelUtils = require(Gifting.Models.GiftModelUtils)

require(Gifting.Types)

local u19 = t.interface({priceInRobux = t.number})
local u24 = t.interface({robuxDiscountAmount = t.number, robuxDiscountPercentage = t.number})
local u30 = t.interface({
    originalPrice = t.number,
    totalDiscountPercentage = t.number,
    totalDiscountAmount = t.number,
})
local u34 = t.interface({userId = t.number})
local u41 = t.interface({
    remaining = t.number,
    granted = t.number,
    startTimeMs = t.number,
    endTimeMs = t.number,
})
local u47 = t.interface({
    purchaseGiftRequest = t.any,
    totalPriceInRobux = t.number,
    senderRobuxBalance = t.number,
})

local function formatItemDetail(a1) -- Line: 92; upvalues: u19 (val), GiftModelUtils (val)
    local v1, v2 = u19(a1)

    if not v1 then
        return nil, (("item: %*"):format(v2))
    end

    local v3, v4 = GiftModelUtils.formatItem(a1.item)

    if v3 == nil then
        return nil, v4
    end

    return {
        item = v3,
        name = a1.name or "",
        thumbnailUrl = a1.thumbnailUrl or "",
        priceInRobux = a1.priceInRobux,
    }
end

local function formatDiscountDetail(a1) -- Line: 111; upvalues: u24 (val)
    local v1, v2 = u24(a1)

    if not v1 then
        return nil, (("discount: %*"):format(v2))
    end

    return {
        robuxDiscountAmount = a1.robuxDiscountAmount,
        robuxDiscountPercentage = a1.robuxDiscountPercentage,
        discountCampaign = a1.discountCampaign or "",
        localizedDiscountAttribution = a1.localizedDiscountAttribution or "",
    }
end

local function formatDiscountInformation(a1)
    -- Line: 125
    -- upvalues: u30 (val), GiftModelUtils (val), formatDiscountDetail (val)
    local v1, v2 = u30(a1)

    if not v1 then
        return nil, (("discountInformation: %*"):format(v2))
    end

    local v3, v4 = GiftModelUtils.formatList(
        "discounts",
        a1.discounts or {},
        formatDiscountDetail
    )

    if v3 == nil then
        return nil, v4
    end

    return {
        originalPrice = a1.originalPrice,
        totalDiscountPercentage = a1.totalDiscountPercentage,
        totalDiscountAmount = a1.totalDiscountAmount,
        discounts = v3,
    }
end

local function formatRecipientInfo(a1) -- Line: 144; upvalues: u34 (val)
    local v1, v2 = u34(a1)

    if not v1 then
        return nil, (("recipient: %*"):format(v2))
    end

    return {
        userId = a1.userId,
        displayName = a1.displayName or "",
        thumbnailUrl = a1.thumbnailUrl or "",
    }
end

local function formatFreeAllowance(a1) -- Line: 157; upvalues: u41 (val)
    local v1, v2 = u41(a1)

    if not v1 then
        return nil, (("freeAllowance: %*"):format(v2))
    end

    return {
        remaining = a1.remaining,
        granted = a1.granted,
        startTimeMs = a1.startTimeMs,
        endTimeMs = a1.endTimeMs,
    }
end

return {
    format = function(self)
        -- Line: 173
        -- upvalues: u47 (val), GiftModelUtils (val), formatItemDetail (val), u34 (val), formatDiscountInformation (val)
        -- upvalues: u41 (val)
        local v1, v2, v3, v4
        local v5, v6 = u47(self)

        if not v5 then
            return nil, v6
        end

        local v7, v8 = GiftModelUtils.formatList("items", self.items, formatItemDetail)

        if v7 == nil then
            return nil, v8
        end

        local recipient = self.recipient
        local v9, v10 = u34(recipient)

        if v9 then
            v2 = {
                userId = recipient.userId,
                displayName = recipient.displayName or "",
                thumbnailUrl = recipient.thumbnailUrl or "",
            }
            v3 = nil
        else
            v2 = nil
            v3 = ("recipient: %*"):format(v10)
        end

        if v2 == nil then
            return nil, v3
        end

        v4, v9 = GiftModelUtils.formatUserRelationshipDetail(self.userRelationshipDetail)

        if v4 == nil then
            return nil, v9
        end

        if self.discountInformation ~= nil then
            local v11
            v11, v1 = formatDiscountInformation(self.discountInformation)

            if v11 == nil then
                return nil, v1
            end
        end

        if self.freeAllowance ~= nil then
            local v12
            local freeAllowance = self.freeAllowance
            local v13, v14 = u41(freeAllowance)

            if v13 then
                v1 = {
                    remaining = freeAllowance.remaining,
                    granted = freeAllowance.granted,
                    startTimeMs = freeAllowance.startTimeMs,
                    endTimeMs = freeAllowance.endTimeMs,
                }
                v12 = nil
            else
                v1 = nil
                v12 = ("freeAllowance: %*"):format(v14)
            end

            if v1 == nil then
                return nil, v12
            end
        end

        return {
            purchaseGiftRequest = self.purchaseGiftRequest,
            items = v7,
            totalPriceInRobux = self.totalPriceInRobux,
            discountInformation = nil,
            senderRobuxBalance = self.senderRobuxBalance,
            recipient = v2,
            userRelationshipDetail = v4,
            freeAllowance = nil,
        }
    end,
}