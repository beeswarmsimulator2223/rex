-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Models.PendingGiftsResponseModel
-- Decompile time: 2.41 ms

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local t = require(Parent.t)
local GiftModelUtils = require(Gifting.Models.GiftModelUtils)

require(Gifting.Types)

local u19 = t.interface({giftId = GiftModelUtils.nonEmptyString})

local function formatPendingGiftItem(a1) -- Line: 32; upvalues: t (val), GiftModelUtils (val)
    local v1, v2 = t.table(a1)

    if not v1 then
        return nil, (("item: %*"):format(v2))
    end

    local v3, v4 = GiftModelUtils.formatItem(a1.item)

    if v3 == nil then
        return nil, v4
    end

    return {item = v3, thumbnailUrl = a1.thumbnailUrl or ""}
end

local function formatPendingGift(a1)
    -- Line: 49
    -- upvalues: u19 (val), GiftModelUtils (val), formatPendingGiftItem (val)
    local v1, v2 = u19(a1)

    if not v1 then
        return nil, (("gift: %*"):format(v2))
    end

    local v3, v4 = GiftModelUtils.formatGiftSenderInfo(a1.sender)

    if v3 == nil then
        return nil, v4
    end

    local v5, v6 = GiftModelUtils.formatList("items", a1.items, formatPendingGiftItem)

    if v5 == nil then
        return nil, v6
    end

    return {giftId = a1.giftId, sender = v3, items = v5}
end

return {
    format = function(self) -- Line: 74; upvalues: GiftModelUtils (val), formatPendingGift (val)
        local v1, v2 = GiftModelUtils.formatList(
            "gifts",
            self.gifts or {},
            formatPendingGift
        )

        if v1 == nil then
            return nil, v2
        end

        return {gifts = v1, nextCursor = self.nextCursor}
    end,
}