-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Models.GiftErrorModel
-- Decompile time: 1.39 ms

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local t = require(Parent.t)
local AmpRecourseAction = require(Gifting.Enums.AmpRecourseAction)
local FailureReason = require(Gifting.Enums.FailureReason)
local GiftModelUtils = require(Gifting.Models.GiftModelUtils)

require(Gifting.Types)

local function formatInvalidItems(a1) -- Line: 34; upvalues: t (val), GiftModelUtils (val)
    local v1

    if not t.table(a1) then
        return nil
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = if not t.table(j) then nil else GiftModelUtils.formatItem(j.item)

        if v1 ~= nil then
            table.insert(
                v2,
                {item = v1, reason = j.reason}
            )
        end
    end

    return v2
end

return {
    format = function(a1, a2, a3)
        -- Line: 54
        -- upvalues: FailureReason (val), AmpRecourseAction (val), formatInvalidItems (val)
        -- types: a2: number?, a3: string?
        return {
            failureReason = FailureReason.fromValue(a1.failureReason),
            ampFeatureCheck = a1.ampFeatureCheck,
            ampRecourseActions = AmpRecourseAction.fromValues(a1.ampRecourseActions),
            invalidItems = formatInvalidItems(a1.invalidItems),
            purchaseGiftRequest = a1.purchaseGiftRequest,
            acceptGiftRequest = a1.acceptGiftRequest,
            status = a2,
            errorMessage = a3,
        }
    end,
    invalidRequest = function(a1) -- Line: 67; upvalues: FailureReason (val); types: a1: string?
        return {failureReason = FailureReason.InvalidInput, errorMessage = a1}
    end,
}