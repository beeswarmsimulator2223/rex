-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.MusicOverlay
-- Decompile time: 9.03 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Icon = Foundation.Icon
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local TextInput = Foundation.TextInput
local View = Foundation.View
local MagnifyingGlass = BuilderIcons.Icon.MagnifyingGlass
local MusicEditor = require(MomentsCreationFlow.Components.MusicEditor)
local MusicPreviewItem = require(MomentsCreationFlow.Components.MusicPreviewItem)
local SearchMusic = require(MomentsCreationFlow.Thunks.SearchMusic)
local useAudioPlayback = MomentsCommon.Hooks.useAudioPlayback
local useCallback = React.useCallback
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useDispatch = MomentsCommon.Hooks.useDispatch
local useEffect = React.useEffect
local useMemo = React.useMemo
local useSelector = MomentsCommon.Hooks.useSelector
local useTokens = Foundation.Hooks.useTokens
local CreationFlowContext = require(MomentsCreationFlow.Context.CreationFlowContext)
local Constants = require(MomentsCreationFlow.Constants)
local CreationFlowLocalization = require(MomentsCreationFlow.Enums.CreationFlowLocalization)
local EventNames = require(MomentsCreationFlow.Analytics.EventNames)

return function(a1)
    -- Line: 53
    -- upvalues: useDeviceInsets (val), useDispatch (val), useTokens (val), React (val), CreationFlowContext (val)
    -- upvalues: useSelector (val), Constants (val), useMemo (val), useAudioPlayback (val), useEffect (val)
    -- upvalues: SearchMusic (val), useCallback (val), EventNames (val), MusicEditor (val), View (val), Foundation (val)
    -- upvalues: Text (val), CreationFlowLocalization (val), Icon (val), TextInput (val), MagnifyingGlass (val)
    -- upvalues: ScrollView (val), ScrollBarVisibility (val), Dash (val), MusicPreviewItem (val)
    -- types: a1: table
    local v1 = useDeviceInsets()
    local u4 = useDispatch()
    local v2 = useTokens()
    local u10, v3 = React.useState("")
    local v4, u16 = React.useState(false)
    local u20, u21 = React.useState(nil)
    local u25 = React.useContext(CreationFlowContext)
    local v5 = useSelector(function(a1) -- Line: 62; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].CreationFlow.musicList
    end)
    local v6 = {u20}
    local v7 = useMemo(
        function() -- Line: 66; upvalues: u20 (val)
            if u20 then
                return (tostring(u20))
            end

            return nil
        end,
        v6
    )
    local u42 = useAudioPlayback(
        u20 ~= nil,
        v7,
        {autoplay = true, looping = false}
    )
    local v8 = {a1.playbackController.timeline.timeLength}

    useEffect(
        function() -- Line: 79; upvalues: a1 (val), u4 (val), SearchMusic (upval)
            a1.playbackController.playback.pause()
            u4(SearchMusic("", a1.playbackController.timeline.timeLength))
        end,
        v8
    )

    v8 = {u42.playback.isPlaying}
    useEffect(
        function() -- Line: 84; upvalues: u42 (val), u21 (val)
            if not u42.playback.isPlaying then
                u21(nil)
            end
        end,
        v8
    )

    v8 = {a1.onMusicUpdate}
    local u65 = useCallback(
        function(a1_2)
            -- Line: 90
            -- upvalues: a1 (val), u21 (val), u16 (val), u25 (val), EventNames (upval)
            -- types: a1_2: number
            a1.onMusicUpdate({startTime = 0, assetId = a1_2})
            a1.playbackController.timeline.seek(0)
            u21(nil)
            u16(true)

            u25.fireEvent(
                EventNames.EditingFlowMusicSelected,
                {musicAssetId = tostring(a1_2)}
            )
        end,
        v8
    )
    local v9 = {a1.onMusicDiscard}
    local v10 = useCallback(
        function() -- Line: 101; upvalues: a1 (val)
            a1.onMusicDiscard()
            a1.playbackController.playback.play()
            a1.playbackController.volume.unmute()
        end,
        v9
    )
    local v11 = {a1.onMusicUpdate}
    v8 = useCallback(
        function() -- Line: 107; upvalues: a1 (val), u16 (val)
            a1.onMusicUpdate(nil)
            u16(false)
            a1.playbackController.playback.pause()
        end,
        v11
    )
    local v12 = {a1.onMusicSave}
    v9 = useCallback(
        function() -- Line: 113; upvalues: a1 (val), u16 (val)
            a1.onMusicSave()
            u16(false)
            a1.playbackController.playback.play()
            a1.playbackController.volume.unmute()
        end,
        v12
    )
    local v13 = {u20}
    local u86 = useCallback(
        function(a1) -- Line: 120; upvalues: u20 (val), u21 (val), u42 (val); types: a1: number
            if u20 and u20 == a1 then
                u21(nil)
                return
            end

            u21(a1)
            u42.playback.play()
        end,
        v13
    )
    local v14 = {u20, u10, a1.playbackController.timeline.timeLength}
    v12 = useCallback(
        function() -- Line: 129; upvalues: u20 (val), u21 (val), u4 (val), SearchMusic (upval), u10 (val), a1 (val)
            if u20 then
                u21(nil)
            end

            u4(SearchMusic(u10, a1.playbackController.timeline.timeLength))
        end,
        v14
    )
    local v15 = {a1.musicEdit, a1.onMusicUpdate}
    v13 = useCallback(
        function(a1_2) -- Line: 136; upvalues: a1 (val); types: a1_2: number
            if not a1.musicEdit then
                return
            end

            a1.onMusicUpdate({assetId = a1.musicEdit.assetId, startTime = a1_2})
        end,
        v15
    )

    if v4 then
        return React.createElement(
            MusicEditor,
            {
                playbackController = a1.playbackController,
                musicEdit = a1.musicEdit,
                onBack = v8,
                onStartTimeChanged = v13,
                onDone = v9,
            }
        )
    end

    local createElement_2 = React.createElement
    local v16 = {
        tag = "align-x-center align-y-top anchor-bottom-center bg-surface-100 col gap-small position-bottom-center radius-medium size-full-0",
        ZIndex = 5,
        onActivated = function() -- Line: 155
        end,
        Size = UDim2.fromScale(1, 0.6666666666666666),
    }
    v16.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
    local v17 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, v2.Padding.Medium),
                PaddingLeft = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
                PaddingRight = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
            }
        ),
    }
    v17.ModalHeaderBar = React.createElement(
        View,
        {LayoutOrder = 1, tag = "align-x-center align-y-center auto-y flex-between row size-full-0"},
        {
            InspectTitle = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "text-heading-small content-action-emphasis text-truncate-end text-align-x-left text-align-y-top auto-xy",
                    Text = u25.getLocalization(CreationFlowLocalization.EditingCtaMusic),
                }
            ),
            CloseButton = React.createElement(
                View,
                {
                    tag = "auto-xy padding-medium radius-medium",
                    LayoutOrder = 2,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    onActivated = v10,
                    Position = UDim2.fromScale(0.5, 0.5),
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
    )
    v17.SearchBar = React.createElement(
        View,
        {LayoutOrder = 2, tag = "align-x-center align-y-center col gap-small size-full-0 auto-y"},
        {
            Input = React.createElement(
                TextInput,
                {
                    label = "",
                    LayoutOrder = 1,
                    iconLeading = MagnifyingGlass,
                    text = u10,
                    placeholder = u25.getLocalization(CreationFlowLocalization.GeneralSearchPlaceholder),
                    onChanged = v3,
                    onReturnPressed = v12,
                    onFocusLost = v12,
                    width = UDim.new(1, 0),
                }
            ),
        }
    )
    local createElement_10 = React.createElement
    local v18 = {
        LayoutOrder = 3,
        tag = "align-x-left align-y-top col size-full",
        flexItem = {FlexMode = Enum.UIFlexMode.Shrink},
    }
    v18.layout = {
        FillDirection = Enum.FillDirection.Vertical,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0, v2.Gap.Small),
    }
    v18.scroll = {
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        scrollBarVisibility = ScrollBarVisibility.None,
        ScrollingDirection = Enum.ScrollingDirection.Y,
    }
    v17.ScrollView = createElement_10(
        ScrollView,
        v18,
        if not v5 or not (#v5 > 0) then
            {
                NoResults = React.createElement(
                    Text,
                    {
                        tag = "text-body-medium content-action-emphasis text-align-x-center",
                        Text = u25.getLocalization(CreationFlowLocalization.MusicNoResults),
                    }
                ),
            }
        else
            Dash.map(
                v5,
                function(a1, a2)
                    -- Line: 232
                    -- upvalues: React (upval), MusicPreviewItem (upval), u65 (val), u86 (val), u20 (val), u42 (val)
                    return React.createElement(
                        MusicPreviewItem,
                        {
                            key = a1,
                            layoutOrder = a2,
                            musicAssetId = a1,
                            onMusicSelected = u65,
                            togglePreviewMusic = u86,
                            progress = if u20 ~= a1 then
                                nil
                            else
                                u42.timeline.elapsed / u42.timeline.duration,
                            isPreviewing = u20 == a1,
                        }
                    )
                end
            )
    )

    return createElement_2(View, v16, v17)
end