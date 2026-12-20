-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Models.GetTransferByIdModel
-- Decompile time: 2.14 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent

require(CurrencyTransfers.types)

local t = require(Parent.t)
local u12 = {}

function u12.new(a1) -- Line: 14; upvalues: u12 (val)
    assert((u12.isValid(a1)))

    u12.__index = u12
    setmetatable(a1, u12)

    return a1
end

function u12.mock(a1) -- Line: 26; upvalues: CurrencyTransfers (val), u12 (val)
    local TransferStatus = require(CurrencyTransfers.Enums.TransferStatus)
    local new = u12.new
    local v1 = {}
    local transfer = (a1 or {}).transfer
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
    v1.transfer = transfer

    return (new(v1))
end

local function formatRobuxTransfer(a1) -- Line: 56; upvalues: CurrencyTransfers (val)
    local TransferStatus = require(CurrencyTransfers.Enums.TransferStatus)
    local sender = a1.sender
    local recipient = a1.recipient
    local v1 = {
        transferId = a1.transferId,
        sender = {
            type = sender.type,
            targetId = sender.targetId,
            targetName = sender.targetName,
            targetDisplayName = sender.targetDisplayName,
        },
        recipient = {
            type = recipient.type,
            targetId = recipient.targetId,
            targetName = recipient.targetName,
            targetDisplayName = recipient.targetDisplayName,
        },
        transferAmount = a1.transferAmount,
        creationTime = a1.creationTime,
        requireRecipientAction = a1.requireRecipientAction,
    }
    local Completed = TransferStatus.fromValue(a1.status) or TransferStatus.Completed
    v1.status = Completed

    return v1
end

function u12.format(a1) -- Line: 81; upvalues: u12 (val), formatRobuxTransfer (val)
    local transfer = a1.transfer

    if not transfer then
        error("GetTransferByIdModel.format: transfer is missing from response")
    end

    return (u12.new({transfer = formatRobuxTransfer(transfer)}))
end

u12.isValid = t.strictInterface({transfer = t.table})

return u12