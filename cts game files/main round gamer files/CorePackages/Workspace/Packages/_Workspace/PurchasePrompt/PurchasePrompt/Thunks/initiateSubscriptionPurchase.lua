-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.initiateSubscriptionPurchase
-- Decompile time: 9.41 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local HttpService = game:GetService("HttpService")

require(PurchasePrompt.Promise)

local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local SetPurchaseFlowUUID = require(PurchasePrompt.Actions.SetPurchaseFlowUUID)
local RequestSubscriptionPurchase = require(PurchasePrompt.Actions.RequestSubscriptionPurchase)
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local getSubscriptionPurchaseInfo = require(PurchasePrompt.Network.getSubscriptionPurchaseInfo)
local Network = require(PurchasePrompt.Services.Network)
local ExternalSettings = require(PurchasePrompt.Services.ExternalSettings)
local resolveSubscriptionPromptState = require(PurchasePrompt.Thunks.resolveSubscriptionPromptState)
local hasPendingRequest = require(PurchasePrompt.Utils.hasPendingRequest)
local Logging = require(Parent.AppCommonLib).Logging
local Thunk = require(PurchasePrompt.Thunk)
local LoggingProtocol = require(Parent.LoggingProtocol)
local FFlagEnablePurchaseFlowUUIDMigration = require(PurchasePrompt.Flags.FFlagEnablePurchaseFlowUUIDMigration)
local PurchaseFlowUUIDTelemetry = require(PurchasePrompt.Events.PurchaseFlowUUIDTelemetry)
local u68 = {Network, ExternalSettings}

return function(a1)
    -- Line: 30
    -- upvalues: Thunk (val), u68 (val), Network (val), ExternalSettings (val)
    -- upvalues: FFlagEnablePurchaseFlowUUIDMigration (val), HttpService (val), SetPurchaseFlowUUID (val)
    -- upvalues: LoggingProtocol (val), PurchaseFlowUUIDTelemetry (val), hasPendingRequest (val)
    -- upvalues: RequestSubscriptionPurchase (val), ErrorOccurred (val), PurchaseError (val)
    -- upvalues: getSubscriptionPurchaseInfo (val), resolveSubscriptionPromptState (val)
    return Thunk.new(
        script.Name,
        u68,
        function(a1_2, a2)
            -- Line: 31
            -- upvalues: Network (upval), ExternalSettings (upval), FFlagEnablePurchaseFlowUUIDMigration (upval)
            -- upvalues: HttpService (upval), SetPurchaseFlowUUID (upval), LoggingProtocol (upval)
            -- upvalues: PurchaseFlowUUIDTelemetry (upval), hasPendingRequest (upval)
            -- upvalues: RequestSubscriptionPurchase (upval), a1 (val), ErrorOccurred (upval), PurchaseError (upval)
            -- upvalues: getSubscriptionPurchaseInfo (upval), resolveSubscriptionPromptState (upval)
            local v1 = a2[Network]
            local v2 = a2[ExternalSettings]

            if FFlagEnablePurchaseFlowUUIDMigration then
                local v3 = HttpService:GenerateGUID(false)
                a1_2:dispatch((SetPurchaseFlowUUID(v3)))

                LoggingProtocol.default:logRobloxTelemetryCounter(
                    PurchaseFlowUUIDTelemetry.InitiatePurchaseCounter,
                    1,
                    {method = "initiateSubscriptionPurchase"}
                )
            end

            if hasPendingRequest(a1_2:getState()) then
                return nil
            end

            a1_2:dispatch((RequestSubscriptionPurchase(a1)))

            if not v2.getFlagOrder66() then
                return ((getSubscriptionPurchaseInfo(v1, a1)):andThen(function(a1)
                    -- Line: 57
                    -- upvalues: a1_2 (val), resolveSubscriptionPromptState (upval)
                    a1_2:dispatch((resolveSubscriptionPromptState(a1)))
                end)):catch(function(a1) -- Line: 60; upvalues: a1_2 (val), ErrorOccurred (upval)
                    a1_2:dispatch((ErrorOccurred(a1)))
                end)
            end

            a1_2:dispatch((ErrorOccurred(PurchaseError.PurchaseDisabled)))

            return nil
        end
    )
end