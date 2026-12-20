-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostOutcome.sendrPostOutcomeToast
-- Decompile time: 4.49 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local HttpService = game:GetService("HttpService")
local ToastNotificationsProtocol = require(Parent.ToastNotificationsProtocol)
local Constants = require(Moments.Constants)
local default = ToastNotificationsProtocol.ToastNotificationProtocol.default

local function readOptionalString(a1, a2) -- Line: 34; types: a1: table, a2: string
    local v1 = a1[a2]

    if type(v1) == "string" and v1 ~= "" then
        return v1
    end

    return nil
end

return {
    parse = function(a1) -- Line: 39; upvalues: HttpService (val); types: a1: table
        local lifecycleData = a1.lifecycleData

        if type(lifecycleData) == "string" and lifecycleData ~= "" then
            local success, err = pcall(function() -- Line: 44; upvalues: HttpService (upval), lifecycleData (val)
                return HttpService:JSONDecode(lifecycleData)
            end)

            if success and type(err) == "table" then
                local correlationId, feedItemId, reason, v1, v2

                if err.status == "Success" then
                    correlationId = err.correlationId

                    if (if type(correlationId) ~= "string" then
                        nil
                    else
                        if correlationId == "" then nil else correlationId)
                        == nil then
                        return nil
                    end

                    v2 = {status = "Success", correlationId = v1}
                    feedItemId = err.feedItemId
                    v2.feedItemId = if type(feedItemId) ~= "string" then
                        nil
                    else
                        if feedItemId == "" then nil else feedItemId
                    reason = err.reason
                    v2.reason = if type(reason) ~= "string" then
                        nil
                    else
                        if reason == "" then nil else reason

                    return v2
                end

                if err.status == "Failed" then
                    correlationId = err.correlationId

                    if (if type(correlationId) ~= "string" then
                        nil
                    else
                        if correlationId == "" then nil else correlationId)
                        == nil then
                        return nil
                    end

                    v2 = {status = "Failed", correlationId = v1}
                    feedItemId = err.feedItemId
                    v2.feedItemId = if type(feedItemId) ~= "string" then
                        nil
                    else
                        if feedItemId == "" then nil else feedItemId
                    reason = err.reason
                    v2.reason = if type(reason) ~= "string" then
                        nil
                    else
                        if reason == "" then nil else reason

                    return v2
                end

                if err.status ~= "Moderated" then
                    return nil
                end

                correlationId = err.correlationId

                if (if type(correlationId) ~= "string" then
                    nil
                else
                    if correlationId == "" then nil else correlationId)
                    == nil then
                    return nil
                end

                v2 = {status = "Moderated", correlationId = v1}
                feedItemId = err.feedItemId
                v2.feedItemId = if type(feedItemId) ~= "string" then
                    nil
                else
                    if feedItemId == "" then nil else feedItemId
                reason = err.reason
                v2.reason = if type(reason) ~= "string" then
                    nil
                else
                    if reason == "" then nil else reason

                return v2
            end

            return nil
        end

        return nil
    end,
    listen = function(a1) -- Line: 73; upvalues: default (val), Constants (val); types: a1: function
        local u5 = default:listenToDisplayNotification(function(a1_2)
            -- Line: 74
            -- upvalues: Constants (upval), a1 (val)
            if type(a1_2) ~= "table" then
                return
            end

            if a1_2.notificationType == Constants.PostOutcomeToastNotificationType then
                a1(a1_2)
            end
        end)
        return function() -- Line: 83; upvalues: u5 (val)
            u5:Disconnect()
        end
    end,
    dismiss = function(a1) -- Line: 88; upvalues: default (val); types: a1: table
        local notificationId = a1.notificationId

        if notificationId == nil then
            return false
        end

        default:dismissNotification(notificationId)

        return true
    end,
}