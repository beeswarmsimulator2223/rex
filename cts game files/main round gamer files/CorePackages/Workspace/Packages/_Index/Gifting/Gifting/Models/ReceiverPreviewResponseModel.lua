-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Models.ReceiverPreviewResponseModel
-- Decompile time: 1.79 ms

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local t = require(Parent.t)
local GiftModelUtils = require(Gifting.Models.GiftModelUtils)

require(Gifting.Types)

local u21 = t.interface({
    giftId = GiftModelUtils.nonEmptyString,
    acceptGiftRequest = t.any,
    rejectGiftRequest = t.any,
})

local function formatReceiverPreviewItem(a1) -- Line: 35; upvalues: t (val), GiftModelUtils (val)
    local v1, v2 = t.table(a1)

    if not v1 then
        return nil, (("item: %*"):format(v2))
    end

    local v3, v4 = GiftModelUtils.formatItem(a1.item)

    if v3 == nil then
        return nil, v4
    end

    return {item = v3, name = a1.name or "", thumbnailUrl = a1.thumbnailUrl or ""}
end

return {
    format = function(self) -- Line: 55; upvalues: u21 (val), GiftModelUtils (val), formatReceiverPreviewItem (val)
        local v1, v2 = u21(self)

        if not v1 then
            return nil, v2
        end

        local v3, v4 = GiftModelUtils.formatGiftSenderInfo(self.sender)

        if v3 == nil then
            return nil, v4
        end

        local v5, v6 = GiftModelUtils.formatList("items", self.items, formatReceiverPreviewItem)

        if v5 == nil then
            return nil, v6
        end

        local v7, v8 = GiftModelUtils.formatUserRelationshipDetail(self.userRelationshipDetail)

        if v7 == nil then
            return nil, v8
        end

        return {
            giftId = self.giftId,
            sender = v3,
            items = v5,
            userRelationshipDetail = v7,
            acceptGiftRequest = self.acceptGiftRequest,
            rejectGiftRequest = self.rejectGiftRequest,
        }
    end,
}