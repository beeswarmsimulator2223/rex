-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedFriendCandidates.TrustedFriendCandidates.Components.TrustedFriendCandidatesSection.useTrustedFriendCandidatesSectionViewModel
-- Decompile time: 9.91 ms

local TrustedFriendCandidates = script:FindFirstAncestor("TrustedFriendCandidates")
local Parent = TrustedFriendCandidates.Parent
local AppCommonLib = require(Parent.AppCommonLib)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local UserList = require(Parent.UserList)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local EventNames = require(TrustedFriendCandidates.Analytics.EventNames)
local TrustedFriendCandidateRow = require(TrustedFriendCandidates.Components.TrustedFriendCandidateRow)
local readCandidateProfileInsight = require(TrustedFriendCandidates.Components.TrustedFriendCandidateRow.readCandidateProfileInsight)
local fireAnalyticsEvent = require(TrustedFriendCandidates.Analytics.fireAnalyticsEvent)
local useFireRowSeenEvent = require(TrustedFriendCandidates.Analytics.useFireRowSeenEvent)

require(script.Parent.TrustedFriendCandidatesSectionView)

local TrustedConnectionsStore = DataHydration.TrustedConnections.TrustedConnectionsStore
local FFlagFriendsLandingRefreshKeepsFilter = (require(Parent.SharedFlags)).FFlagFriendsLandingRefreshKeepsFilter
local User = UserList.Enums.EntityType.User

return function(a1)
    -- Line: 43
    -- upvalues: React (val), TrustedConnectionsStore (val), SignalsReact (val), useLocalization (val), User (val)
    -- upvalues: AppCommonLib (val), useFireRowSeenEvent (val), fireAnalyticsEvent (val), EventNames (val)
    -- upvalues: FFlagFriendsLandingRefreshKeepsFilter (val), readCandidateProfileInsight (val)
    -- upvalues: TrustedFriendCandidateRow (val)
    -- types: a1: table
    local u9 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 45; upvalues: TrustedConnectionsStore (upval)
                return TrustedConnectionsStore.get().getTrustedFriendCandidates({forceFetch = true})
            end,
            {}
        )).data
    )
    local v1 = useLocalization({title = "Feature.Friends.Title.AddMoreTrustedFriends"})
    local v2 = {u9}
    local u18 = React.useMemo(
        function() -- Line: 54; upvalues: u9 (val), User (upval)
            local v1 = {}

            if u9 then
                for i, j in u9.candidates do
                    table.insert(
                        v1,
                        {id = j.id, type = User}
                    )
                end
            end

            return v1
        end,
        v2
    )
    local hasMore = if not u9 then false else u9.hasMore
    v2 = React.useRef(nil)
    local u31 = React.useRef(AppCommonLib.Signal.new())
    local v3 = React.useCallback(
        function() -- Line: 69; upvalues: u31 (val)
            u31.current:fire()
        end,
        {}
    )
    local v4 = {u18}
    local v5 = React.useMemo(
        function() -- Line: 75
            return os.clock()
        end,
        v4
    )
    local v6 = useFireRowSeenEvent()
    local onRowAnalyticsInfo = v6.onRowAnalyticsInfo
    local sendImpressions = v6.sendImpressions
    local u51 = React.useRef(false)
    local v7 = {sendImpressions}
    local v8 = React.useCallback(
        function(a1)
            -- Line: 85
            -- upvalues: u51 (val), fireAnalyticsEvent (upval), EventNames (upval), sendImpressions (val)
            -- types: a1: table
            if not u51.current then
                u51.current = true
                fireAnalyticsEvent(EventNames.SectionSeen)
            end

            sendImpressions(a1)
        end,
        v7
    )
    local refreshSignal = a1.refreshSignal
    local v9 = {refreshSignal, if not FFlagFriendsLandingRefreshKeepsFilter then nil else u18}

    React.useEffect(
        function()
            -- Line: 94
            -- upvalues: refreshSignal (val), FFlagFriendsLandingRefreshKeepsFilter (upval)
            -- upvalues: TrustedConnectionsStore (upval), u18 (val), readCandidateProfileInsight (upval)
            if not refreshSignal then
                return
            end

            local u12 = refreshSignal:connect(
                if not FFlagFriendsLandingRefreshKeepsFilter then
                    TrustedConnectionsStore.get().refetchTrustedFriendCandidates
                else
                    function()
                        -- Line: 99
                        -- upvalues: TrustedConnectionsStore (upval), u18 (upval), readCandidateProfileInsight (upval)
                        TrustedConnectionsStore.get().refetchTrustedFriendCandidates()

                        for i, j in u18 do
                            readCandidateProfileInsight(j.id)
                        end
                    end
            )

            return function() -- Line: 107; upvalues: u12 (val)
                u12:disconnect()
            end
        end,
        v9
    )

    local onAddPress = a1.onAddPress
    local onAcceptPress = a1.onAcceptPress
    local v10 = {onAddPress, onAcceptPress, onRowAnalyticsInfo}
    v9 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 114
            -- upvalues: React (upval), TrustedFriendCandidateRow (upval), onRowAnalyticsInfo (val), onAddPress (val)
            -- upvalues: onAcceptPress (val)
            -- types: a3: number
            return React.createElement(
                TrustedFriendCandidateRow,
                {
                    impressionsTag = "TRUSTED_FRIEND_CANDIDATES_ROW_IMPRESSIONS",
                    createRow = a1,
                    entity = a2,
                    absolutePosition = a3,
                    onAnalyticsInfo = onRowAnalyticsInfo,
                    onAddPress = onAddPress,
                    onAcceptPress = onAcceptPress,
                }
            )
        end,
        v10
    )

    return {
        isVisible = #u18 > 0,
        title = v1.title,
        entities = u18,
        hasMore = hasMore,
        onLoadMore = TrustedConnectionsStore.get().loadMoreTrustedFriendCandidates,
        renderRow = v9,
        onRowSelected = a1.onRowSelected,
        layoutOrder = a1.layoutOrder,
        containerRef = v2,
        onLayoutChanged = v3,
        impressions = {
            impressionsTag = "TRUSTED_FRIEND_CANDIDATES_ROW_IMPRESSIONS",
            pageContext = a1.pageContext,
            dataUpdatedTimestamp = v5,
            sendImpressions = v8,
            scrollViewPositionChangedSignal = u31.current,
        },
    }
end