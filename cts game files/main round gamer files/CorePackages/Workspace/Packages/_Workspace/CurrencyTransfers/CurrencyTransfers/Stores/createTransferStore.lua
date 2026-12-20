-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Stores.createTransferStore
-- Decompile time: 5.58 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local Signals = require(Parent.Signals)
local PromptState = require(CurrencyTransfers.Enums.PromptState)

require(CurrencyTransfers.types)
require(CurrencyTransfers.Enums.TransferDirection)
require(CurrencyTransfers.Enums.TransferOrigination)
require(CurrencyTransfers.Models.ErrorTransferModel)
require(CurrencyTransfers.Enums.TransferRetryOrigin)
require(CurrencyTransfers.Enums.TransferBenefitSource)

return function() -- Line: 85; upvalues: Signals (val), PromptState (val)
    local v1, v2 = Signals.createSignal(PromptState.Unspecified)
    local v3, v4 = Signals.createSignal(nil)
    local v5, v6 = Signals.createSignal(0)
    local v7, v8 = Signals.createSignal(0)
    local v9, v10 = Signals.createSignal(false)
    local v11, v12 = Signals.createSignal(nil)
    local v13, v14 = Signals.createSignal(nil)
    local v15, v16 = Signals.createSignal(nil)
    local v17, v18 = Signals.createSignal(nil)
    local v19, v20 = Signals.createSignal(nil)
    local v21, v22 = Signals.createSignal(nil)
    local v23, v24 = Signals.createSignal(nil)
    local v25, v26 = Signals.createSignal(false)
    local v27, v28 = Signals.createSignal(nil)
    local v29, v30 = Signals.createSignal(nil)
    local v31, v32 = Signals.createSignal(nil)
    local v33, v34 = Signals.createSignal(nil)
    local v35, v36 = Signals.createSignal(nil)
    local v37, v38 = Signals.createSignal("")
    local v39, v40 = Signals.createSignal(nil)
    local v41, v42 = Signals.createSignal(nil)
    local v43, v44 = Signals.createSignal(nil)
    local v45, v46 = Signals.createSignal(nil)
    local v47, v48 = Signals.createSignal(false)
    local u121 = nil
    local u122 = nil
    local u123 = nil
    local u124 = false
    local u131 = nil

    return {
        getPromptState = v1,
        setPromptState = v2,
        getTransferRequestId = v3,
        setTransferRequestId = v4,
        getRecipientUserId = v5,
        setRecipientUserId = v6,
        getRobuxBalanceAmount = v7,
        setRobuxBalanceAmount = v8,
        getBalanceReceivedFromApi = v9,
        setBalanceReceivedFromApi = v10,
        getSelectedAmount = v11,
        setSelectedAmount = v12,
        getUserRelationshipDetail = v13,
        setUserRelationshipDetail = v14,
        getRecipient = v15,
        setRecipient = v16,
        getSender = v17,
        setSender = v18,
        getDirection = v19,
        setDirection = v20,
        getTransferOrigination = v21,
        setTransferOrigination = v22,
        getRobuxTransfer = v23,
        setRobuxTransfer = v24,
        getIsAlreadyAccepted = v25,
        setIsAlreadyAccepted = v26,
        getErrorTransferModel = v27,
        setErrorTransferModel = v28,
        getAmpRecourseActions = v29,
        setAmpRecourseActions = v30,
        getAmpFeatureCheck = v31,
        setAmpFeatureCheck = v32,
        getPreviousPromptState = v33,
        setPreviousPromptState = v34,
        getTransferRetryOrigin = v35,
        setTransferRetryOrigin = v36,
        getTransferClientSessionId = v37,
        setTransferClientSessionId = v38,
        getMinimumTransferAmount = v39,
        setMinimumTransferAmount = v40,
        getMaximumTransferAmount = v41,
        setMaximumTransferAmount = v42,
        getTransferBenefitSource = v43,
        setTransferBenefitSource = v44,
        getNumFreeTransfersRemaining = v45,
        setNumFreeTransfersRemaining = v46,
        getFreeTransfersExhausted = v47,
        setFreeTransfersExhausted = v48,
        setOnClose = function(a1) -- Line: 117; upvalues: u121 (ref); types: a1: function?
            u121 = a1
        end,
        triggerOnClose = function() -- Line: 121; upvalues: u121 (ref)
            if u121 then
                u121()
            end
        end,
        setOnPromptOptimisticHide = function(a1) -- Line: 127; upvalues: u122 (ref); types: a1: function?
            u122 = a1
        end,
        triggerOnPromptOptimisticHide = function() -- Line: 131; upvalues: u122 (ref)
            if u122 then
                u122()
            end
        end,
        setOnPromptDismissCommitted = function(a1) -- Line: 137; upvalues: u123 (ref), u124 (ref); types: a1: function?
            u123 = a1
            u124 = false
        end,
        triggerOnPromptDismissCommitted = function() -- Line: 142; upvalues: u124 (ref), u123 (ref)
            if not u124 and u123 ~= nil then
                u124 = true
                u123()
            end
        end,
        getNetworkImpl = function() -- Line: 156; upvalues: u131 (ref)
            return u131
        end,
        setNetworkImpl = function(a1) -- Line: 153; upvalues: u131 (ref)
            u131 = a1
        end,
    }
end