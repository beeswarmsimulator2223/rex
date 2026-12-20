-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Models.CanGiftResponseModel
-- Decompile time: 1.45 ms

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local t = require(Parent.t)
local GiftEligibility = require(Gifting.Enums.GiftEligibility)
local RequiredAction = require(Gifting.Enums.RequiredAction)
local GiftModelUtils = require(Gifting.Models.GiftModelUtils)

require(Gifting.Types)

local u27 = t.interface({isGiftable = t.boolean})

local function formatItemGiftability(a1) -- Line: 31; upvalues: u27 (val), GiftModelUtils (val)
    local v1, v2 = u27(a1)

    if not v1 then
        return nil, (("item giftability: %*"):format(v2))
    end

    local v3, v4 = GiftModelUtils.formatItem(a1.item)

    if v3 == nil then
        return nil, v4
    end

    return {item = v3, isGiftable = a1.isGiftable}
end

return {
    format = function(self)
        -- Line: 50
        -- upvalues: GiftEligibility (val), GiftModelUtils (val), RequiredAction (val), formatItemGiftability (val)
        local v1 = GiftEligibility.fromValue(self.eligibility)

        if v1 == nil then
            return nil, GiftModelUtils.invalidField("eligibility", self.eligibility)
        end

        local v2 = RequiredAction.fromValues(
            self.requiredActions or {}
        )

        if v2 == nil then
            return nil, GiftModelUtils.invalidField("requiredActions", self.requiredActions)
        end

        local v3, v4 = GiftModelUtils.formatList(
            "items",
            self.items or {},
            formatItemGiftability
        )

        if v3 == nil then
            return nil, v4
        end

        return {eligibility = v1, requiredActions = v2, items = v3}
    end,
}