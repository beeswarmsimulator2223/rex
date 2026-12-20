-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.MusicOverlay
-- Decompile time: 13.88 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local Button = Foundation.Button
local Icon = Foundation.Icon
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local TextInput = Foundation.TextInput
local View = Foundation.View
local MagnifyingGlass = BuilderIcons.Icon.MagnifyingGlass
local useAudioPlayback = require(MomentsCreation.Hooks.useAudioPlayback)
local MusicEditor = require(MomentsCreation.Components.MusicEditor)
local MusicPreviewItem = require(MomentsCreation.Components.MusicPreviewItem)
local GetMusicStore = require(MomentsCreation.Stores.GetMusicStore)
local GetFFlagMomentsCreationMusicSearchStateFix = require(MomentsCreation.Flags.GetFFlagMomentsCreationMusicSearchStateFix)
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local EventNames = MomentsCommon.Analytics.EventNames
local SessionManager = MomentsCommon.Analytics.SessionManager
local FunnelEventNames = MomentsCommon.Analytics.FunnelEventNames
local useCallback = React.useCallback
local useEffect = React.useEffect
local useState = React.useState
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)

require(MomentsCreation.Types.CreationFlowTypes)
require(Parent.MomentsTypes)

return function(a1)
    -- Line: 64
    -- upvalues: useDeviceInsets (val), useTokens (val), useCreationFlowStrings (val), GetMusicStore (val)
    -- upvalues: useState (val), useEffect (val), Signals (val), useAudioPlayback (val), useCallback (val)
    -- upvalues: makeCreationEventFields (val), SessionManager (val), FunnelEventNames (val), fireAnalyticsEvent (val)
    -- upvalues: EventNames (val), React (val), MusicEditor (val), GetFFlagMomentsCreationMusicSearchStateFix (val)
    -- upvalues: Dash (val), MusicPreviewItem (val), Text (val), Button (val), Foundation (val), View (val), Icon (val)
    -- upvalues: TextInput (val), MagnifyingGlass (val), ScrollView (val), ScrollBarVisibility (val)
    -- types: a1: table
    local controller = a1.controller
    local playback = controller.preview.playback
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local v3 = useCreationFlowStrings()
    local u11 = GetMusicStore()
    local u14, v4 = useState("")
    local u18, u19 = useState(nil)
    local v5, u23 = useState(false)
    local u28, u29 = useState(playback.getTimeLength(false))
    local v6, u35 = useState(u11.getResults(false))
    local v7, u41 = useState(u11.getSearchStatus(false))
    local v8 = {playback, u11}

    useEffect(
        function() -- Line: 81; upvalues: Signals (upval), u29 (val), playback (val), u35 (val), u11 (val), u41 (val)
            return Signals.createEffect(function(a1)
                -- Line: 82
                -- upvalues: u29 (upval), playback (upval), u35 (upval), u11 (upval), u41 (upval)
                u29(playback.getTimeLength(a1))
                u35(u11.getResults(a1))
                u41(u11.getSearchStatus(a1))
            end)
        end,
        v8
    )

    local v9, u51 = useState(nil)
    local v10 = {controller}

    useEffect(
        function() -- Line: 91; upvalues: Signals (upval), controller (val), u51 (val)
            return Signals.createEffect(function(a1) -- Line: 92; upvalues: controller (upval), u51 (upval)
                local v1 = controller.getActiveSession(a1)
                u51(if v1 == nil then nil else v1.getDraft(a1))
            end)
        end,
        v10
    )

    local u65 = useAudioPlayback(
        u18 ~= nil,
        u18,
        {autoplay = true, looping = false}
    )
    local v11 = {u28}

    useEffect(
        function() -- Line: 105; upvalues: playback (val), u11 (val), u28 (val)
            playback.pause()
            u11.search("", u28)
        end,
        v11
    )

    v11 = {u65.playback.isPlaying}
    useEffect(
        function() -- Line: 111; upvalues: u65 (val), u19 (val)
            if not u65.playback.isPlaying then
                u19(nil)
            end
        end,
        v11
    )

    v11 = {controller, playback}
    local v12 = useCallback(
        function() -- Line: 117; upvalues: playback (val), controller (val)
            playback.play()
            playback.setMuted(false)
            controller.discardActiveTool()
        end,
        v11
    )
    local v13 = {controller}
    local u93 = useCallback(
        function(a1)
            -- Line: 123
            -- upvalues: controller (val), u19 (val), u23 (val), makeCreationEventFields (upval), SessionManager (upval)
            -- upvalues: FunnelEventNames (upval), fireAnalyticsEvent (upval), EventNames (upval)
            -- types: a1: number
            local v1 = controller.getActiveSession(false)

            if v1 ~= nil then
                v1.update({startTime = 0, assetId = a1})
            end

            u19(nil)
            u23(true)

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
        v13
    )
    local v14 = {controller, playback}
    v11 = useCallback(
        function() -- Line: 147; upvalues: controller (val), u23 (val), playback (val)
            local v1 = controller.getActiveSession(false)

            if v1 ~= nil then
                v1.update(nil)
            end

            u23(false)
            playback.pause()
        end,
        v14
    )
    local v15 = {controller, playback}
    v13 = useCallback(
        function() -- Line: 156; upvalues: u23 (val), playback (val), controller (val)
            u23(false)
            playback.play()
            playback.setMuted(false)
            controller.commitActiveTool()
        end,
        v15
    )
    local v16 = {controller}
    v14 = useCallback(
        function(a1) -- Line: 163; upvalues: controller (val); types: a1: number
            local v1 = controller.getActiveSession(false)
            local v2 = if v1 == nil then nil else v1.getDraft(false)

            if v1 ~= nil and v2 ~= nil then
                v1.update({assetId = v2.assetId, startTime = a1})
            end
        end,
        v16
    )
    local v17 = {u18}
    local u115 = useCallback(
        function(a1) -- Line: 173; upvalues: u18 (val), u19 (val), u65 (val); types: a1: number
            if u18 == a1 then
                u19(nil)
                return
            end

            u19(a1)
            u65.playback.play()
        end,
        v17
    )
    local v18 = {u18, u14, u28}
    v16 = useCallback(
        function() -- Line: 183; upvalues: u18 (val), u19 (val), u11 (val), u14 (val), u28 (val)
            if u18 ~= nil then
                u19(nil)
            end

            u11.search(u14, u28)
        end,
        v18
    )
    local v19 = {u11, u14, u28}
    v17 = useCallback(
        function() -- Line: 190; upvalues: u11 (val), u14 (val), u28 (val)
            u11.search(u14, u28)
        end,
        v19
    )

    if v5 and v9 ~= nil then
        return React.createElement(
            MusicEditor,
            {
                controller = controller,
                musicEdit = v9,
                onBack = v11,
                onDone = v13,
                onStartTimeChanged = v14,
            }
        )
    end

    local duration = u65.timeline.duration
    local u145 = if not (duration > 0) then 0 else u65.timeline.elapsed / duration
    local v20 = GetFFlagMomentsCreationMusicSearchStateFix()

    return React.createElement(
        View,
        {
            tag = "col align-x-center align-y-top gap-small position-bottom-center anchor-bottom-center size-full-0 radius-medium bg-surface-100",
            ZIndex = 5,
            onActivated = function() -- Line: 260
            end,
            Size = UDim2.fromScale(1, 0.6666666666666666),
            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
            padding = {
                top = UDim.new(0, v2.Padding.Medium),
                left = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
                right = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
            },
        },
        {
            ModalHeaderBar = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "row flex-x-between align-x-center align-y-center size-full-0 auto-y",
                },
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-heading-small text-align-x-left text-align-y-top text-truncate-end content-action-emphasis",
                            Text = v3.EditingCtaMusic,
                        }
                    ),
                    CloseButton = React.createElement(
                        View,
                        {
                            tag = "auto-xy padding-medium radius-medium",
                            LayoutOrder = 2,
                            onActivated = v12,
                        },
                        {
                            CloseIcon = React.createElement(
                                Icon,
                                {
                                    name = "icons/navigation/close",
                                    ZIndex = 2,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    style = v2.Color.ActionEmphasis.Foreground,
                                }
                            ),
                        }
                    ),
                }
            ),
            SearchBar = React.createElement(
                TextInput,
                {
                    label = "",
                    LayoutOrder = 2,
                    iconLeading = MagnifyingGlass,
                    text = u14,
                    placeholder = v3.GeneralSearchPlaceholder,
                    onChanged = v4,
                    onReturnPressed = v16,
                    onFocusLost = v16,
                    width = UDim.new(1, 0),
                }
            ),
            ScrollView = React.createElement(
                ScrollView,
                {
                    LayoutOrder = 3,
                    tag = "col align-x-left align-y-top size-full",
                    flexItem = {FlexMode = Enum.UIFlexMode.Shrink},
                    layout = {
                        FillDirection = Enum.FillDirection.Vertical,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        Padding = UDim.new(0, v2.Gap.Small),
                    },
                    scroll = {
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        scrollBarVisibility = ScrollBarVisibility.None,
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                    },
                },
                if #v6 > 0 then
                    Dash.map(
                        v6,
                        function(a1, a2)
                            -- Line: 213
                            -- upvalues: React (upval), MusicPreviewItem (upval), u93 (val), u115 (val), u18 (val)
                            -- upvalues: u145 (val)
                            return React.createElement(
                                MusicPreviewItem,
                                {
                                    key = a1.AssetId,
                                    layoutOrder = a2,
                                    musicAssetId = a1.AssetId,
                                    onMusicSelected = u93,
                                    togglePreviewMusic = u115,
                                    progress = if u18 ~= a1.AssetId then nil else u145,
                                    isPreviewing = u18 == a1.AssetId,
                                }
                            )
                        end
                    )
                else
                    if not v20 then
                        if not v20 or v7 ~= "error" then
                            {
                                NoResults = React.createElement(
                                    Text,
                                    {
                                        LayoutOrder = if not v20 then nil else 1,
                                        Text = v3.MusicNoResults,
                                        tag = {
                                            ["auto-y padding-top-large text-body-medium text-align-x-center content-action-emphasis"] = v20,
                                            ["text-body-medium text-align-x-center content-action-emphasis"] = not v20,
                                        },
                                    }
                                ),
                            }
                        else
                            {
                                SearchError = React.createElement(
                                    Text,
                                    {
                                        LayoutOrder = 1,
                                        tag = "auto-y text-body-medium text-align-x-center content-action-emphasis",
                                        Text = v3.MusicSearchError,
                                    }
                                ),
                                Retry = React.createElement(
                                    Button,
                                    {
                                        LayoutOrder = 2,
                                        onActivated = v17,
                                        size = Foundation.Enums.InputSize.Small,
                                        text = v3.GeneralCtaRetry,
                                        variant = Foundation.Enums.ButtonVariant.Standard,
                                    }
                                ),
                            }
                    else
                        if v7 == "loading" then
                            nil
                        else
                            if not v20 or v7 ~= "error" then
                                {
                                    NoResults = React.createElement(
                                        Text,
                                        {
                                            LayoutOrder = if not v20 then nil else 1,
                                            Text = v3.MusicNoResults,
                                            tag = {
                                                ["auto-y padding-top-large text-body-medium text-align-x-center content-action-emphasis"] = v20,
                                                ["text-body-medium text-align-x-center content-action-emphasis"] = not v20,
                                            },
                                        }
                                    ),
                                }
                            else
                                {
                                    SearchError = React.createElement(
                                        Text,
                                        {
                                            LayoutOrder = 1,
                                            tag = "auto-y text-body-medium text-align-x-center content-action-emphasis",
                                            Text = v3.MusicSearchError,
                                        }
                                    ),
                                    Retry = React.createElement(
                                        Button,
                                        {
                                            LayoutOrder = 2,
                                            onActivated = v17,
                                            size = Foundation.Enums.InputSize.Small,
                                            text = v3.GeneralCtaRetry,
                                            variant = Foundation.Enums.ButtonVariant.Standard,
                                        }
                                    ),
                                }
            ),
        }
    )
end