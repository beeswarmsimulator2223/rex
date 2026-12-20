-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.CreationFlowScreen
-- Decompile time: 26.19 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Icon = Foundation.Icon
local View = Foundation.View
local CaptureView = require(MomentsCreationFlow.Components.CaptureView)
local DescriptionView = require(MomentsCreationFlow.Components.DescriptionView)
local EditCTABar = require(MomentsCreationFlow.Components.EditCTABar)
local GalleryView = require(MomentsCreationFlow.Components.GalleryView)
local MusicChip = require(MomentsCreationFlow.Components.MusicChip)
local MusicOverlay = require(MomentsCreationFlow.Components.MusicOverlay)
local PlaybackControls = require(MomentsCreationFlow.Components.PlaybackControls)
local PreviewView = require(MomentsCreationFlow.Components.PreviewView)
local TextOverlayDisplay = MomentsCommon.TextOverlayDisplay
local ExitConfirmationDialog = require(MomentsCreationFlow.Components.Dialogs.ExitConfirmationDialog)
local TextFilteredDialog = require(MomentsCreationFlow.Components.Dialogs.TextFilteredDialog)
local TextOverlayEditor = require(MomentsCreationFlow.Components.TextOverlay.TextOverlayEditor)
local TextOverlayView = require(MomentsCreationFlow.Components.TextOverlay.TextOverlayView)
local TrimmingView = require(MomentsCreationFlow.Components.TrimmingView)
local ClearEdits = require(MomentsCreationFlow.Actions.ClearEdits)
local CreationFlowStateUpdated = require(MomentsCreationFlow.Actions.CreationFlowStateUpdated)
local MusicEditUpdated = require(MomentsCreationFlow.Actions.MusicEditUpdated)
local SelectedCaptureUpdated = require(MomentsCreationFlow.Actions.SelectedCaptureUpdated)
local TextOverlayEditsUpdated = require(MomentsCreationFlow.Actions.TextOverlayEditsUpdated)
local TrimEditUpdated = require(MomentsCreationFlow.Actions.TrimEditUpdated)
local useAutoDismissState = require(MomentsCreationFlow.Hooks.useAutoDismissState)
local useCallback = React.useCallback
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useDispatch = MomentsCommon.Hooks.useDispatch
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local useMemo = React.useMemo
local useRef = React.useRef
local useSelector = MomentsCommon.Hooks.useSelector
local useToggleState = MomentsCommon.Hooks.useToggleState
local useTokens = Foundation.Hooks.useTokens
local useUnifiedPlayback = MomentsCommon.Hooks.useUnifiedPlayback
local CreationFlowContext = require(MomentsCreationFlow.Context.CreationFlowContext)
local getContentFromCapture = require(MomentsCreationFlow.Utils.getContentFromCapture)
local makeMomentMetadata = require(MomentsCreationFlow.Utils.makeMomentMetadata)
local makeRegistrationInfo = require(MomentsCreationFlow.Utils.makeRegistrationInfo)
local CreationFlowState = require(MomentsCreationFlow.Enums.CreationFlowState)
local DialogType = require(MomentsCreationFlow.Enums.DialogType)
local FormFactor = MomentsCommon.Enums.FormFactor
local Constants = require(MomentsCreationFlow.Constants)
local CreationFlowLocalization = require(MomentsCreationFlow.Enums.CreationFlowLocalization)
local EventNames = require(MomentsCreationFlow.Analytics.EventNames)
local u156 = {rotation = 0, scale = 1, text = "", zIndex = 1}
u156.position = UDim2.fromScale(0.5, 0.5)
u156.textOverlayStyle = {
    fontSize = 16,
    font = Enum.Font.BuilderSansMedium,
    fontColor = Color3.new(0, 0, 0),
    textXAlignment = Enum.TextXAlignment.Center,
}

return function(a1)
    -- Line: 86
    -- upvalues: useDispatch (val), useDeviceInsets (val), useTokens (val), useFormFactor (val), useToggleState (val)
    -- upvalues: useAutoDismissState (val), React (val), CreationFlowContext (val), useCallback (val), useRef (val)
    -- upvalues: useSelector (val), Constants (val), useMemo (val), useUnifiedPlayback (val)
    -- upvalues: getContentFromCapture (val), EventNames (val), CreationFlowStateUpdated (val), CreationFlowState (val)
    -- upvalues: DialogType (val), makeMomentMetadata (val), makeRegistrationInfo (val), ClearEdits (val)
    -- upvalues: TrimEditUpdated (val), MusicEditUpdated (val), TextOverlayEditsUpdated (val), u156 (val)
    -- upvalues: SelectedCaptureUpdated (val), View (val), Foundation (val), CreationFlowLocalization (val)
    -- upvalues: ExitConfirmationDialog (val), TextFilteredDialog (val), FormFactor (val), Icon (val), MusicChip (val)
    -- upvalues: PlaybackControls (val), TextOverlayEditor (val), CaptureView (val), TextOverlayDisplay (val)
    -- upvalues: EditCTABar (val), GalleryView (val), PreviewView (val), TrimmingView (val), TextOverlayView (val)
    -- upvalues: DescriptionView (val), MusicOverlay (val)
    -- types: a1: table
    local u2 = useDispatch()
    local v1 = useDeviceInsets()
    local u6 = useTokens()
    local v2 = useFormFactor()
    local u11 = useToggleState(false)
    local v3, u14 = useAutoDismissState()
    local u18 = React.useContext(CreationFlowContext)
    local v4, v5 = React.useState(Vector2.new(0, 0))
    local v6, u34 = React.useState(Vector2.new(0, 0))
    local u38, u39 = React.useState({})
    local v7 = useCallback(
        function(a1) -- Line: 99; upvalues: u34 (val); types: a1: userdata
            u34(a1.AbsoluteSize)
        end,
        {}
    )
    local captures = u18.captures
    local u47 = useRef(0)
    local u50 = useSelector(function(a1) -- Line: 107; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].CreationFlow.currentState
    end)
    local u53 = useSelector(function(a1) -- Line: 111; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].CreationFlow.capture
    end)
    local u56 = useSelector(function(a1) -- Line: 115; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].CreationFlow.textOverlayEdits
    end)
    local u59 = useSelector(function(a1) -- Line: 119; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].CreationFlow.trimEdit
    end)
    local u62 = useSelector(function(a1) -- Line: 123; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].CreationFlow.musicEdit
    end)
    local u65 = useSelector(function(a1) -- Line: 127; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].CreationFlow.description
    end)
    local u69, u70 = React.useState(nil)
    local u74, u75 = React.useState(nil)
    local u79, u80 = React.useState(nil)
    local v8 = {u79, u62}
    local v9 = useMemo(
        function() -- Line: 136; upvalues: u79 (val), u62 (val)
            return u79 or u62
        end,
        v8
    )
    local v10 = {u74, u59}
    local v11 = useMemo(
        function() -- Line: 140; upvalues: u74 (val), u59 (val)
            return u74 or u59
        end,
        v10
    )
    v8 = useUnifiedPlayback(
        true,
        {
            autoplay = true,
            looping = true,
            edits = {trim = v11, music = v9},
            content = if not u53 then nil else getContentFromCapture(u53),
            captureType = if not u53 then nil else u53.CaptureType,
        }
    )
    local v12 = {u14, u50}
    v10 = useCallback(
        function()
            -- Line: 155
            -- upvalues: u18 (val), EventNames (upval), u50 (val), u2 (val), CreationFlowStateUpdated (upval)
            -- upvalues: CreationFlowState (upval), u14 (val)
            u18.fireEvent(
                EventNames.EditingFlowNextButtonPressed,
                {editFlowState = u50}
            )

            u2(CreationFlowStateUpdated(CreationFlowState.Preview))
            u14()
            u18.fireEvent(EventNames.MomentsEditingFlowContinueToEditButtonPressed)
        end,
        v12
    )
    local v13 = {u50}
    local v14 = useCallback(
        function()
            -- Line: 164
            -- upvalues: u18 (val), EventNames (upval), u50 (val), u2 (val), CreationFlowStateUpdated (upval)
            -- upvalues: CreationFlowState (upval), u11 (val)
            u18.fireEvent(
                EventNames.EditingFlowNextButtonPressed,
                {editFlowState = u50}
            )

            u2(CreationFlowStateUpdated(CreationFlowState.Description))
            u11.disable()
            u18.fireEvent(EventNames.MomentsEditingFlowContinueToDescriptionButtonPressed)
        end,
        v13
    )
    local u139 = useCallback(
        function(a1) -- Line: 174; upvalues: u18 (val), u39 (val), DialogType (upval); types: a1: string
            local v1 = u18.isTextFiltered(a1)

            if v1 then
                u39({
                    modalType = DialogType.TextFiltered,
                    modalProps = {
                        onConfirm = function() -- Line: 180; upvalues: u39 (upval)
                            u39(nil)
                        end,
                    },
                })
            end

            return v1
        end,
        {}
    )
    local v15 = {u53, u65, u62, u18, u56, u59, a1.excludeGallery}
    v13 = useCallback(
        function()
            -- Line: 189
            -- upvalues: u139 (val), u65 (val), u47 (val), u59 (val), u62 (val), u56 (val), makeMomentMetadata (upval)
            -- upvalues: u53 (val), makeRegistrationInfo (upval), u18 (val), a1 (val), u2 (val), ClearEdits (upval)
            -- upvalues: CreationFlowState (upval), EventNames (upval)
            if u139(u65) then
                return
            end

            local v1 = os.clock()

            if v1 - u47.current < 0.5 then
                return
            end

            u47.current = v1
            local v2 = makeMomentMetadata(
                u53,
                u65,
                {trim = u59, music = u62, textOverlays = u56}
            )

            u18.createMoment(u53, v2, (makeRegistrationInfo(u53, v2)))

            if not a1.excludeGallery then
                u2(ClearEdits(CreationFlowState.Gallery))
            else
                u2(ClearEdits(CreationFlowState.Preview))
            end

            u18.fireEvent(EventNames.MomentsEditingFlowPublished)
            u18.exitCreationFlow()
        end,
        v15
    )
    local v16 = {u50}
    local v17 = useCallback(
        function()
            -- Line: 227
            -- upvalues: u18 (val), EventNames (upval), u50 (val), u2 (val), CreationFlowStateUpdated (upval)
            -- upvalues: CreationFlowState (upval)
            u18.fireEvent(
                EventNames.EditingFlowReturnButtonPressed,
                {editFlowState = u50}
            )

            u2(CreationFlowStateUpdated(CreationFlowState.Preview))
        end,
        v16
    )
    local v18 = {u50}
    v15 = useCallback(
        function()
            -- Line: 235
            -- upvalues: u18 (val), EventNames (upval), u50 (val), u39 (val), u2 (val), ClearEdits (upval)
            -- upvalues: CreationFlowState (upval), u11 (val), DialogType (upval)
            u18.fireEvent(
                EventNames.EditingFlowReturnButtonPressed,
                {editFlowState = u50}
            )

            u39({
                modalType = DialogType.ExitCreationConfirmation,
                modalProps = {
                    onCancel = function() -- Line: 249; upvalues: u39 (upval)
                        u39(nil)
                    end,
                    onConfirm = function()
                        -- Line: 240
                        -- upvalues: u39 (upval), u2 (upval), ClearEdits (upval), CreationFlowState (upval), u11 (upval)
                        u39(nil)
                        u2(ClearEdits(CreationFlowState.Gallery))
                        u11.disable()
                    end,
                },
            })
        end,
        v18
    )
    local v19 = {u18}
    v16 = useCallback(
        function()
            -- Line: 257
            -- upvalues: u75 (val), u2 (val), CreationFlowStateUpdated (upval), CreationFlowState (upval), u18 (val)
            -- upvalues: EventNames (upval)
            u75(nil)
            u2(CreationFlowStateUpdated(CreationFlowState.Preview))
            u18.fireEvent(EventNames.EditingFlowTrimBackButtonPressed)
        end,
        v19
    )
    local v20 = {u74, u18}
    v18 = useCallback(
        function()
            -- Line: 263
            -- upvalues: u2 (val), TrimEditUpdated (upval), u74 (val), u75 (val), CreationFlowStateUpdated (upval)
            -- upvalues: CreationFlowState (upval), u18 (val), EventNames (upval)
            u2(TrimEditUpdated(u74))
            u75(nil)
            u2(CreationFlowStateUpdated(CreationFlowState.Preview))
            u18.fireEvent(EventNames.EditingFlowTrimDoneButtonPressed)
        end,
        v20
    )
    v19 = useCallback(
        function(a1) -- Line: 270; upvalues: u75 (val)
            u75(a1)
        end,
        {}
    )
    v20 = useCallback(
        function()
            -- Line: 274
            -- upvalues: u80 (val), u2 (val), CreationFlowStateUpdated (upval), CreationFlowState (upval), u18 (val)
            -- upvalues: EventNames (upval)
            u80(nil)
            u2(CreationFlowStateUpdated(CreationFlowState.Preview))
            u18.fireEvent(EventNames.EditingFlowMusicBackButtonPressed)
        end,
        {}
    )
    local v21 = {u79}
    local v22 = useCallback(
        function()
            -- Line: 280
            -- upvalues: u2 (val), MusicEditUpdated (upval), u79 (val), u80 (val), CreationFlowStateUpdated (upval)
            -- upvalues: CreationFlowState (upval), u18 (val), EventNames (upval)
            u2(MusicEditUpdated(u79))
            u80(nil)
            u2(CreationFlowStateUpdated(CreationFlowState.Preview))
            u18.fireEvent(EventNames.EditingFlowMusicDoneButtonPressed)
        end,
        v21
    )
    local v23 = useCallback(
        function(a1) -- Line: 287; upvalues: u80 (val)
            u80(a1)
        end,
        {}
    )
    local v24 = {u69, u18}
    v21 = useCallback(
        function()
            -- Line: 291
            -- upvalues: u70 (val), u2 (val), CreationFlowStateUpdated (upval), CreationFlowState (upval), u18 (val)
            -- upvalues: EventNames (upval)
            u70(nil)
            u2(CreationFlowStateUpdated(CreationFlowState.Preview))
            u18.fireEvent(EventNames.EditingFlowTextOverlayBackButtonPressed)
        end,
        v24
    )
    local v25 = {u69, u18, u139}
    local v26 = useCallback(
        function()
            -- Line: 297
            -- upvalues: u69 (val), u2 (val), TextOverlayEditsUpdated (upval), u139 (val)
            -- upvalues: CreationFlowStateUpdated (upval), CreationFlowState (upval), u18 (val), EventNames (upval)
            -- upvalues: u70 (val)
            local text = u69 and u69[1] and u69[1].text

            if text == "" then
                u2(TextOverlayEditsUpdated(nil))
                u2(CreationFlowStateUpdated(CreationFlowState.Preview))
                u18.fireEvent(EventNames.EditingFlowTextOverlayDoneButtonPressed)
                u70(nil)

                return
            end

            if u139(text) then
                return
            end

            u2(TextOverlayEditsUpdated(u69))
            u2(CreationFlowStateUpdated(CreationFlowState.Preview))
            u18.fireEvent(EventNames.EditingFlowTextOverlayDoneButtonPressed)
            u70(nil)
        end,
        v25
    )
    v24 = useCallback(
        function(a1) -- Line: 312; upvalues: u70 (val); types: a1: table?
            u70(a1)
        end,
        {}
    )
    v25 = useCallback(
        function(a1) -- Line: 316; upvalues: u2 (val), TextOverlayEditsUpdated (upval); types: a1: table?
            u2(TextOverlayEditsUpdated(a1))
        end,
        {}
    )
    local v27 = {u56}
    local v28 = useCallback(
        function()
            -- Line: 320
            -- upvalues: u70 (val), u56 (val), u2 (val), CreationFlowStateUpdated (upval), CreationFlowState (upval)
            u70(u56)
            u2(CreationFlowStateUpdated(CreationFlowState.TextOverlay))
        end,
        v27
    )
    local v29 = {u56, u50}

    React.useEffect(
        function() -- Line: 325; upvalues: u50 (val), CreationFlowState (upval), u70 (val), u56 (val), u156 (upval)
            if u50 == CreationFlowState.TextOverlay then
                u70(
                    u56 or {u156}
                )
            end
        end,
        v29
    )

    local v30 = useCallback(
        function()
            -- Line: 331
            -- upvalues: u2 (val), CreationFlowStateUpdated (upval), CreationFlowState (upval), u18 (val)
            -- upvalues: EventNames (upval)
            u2(CreationFlowStateUpdated(CreationFlowState.Music))
            u18.fireEvent(EventNames.EditingFlowMusicButtonPressed)
        end,
        {}
    )
    local v31 = {u14, u18}
    v27 = useCallback(
        function(a1)
            -- Line: 336
            -- upvalues: u2 (val), SelectedCaptureUpdated (upval), u14 (val), u18 (val), EventNames (upval)
            u2(SelectedCaptureUpdated(a1))
            u14()
            u18.fireEvent(EventNames.EditingFlowGalleryItemSelected)
        end,
        v31
    )
    v29 = React.useCallback(
        function()
            -- Line: 342
            -- upvalues: React (upval), View (upval), Foundation (upval), u18 (val), CreationFlowLocalization (upval)
            -- upvalues: u6 (val)
            return (React.createElement(
                View,
                {
                    Size = UDim2.fromScale(1, 1),
                    stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                },
                {
                    ModeratedText = React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            Size = UDim2.fromScale(1, 1),
                            Text = u18.getLocalization(CreationFlowLocalization.PostRemovedTitle),
                            TextColor3 = u6.Color.Extended.White.White_70,
                        }
                    ),
                }
            ))
        end,
        {}
    )
    local v32 = {u53, u18, a1.excludeGallery}
    v31 = useCallback(
        function()
            -- Line: 358
            -- upvalues: u18 (val), EventNames (upval), u39 (val), a1 (val), u2 (val), ClearEdits (upval)
            -- upvalues: CreationFlowState (upval), u53 (val), DialogType (upval)
            local function onExitCreation()
                -- Line: 359
                -- upvalues: u18 (upval), EventNames (upval), u39 (upval), a1 (upval), u2 (upval), ClearEdits (upval)
                -- upvalues: CreationFlowState (upval)
                u18.fireEvent(EventNames.MomentsEditingFlowExited)
                u39(nil)

                if not a1.excludeGallery then
                    u2(ClearEdits(CreationFlowState.Gallery))
                else
                    u2(ClearEdits(CreationFlowState.Preview))
                end

                u18.exitCreationFlow()
            end

            if u53 then
                u39({
                    modalType = DialogType.ExitCreationConfirmation,
                    modalProps = {
                        onCancel = function() -- Line: 374; upvalues: u39 (upval)
                            u39(nil)
                        end,
                        onConfirm = onExitCreation,
                    },
                })
                return
            end

            onExitCreation()
        end,
        v32
    )

    React.useEffect(
        function() -- Line: 385; upvalues: u18 (val)
            u18.setScreenOrientation(Enum.ScreenOrientation.Portrait)
            return function() -- Line: 388; upvalues: u18 (upval)
                u18.setScreenOrientation(Enum.ScreenOrientation.Sensor)
            end
        end,
        {}
    )

    local v33 = {u50}
    React.useEffect(
        function() -- Line: 393; upvalues: u50 (val), CreationFlowState (upval), u11 (val)
            if u50 == CreationFlowState.Gallery
                or u50 == CreationFlowState.Music
                or u50 == CreationFlowState.Description then
                u11.disable()
            end
        end,
        v33
    )

    v33 = {u38}
    local v34 = React.useCallback(
        function()
            -- Line: 403
            -- upvalues: u38 (val), DialogType (upval), React (upval), ExitConfirmationDialog (upval)
            -- upvalues: TextFilteredDialog (upval)
            if not u38 then
                return nil
            end

            if u38.modalType == DialogType.ExitCreationConfirmation then
                return React.createElement(ExitConfirmationDialog, u38.modalProps)
            end

            if u38.modalType == DialogType.TextFiltered then
                return React.createElement(TextFilteredDialog, u38.modalProps)
            end

            return nil
        end,
        v33
    )
    local createElement = React.createElement
    v33 = View
    local v35 = {
        tag = "anchor-center-center position-center-center size-full-full",
        backgroundStyle = u6.Color.Common.Scrim,
    }
    local v36 = {}
    local createElement_2 = React.createElement
    local v37 = {
        tag = "anchor-center-center bg-surface-0 position-center-center radius-large size-full-full",
        sizeConstraint = {MaxSize = if v2 ~= FormFactor.Wide then nil else Vector2.new(600, 700)},
    }
    local v38 = {
        CloseButtonContainer = React.createElement(
            View,
            {tag = "auto-xy anchor-top-right position-top-right"},
            {
                Padding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, v1.top + u6.Padding.Medium),
                        PaddingRight = UDim.new(0, v1.right + u6.Padding.Medium),
                    }
                ),
                CloseButton = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = "size-1100-1100 bg-over-media-0 padding-medium radius-circle",
                        onActivated = v31,
                    },
                    {
                        CloseIcon = React.createElement(
                            Icon,
                            {
                                name = "icons/navigation/close_small",
                                ZIndex = 2,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                size = Foundation.Enums.IconSize.Small,
                                style = u6.Color.ActionEmphasis.Foreground,
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_7 = React.createElement
    local v39 = {}
    local createElement_8 = React.createElement
    local v40 = {}
    local createElement_9 = React.createElement
    local v41 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = u6.Color.None.Transparency,
    }
    local v42 = {
        UIFlexItem = React.createElement(
            "UIFlexItem",
            {FlexMode = Enum.UIFlexMode.Custom, ShrinkRatio = if not u53 then 2 else 1}
        ),
    }
    v42.UICorner = React.createElement(
        "UICorner",
        {CornerRadius = UDim.new(0, u6.Radius.Large)}
    )
    v42.ClickCapture = React.createElement(
        View,
        {
            tag = "size-full",
            ZIndex = 0,
            onActivated = u14,
            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
        }
    )
    local createElement_13 = React.createElement
    local v43 = {}
    local createElement_14 = React.createElement
    local v44 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, (math.max(v1.right, u6.Padding.Large))),
                PaddingRight = UDim.new(0, (math.max(v1.right, u6.Padding.Large))),
            }
        ),
    }
    v44.MusicIndicator = if not u62 then
        nil
    else
        if u50 == CreationFlowState.Preview then
            React.createElement(
                View,
                {tag = "anchor-bottom-left auto-xy position-bottom-left"},
                {
                    MusicChip = React.createElement(
                        MusicChip,
                        {musicAssetId = u62.assetId, onActivated = v30}
                    ),
                }
            )
        else
            if u50 ~= CreationFlowState.Description then
                nil
            else
                React.createElement(
                    View,
                    {tag = "anchor-bottom-left auto-xy position-bottom-left"},
                    {
                        MusicChip = React.createElement(
                            MusicChip,
                            {musicAssetId = u62.assetId, onActivated = v30}
                        ),
                    }
                )
    v43.OtherControls = createElement_14(
        View,
        {tag = "auto-y padding-x-large padding-bottom-large size-full-0", LayoutOrder = 1},
        v44
    )
    v43.PlaybackControls = if not u53
        or u53.CaptureType ~= Enum.CaptureType.Video or not v3 then
        nil
    else
        if u50 == CreationFlowState.Gallery then
            React.createElement(
                PlaybackControls,
                {
                    layoutOrder = 2,
                    playbackController = v8,
                    toggleFitMode = u11.toggle,
                    isFitMode = u11.enabled,
                }
            )
        else
            if u50 ~= CreationFlowState.Preview then
                nil
            else
                React.createElement(
                    PlaybackControls,
                    {
                        layoutOrder = 2,
                        playbackController = v8,
                        toggleFitMode = u11.toggle,
                        isFitMode = u11.enabled,
                    }
                )
    v42.PreviewMediaOverlay = createElement_13(
        View,
        {tag = "auto-y anchor-bottom-center col position-bottom-center size-full-0", ZIndex = 5},
        v43
    )
    v42.TextOverlayEditor = if u50 ~= CreationFlowState.TextOverlay then
        nil
    else
        React.createElement(
            TextOverlayEditor,
            {
                layoutOrder = 2,
                onTextOverlayDiscard = v21,
                onTextOverlaySave = v26,
                onTextOverlayUpdated = v24,
                textOverlayEdits = u69,
            }
        )
    v42.CaptureView = React.createElement(
        CaptureView,
        {
            capture = u53,
            playbackController = v8,
            onAbsoluteSizeChanged = v7,
            onRenderFailed = v29,
            onResolutionChanged = v5,
            scaleType = if not u11.enabled then Enum.ScaleType.Crop else Enum.ScaleType.Fit,
        },
        {
            TextOverlayDisplay = React.createElement(
                TextOverlayDisplay,
                {
                    zIndex = 3,
                    draggable = u50 == CreationFlowState.Preview,
                    editable = u50 == CreationFlowState.TextOverlay,
                    itemResolution = v4,
                    itemSize = v6,
                    scaleType = if not u11.enabled then
                        Enum.ScaleType.Crop
                    else
                        Enum.ScaleType.Fit,
                    onTextOverlayActivated = v28,
                    onTextOverlayDragEnd = v25,
                    textOverlayEdits = u56,
                }
            ),
        }
    )
    v42.EditCTABar = if u50 ~= CreationFlowState.Preview then
        nil
    else
        React.createElement(
            EditCTABar,
            {
                zIndex = 4,
                captureType = if not u53 then nil else u53.CaptureType,
                showText = v3,
            }
        )
    v40.PreviewContainer = createElement_9("CanvasGroup", v41, v42)
    v40.GalleryView = if u50 ~= CreationFlowState.Gallery then
        nil
    else
        React.createElement(
            GalleryView,
            {
                layoutOrder = 2,
                captures = captures,
                selectedCapture = u53,
                onCaptureSelected = v27,
                onNextCallback = v10,
            }
        )
    v40.PreviewView = if u50 ~= CreationFlowState.Preview then
        nil
    else
        React.createElement(
            PreviewView,
            {
                layoutOrder = 2,
                onContinueCallback = v14,
                onReturnToGalleryCallback = if a1.excludeGallery then nil else v15,
            }
        )
    v40.TrimmingView = if u50 ~= CreationFlowState.Trimming then
        nil
    else
        React.createElement(
            TrimmingView,
            {
                layoutOrder = 2,
                playbackController = v8,
                onTrimDiscard = v16,
                onTrimSave = v18,
                onTrimUpdate = v19,
                selectedCapture = u53,
                trimEdit = v11,
            }
        )
    v40.TextOverlayView = if u50 ~= CreationFlowState.TextOverlay then
        nil
    else
        React.createElement(
            TextOverlayView,
            {layoutOrder = 2, onTextOverlayDiscard = v21, onTextOverlaySave = v26}
        )
    v40.DescriptionView = if u50 ~= CreationFlowState.Description then
        nil
    else
        React.createElement(
            DescriptionView,
            {layoutOrder = 2, onPublish = v13, onReturnToEditing = v17}
        )
    v39.MainView = createElement_8(
        View,
        {tag = "size-full col align-x-center"},
        v40
    )
    v39.MusicView = if u50 ~= CreationFlowState.Music then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 2, Size = UDim2.fromScale(1, 1)},
            {
                MusicOverlay = React.createElement(
                    MusicOverlay,
                    {
                        musicEdit = v9,
                        playbackController = v8,
                        onMusicDiscard = v20,
                        onMusicSave = v22,
                        onMusicUpdate = v23,
                    }
                ),
            }
        )
    v38.MainViewContainer = createElement_7(
        View,
        {tag = "size-full"},
        v39
    )
    v36.CreationFlowView = createElement_2(View, v37, v38)
    v36.Modal = v34()

    return createElement(v33, v35, v36)
end