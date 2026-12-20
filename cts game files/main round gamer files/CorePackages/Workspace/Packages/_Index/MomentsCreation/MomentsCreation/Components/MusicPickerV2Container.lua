-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.MusicPickerV2Container
-- Decompile time: 13.63 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local MusicPicker_2 = require(Parent.MusicPicker)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local useAudioPlayback = require(MomentsCreation.Hooks.useAudioPlayback)
local MusicEditor = require(MomentsCreation.Components.MusicEditor)
local GetMusicStore = require(MomentsCreation.Stores.GetMusicStore)
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)

require(MomentsCreation.Types.CreationFlowTypes)
require(MomentsCreation.Types.Music)
require(Parent.MomentsTypes)

local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local FFlagMomentsCreationMusicPickerTabs = require(MomentsCreation.Flags.FFlagMomentsCreationMusicPickerTabs)
local FFlagMomentsAudioSaveButton = MomentsCommon.Flags.FFlagMomentsAudioSaveButton
local EventNames = MomentsCommon.Analytics.EventNames
local SessionManager = MomentsCommon.Analytics.SessionManager
local FunnelEventNames = MomentsCommon.Analytics.FunnelEventNames
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local MusicPicker = MusicPicker_2.MusicPicker
local MusicPickerContext = MusicPicker_2.MusicPickerContext
local useCallback = React.useCallback
local useEffect = React.useEffect
local useMemo = React.useMemo
local useState = React.useState

local function toItem(a1) -- Line: 64
    return {
        id = a1.AssetId,
        title = a1.Title,
        artist = a1.Artist,
        thumbnailAssetId = a1.AssetId,
    }
end

local function mapStatus(a1) -- Line: 73; types: a1: string
    if a1 == "loading" then
        return "loading"
    end

    if a1 == "error" then
        return "error"
    end

    return "success"
end

local function useStoreContent()
    -- Line: 85
    -- upvalues: GetMusicStore (val), useCreationFlowStrings (val), useState (val), useEffect (val), Signals (val)
    -- upvalues: useMemo (val)
    local u1 = GetMusicStore()
    local u3 = useCreationFlowStrings()
    local u8, u9 = useState(u1.getResults(false))
    local u14, u15 = useState(u1.getSearchStatus(false))
    local u18, u19 = useState(false)

    useEffect(
        function() -- Line: 93; upvalues: Signals (upval), u9 (val), u1 (val), u15 (val), u19 (val)
            return Signals.createEffect(function(a1)
                -- Line: 94
                -- upvalues: u9 (upval), u1 (upval), u15 (upval), u19 (upval)
                u9(u1.getResults(a1))
                u15(u1.getSearchStatus(a1))
                u19(u1.getIsLoadingMore(a1))
            end)
        end,
        {}
    )

    return useMemo(
        function() -- Line: 101; upvalues: u8 (val), u14 (val), u3 (val), u1 (val), u18 (val)
            local v1
            local v2 = {}

            for i, j in u8 do
                v1 = {
                    id = j.AssetId,
                    title = j.Title,
                    artist = j.Artist,
                    thumbnailAssetId = j.AssetId,
                }
                v2[i] = v1
            end

            return {
                items = v2,
                status = if u14 ~= "loading" then if u14 ~= "error" then "success" else "error" else "loading",
                emptyText = u3.MusicNoResults,
                errorText = u3.MusicSearchError,
                retryText = u3.GeneralCtaRetry,
                onRetry = u1.retry,
                onLoadMore = u1.loadMore,
                isLoadingMore = u18,
            }
        end,
        {u8, u14, u3, u1, u18}
    )
end

local function useSavedContent()
    -- Line: 123
    -- upvalues: useCreationFlowStrings (val), useMemo (val), BuilderIcons (val)
    local u1 = useCreationFlowStrings()
    return useMemo(
        function() -- Line: 125; upvalues: u1 (val), BuilderIcons (upval)
            return {
                status = "success",
                items = {},
                emptyState = {
                    title = u1.MusicSavedEmptyTitle,
                    subtitle = u1.MusicSavedEmptySubtitle,
                    icon = BuilderIcons.Icon.Bookmark,
                },
            }
        end,
        {u1}
    )
end

return function(a1)
    -- Line: 138
    -- upvalues: useCreationFlowStrings (val), GetMusicStore (val), useDeviceInsets (val), useStoreContent (val)
    -- upvalues: useMemo (val), BuilderIcons (val), useState (val), useEffect (val), Signals (val)
    -- upvalues: useAudioPlayback (val), useCallback (val), makeCreationEventFields (val), SessionManager (val)
    -- upvalues: FunnelEventNames (val), fireAnalyticsEvent (val), EventNames (val), FFlagMomentsAudioSaveButton (val)
    -- upvalues: React (val), MusicEditor (val), MusicPickerContext (val), MusicPicker (val)
    -- upvalues: FFlagMomentsCreationMusicPickerTabs (val)
    -- types: a1: table
    local controller = a1.controller
    local playback = controller.preview.playback
    local u5 = useCreationFlowStrings()
    local u7 = GetMusicStore()
    local v1 = useDeviceInsets()
    local u11 = useStoreContent()
    local u13 = useCreationFlowStrings()
    local v2 = {u13}
    local u19 = useMemo(
        function() -- Line: 125; upvalues: u13 (val), BuilderIcons (upval)
            return {
                status = "success",
                items = {},
                emptyState = {
                    title = u13.MusicSavedEmptyTitle,
                    subtitle = u13.MusicSavedEmptySubtitle,
                    icon = BuilderIcons.Icon.Bookmark,
                },
            }
        end,
        v2
    )
    local u22, u23 = useState(nil)
    local v3, u27 = useState(false)
    local u30, u31 = useState({})
    local v4, u35 = useState("")
    local u40, u41 = useState(playback.getTimeLength(false))
    local v5 = {playback}

    useEffect(
        function() -- Line: 154; upvalues: Signals (upval), u41 (val), playback (val)
            return Signals.createEffect(function(a1) -- Line: 155; upvalues: u41 (upval), playback (upval)
                u41(playback.getTimeLength(a1))
            end)
        end,
        v5
    )

    local v6, u50 = useState(nil)
    local v7 = {controller}

    useEffect(
        function() -- Line: 162; upvalues: Signals (upval), controller (val), u50 (val)
            return Signals.createEffect(function(a1) -- Line: 163; upvalues: controller (upval), u50 (upval)
                local v1 = controller.getActiveSession(a1)
                u50(if v1 == nil then nil else v1.getDraft(a1))
            end)
        end,
        v7
    )

    local u64 = useAudioPlayback(
        u22 ~= nil,
        u22,
        {autoplay = true, looping = false}
    )
    local v8 = {u40}

    useEffect(
        function() -- Line: 176; upvalues: playback (val), u7 (val), u40 (val)
            playback.pause()
            u7.search("", u40)
        end,
        v8
    )

    v8 = {u64.playback.isPlaying}
    useEffect(
        function() -- Line: 182; upvalues: u64 (val), u23 (val)
            if not u64.playback.isPlaying then
                u23(nil)
            end
        end,
        v8
    )

    v8 = {controller, playback}
    local v9 = useCallback(
        function() -- Line: 188; upvalues: playback (val), controller (val)
            playback.play()
            playback.setMuted(false)
            controller.discardActiveTool()
        end,
        v8
    )
    local v10 = {controller}
    v7 = useCallback(
        function(a1)
            -- Line: 194
            -- upvalues: controller (val), u23 (val), u27 (val), makeCreationEventFields (upval), SessionManager (upval)
            -- upvalues: FunnelEventNames (upval), fireAnalyticsEvent (upval), EventNames (upval)
            -- types: a1: number
            local v1 = controller.getActiveSession(false)

            if v1 ~= nil then
                v1.update({startTime = 0, assetId = a1})
            end

            u23(nil)
            u27(true)

            local v2 = {musicAssetId = tostring(a1)}

            for i, j in makeCreationEventFields.makeToolFieldFromKind("music") do
                v2[i] = j
            end

            local v3 = SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow)

            for k, n in makeCreationEventFields.makeCreationBaseFields(v3) do
                v2[k] = n
            end

            fireAnalyticsEvent(EventNames.EditingFlowMusicSelected, v2)
        end,
        v10
    )
    local v11 = {controller, playback}
    v8 = useCallback(
        function() -- Line: 216; upvalues: controller (val), u27 (val), playback (val)
            local v1 = controller.getActiveSession(false)

            if v1 ~= nil then
                v1.update(nil)
            end

            u27(false)
            playback.pause()
        end,
        v11
    )
    local v12 = {controller, playback}
    v10 = useCallback(
        function() -- Line: 227; upvalues: u27 (val), playback (val), controller (val)
            u27(false)
            playback.play()
            playback.setMuted(false)
            controller.commitActiveTool()
        end,
        v12
    )
    local v13 = {controller}
    v11 = useCallback(
        function(a1) -- Line: 234; upvalues: controller (val); types: a1: number
            local v1 = controller.getActiveSession(false)
            local v2 = if v1 == nil then nil else v1.getDraft(false)

            if v1 ~= nil and v2 ~= nil then
                v1.update({assetId = v2.assetId, startTime = a1})
            end
        end,
        v13
    )
    local v14 = {u22 or 0}
    local u114 = useCallback(
        function(a1) -- Line: 248; upvalues: u22 (val), u23 (val), u64 (val); types: a1: number
            if u22 == a1 then
                u23(nil)
                return
            end

            u23(a1)
            u64.playback.play()
        end,
        v14
    )
    local u119 = useCallback(
        function(a1) -- Line: 257; upvalues: u31 (val); types: a1: number
            u31(function(a1_2) -- Line: 258; upvalues: a1 (val)
                local v1 = {}

                for i, j in a1_2 do
                    if i ~= a1 then
                        v1[i] = j
                    end
                end

                if not a1_2[a1] then
                    v1[a1] = true
                end

                return v1
            end)
        end,
        {}
    )
    local v15 = {u7, u40}
    v14 = useCallback(
        function(a1) -- Line: 275; upvalues: u23 (val), u35 (val), u7 (val), u40 (val); types: a1: string
            u23(nil)
            u35(a1)
            u7.search(a1, u40)
        end,
        v15
    )
    local v16 = useCallback(
        function(a1) -- Line: 283; upvalues: u23 (val); types: a1: string
            u23(nil)
        end,
        {}
    )
    local v17 = {u5, u11, u19}
    v15 = useMemo(
        function() -- Line: 287; upvalues: u5 (val), u11 (val), FFlagMomentsAudioSaveButton (upval), u19 (val)
            local v1 = {{id = "trending", label = u5.MusicTabTrending, content = u11}}

            if FFlagMomentsAudioSaveButton then
                table.insert(
                    v1,
                    {id = "saved", label = "Saved", content = u19}
                )
            end

            return v1
        end,
        v17
    )
    local v18 = {u22 or 0, u30, u114, u119}
    local v19 = useMemo(
        function()
            -- Line: 306
            -- upvalues: u22 (val), u114 (val), u30 (val), u119 (val), FFlagMomentsAudioSaveButton (upval)
            return {
                previewingId = u22,
                togglePreview = u114,
                savedIds = u30,
                toggleSaved = u119,
                showSaveButton = FFlagMomentsAudioSaveButton,
            }
        end,
        v18
    )

    if v3 and v6 ~= nil then
        return React.createElement(
            MusicEditor,
            {
                controller = controller,
                musicEdit = v6,
                onBack = v8,
                onDone = v10,
                onStartTimeChanged = v11,
            }
        )
    end

    return React.createElement(
        MusicPickerContext.Provider,
        {value = v19},
        {
            Picker = React.createElement(
                MusicPicker,
                {
                    source = "moments",
                    titleText = u5.EditingCtaMusic,
                    searchPlaceholder = u5.GeneralSearchPlaceholder,
                    showTabs = FFlagMomentsCreationMusicPickerTabs and FFlagMomentsAudioSaveButton,
                    tabs = v15,
                    searchContent = u11,
                    onQueryChanged = v14,
                    initialQuery = v4,
                    onTabChanged = v16,
                    onSelect = v7,
                    onClose = v9,
                    safeAreaInsets = {left = v1.left, right = v1.right},
                }
            ),
        }
    )
end