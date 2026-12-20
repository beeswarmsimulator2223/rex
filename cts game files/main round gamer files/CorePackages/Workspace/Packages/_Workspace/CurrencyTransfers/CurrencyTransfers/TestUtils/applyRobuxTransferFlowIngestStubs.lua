-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.TestUtils.applyRobuxTransferFlowIngestStubs
-- Decompile time: 2.99 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local TransferDirection = require(CurrencyTransfers.Enums.TransferDirection)
local PromptState = require(CurrencyTransfers.Enums.PromptState)

return function(a1, a2)
    -- Line: 15
    -- upvalues: TransferDirection (val), PromptState (val)
    -- types: a1: table, a2: table?
    local direction = if not a2 then
        TransferDirection.Send
    else
        if a2.direction == nil then TransferDirection.Send else a2.direction

    local function stubIfNil(a1_2, a2) -- Line: 18; upvalues: a1 (val); types: a1_2: string, a2: function
        if a1[a1_2] == nil then
            a1[a1_2] = a2
        end
    end

    if a1.getDirection == nil then
        function a1.getDirection() -- Line: 24; upvalues: direction (val)
            return direction
        end
    end

    if a1.getRecipient == nil then
        function a1.getRecipient() -- Line: 27
            return nil
        end
    end

    if a1.getRecipientUserId == nil then
        function a1.getRecipientUserId() -- Line: 30
            return 0
        end
    end

    if a1.getSender == nil then
        function a1.getSender() -- Line: 33
            return nil
        end
    end

    if a1.getTransferRequestId == nil then
        function a1.getTransferRequestId() -- Line: 36
            return nil
        end
    end

    if a1.getSelectedAmount == nil then
        function a1.getSelectedAmount() -- Line: 39
            return nil
        end
    end

    if a1.getRobuxTransfer == nil then
        function a1.getRobuxTransfer() -- Line: 42
            return nil
        end
    end

    if a1.getTransferOrigination == nil then
        function a1.getTransferOrigination() -- Line: 45
            return nil
        end
    end

    if a1.getPromptState == nil then
        function a1.getPromptState() -- Line: 48; upvalues: PromptState (upval)
            return PromptState.Unspecified
        end
    end

    if a1.getTransferClientSessionId == nil then
        function a1.getTransferClientSessionId() -- Line: 51
            return ""
        end
    end

    if a1.getBalanceReceivedFromApi == nil then
        function a1.getBalanceReceivedFromApi() -- Line: 54
            return false
        end
    end

    if a1.getRobuxBalanceAmount == nil then
        function a1.getRobuxBalanceAmount() -- Line: 57
            return 0
        end
    end

    if a1.getNetworkImpl == nil then
        function a1.getNetworkImpl() -- Line: 60
            return nil
        end
    end

    if a1.triggerOnPromptOptimisticHide == nil then
        function a1.triggerOnPromptOptimisticHide() -- Line: 63
            return nil
        end
    end

    if a1.triggerOnPromptDismissCommitted == nil then
        function a1.triggerOnPromptDismissCommitted() -- Line: 66
            return nil
        end
    end
end