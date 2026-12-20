-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationListViewRecycler
-- Decompile time: 51.52 ms

local IXPService = game:GetService("IXPService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatPerfExperimentation = require(Parent.SocialExperiments).AppChatPerfExperimentation
local AppPage = require(Parent.RobloxAppEnums).AppPage
local CoreGui = require(Parent.ReactFocusNavigation).EngineInterface.CoreGui
local FocusNavigationService = require(Parent.ReactFocusNavigation).FocusNavigationService
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local SharedFlags = require(Parent.SharedFlags)
local Signal = require(Parent.AppCommonLib).Signal
local Signals = require(Parent.Signals)
local SocialCarousel = require(Parent.SocialCarousel)
local SocialExperiments = require(Parent.SocialExperiments)
local Foundation = require(Parent.Foundation)
local ViewRecycler = require(Parent.ViewRecycler)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local FFlagAppChatConversationListViewRecyclerConsoleProps = require(AppChat.Flags.FFlagAppChatConversationListViewRecyclerConsoleProps)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagFriendsChatUseViewRecyclerConversationList = require(AppChat.Flags.FFlagFriendsChatUseViewRecyclerConversationList)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local createScrollIntervalTracker = require(AppChat.Telemetry.createScrollIntervalTracker)
local Constants = SocialCarousel.Constants
local Enums = SocialCarousel.Enums
local SquadQuickStartExperimentation = SocialExperiments.SquadQuickStartExperimentation
local ConversationListItemKind = require(script.Parent.ConversationListItemKind)
local ConversationListViewRecyclerItems = require(script.Parent.ConversationListViewRecyclerItems)

require(script.Parent.ConversationListTrailingItems)

local ConversationRowLookup = require(script.Parent.ConversationRowLookup)
local u110 = game:DefineFastInt("AppChatChatLandingInitialFetchLimit", 5)
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagFriendsChatSuggestedUsers = SharedFlags.FFlagFriendsChatSuggestedUsers
local u118 = game:DefineFastInt("AppChatChatLandingInitialFetchMinimumConversations", 30)
local FFlagAppChatRemoveConversationListDividerIxpEnabled = require(AppChat.Flags.FFlagAppChatRemoveConversationListDividerIxpEnabled)
local FStringAppChatRemoveConversationListDividerIxpLayer = require(AppChat.Flags.FStringAppChatRemoveConversationListDividerIxpLayer)
local FFlagAppChatReactionsIxpEnabled = require(AppChat.Flags.FFlagAppChatReactionsIxpEnabled)
local logReactionsIxpExposure = require(AppChat.Utils.logReactionsIxpExposure)
local u140 = game:DefineFastInt("AppChatPerfChatLandingPaginationOnStartReachedUnits", 1)
local u146 = game:DefineFastInt("AppChatPerfChatLandingPaginationOnEndReachedUnits", 10)
local PartyPageCarouselExperimentation = require(Parent.SocialExperiments).PartyPageCarouselExperimentation
local u160 = (require(script.Parent.Logger)):new(script.Name)
local u167 = game:DefineFastInt("AppChatConversationListScrollBarIdleHideMs", 1500) / 1000
local u168 = {dampingRatio = 1, frequency = 2, restingVelocityLimit = 0.1, restingPositionLimit = 0.1}

local function noop() -- Line: 72
end

local u170 = {entryHeight = 64, LayoutOrder = 1, showHeaderEntries = true, itemList = {}}
u170.Size = UDim2.fromScale(1, 1)
u170.onScrollUpdate = noop
u170.navigateToConversationFromUserId = noop
u170.navigateToQuickStartSquadInviteFriends = noop
u170.navigateToSquadLobby = noop
u170.fireConversationImpressionEvent = noop
u170.fireConversationClickedEvent = noop
u170.rowProps = {}

local function getAutoLoadNextRequestKey(a1) -- Line: 89
    local id = if a1[1] == nil then nil else a1[1].id
    local id_2 = if a1[#a1] == nil then nil else a1[#a1].id

    return (("%*:%*:%*"):format(#a1, tostring(id), (tostring(id_2))))
end

local function buildConversationItems(a1, a2) -- Line: 95; upvalues: ConversationListViewRecyclerItems (val)
    local v1 = table.create(#a1)

    for i, j in a1 do
        v1[i] = (ConversationListViewRecyclerItems.conversation(j.id, a2))
    end

    return v1
end

local function buildTrailingItems(a1, a2)
    -- Line: 105
    -- upvalues: ConversationListItemKind (val), ConversationListViewRecyclerItems (val)
    -- types: a1: table
    local v1
    local v2 = table.create(#a1)
    local v3 = nil
    local v4 = nil
    local v5 = a2

    for i, j in a1, v3, v4 do
        v1 = if j.kind == ConversationListItemKind.SuggestedUser then
            ConversationListViewRecyclerItems.suggestedUser(j, v5)
        else
            if j.kind ~= ConversationListItemKind.SuggestedUserPlaceholder then
                j
            else
                ConversationListViewRecyclerItems.suggestedUser(j, v5)
        v2[i] = v1
    end

    return v2
end

local function hideLastConversationDivider(a1)
    -- Line: 119
    -- upvalues: ConversationListViewRecyclerItems (val)
    -- types: a1: table
    local v1 = #a1

    if v1 == 0 then
        return a1
    end

    local v2 = table.clone(a1)
    local v3 = v2[v1]
    v2[v1] = (ConversationListViewRecyclerItems.conversation(v3.id, v3.presentationSignal, true))

    return v2
end

local function concatItems(a1, a2) -- Line: 132
    local v1 = table.create(#a1 + #a2)
    table.move(a1, 1, #a1, 1, v1)
    table.move(a2, 1, #a2, #a1 + 1, v1)

    return v1
end

local function usePresentationSignal(a1) -- Line: 139; upvalues: React (val), Signals (val)
    local u4 = React.useState(function() -- Line: 140; upvalues: Signals (upval), a1 (val)
        local v1, v2 = Signals.createSignal(a1)
        return {get = v1, set = v2}
    end)
    local v1 = {u4, a1}

    React.useLayoutEffect(
        function() -- Line: 148; upvalues: u4 (val), a1 (val)
            u4.set(a1)
        end,
        v1
    )

    return u4.get
end

local function useListHandle(a1, a2)
    -- Line: 164
    -- upvalues: React (val), ConversationRowLookup (val)
    -- types: a1: table?, a2: userdata?
    local v1 = {a1, a2}
    React.useEffect(
        function() -- Line: 165; upvalues: a1 (val), a2 (val), ConversationRowLookup (upval)
            if a1 == nil then
                return nil
            end

            a1.current = {
                findRow = function(a1) -- Line: 170; upvalues: a2 (upval), ConversationRowLookup (upval); types: a1: string
                    if a2 == nil then
                        return nil
                    end

                    return ConversationRowLookup.findVisibleRow(a2, a1)
                end,
                getConversationId = function(a1) -- Line: 176; upvalues: a2 (upval), ConversationRowLookup (upval); types: a1: userdata
                    if a2 ~= nil and a1:IsDescendantOf(a2) then
                        return ConversationRowLookup.getConversationId(a1)
                    end

                    return nil
                end,
                onRowReused = ConversationRowLookup.onConversationChanged,
            }

            return function() -- Line: 184; upvalues: a1 (upval)
                a1.current = nil
            end
        end,
        v1
    )
end

local function usePagination(a1, a2) -- Line: 190; upvalues: React (val), u110 (val), u118 (val), u160 (val)
    local u5 = React.useRef(0)
    local u9 = React.useRef(nil)
    local u13 = React.useRef(false)
    local v1 = {a2}
    local u19 = React.useMemo(
        function() -- Line: 194; upvalues: a2 (val)
            local v1 = a2
            local id = if v1[1] == nil then nil else v1[1].id
            local id_2 = if v1[#v1] == nil then nil else v1[#v1].id

            return (("%*:%*:%*"):format(#v1, tostring(id), (tostring(id_2))))
        end,
        v1
    )
    local u25 = false

    if a1.loadNext ~= nil then
        u25 = not a1.isLoadingNext

        if u25 then
            u25 = not a1.oldestConversationIsFetched
        end
    end

    local useEffect = React.useEffect
    local v2 = {a1.isLoadingNext}

    useEffect(
        function() -- Line: 199; upvalues: u13 (val), a1 (val), u9 (val)
            if u13.current and not a1.isLoadingNext then
                u9.current = nil
            end

            u13.current = a1.isLoadingNext == true
        end,
        v2
    )

    local useCallback = React.useCallback
    v2 = {u25, u19, a1.loadNext}
    local u44 = useCallback(
        function() -- Line: 206; upvalues: u25 (val), u9 (val), u19 (val), a1 (val)
            if u25 and u9.current ~= u19 then
                u9.current = u19
                a1.loadNext()

                return true
            end

            return false
        end,
        v2
    )
    local v3 = {a2, u25, u44}

    React.useEffect(
        function()
            -- Line: 216
            -- upvalues: u25 (val), u5 (val), u110 (upval), a2 (val), u118 (upval), u44 (val), u160 (upval)
            if u25 and u5.current < u110 then
                local v1 = #a2

                if v1 < u118 then
                    v1 = u5.current + 1

                    if u44() then
                        u5.current = v1
                        u160:info("Loading more conversations because the list (count: {} out of {}) is not enough (attempt {} out of {})", #a2, u118, u5.current, u110)
                    end
                end
            end
        end,
        v3
    )

    v3 = {u44}
    local v4 = React.useCallback(
        function() -- Line: 236; upvalues: u44 (val), u160 (upval)
            if u44() then
                u160:debug("ViewRecycler onEndReached - Loading more conversations")
            end
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v5 = {a1.loadPrevious, a1.isLoadingPrevious}

    return u25, u44,
        (useCallback_3(
            function() -- Line: 242; upvalues: a1 (val), u160 (upval)
                if a1.loadPrevious ~= nil and not a1.isLoadingPrevious then
                    u160:debug("ViewRecycler onStartReached - Loading previous conversations")
                    a1.loadPrevious()
                end
            end,
            v5
        )), v4
end

local function useUnderfillPagination(a1) -- Line: 252; upvalues: React (val), u160 (val)
    local u4 = React.useRef(0)
    local u8 = React.useRef(0)
    local v1 = {a1}
    local u14 = React.useCallback(
        function() -- Line: 255; upvalues: u8 (val), u4 (val), a1 (val), u160 (upval)
            if 0 < u8.current
                and 0 < u4.current
                and u8.current <= u4.current
                and a1() then
                u160:info("Loading more conversations because ViewRecycler content does not fill the viewport")
            end
        end,
        v1
    )
    local v2 = {u14}
    local v3 = {u14}

    return (React.useCallback(
        function(a1) -- Line: 267; upvalues: u4 (val), u14 (val)
            u4.current = a1.Y
            u14()
        end,
        v2
    )),
        (React.useCallback(
            function(a1) -- Line: 271; upvalues: u8 (val), u14 (val)
                u8.current = a1
                u14()
            end,
            v3
        ))
end

local function useScrollTracking(a1, a2)
    -- Line: 279
    -- upvalues: React (val), Signal (val), FFlagAppChatPerfTracking (val), createScrollIntervalTracker (val)
    -- upvalues: AppChatPerfTracker (val)
    local u6 = React.useMemo(
        function() -- Line: 280; upvalues: Signal (upval)
            return Signal.new()
        end,
        {}
    )
    local u10 = React.useRef(nil)
    local u14, u15 = React.useState(nil)
    local v1 = {u6, a1, a2}
    local v2 = React.useCallback(
        function(a1_2)
            -- Line: 286
            -- upvalues: FFlagAppChatPerfTracking (upval), u10 (val), a2 (val), u6 (val), a1 (val)
            if FFlagAppChatPerfTracking and u10.current then
                u10.current.onScrollTick()
            end

            if a2 ~= nil then
                a2()
            end

            u6:fire()
            a1({CanvasPosition = Vector2.new(0, a1_2)})
        end,
        v1
    )
    local v3 = React.useCallback(
        function(a1) -- Line: 300; upvalues: u15 (val)
            u15(a1)
        end,
        {}
    )
    local v4 = {u14}

    React.useEffect(
        function()
            -- Line: 304
            -- upvalues: u14 (val), FFlagAppChatPerfTracking (upval), u10 (val), createScrollIntervalTracker (upval)
            -- upvalues: AppChatPerfTracker (upval)
            if u14 == nil then
                return nil
            end

            u14.Selectable = false

            if FFlagAppChatPerfTracking then
                u10.current = createScrollIntervalTracker(AppChatPerfTracker.Events.ScrollConversationList, u14)
            end

            return function() -- Line: 316; upvalues: u10 (upval)
                if u10.current then
                    u10.current.cleanup()

                    u10.current = nil
                end
            end
        end,
        v4
    )

    return u6, v3, v2, u14
end

local u190 = table.freeze({
    recordMeasurementAndShouldUpdateEstimates = function(a1) -- Line: 328; types: a1: number
        return false
    end,
})

local function useMeasuredLayout(a1, a2)
    -- Line: 337
    -- upvalues: React (val), ViewRecycler (val), u190 (val)
    -- types: a2: boolean
    local v1 = {a2, if not a2 then 0 else a1}
    local u13 = React.useMemo(
        function() -- Line: 340; upvalues: ViewRecycler (upval), a1 (val), a2 (val), u190 (upval)
            return ViewRecycler.Layout.measured({estimatedItemLength = a1, estimationPolicy = if not a2 then nil else u190})
        end,
        v1
    )
    local v2 = {u13}

    React.useEffect(
        function() -- Line: 347; upvalues: u13 (val)
            return function() -- Line: 348; upvalues: u13 (upval)
                u13.destroy()
            end
        end,
        v2
    )

    return u13
end

local function useConversationListScrollbar(a1, a2, a3)
    -- Line: 356
    -- upvalues: React (val), ReactOtter (val), u167 (val), u168 (val)
    local u6 = React.useRef(nil)
    local v1, u11 = ReactOtter.useAnimatedBinding(1)
    local v2 = {a1, u11}
    local v3 = React.useCallback(
        function()
            -- Line: 360
            -- upvalues: a1 (val), u6 (val), u11 (val), ReactOtter (upval), u167 (upval), u168 (upval)
            if not a1 then
                return
            end

            if u6.current ~= nil then
                pcall(task.cancel, u6.current)

                u6.current = nil
            end

            u11(ReactOtter.instant(0))

            u6.current = task.delay(
                u167,
                function() -- Line: 370; upvalues: u6 (upval), u11 (upval), ReactOtter (upval), u168 (upval)
                    u6.current = nil
                    u11(ReactOtter.spring(1, u168))
                end
            )
        end,
        v2
    )

    React.useEffect(
        function() -- Line: 376; upvalues: u6 (val)
            return function() -- Line: 377; upvalues: u6 (upval)
                if u6.current ~= nil then
                    pcall(task.cancel, u6.current)

                    u6.current = nil
                end
            end
        end,
        {}
    )

    return {
        ScrollBarThickness = if not a1 then 0 else a2 or 8,
        ScrollBarImageColor3 = if not a1 then nil else a3,
        ScrollBarImageTransparency = if not a1 then nil else v1,
    }, v3
end

local function useListData(a1, a2)
    -- Line: 393
    -- upvalues: React (val), concatItems (val), ConversationListViewRecyclerItems (val)
    local v1 = {a1, a2}
    local u8 = React.useMemo(
        function() -- Line: 394; upvalues: concatItems (upval), a1 (val), a2 (val)
            return (concatItems(a1, a2))
        end,
        v1
    )
    local v2 = {u8}

    return React.useMemo(
        function() -- Line: 400; upvalues: u8 (val), ConversationListViewRecyclerItems (upval)
            return {items = u8, getItemKey = ConversationListViewRecyclerItems.getItemKey}
        end,
        v2
    ), u8
end

local function useCanvasBottomPadding(a1, a2, a3)
    -- Line: 410
    -- upvalues: React (val), concatItems (val), ConversationListViewRecyclerItems (val)
    return React.useMemo(
        function()
            -- Line: 411
            -- upvalues: a2 (val), a1 (val), concatItems (upval), ConversationListViewRecyclerItems (upval), a3 (val)
            if a2 ~= nil and not (a2 <= 0) then
                return (concatItems(
                    a1,
                    {ConversationListViewRecyclerItems.canvasBottomPadding(a2, a3)}
                ))
            end

            return a1
        end,
        {a1, a2, a3}
    )
end

local function useLegacyListRef(a1, a2, a3) -- Line: 425; upvalues: React (val)
    local v1 = {a2}
    local u8 = React.useMemo(
        function() -- Line: 426; upvalues: a2 (val)
            if a2 then
                return {}
            end

            return nil
        end,
        v1
    )
    local v2 = {a1, u8}

    React.useLayoutEffect(
        function() -- Line: 430; upvalues: a1 (val), u8 (val)
            if a1 == nil then
                return nil
            end

            local u5 = if u8 == nil then nil else {_nativeRef = u8}
            a1.current = {
                _listRef = {
                    _scrollRef = {
                        getNativeScrollRef = function() -- Line: 438; upvalues: u5 (val)
                            return u5
                        end,
                    },
                },
            }

            return function() -- Line: 444; upvalues: a1 (upval)
                a1.current = nil
            end
        end,
        v2
    )

    return React.useCallback(
        function(a1) -- Line: 449; upvalues: u8 (val), a3 (val)
            if u8 ~= nil then
                u8.current = a1
            end

            a3(a1)
        end,
        {u8, a3}
    )
end

return React.memo(function(a1)
    -- Line: 457
    -- upvalues: Cryo (val), u170 (val), useTokens (val), usePagination (val), useUnderfillPagination (val)
    -- upvalues: useConversationListScrollbar (val), useScrollTracking (val), React (val), ConversationRowLookup (val)
    -- upvalues: FFlagFriendsChatUseViewRecyclerConversationList (val), AppChatPerfExperimentation (val)
    -- upvalues: PartyPageCarouselExperimentation (val), SquadQuickStartExperimentation (val)
    -- upvalues: FFlagAppChatRemoveConversationListDividerIxpEnabled (val), IXPService (val)
    -- upvalues: FStringAppChatRemoveConversationListDividerIxpLayer (val), FFlagAppChatReactionsIxpEnabled (val)
    -- upvalues: logReactionsIxpExposure (val), FocusNavigationService (val), CoreGui (val), AppPage (val)
    -- upvalues: Constants (val), Enums (val), usePresentationSignal (val), FFlagAppIaScrollAway (val)
    -- upvalues: ConversationListViewRecyclerItems (val), buildConversationItems (val), buildTrailingItems (val)
    -- upvalues: FFlagFriendsChatSuggestedUsers (val), concatItems (val)
    -- upvalues: FFlagAppChatConversationListViewRecyclerConsoleProps (val), useListData (val), useLegacyListRef (val)
    -- upvalues: useMeasuredLayout (val), View (val), ViewRecycler (val), u140 (val), u146 (val)
    local v1
    local u6 = Cryo.Dictionary.join(u170, a1)
    local entryHeight = u6.entryHeight
    local itemList = u6.itemList
    local Size = u6.Size
    local LayoutOrder = u6.LayoutOrder
    local onScrollUpdate = u6.onScrollUpdate
    local navigateToConversationFromUserId = u6.navigateToConversationFromUserId
    local navigateToQuickStartSquadInviteFriends = u6.navigateToQuickStartSquadInviteFriends
    local navigateToSquadLobby = u6.navigateToSquadLobby
    local fireConversationImpressionEvent = u6.fireConversationImpressionEvent
    local fireConversationClickedEvent = u6.fireConversationClickedEvent
    local showHeaderEntries = u6.showHeaderEntries
    local rowProps = u6.rowProps
    local u20 = useTokens()
    local v2, v3, v4, v5 = usePagination(u6, itemList)
    local v6, v7 = useUnderfillPagination(v3)
    local v8, v9 = useConversationListScrollbar(u6.showScrollbarOnScroll == true, u6.scrollbarThickness, u20.Color.Content.Emphasis.Color3)
    local u51, v10, v11, u54 = useScrollTracking(onScrollUpdate, v9)
    local handleRef = u6.handleRef
    local v12 = {handleRef, u54}

    React.useEffect(
        function() -- Line: 165; upvalues: handleRef (val), u54 (val), ConversationRowLookup (upval)
            if handleRef == nil then
                return nil
            end

            handleRef.current = {
                findRow = function(a1) -- Line: 170; upvalues: u54 (upval), ConversationRowLookup (upval); types: a1: string
                    if u54 == nil then
                        return nil
                    end

                    return ConversationRowLookup.findVisibleRow(u54, a1)
                end,
                getConversationId = function(a1) -- Line: 176; upvalues: u54 (upval), ConversationRowLookup (upval); types: a1: userdata
                    if u54 ~= nil and a1:IsDescendantOf(u54) then
                        return ConversationRowLookup.getConversationId(a1)
                    end

                    return nil
                end,
                onRowReused = ConversationRowLookup.onConversationChanged,
            }

            return function() -- Line: 184; upvalues: handleRef (upval)
                handleRef.current = nil
            end
        end,
        v12
    )

    React.useEffect(
        function()
            -- Line: 485
            -- upvalues: FFlagFriendsChatUseViewRecyclerConversationList (upval), u6 (val)
            -- upvalues: AppChatPerfExperimentation (upval), PartyPageCarouselExperimentation (upval)
            -- upvalues: SquadQuickStartExperimentation (upval)
            -- upvalues: FFlagAppChatRemoveConversationListDividerIxpEnabled (upval), IXPService (upval)
            -- upvalues: FStringAppChatRemoveConversationListDividerIxpLayer (upval)
            -- upvalues: FFlagAppChatReactionsIxpEnabled (upval), logReactionsIxpExposure (upval)
            if not FFlagFriendsChatUseViewRecyclerConversationList or u6.shouldLogPerfExposure ~= false then
                AppChatPerfExperimentation.logExposure()
            end

            if u6.shouldLogHeaderEntryExposures ~= false then
                PartyPageCarouselExperimentation.logExposure()

                if SquadQuickStartExperimentation.isLogExposureEnabled then
                    SquadQuickStartExperimentation.logExposure()
                end

                if FFlagAppChatRemoveConversationListDividerIxpEnabled then
                    IXPService:LogFlagLinkedUserLayerExposure(FStringAppChatRemoveConversationListDividerIxpLayer)
                end

                if FFlagAppChatReactionsIxpEnabled then
                    logReactionsIxpExposure()
                end
            end
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 505; upvalues: FocusNavigationService (upval), CoreGui (upval)
            local u3 = FocusNavigationService.new(CoreGui)
            return function() -- Line: 507; upvalues: u3 (val)
                u3:teardown()
            end
        end,
        {}
    )

    local u75 = u6.canAccessParty == true
    local isPartyQuickStartEnabled = u6.isPartyQuickStartEnabled
    local useMemo = React.useMemo
    local v13 = {u6.isInExperience, u51}
    local u85 = useMemo(
        function() -- Line: 514; upvalues: AppPage (upval), u6 (val), Constants (upval), u51 (val)
            local v1 = {sortId = 0, sortIndex = 1, appPage = AppPage.Chat}
            local PARTY_PAGE_IN_EXP = if not u6.isInExperience then
                Constants.ANALYTICS.SRC.PARTY_PAGE_UA
            else
                Constants.ANALYTICS.SRC.PARTY_PAGE_IN_EXP
            v1.impressionTag = PARTY_PAGE_IN_EXP
            v1.scrollViewPositionChangedSignal = u51

            return v1
        end,
        v13
    )
    local v14 = {navigateToConversationFromUserId}
    local u93 = React.useCallback(
        function(a1) -- Line: 526; upvalues: navigateToConversationFromUserId (val)
            navigateToConversationFromUserId(a1.id)
        end,
        v14
    )
    local v15 = {navigateToQuickStartSquadInviteFriends, u93}
    local u102 = React.useMemo(
        function() -- Line: 530; upvalues: Enums (upval), navigateToQuickStartSquadInviteFriends (val), u93 (val)
            return {
                {
                    tileGroup = Enums.TileGroup.StartSquad,
                    onActivated = navigateToQuickStartSquadInviteFriends,
                },
                {tileGroup = Enums.TileGroup.FriendsList, onActivated = u93},
            }
        end,
        v15
    )
    local useMemo_3 = React.useMemo
    local v16 = {
        entryHeight,
        u75,
        u6.isWideMode,
        u6.onActivated,
        navigateToSquadLobby,
        fireConversationImpressionEvent,
        fireConversationClickedEvent,
        rowProps.showBackground,
        u6.localUserId,
        u6.isDebugEnabled,
        u6.handleRef,
    }
    local u132 = usePresentationSignal(
        (useMemo_3(
            function()
                -- Line: 543
                -- upvalues: entryHeight (val), u75 (val), u6 (val), navigateToSquadLobby (val)
                -- upvalues: fireConversationImpressionEvent (val), fireConversationClickedEvent (val), rowProps (val)
                return {
                    entryHeight = entryHeight,
                    isSquadEnabled = u75,
                    isWideMode = u6.isWideMode,
                    onActivated = u6.onActivated,
                    onSquadJoinButtonActivated = navigateToSquadLobby,
                    fireImpressionEvent = fireConversationImpressionEvent,
                    fireClickEvent = fireConversationClickedEvent,
                    showBackground = rowProps.showBackground,
                    localUserId = u6.localUserId,
                    isDebugEnabled = u6.isDebugEnabled == true,
                    markRows = u6.handleRef ~= nil,
                }
            end,
            v16
        ))
    )
    v16 = true

    if u6.filterText ~= "" then
        v16 = u6.filterText == nil
    end

    local u142 = showHeaderEntries and v16
    local u145 = PartyPageCarouselExperimentation.getPartyPageCarouselEnabled()
    local useMemo_4 = React.useMemo
    local v17 = {
        u142,
        isPartyQuickStartEnabled,
        u145,
        u6.isWideMode,
        u6.isInExperience,
        u6.showGroupsLink,
        u6.canvasTopPadding,
        u20.Color.None,
        u102,
        u85,
        entryHeight,
    }
    local v18 = useMemo_4(
        function()
            -- Line: 575
            -- upvalues: FFlagAppIaScrollAway (upval), u6 (val), ConversationListViewRecyclerItems (upval), u20 (val)
            -- upvalues: u142 (val), isPartyQuickStartEnabled (val), u145 (val), u102 (val), u85 (val)
            -- upvalues: entryHeight (val)
            local v1 = {}

            if FFlagAppIaScrollAway and u6.canvasTopPadding ~= nil and 0 < u6.canvasTopPadding then
                table.insert(v1, (ConversationListViewRecyclerItems.canvasTopPadding(u6.canvasTopPadding, u20.Color.None)))
            end

            if u142 then
                table.insert(v1, (ConversationListViewRecyclerItems.chatLandingModal()))

                if not isPartyQuickStartEnabled or not u145 then
                    if isPartyQuickStartEnabled and not u145 then
                        table.insert(v1, (ConversationListViewRecyclerItems.quickStart(entryHeight)))
                    end
                elseif u6.isWideMode or not u6.isInExperience then
                    table.insert(v1, (ConversationListViewRecyclerItems.socialCarousel(u102, u6.isInExperience, u85)))
                elseif isPartyQuickStartEnabled and not u145 then
                    table.insert(v1, (ConversationListViewRecyclerItems.quickStart(entryHeight)))
                end

                if u6.showGroupsLink == true then
                    table.insert(v1, (ConversationListViewRecyclerItems.groupLink(entryHeight)))
                end
            end

            return v1
        end,
        v17
    )
    local v19 = {itemList, u132}
    local u180 = React.useMemo(
        function() -- Line: 608; upvalues: buildConversationItems (upval), itemList (val), u132 (val)
            return (buildConversationItems(itemList, u132))
        end,
        v19
    )
    local useMemo_6 = React.useMemo
    local v20 = {u6.renderSuggestedUser}
    local u189 = usePresentationSignal(
        (useMemo_6(
            function() -- Line: 611; upvalues: u6 (val)
                return {renderSuggestedUser = u6.renderSuggestedUser}
            end,
            v20
        ))
    )
    local trailingItems = u6.trailingItems
    local v21 = {trailingItems, u189}
    local u197 = React.useMemo(
        function() -- Line: 618; upvalues: trailingItems (val), buildTrailingItems (upval), u189 (val)
            if trailingItems ~= nil and #trailingItems ~= 0 then
                return (buildTrailingItems(trailingItems, u189))
            end

            return nil
        end,
        v21
    )
    local v22 = {u180, u197}
    local u204 = React.useMemo(
        function()
            -- Line: 624
            -- upvalues: u197 (val), u180 (val), FFlagFriendsChatSuggestedUsers (upval), concatItems (upval)
            -- upvalues: ConversationListViewRecyclerItems (upval)
            local v1

            if u197 == nil then
                return u180
            end

            if not FFlagFriendsChatSuggestedUsers then
                return (concatItems(u180, u197))
            end

            local v2 = concatItems
            local v3 = #u180

            if v3 ~= 0 then
                local v4 = table.clone(u180)
                local v5 = v4[v3]
                v4[v3] = (ConversationListViewRecyclerItems.conversation(v5.id, v5.presentationSignal, true))
                v1 = v4
            else
                v1 = u180
            end

            return (v2(v1, u197))
        end,
        v22
    )
    v21 = u204

    if FFlagAppChatConversationListViewRecyclerConsoleProps then
        local canvasBottomPadding = u6.canvasBottomPadding
        local None = u20.Color.None
        local v23 = {u204, canvasBottomPadding, None}
        v21 = React.useMemo(
            function()
                -- Line: 411
                -- upvalues: canvasBottomPadding (val), u204 (val), concatItems (upval)
                -- upvalues: ConversationListViewRecyclerItems (upval), None (val)
                if canvasBottomPadding ~= nil and not (canvasBottomPadding <= 0) then
                    return (concatItems(
                        u204,
                        {
                            ConversationListViewRecyclerItems.canvasBottomPadding(canvasBottomPadding, None),
                        }
                    ))
                end

                return u204
            end,
            v23
        )
    end

    v22, v1 = useListData(v18, v21)
    local v24 = v10

    if FFlagAppChatConversationListViewRecyclerConsoleProps then
        v24 = useLegacyListRef(u6.listRef, #v1 > 0, v10)
    end

    local v25 = useMeasuredLayout(entryHeight, u6.renderSuggestedUser ~= nil)

    if #v1 == 0 then
        return React.createElement(
            View,
            {
                BorderSizePixel = 0,
                Size = Size,
                backgroundStyle = u20.Color.None,
                LayoutOrder = LayoutOrder,
            }
        )
    end

    local createElement_2 = React.createElement
    local v26 = {
        BorderSizePixel = 0,
        Size = Size,
        backgroundStyle = u20.Color.None,
        LayoutOrder = LayoutOrder,
    }
    local v27 = {}
    local createElement_3 = React.createElement
    local VirtualList = ViewRecycler.VirtualList
    local v28 = {
        overscan = 2,
        autoScrollThreshold = 33,
        data = v22,
        layout = v25,
        axis = ViewRecycler.Axis.Y,
        itemType = ConversationListViewRecyclerItems.getItemType,
        scrollingFrameRef = v24,
        onViewportChanged = v6,
        onContentLengthChanged = v7,
        onScrollOffsetChanged = v11,
    }
    v28.onStartReached = if u6.loadPrevious == nil then
        nil
    else
        if u6.isLoadingPrevious then nil else v4
    v28.onEndReached = if not v2 then nil else v5
    v28.startReachedThreshold = entryHeight * u140
    v28.endReachedThreshold = entryHeight * u146
    v28.autoScrollOnChange = if not u6.holdScrollPositionOnChange then
        ViewRecycler.AutoScrollPolicy.WhenAtStart
    else
        nil
    local v29 = {
        Name = "RCTScrollView",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = v8.ScrollBarThickness,
        ScrollBarImageColor3 = v8.ScrollBarImageColor3,
        ScrollBarImageTransparency = v8.ScrollBarImageTransparency,
    }
    v29.ScrollingEnabled = if not FFlagAppChatConversationListViewRecyclerConsoleProps then
        nil
    else
        u6.scrollEnabled ~= false
    v28.scrollingFrameProps = v29
    v27.List = createElement_3(VirtualList, v28)

    return createElement_2(View, v26, v27)
end)