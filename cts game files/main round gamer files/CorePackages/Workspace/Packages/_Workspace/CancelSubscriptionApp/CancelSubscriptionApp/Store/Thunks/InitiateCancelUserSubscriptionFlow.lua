-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Store.Thunks.InitiateCancelUserSubscriptionFlow
-- Decompile time: 4.97 ms

local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
local getUserSubscriptionDetails = require(CancelSubscriptionApp.NetworkRequests.getUserSubscriptionDetails)
local CancelSubscriptionRequested = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionRequested)
local CancelSubscriptionStarted = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionStarted)
local CancelSubscriptionFailed = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionFailed)
local ErrorStateEnum = require(CancelSubscriptionApp.Enums.ErrorStateEnum)
local LocalizationService = game:GetService("LocalizationService")

return function(a1, a2)
    -- Line: 9
    -- upvalues: CancelSubscriptionRequested (val), LocalizationService (val), ErrorStateEnum (val)
    -- upvalues: getUserSubscriptionDetails (val), CancelSubscriptionStarted (val), CancelSubscriptionFailed (val)
    -- types: a2: string
    return function(a1_2)
        -- Line: 10
        -- upvalues: CancelSubscriptionRequested (upval), a2 (val), LocalizationService (upval), ErrorStateEnum (upval)
        -- upvalues: getUserSubscriptionDetails (upval), a1 (val), CancelSubscriptionStarted (upval)
        -- upvalues: CancelSubscriptionFailed (upval)
        a1_2:dispatch((CancelSubscriptionRequested(a2)))

        local RobloxLocaleId = LocalizationService.RobloxLocaleId
        local ErrorCancelling = ErrorStateEnum.ErrorCancelling

        return (((getUserSubscriptionDetails(a1, a2)):andThen(function(a1)
            -- Line: 16
            -- upvalues: RobloxLocaleId (val), a1_2 (val), CancelSubscriptionStarted (upval), a2 (upval)
            -- upvalues: ErrorCancelling (ref), ErrorStateEnum (upval), CancelSubscriptionFailed (upval)
            if a1.SubscriptionState ~= Enum.SubscriptionState.SubscribedWillRenew
                and a1.SubscriptionState ~= Enum.SubscriptionState.SubscribedRenewalPaymentPending then
                if a1.SubscriptionState == Enum.SubscriptionState.NeverSubscribed
                    or a1.SubscriptionState == Enum.SubscriptionState.Expired then
                    ErrorCancelling = ErrorStateEnum.Unsubscribed
                elseif a1.SubscriptionState == Enum.SubscriptionState.SubscribedWillNotRenew then
                    ErrorCancelling = ErrorStateEnum.Expiring
                end

                a1_2:dispatch((CancelSubscriptionFailed(ErrorCancelling, a2)))

                return
            end

            local v1 = a1.NextRenewTime:FormatLocalTime("LL", RobloxLocaleId)
            a1_2:dispatch((CancelSubscriptionStarted(a2, v1)))
        end)):catch(function(a1)
            -- Line: 35
            -- upvalues: a1_2 (val), CancelSubscriptionFailed (upval), ErrorStateEnum (upval), a2 (upval)
            local v1 = a2
            a1_2:dispatch((CancelSubscriptionFailed(ErrorStateEnum.ErrorCancelling, v1)))
        end))
    end
end