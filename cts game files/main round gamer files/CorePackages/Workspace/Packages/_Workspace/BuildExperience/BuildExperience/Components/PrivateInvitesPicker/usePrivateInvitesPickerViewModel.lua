-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PrivateInvitesPicker.usePrivateInvitesPickerViewModel
-- Decompile time: 22.98 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Logger = require(Parent.Loggers).Logger
local getPrivatePlaytestersStore = require(Parent.DataHydration.PrivatePlaytesters).getPrivatePlaytestersStore
local FriendsStore = require(Parent.DataHydration.Friends).FriendsStore
local searchFriendsAsync = require(script.Parent.searchFriendsAsync)
local useUserPicker = require(BuildExperience.Components.UserPicker.useUserPicker)

require(BuildExperience.Components.UserPicker.UserPickerTypes)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local useBuildPageImpression = require(BuildExperience.Telemetry.useBuildPageImpression)
local FFlagBuildExperiencePageImpressions = require(BuildExperience.Flags.FFlagBuildExperiencePageImpressions)

require(script.Parent.PrivateInvitesPickerView)

local FFlagBuildExperiencePlaytesterAddTelemetry = require(BuildExperience.Flags.FFlagBuildExperiencePlaytesterAddTelemetry)
local u70 = {
    "invalid_universe",
    "unauthorized",
    [48] = "invalid_request",
    [49] = "limit_exceeded",
    [50] = "update_failed",
    [51] = "safety_check",
}

local function getAddFailureParameters(a1, a2) -- Line: 63; upvalues: u70 (val); types: a2: number
    local v1 = if type(a1) ~= "table" then nil else a1
    local v2 = if v1 == nil then nil else tonumber(v1.responseCode)
    local response_2 = if v1 == nil then
        nil
    else
        if type(v1.response) ~= "table" then nil else v1.response
    local v3 = if response_2 == nil then nil else tonumber(response_2.statusCode)
    local v4 = {count = tostring(a2), reason = not (v2 == nil) and u70[v2] or "unknown"}

    if v2 ~= nil then
        v4.errorCode = tostring(v2)
    end

    if v3 ~= nil then
        v4.httpStatus = tostring(v3)
    end

    return v4
end

return function(a1)
    -- Line: 91
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), sendBuildExperienceEvent (val)
    -- upvalues: FFlagBuildExperiencePageImpressions (val), useBuildPageImpression (val)
    -- upvalues: getPrivatePlaytestersStore (val), SignalsReact (val), FriendsStore (val), searchFriendsAsync (val)
    -- upvalues: FFlagBuildExperiencePlaytesterAddTelemetry (val), getAddFailureParameters (val), Logger (val)
    -- upvalues: useUserPicker (val)
    -- types: a1: table
    local v1
    local universeId = a1.universeId
    local v2 = useLocalization({
        addPlaytester = LocalizationStrings.PRIVATE_INVITES_ADD_PLAYTESTER,
        addPlaytesters = LocalizationStrings.PRIVATE_INVITES_ADD_PLAYTESTERS,
        allFriendsAdded = LocalizationStrings.PRIVATE_INVITES_ALL_FRIENDS_ADDED,
        friendsLoadError = LocalizationStrings.PRIVATE_INVITES_FRIENDS_LOAD_ERROR,
        noFriends = LocalizationStrings.PRIVATE_INVITES_NO_FRIENDS,
        searchPlaceholder = LocalizationStrings.PRIVATE_INVITES_SEARCH_PLACEHOLDER,
    })
    local addPlaytester = v2.addPlaytester
    local addPlaytesters = v2.addPlaytesters
    local allFriendsAdded = v2.allFriendsAdded
    local friendsLoadError = v2.friendsLoadError
    local noFriends = v2.noFriends
    local searchPlaceholder = v2.searchPlaceholder
    local onInvitesSent = a1.onInvitesSent
    local v3, u28 = React.useState(false)
    local u33, u34 = React.useState({navigateOnDismiss = false, userIds = {}})
    local u38 = React.useRef(false)
    local v4 = {universeId}

    React.useEffect(
        function() -- Line: 121; upvalues: u38 (val), sendBuildExperienceEvent (upval), universeId (val)
            if u38.current then
                return
            end

            u38.current = true
            sendBuildExperienceEvent(
                "PLAYTEST_PICKER_IMPRESSION",
                {universeId = universeId}
            )
        end,
        v4
    )

    if FFlagBuildExperiencePageImpressions then
        useBuildPageImpression(
            "invite-picker",
            {universeId = universeId}
        )
    end

    local u52 = getPrivatePlaytestersStore(false)
    local v5 = {u52, universeId}
    local v6 = React.useMemo(
        function() -- Line: 133; upvalues: u52 (val), universeId (val)
            return u52.getAndFetchInvitedPlayers(universeId)
        end,
        v5
    )
    local u64 = SignalsReact.useSignalState(v6.players)
    local u68 = SignalsReact.useSignalState(v6.status)
    local u75 = if u68 ~= "Ready" then 0 else math.max(0, u52.MAX_INVITES - #u64)
    local v7 = {u64}
    local u82 = React.useMemo(
        function() -- Line: 146; upvalues: u64 (val)
            local v1 = {}

            for i, j in u64 do
                v1[j] = true
            end

            return v1
        end,
        v7
    )
    local u87 = React.useMemo(
        function() -- Line: 156; upvalues: FriendsStore (upval)
            return FriendsStore.get()
        end,
        {}
    )
    local v8 = {u87}
    v7 = React.useMemo(
        function() -- Line: 159; upvalues: u87 (val)
            return u87.GetAllFriends()
        end,
        v8
    )
    local v9 = {u87}
    local v10 = React.useMemo(
        function() -- Line: 162; upvalues: u87 (val)
            return u87.GetAllFriendsStatus()
        end,
        v9
    )
    local u103 = SignalsReact.useSignalState(v7)
    local u107 = SignalsReact.useSignalState(v10)
    local v11 = {u103}
    local u113 = React.useMemo(
        function() -- Line: 168; upvalues: u103 (val)
            local v1 = {}

            if u103 ~= nil then
                local v2

                for i, j in u103.friends do
                    v2 = tonumber(j.id)

                    if v2 ~= nil then
                        table.insert(v1, v2)
                    end
                end
            end

            return v1
        end,
        v11
    )
    local u115 = u107 == "NotReady"
    local v12 = {u87}
    local u122 = React.useCallback(
        function() -- Line: 182; upvalues: u87 (val)
            u87.FetchMoreFriends()
        end,
        v12
    )
    local u127 = React.useCallback(
        function(a1, a2) -- Line: 188; upvalues: searchFriendsAsync (upval); types: a1: string, a2: string?
            return searchFriendsAsync(a1, a2, 20)
        end,
        {}
    )
    local u133 = if not FFlagBuildExperiencePlaytesterAddTelemetry then
        nil
    else
        React.useRef({
            searched = false,
            addAttempts = 0,
            addFailures = 0,
            addedCount = 0,
            dismissReported = false,
        })
    local v13 = {u52, universeId, onInvitesSent}
    local u160 = React.useCallback(
        function(a1, a2)
            -- Line: 202
            -- upvalues: FFlagBuildExperiencePlaytesterAddTelemetry (upval), u133 (val), u52 (val), universeId (val)
            -- upvalues: sendBuildExperienceEvent (upval), u34 (val), onInvitesSent (val)
            -- upvalues: getAddFailureParameters (upval), Logger (upval), u28 (val)
            -- types: a1: table, a2: string?
            if FFlagBuildExperiencePlaytesterAddTelemetry and u133 ~= nil then
                local current = u133.current
                current.addAttempts = current.addAttempts + 1
            end

            return ((u52.sendInvites(universeId, a1, a2)):andThen(function(a1_2)
                -- Line: 208
                -- upvalues: FFlagBuildExperiencePlaytesterAddTelemetry (upval), u133 (upval)
                -- upvalues: sendBuildExperienceEvent (upval), universeId (upval), a1 (val), u34 (upval)
                -- upvalues: onInvitesSent (upval)
                -- types: a1_2: table
                local added = a1_2.added

                if FFlagBuildExperiencePlaytesterAddTelemetry and u133 ~= nil then
                    local current = u133.current
                    current.addedCount = current.addedCount + #added
                end

                local rejected = a1_2.rejected
                local v1 = sendBuildExperienceEvent
                local v2 = {
                    count = tostring(#added),
                    rejectedCount = if not FFlagBuildExperiencePlaytesterAddTelemetry then nil else tostring(#rejected),
                    requestedCount = if not FFlagBuildExperiencePlaytesterAddTelemetry then nil else tostring(#a1),
                }

                v1(
                    "PLAYTESTERS_ADDED",
                    {universeId = universeId},
                    v2
                )

                if #added == 0 then
                    if #rejected > 0 then
                        u34({navigateOnDismiss = false, userIds = rejected})
                        return
                    end

                    onInvitesSent()

                    return
                end

                if #rejected > 0 then
                    u34({navigateOnDismiss = true, userIds = rejected})
                    return
                end

                onInvitesSent()
            end)):catch(function(a1_2)
                -- Line: 245
                -- upvalues: FFlagBuildExperiencePlaytesterAddTelemetry (upval), u133 (upval)
                -- upvalues: sendBuildExperienceEvent (upval), universeId (upval), getAddFailureParameters (upval)
                -- upvalues: a1 (val), Logger (upval), u28 (upval)
                if FFlagBuildExperiencePlaytesterAddTelemetry and u133 ~= nil then
                    local current = u133.current
                    current.addFailures = current.addFailures + 1
                end

                local v1 = sendBuildExperienceEvent
                local v2 = if not FFlagBuildExperiencePlaytesterAddTelemetry then
                    {count = tostring(#a1)}
                else
                    getAddFailureParameters(a1_2, #a1)

                v1(
                    "PLAYTESTERS_ADD_FAILED",
                    {universeId = universeId},
                    v2
                )

                Logger:warning("PrivateInvitesPicker: add playtesters failed for universe {}: {}", universeId, a1_2)
                u28(true)
            end)
        end,
        v13
    )
    local v14 = React.useCallback(
        function() -- Line: 268; upvalues: u28 (val)
            u28(false)
        end,
        {}
    )
    local v15 = {u33, onInvitesSent}
    v13 = React.useCallback(
        function() -- Line: 274; upvalues: u33 (val), u34 (val), onInvitesSent (val)
            local navigateOnDismiss = u33.navigateOnDismiss
            u34({navigateOnDismiss = false, userIds = {}})

            if navigateOnDismiss then
                onInvitesSent()
            end
        end,
        v15
    )
    local v16 = {u113, u115, u122, u127, u160, u75, u82}
    v15 = useUserPicker(
        (React.useMemo(
            function()
                -- Line: 283
                -- upvalues: u113 (val), u115 (val), u122 (val), u127 (val), u160 (val), u75 (val), u82 (val)
                return {
                    browseIds = u113,
                    browseIsLoading = u115,
                    loadMoreBrowse = u122,
                    onSearch = u127,
                    onSubmit = u160,
                    selectionLimit = u75,
                    excludeUserIds = u82,
                }
            end,
            v16
        ))
    )
    local u209 = if not FFlagBuildExperiencePlaytesterAddTelemetry then
        nil
    else
        string.find(v15.searchText, "%S") ~= nil

    if FFlagBuildExperiencePlaytesterAddTelemetry then
        local v17 = {u209}
        React.useEffect(
            function() -- Line: 312; upvalues: u133 (val), u209 (val)
                if u133 ~= nil and u209 then
                    u133.current.searched = true
                end
            end,
            v17
        )
    end

    local onClose = a1.onClose
    local selectedCount = v15.selectedCount
    local u237 = if not FFlagBuildExperiencePlaytesterAddTelemetry then nil else #v15.userIds

    if not FFlagBuildExperiencePlaytesterAddTelemetry then
        v1 = nil
    else
        local v18 = {
            u113,
            u82,
            u107,
            u115,
            u68,
            u64,
            selectedCount,
            u209,
            u237,
            universeId,
            onClose,
        }
        v1 = React.useCallback(
            function()
                -- Line: 326
                -- upvalues: u133 (val), u113 (val), u82 (val), u107 (val), u115 (val), u68 (val)
                -- upvalues: sendBuildExperienceEvent (upval), universeId (val), u64 (val), selectedCount (val)
                -- upvalues: u209 (val), u237 (val), onClose (val)
                local current = if u133 == nil then nil else u133.current

                if current ~= nil and not current.dismissReported then
                    current.dismissReported = true
                    local v1 = 0

                    for i, j in u113 do
                        if not u82[j] then
                            v1 = v1 + 1
                        end
                    end

                    local v2 = if u107 ~= "Failed" then
                        if not u115 then
                            if u68 ~= "Failed" then
                                if u68 == "Ready" then
                                    if #u113 ~= 0 then
                                        if v1 ~= 0 then "none" else "all_added"
                                    else
                                        "no_friends"
                                else
                                    "invited_loading"
                            else
                                "invited_load_error"
                        else
                            "loading"
                    else
                        "load_error"
                    sendBuildExperienceEvent(
                        "PLAYTEST_PICKER_DISMISSED",
                        {universeId = universeId},
                        {
                            friendsLoaded = tostring(#u113),
                            availableCount = tostring(v1),
                            invitedCount = tostring(#u64),
                            selectedCount = tostring(selectedCount),
                            emptyState = v2,
                            searched = if not current.searched then "false" else "true",
                            searchActive = if not u209 then "false" else "true",
                            visibleCount = tostring(u237),
                            addAttempts = tostring(current.addAttempts),
                            addFailures = tostring(current.addFailures),
                            addedCount = tostring(current.addedCount),
                        }
                    )
                end

                onClose()
            end,
            v18
        )
    end

    local v19, u302 = React.useState(true)
    local v20 = React.useCallback(
        function() -- Line: 382; upvalues: u302 (val)
            u302(false)
        end,
        {}
    )
    local u311, u312 = React.useState(nil)
    local v21 = React.useCallback(
        function(a1) -- Line: 391; upvalues: u312 (val); types: a1: userdata?
            u312(a1)
        end,
        {}
    )
    local loadMore = v15.loadMore
    local v22 = {u311, loadMore}

    React.useEffect(
        function() -- Line: 395; upvalues: u311 (val), loadMore (val)
            if u311 == nil then
                return
            end

            local u1 = u311

            local function maybeLoadMore() -- Line: 400; upvalues: u1 (val), loadMore (upval)
                local v1 = u1.AbsoluteCanvasSize.Y
                    - (u1.CanvasPosition.Y + u1.AbsoluteWindowSize.Y)

                if 0 < u1.AbsoluteCanvasSize.Y and v1 <= 240 then
                    loadMore()
                end
            end

            local u10 = (u1:GetPropertyChangedSignal("CanvasPosition")):Connect(maybeLoadMore)
            local u18 = (u1:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(maybeLoadMore)
            local u26 = (u1:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(maybeLoadMore)
            local v1 = u1.AbsoluteCanvasSize.Y
                - (u1.CanvasPosition.Y + u1.AbsoluteWindowSize.Y)

            if 0 < u1.AbsoluteCanvasSize.Y and v1 <= 240 then
                loadMore()
            end

            return function() -- Line: 411; upvalues: u10 (val), u18 (val), u26 (val)
                u10:Disconnect()
                u18:Disconnect()
                u26:Disconnect()
            end
        end,
        v22
    )

    local v23 = {isOpen = v19}
    v23.onClose = if not FFlagBuildExperiencePlaytesterAddTelemetry then
        a1.onClose
    else
        if v1 == nil then a1.onClose else v1
    v23.onRequestClose = v20
    v23.scrollingFrameRef = v21
    v23.searchText = v15.searchText
    v23.setSearchText = v15.setSearchText
    v23.searchPlaceholder = searchPlaceholder
    v23.userIds = v15.userIds
    v23.isLoading = v15.isLoading
    v23.emptyText = if u107 ~= "Failed" then
        if not (#u113 > 0) then noFriends else allFriendsAdded
    else
        friendsLoadError
    v23.isSelected = v15.isSelected
    v23.canSelect = v15.canSelect
    v23.toggleSelected = v15.toggleSelected
    v23.hasSelection = v15.hasSelection
    v23.submit = v15.submit
    v23.isSubmitting = v15.isSubmitting
    v23.sendButtonText = if not (1 < v15.selectedCount) then addPlaytester else addPlaytesters
    v23.hasAddError = v3
    v23.onDismissAddError = v14
    v23.rejectedInviteUserIds = u33.userIds
    v23.onDismissRejectedInvite = v13
    v23.testId = a1.testId

    return v23
end