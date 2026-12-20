-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Upload.postLifecycleSubscription
-- Decompile time: 8.62 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local NotificationService = game:GetService("NotificationService")
local MomentsCommon = require(Parent.MomentsCommon)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local MomentsGetMomentsUserStore = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local getLocalUserId = require(Moments.Utils.getLocalUserId)
local u36 = game:DefineFastFlag("MomentsPostReviewTelemetry", false)
local u44 = require(Parent.Loggers).Logger:new("Moments.Upload")
local u47, u48 = Signals.createSignal({})
local u51 = {}
local u54 = {}
local u55 = nil
local u56 = nil

local function onPostLifecycleEvent(a1)
    -- Line: 52
    -- upvalues: SharedFlags (val), u44 (val), getLocalUserId (val), u36 (val), u54 (val), MomentsCommon (val)
    -- upvalues: u47 (val), u48 (val), MomentsGetMomentsUserStore (val)
    if SharedFlags.FFlagMomentsPostFeedback and type(a1) == "table" then
        u44:debug("event=post_lifecycle_event type={} status={} isNewPost={} postAssetId={}", tostring(a1.type), tostring(a1.status), tostring(a1.isNewPost), (tostring(a1.postAssetId)))
    end

    if type(a1) == "table" and a1.type == "PostStatusChanged" then
        if a1.status ~= "Published" and a1.status ~= "Rejected" then
            return
        end

        if type(a1.postAssetId) == "string" and a1.postAssetId ~= "" then
            local v1
            local v2 = getLocalUserId()

            if v2 == nil then
                return
            end

            if u36 and a1.isNewPost == true then
                v1 = a1.postAssetId .. ":" .. a1.status

                if not u54[v1] then
                    u54[v1] = true
                    MomentsCommon.Analytics.reportMomentsCreationStep("post_review", if a1.status ~= "Published" then "failed" else "success")
                end
            end

            if SharedFlags.FFlagMomentsOptimisticProfilePending then
                v1 = table.clone(u47(false))
                v1[v2] = (v1[v2] or 0) + 1

                u48(v1)
            end

            if SharedFlags.FFlagMomentsRefreshProfileOnPostStatus then
                MomentsGetMomentsUserStore(false).invalidateUser(v2)
            end
        end
    end
end

local function onAppResumed() -- Line: 97; upvalues: getLocalUserId (val), u47 (val), u48 (val)
    local v1 = getLocalUserId()

    if v1 ~= nil then
        local v2 = table.clone(u47(false))
        v2[v1] = (v2[v1] or 0) + 1

        u48(v2)
    end
end

return {
    subscribe = function(a1, a2)
        -- Line: 105
        -- upvalues: u55 (ref), RealtimeDelivery (val), NotificationService (val), onPostLifecycleEvent (val)
        -- upvalues: SharedFlags (val), u56 (ref), onAppResumed (val)
        -- types: a2: table?
        if u55 ~= nil then
            return
        end

        u55 = (a1 or RealtimeDelivery.RobloxEventReceiver.new(NotificationService)):observeEvent("MomentsPostLifecycleV1", onPostLifecycleEvent)

        if SharedFlags.FFlagMomentsOptimisticProfilePending then
            local v1 = a2

            if v1 == nil then
                local success, err = pcall(function() -- Line: 114
                    return game:GetService("AppLifecycleObserverService")
                end)

                if success then
                    v1 = err
                end
            end

            if v1 ~= nil then
                u56 = v1.OnUnhide:Connect(onAppResumed)
            end
        end
    end,
    unsubscribe = function() -- Line: 127; upvalues: u55 (ref), u56 (ref)
        if u55 ~= nil then
            u55:disconnect()

            u55 = nil
        end

        if u56 ~= nil then
            u56:Disconnect()

            u56 = nil
        end
    end,
    getWakeVersion = function(a1, a2) -- Line: 25; upvalues: u47 (val); types: a2: number
        return u47(a1)[a2] or 0
    end,
    wake = function(a1) -- Line: 29; upvalues: u47 (val), u48 (val); types: a1: number
        local v1 = table.clone(u47(false))
        v1[a1] = (v1[a1] or 0) + 1

        u48(v1)
    end,
    recordPostOutcome = function(a1) -- Line: 38; upvalues: u51 (val); types: a1: string
        u51[a1] = true
    end,
    hasPostOutcome = function(a1) -- Line: 42; upvalues: u51 (val); types: a1: string
        return u51[a1] == true
    end,
}