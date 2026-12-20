-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Models.InitiateTransferModel
-- Decompile time: 4.34 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent

require(CurrencyTransfers.types)

local t = require(Parent.t)
local FFlagShowRemainingTransfersForNonPlus = require(CurrencyTransfers.Flags.FFlagShowRemainingTransfersForNonPlus)
local TransferBenefitSource = require(CurrencyTransfers.Enums.TransferBenefitSource)
local u20 = {}

function u20.new(a1) -- Line: 29; upvalues: u20 (val)
    assert((u20.isValid(a1)))

    u20.__index = u20
    setmetatable(a1, u20)

    return a1
end

function u20.mock(a1) -- Line: 41; upvalues: u20 (val)
    local v1 = a1 or {}
    local robuxTransfer = v1.robuxTransfer or {}

    return (u20.new({
        transferRequestId = v1.transferRequestId or "RXT-1234567890",
        robuxTransfer = {
            transferId = robuxTransfer.transferId or 1234567890,
            sender = robuxTransfer.sender
                or {targetDisplayName = "MockSender", targetId = 0, targetName = "mock", type = 1},
            recipient = robuxTransfer.recipient
                or {targetDisplayName = "MockRecipient", targetId = 0, targetName = "mock", type = 1},
        },
        userRelationshipDetail = v1.userRelationshipDetail or {mutualFriendsCount = 0, userAccountSinceYear = 0, areFriends = false},
        senderRobuxBalance = v1.senderRobuxBalance or 0,
    }))
end

function u20.format(a1)
    -- Line: 78
    -- upvalues: u20 (val), FFlagShowRemainingTransfersForNonPlus (val), TransferBenefitSource (val)
    local robuxTransfer = a1.robuxTransfer
    local sender = robuxTransfer.sender
    local v1 = if not sender then
        {targetDisplayName = "", targetId = 0, targetName = "", type = 0}
    else
        {
            targetDisplayName = sender.targetDisplayName,
            targetId = sender.targetId,
            targetName = sender.targetName,
            type = sender.type,
        }
    local new = u20.new
    local v2 = {transferRequestId = a1.transferRequestId}
    v2.robuxTransfer = {
        transferId = robuxTransfer.transferId,
        sender = v1,
        recipient = {
            targetDisplayName = robuxTransfer.recipient.targetDisplayName,
            targetId = robuxTransfer.recipient.targetId,
            targetName = robuxTransfer.recipient.targetName,
            type = robuxTransfer.recipient.type,
        },
    }
    v2.senderRobuxBalance = a1.senderRobuxBalance
    v2.minimumTransferAmount = a1.minimumTransferAmount
    v2.maximumTransferAmount = a1.maximumTransferAmount
    v2.userRelationshipDetail = {
        friendSinceYear = a1.userRelationshipDetail.friendSinceYear,
        friendSinceDate = a1.userRelationshipDetail.friendSinceDate,
        mutualFriendsCount = a1.userRelationshipDetail.mutualFriendsCount,
        userAccountSinceYear = a1.userRelationshipDetail.userAccountSinceYear,
        areFriends = a1.userRelationshipDetail.areFriends,
    }
    v2.transferBenefitSource = if not FFlagShowRemainingTransfersForNonPlus then
        nil
    else
        TransferBenefitSource.fromValue(a1.benefitSource)
    v2.numFreeTransfersRemaining = if not FFlagShowRemainingTransfersForNonPlus then
        nil
    else
        if type(a1.numFreeTransfersRemaining) ~= "number" then
            nil
        else
            a1.numFreeTransfersRemaining

    return (new(v2))
end

u20.isValid = t.strictInterface({
    transferRequestId = t.string,
    robuxTransfer = t.strictInterface({
        transferId = t.number,
        sender = t.strictInterface({
            targetDisplayName = t.string,
            targetId = t.number,
            targetName = t.string,
            type = t.number,
        }),
        recipient = t.strictInterface({
            targetDisplayName = t.string,
            targetId = t.number,
            targetName = t.string,
            type = t.number,
        }),
    }),
    userRelationshipDetail = t.strictInterface({
        friendSinceYear = t.optional(t.number),
        friendSinceDate = t.optional(
            t.strictInterface({year = t.number, month = t.number, day = t.number})
        ),
        mutualFriendsCount = t.number,
        userAccountSinceYear = t.number,
        areFriends = t.boolean,
    }),
    senderRobuxBalance = t.number,
    minimumTransferAmount = t.optional(t.number),
    maximumTransferAmount = t.optional(t.number),
    transferBenefitSource = t.optional(t.string),
    numFreeTransfersRemaining = t.optional(t.number),
})

return u20