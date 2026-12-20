-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Engagement.EngagementToastPresenter
-- Decompile time: 25.73 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local MomentsTypes = require(Parent.MomentsTypes)
local Promise = require(Parent.Promise)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local UserProfile = require(Parent.DataHydration.UserProfile)
local makeEngagementToastEventFields = require(Moments.Analytics.makeEngagementToastEventFields)
local GetNextToastCoordinator = require(Moments.Engagement.GetNextToastCoordinator)
local GetToastStore = require(Moments.Stores.GetToastStore)
local fetchMomentsByIds = require(Moments.Stores.GetMomentsStore.fetchMomentsByIds)
local openEngagementToastTarget = require(Moments.Engagement.openEngagementToastTarget)
local selectEngagementToastCopy = require(Moments.Engagement.selectEngagementToastCopy)
local shouldShowMomentInFeed = require(Moments.Stores.GetMomentsStore.shouldShowMomentInFeed)
local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType
local EventNames = MomentsCommon.Analytics.EventNames
local abbreviateCount = Localization.abbreviateCount
local useSignalState = SignalsReact.useSignalState
local FFlagMomentsEngagementDigestToast = require(Moments.Flags.FFlagMomentsEngagementDigestToast)
local FFlagMomentsEngagementToastAnalytics = require(Moments.Flags.FFlagMomentsEngagementToastAnalytics)
local FIntMomentsEngagementToastDisplaySeconds = require(Moments.Flags.FIntMomentsEngagementToastDisplaySeconds)
local u89 = {"comments", "reactionMilestone", "likes"}

if FFlagMomentsEngagementDigestToast then
    table.insert(u89, "rollup")
end

local u100 = Signals.createSignal(nil)
local u101 = {}
local u102 = nil

local function formatCount(a1)
    -- Line: 64
    -- upvalues: abbreviateCount (val), LocalizationService (val)
    -- types: a1: number
    return abbreviateCount(a1, LocalizationService.RobloxLocaleId)
end

local function formatOrEmpty(a1, a2, a3) -- Line: 72; types: a1: table?, a2: string?, a3: table?
    if a1 ~= nil and a2 ~= nil then
        local success, err = pcall(a1.Format, a1, a2, a3)

        if success and type(err) == "string" then
            return err
        end

        return ""
    end

    return ""
end

local function defaultSchedule(a1, a2) -- Line: 82; types: a1: number, a2: function
    local u5 = task.delay(a1, a2)
    return function() -- Line: 84; upvalues: u5 (val)
        pcall(task.cancel, u5)
    end
end

local function useWaitTimedOut(a1, a2) -- Line: 91; upvalues: React (val); types: a2: function
    local v1, u6 = React.useState(nil)
    local v2 = {a1, a2}

    React.useEffect(
        function() -- Line: 93; upvalues: a1 (val), a2 (val), u6 (val)
            if a1 == nil then
                return nil
            end

            return a2(
                2,
                function() -- Line: 97; upvalues: u6 (upval), a1 (upval)
                    u6(a1)
                end
            )
        end,
        v2
    )

    local v3 = false

    if a1 ~= nil then
        v3 = v1 == a1
    end

    return v3
end

local function useActorName(a1)
    -- Line: 105
    -- upvalues: React (val), u100 (val), UserProfile (val), useSignalState (val)
    local u4 = if a1 == nil then
        nil
    else
        if a1.kind ~= "comments" then nil else a1.actorUserIds[1]
    local v1 = {u4}
    local v2 = useSignalState(
        (React.useMemo(
            function() -- Line: 107; upvalues: u4 (val), u100 (upval), UserProfile (upval)
                if u4 == nil then
                    return u100
                end

                return UserProfile.getAndFetchUserNamesByUserIds({(tostring(u4))})
            end,
            v1
        ))
    )

    if u4 == nil then
        return nil, true
    end

    v1 = if v2 == nil then nil else v2.namesByUserId[tostring(u4)]
    local combinedName = if v1 == nil then nil else v1.combinedName
    local v3 = true

    if combinedName == nil then
        v3 = false

        if v2 ~= nil then
            v3 = v2.status ~= "NotReady"
        end
    end

    return combinedName, v3
end

local function useMomentThumbnail(a1)
    -- Line: 126
    -- upvalues: React (val), u101 (val), Promise (val), fetchMomentsByIds (val), ShareLinkTargetIdType (val)
    -- upvalues: shouldShowMomentInFeed (val), HttpService (val)
    local feedItemId = if a1 == nil then nil else a1.feedItemId
    local v1, u7 = React.useState(nil)
    local v2 = {feedItemId}

    React.useEffect(
        function()
            -- Line: 129
            -- upvalues: feedItemId (val), u101 (upval), u7 (val), Promise (upval), fetchMomentsByIds (upval)
            -- upvalues: ShareLinkTargetIdType (upval), shouldShowMomentInFeed (upval), HttpService (upval)
            if feedItemId == nil then
                return nil
            end

            local v1 = u101[feedItemId]

            if v1 ~= nil then
                u7({feedItemId = feedItemId, thumbnail = v1})
                return nil
            end

            local u10 = true
            ;(((Promise.try(
                fetchMomentsByIds,
                {feedItemId},
                ShareLinkTargetIdType.FeedItemId
            )):andThen(function(a1)
                -- Line: 140
                -- upvalues: feedItemId (upval), shouldShowMomentInFeed (upval), HttpService (upval)
                local assetAccessContext, universeId, v1

                for i, j in a1.moments do
                    if j.momentId ~= feedItemId
                        and j.recommendationMetadata.feedItemId ~= feedItemId then
                        continue
                    end

                    if not shouldShowMomentInFeed(j) then
                        return nil
                    end

                    if j.metadata.captureType == Enum.CaptureType.Screenshot
                        and 0 < j.assetId then
                        v1 = ("rbxthumb://type=Asset&id=%*&w=150&h=150"):format(j.assetId)
                        assetAccessContext = j.metadata.assetAccessContext

                        if assetAccessContext ~= nil and assetAccessContext ~= "" then
                            return (("%*&accessContext=%*"):format(v1, (HttpService:UrlEncode(assetAccessContext))))
                        end

                        return v1
                    end

                    universeId = j.metadata.universeId

                    if universeId ~= nil and universeId > 0 then
                        return (("rbxthumb://type=GameIcon&id=%*&w=150&h=150"):format(universeId))
                    end

                    return nil
                end

                return nil
            end)):catch(function() -- Line: 168
                return nil
            end)):andThen(function(a1)
                -- Line: 171
                -- upvalues: u101 (upval), feedItemId (upval), u10 (ref), u7 (upval)
                -- types: a1: string?
                if a1 ~= nil then
                    u101[feedItemId] = a1
                end

                if u10 then
                    u7({feedItemId = feedItemId, thumbnail = a1})
                end
            end)

            return function() -- Line: 179; upvalues: u10 (ref)
                u10 = false
            end
        end,
        v2
    )

    if feedItemId == nil then
        return nil, true
    end

    if v1 ~= nil and v1.feedItemId == feedItemId then
        return v1.thumbnail, true
    end

    return nil, false
end

local function watchEntry(a1, a2)
    -- Line: 194
    -- upvalues: GetToastStore (val), Signals (val)
    -- types: a1: number, a2: function
    local u4 = GetToastStore(false)
    local u5 = false

    return (Signals.createEffect(function(a1_2) -- Line: 197; upvalues: u4 (val), a1 (val), u5 (ref), a2 (val)
        for i, j in u4.getToasts(a1_2) do
            if j.id == a1 then
                return
            end
        end

        if not u5 then
            u5 = true
            a2()
        end
    end))
end

return function(a1)
    -- Line: 217
    -- upvalues: GetNextToastCoordinator (val), React (val), u89 (val), useSignalState (val), useActorName (val)
    -- upvalues: useMomentThumbnail (val), useWaitTimedOut (val), defaultSchedule (val)
    -- upvalues: FIntMomentsEngagementToastDisplaySeconds (val), Localization (val), u102 (ref)
    -- upvalues: selectEngagementToastCopy (val), formatCount (val), GetToastStore (val)
    -- upvalues: FFlagMomentsEngagementToastAnalytics (val), makeEngagementToastEventFields (val), MomentsCommon (val)
    -- upvalues: EventNames (val), openEngagementToastTarget (val), Signals (val)
    -- types: a1: table
    local u15
    local u3 = GetNextToastCoordinator(false)
    local v1 = {u3}

    React.useEffect(
        function() -- Line: 220; upvalues: u3 (val), u89 (upval)
            return u3.registerKinds(u89)
        end,
        v1
    )

    local u12 = useSignalState(u3.getCurrentToast)
    u15, v1 = useActorName(u12)
    local u19, v2 = useMomentThumbnail(u12)
    local u32 = useWaitTimedOut(u12, a1.schedule or defaultSchedule)

    if not u32 then
        u32 = v1 and v2
    end

    local displaySeconds = a1.displaySeconds

    if not displaySeconds then
        displaySeconds = FIntMomentsEngagementToastDisplaySeconds
    end

    local u41 = React.useContext(Localization.LocalizationRoactContext)
    local v3 = {u3, u41, u12, u32, u15, u19, displaySeconds}

    React.useEffect(
        function()
            -- Line: 233
            -- upvalues: u12 (val), u32 (val), u102 (upval), selectEngagementToastCopy (upval), u15 (val)
            -- upvalues: formatCount (upval), u41 (val), u3 (val), GetToastStore (upval)
            -- upvalues: FFlagMomentsEngagementToastAnalytics (upval), makeEngagementToastEventFields (upval), u19 (val)
            -- upvalues: displaySeconds (val), MomentsCommon (upval), EventNames (upval)
            -- upvalues: openEngagementToastTarget (upval), Signals (upval)
            if u12 ~= nil and u32 then
                local v1, v2

                if u102 ~= nil and u102.toast == u12 then
                    return
                end

                local v3 = selectEngagementToastCopy(u12, u15, formatCount)

                if v3 == nil then
                    v1 = ""
                else
                    local titleKey = v3.titleKey
                    local args = v3.args

                    if u41 == nil then
                        v1 = ""
                    elseif titleKey ~= nil then
                        local success, err = pcall(u41.Format, u41, titleKey, args)
                        v1 = if not success then "" else if type(err) ~= "string" then "" else err
                    else
                        v1 = ""
                    end
                end

                if v3 == nil then
                    v2 = ""
                else
                    local textKey = v3.textKey
                    local args_2 = v3.args

                    if u41 == nil then
                        v2 = ""
                    elseif textKey ~= nil then
                        local success_2, err_2 = pcall(u41.Format, u41, textKey, args_2)
                        v2 = if not success_2 then "" else if type(err_2) ~= "string" then "" else err_2
                    else
                        v2 = ""
                    end
                end

                if v1 ~= "" and v2 ~= "" then
                    local v4, v5
                    local u55 = GetToastStore(false)
                    local u63 = if not FFlagMomentsEngagementToastAnalytics then
                        nil
                    else
                        makeEngagementToastEventFields(u12, u3.getCurrentToastTrigger())
                    local u64 = nil
                    local u65 = nil
                    local triggerToast = u55.triggerToast
                    local v6 = {placement = "belowHeader", title = v1, text = v2, thumbnail = u19}
                    v6.duration = if not (displaySeconds > 0) then 7 else displaySeconds
                    local v7 = {}
                    local v8 = {}

                    if u41 == nil then
                        v4 = ""
                    else
                        local success_3, err_3 = pcall(u41.Format, u41, "CommonUI.Messages.Action.Dismiss", nil)
                        v4 = if not success_3 then "" else if type(err_3) ~= "string" then "" else err_3
                    end

                    v8.text = v4

                    function v8.onActivated()
                        -- Line: 264
                        -- upvalues: FFlagMomentsEngagementToastAnalytics (upval), u64 (ref), u55 (val), u65 (ref)
                        if FFlagMomentsEngagementToastAnalytics then
                            u64 = "button"
                        end

                        u55.dismissToast(u65)
                    end

                    v4 = {}

                    if u41 == nil then
                        v5 = ""
                    else
                        local success_4, err_4 = pcall(u41.Format, u41, "Feature.Moments.Action.View", nil)
                        v5 = if not success_4 then "" else if type(err_4) ~= "string" then "" else err_4
                    end

                    v4.text = v5

                    function v4.onActivated()
                        -- Line: 273
                        -- upvalues: FFlagMomentsEngagementToastAnalytics (upval), u64 (ref), u63 (val)
                        -- upvalues: MomentsCommon (upval), EventNames (upval), openEngagementToastTarget (upval)
                        -- upvalues: u12 (upval), u55 (val), u65 (ref)
                        if FFlagMomentsEngagementToastAnalytics then
                            u64 = "tap"
                        end

                        if FFlagMomentsEngagementToastAnalytics and u63 ~= nil then
                            MomentsCommon.Analytics.fireAnalyticsEvent(EventNames.MomentEngagementToastTapped, u63)
                        end

                        openEngagementToastTarget(u12)
                        u55.dismissToast(u65)
                    end

                    v7[1] = v8
                    v7[2] = v4
                    v6.actions = v7
                    u65 = triggerToast(v6)
                    local u155 = {toast = u12}

                    function u155.stopWatching() -- Line: 289
                    end

                    u102 = u155
                    local u158 = u65

                    local function u159()
                        -- Line: 291
                        -- upvalues: u102 (upval), u155 (val), FFlagMomentsEngagementToastAnalytics (upval), u63 (val)
                        -- upvalues: u64 (ref), MomentsCommon (upval), EventNames (upval), u3 (upval)
                        if u102 == u155 then
                            u102 = nil
                        end

                        if FFlagMomentsEngagementToastAnalytics and u63 ~= nil and u64 ~= "tap" then
                            local v1 = table.clone(u63)
                            v1.dismissMethod = if u64 ~= "button" then "noAction" else "button"

                            MomentsCommon.Analytics.fireAnalyticsEvent(EventNames.MomentEngagementToastDismissed, v1)
                        end

                        u3.toastClosed()
                    end

                    local u162 = GetToastStore(false)
                    local u163 = false
                    u155.stopWatching = (Signals.createEffect(function(a1)
                        -- Line: 197
                        -- upvalues: u162 (val), u158 (val), u163 (ref), u159 (val)
                        for i, j in u162.getToasts(a1) do
                            if j.id == u158 then
                                return
                            end
                        end

                        if not u163 then
                            u163 = true
                            u159()
                        end
                    end))

                    if FFlagMomentsEngagementToastAnalytics and u63 ~= nil then
                        MomentsCommon.Analytics.fireAnalyticsEvent(EventNames.MomentEngagementToastShown, u63)
                        MomentsCommon.Analytics.reportMomentsEngagementToastShown(u12.kind)
                    end

                    return
                end

                u3.toastClosed()
            end
        end,
        v3
    )

    return nil
end