-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Models.AcceptTransferModel
-- Decompile time: 6.35 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent

require(CurrencyTransfers.types)

local t = require(Parent.t)
local u12 = {}

function u12.new(a1) -- Line: 15; upvalues: u12 (val)
    assert((u12.isValid(a1)))

    u12.__index = u12
    setmetatable(a1, u12)

    return a1
end

function u12.mock(a1) -- Line: 27; upvalues: CurrencyTransfers (val), u12 (val)
    local v1 = a1 or {}
    local TransferStatus = require(CurrencyTransfers.Enums.TransferStatus)
    local new = u12.new
    local v2 = {}
    local robuxTransfer = v1.robuxTransfer
        or {
            transferId = 123456,
            transferAmount = 100,
            creationTime = "2025-01-01T00:00:00Z",
            requireRecipientAction = false,
            sender = {type = 1, targetId = 100, targetName = "SenderUser", targetDisplayName = "Sender Display"},
            recipient = {
                type = 1,
                targetId = 200,
                targetName = "RecipientUser",
                targetDisplayName = "Recipient Display",
            },
            status = TransferStatus.Completed,
        }
    v2.robuxTransfer = robuxTransfer
    v2.isAlreadyAccepted = if v1.isAlreadyAccepted == nil then false else v1.isAlreadyAccepted

    return (new(v2))
end

function u12.format(a1) -- Line: 57; upvalues: CurrencyTransfers (val), u12 (val)
    local robuxTransfer = a1.robuxTransfer or a1.RobuxTransfer
    local isAlreadyAccepted = if a1.isAlreadyAccepted == nil then
        a1.IsAlreadyAccepted == true
    else
        a1.isAlreadyAccepted
    local TransferStatus = require(CurrencyTransfers.Enums.TransferStatus)

    if not robuxTransfer then
        error("AcceptTransferModel.format: robuxTransfer is missing from response")
    end

    local new = u12.new
    local v1 = {isAlreadyAccepted = isAlreadyAccepted}
    local v2 = {}
    local transferId = robuxTransfer.transferId or robuxTransfer.TransferId
    v2.transferId = transferId
    local v3 = {}
    local type = robuxTransfer.sender.type or robuxTransfer.Sender.Type
    v3.type = type
    local targetId = robuxTransfer.sender.targetId or robuxTransfer.Sender.TargetId
    v3.targetId = targetId
    local targetName = robuxTransfer.sender.targetName or robuxTransfer.Sender.TargetName
    v3.targetName = targetName
    local targetDisplayName = robuxTransfer.sender.targetDisplayName
        or robuxTransfer.Sender.TargetDisplayName
    v3.targetDisplayName = targetDisplayName
    v2.sender = v3
    v3 = {}
    local type_2 = robuxTransfer.recipient.type or robuxTransfer.Recipient.Type
    v3.type = type_2
    local targetId_2 = robuxTransfer.recipient.targetId or robuxTransfer.Recipient.TargetId
    v3.targetId = targetId_2
    local targetName_2 = robuxTransfer.recipient.targetName
        or robuxTransfer.Recipient.TargetName
    v3.targetName = targetName_2
    local targetDisplayName_2 = robuxTransfer.recipient.targetDisplayName
        or robuxTransfer.Recipient.TargetDisplayName
    v3.targetDisplayName = targetDisplayName_2
    v2.recipient = v3
    local transferAmount = robuxTransfer.transferAmount or robuxTransfer.TransferAmount
    v2.transferAmount = transferAmount
    local receivingAmount = robuxTransfer.receivingAmount or robuxTransfer.ReceivingAmount
    v2.receivingAmount = receivingAmount
    local creationTime = robuxTransfer.creationTime or robuxTransfer.CreationTime
    v2.creationTime = creationTime
    local requireRecipientAction = robuxTransfer.requireRecipientAction
        or robuxTransfer.RequireRecipientAction
    v2.requireRecipientAction = requireRecipientAction
    local fromValue = TransferStatus.fromValue
    local status = robuxTransfer.status or robuxTransfer.Status
    local Completed = fromValue(status) or TransferStatus.Completed
    v2.status = Completed
    v1.robuxTransfer = v2

    return (new(v1))
end

u12.isValid = t.strictInterface({robuxTransfer = t.table, isAlreadyAccepted = t.boolean})

return u12