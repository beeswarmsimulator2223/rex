-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Utils.buildRobuxTransferFlowPayload
-- Decompile time: 2.18 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Players = game:GetService("Players")

require(CurrencyTransfers.Stores.createTransferStore)

local TransferDirection = require(CurrencyTransfers.Enums.TransferDirection)

return function(a1, a2) -- Line: 10; upvalues: Players (val), TransferDirection (val); types: a2: string
    local v1
    local LocalPlayer = Players.LocalPlayer
    local UserId = if not LocalPlayer then 0 else LocalPlayer.UserId
    local v2 = a1.getDirection(false)
    local targetId_2 = 0
    local targetId = 0

    if v2 == TransferDirection.Send then
        targetId_2 = UserId
        v1 = a1.getRecipient(false)
        targetId = if not v1 then a1.getRecipientUserId(false) else v1.targetId
    elseif v2 == TransferDirection.Receive then
        targetId = UserId
        v1 = a1.getSender(false)
        targetId_2 = if not v1 then 0 else v1.targetId
    end

    v1 = a1.getTransferRequestId(false)
    local v3 = a1.getSelectedAmount(false)
    local v4 = a1.getRobuxTransfer(false)
    local transferAmount = v3

    if transferAmount == nil and v4 then
        transferAmount = v4.transferAmount
    end

    local v5 = nil
    local GameId = game.GameId

    if GameId > 0 then
        v5 = GameId
    end

    local v6 = a1.getTransferOrigination(false)
    local v7 = if not v2 then "" else tostring(v2)
    local v8 = if not v6 then "" else tostring(v6)
    local v9 = {
        transfer_request_id = v1 or "",
        transfer_client_session_id = a1.getTransferClientSessionId(false),
        event_name = a2,
        sender_user_id = targetId_2,
        recipient_user_id = targetId,
        transfer_amount = transferAmount,
        transfer_prompt_state = tostring((a1.getPromptState(false))),
        transfer_origination = v8,
        transfer_direction = v7,
        ingest_timestamp_milliseconds = DateTime.now().UnixTimestampMillis,
    }

    if v2 == TransferDirection.Send and a1.getBalanceReceivedFromApi(false) then
        v9.user_balance = a1.getRobuxBalanceAmount(false)
    end

    if v5 ~= nil then
        v9.universe_id = v5
    end

    return v9
end