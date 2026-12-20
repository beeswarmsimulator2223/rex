-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.StickerOverlay.StickerOverlayControls
-- Decompile time: 9.94 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Button = Foundation.Button
local Knob = Foundation.Knob
local ScrollView = Foundation.ScrollView
local Slider = Foundation.Slider
local View = Foundation.View
local useCallback = React.useCallback
local useMemo = React.useMemo
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState
local FormFactor = MomentsCommon.Enums.FormFactor
local ReactionType = MomentsCommon.Enums.ReactionType
local ReactionAssets = MomentsCommon.Components.ReactionAssets
local EventNames = MomentsCommon.Analytics.EventNames
local SessionManager = MomentsCommon.Analytics.SessionManager
local FunnelEventNames = MomentsCommon.Analytics.FunnelEventNames
local Constants = require(MomentsCreation.Constants)
local StickerPickerItem = require(MomentsCreation.Components.StickerOverlay.StickerPickerItem)
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local makeDefaultStickerOverlayEdit = require(MomentsCreation.Utils.makeDefaultStickerOverlayEdit)
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)

require(MomentsCreation.Types.CreationFlowTypes)
require(Parent.MomentsTypes)

return function(a1)
    -- Line: 57
    -- upvalues: useDeviceInsets (val), useTokens (val), useCreationFlowStrings (val), useMemo (val), Signals (val)
    -- upvalues: Constants (val), useSignalState (val), useCallback (val), Dash (val)
    -- upvalues: makeDefaultStickerOverlayEdit (val), makeCreationEventFields (val), SessionManager (val)
    -- upvalues: FunnelEventNames (val), fireAnalyticsEvent (val), EventNames (val), useFormFactor (val)
    -- upvalues: FormFactor (val), ReactionType (val), ReactionAssets (val), React (val), StickerPickerItem (val)
    -- upvalues: View (val), Slider (val), Knob (val), Foundation (val), Button (val), ScrollView (val)
    -- types: a1: table
    local controller = a1.controller
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local v3 = useCreationFlowStrings()
    local v4 = {controller}
    local v5 = useSignalState(
        (useMemo(
            function() -- Line: 64; upvalues: Signals (upval), controller (val), Constants (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 65
                    -- upvalues: controller (upval), Constants (upval)
                    local v1 = controller.getActiveSession(a1)
                    local v2 = if v1 == nil then nil else v1.getDraft(a1)
                    local v3 = v2 and v2[1]

                    if v3 ~= nil then
                        return v3.stickerSize
                    end

                    return Constants.StickerOverlay.DefaultStickerSize
                end)
            end,
            v4
        ))
    )
    local v6 = {controller}
    v4 = useCallback(
        function(a1) -- Line: 74; upvalues: controller (val), Dash (upval); types: a1: number
            local v1 = controller.getActiveSession(false)

            if v1 == nil then
                return
            end

            local v2 = v1.getDraft(false)
            local v3 = v2 and v2[1]

            if v3 == nil then
                return
            end

            v1.update({
                Dash.joinDeep(
                    v3,
                    {stickerSize = a1}
                ),
            })
        end,
        v6
    )
    local v7 = {controller}
    local v8 = useCallback(
        function() -- Line: 87; upvalues: controller (val)
            controller.discardActiveTool()
        end,
        v7
    )
    local v9 = {controller}
    v6 = useCallback(
        function() -- Line: 91; upvalues: controller (val)
            controller.commitActiveTool()
        end,
        v9
    )
    local v10 = {controller}
    local u35 = useCallback(
        function(a1)
            -- Line: 95
            -- upvalues: controller (val), Dash (upval), makeDefaultStickerOverlayEdit (upval)
            -- upvalues: makeCreationEventFields (upval), SessionManager (upval), FunnelEventNames (upval)
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval)
            -- types: a1: string
            local v1 = controller.getActiveSession(false)

            if v1 == nil then
                return
            end

            local v2 = v1.getDraft(false)
            local v3 = v2 and v2[1]

            if v3 ~= nil and v3.stickerURI == a1 then
                v1.update({
                    Dash.join(
                        v3,
                        {stickerURI = Dash.None}
                    ),
                })
                return
            end

            v1.update({
                (Dash.join(
                    v3 or makeDefaultStickerOverlayEdit(),
                    {stickerURI = a1}
                )),
            })

            local v4 = {stickerURI = a1}

            for i, j in makeCreationEventFields.makeToolFieldFromKind("sticker") do
                v4[i] = j
            end

            local v5 = SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow)

            for k, n in makeCreationEventFields.makeCreationBaseFields(v5) do
                v4[k] = n
            end

            fireAnalyticsEvent(EventNames.EditingFlowStickerSelected, v4)
        end,
        v10
    )
    v9 = useFormFactor() == FormFactor.Wide
    local v11 = {u35}
    v10 = useMemo(
        function()
            -- Line: 137
            -- upvalues: ReactionType (upval), ReactionAssets (upval), React (upval), StickerPickerItem (upval)
            -- upvalues: u35 (val)
            local v1
            local v2 = {}
            local v3 = 0

            for i, j in ReactionType do
                v1 = ReactionAssets.getStickerImageUri(j)

                if v1 ~= nil then
                    v3 = v3 + 1
                    table.insert(
                        v2,
                        (React.createElement(
                            StickerPickerItem,
                            {
                                key = j,
                                layoutOrder = v3,
                                stickerURI = v1,
                                onStickerSelected = u35,
                            }
                        ))
                    )
                end
            end

            return v2
        end,
        v11
    )
    local createElement = React.createElement
    local v12 = {
        tag = "col align-x-center align-y-bottom gap-large position-bottom-center anchor-bottom-center size-full-0 auto-y",
        LayoutOrder = a1.layoutOrder,
        padding = {
            top = UDim.new(0, v2.Padding.Small),
            bottom = UDim.new(0, (math.max(v1.bottom, v2.Padding.Small))),
            left = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
            right = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
        },
    }
    local v13 = {
        StickerSizeSlider = React.createElement(
            Slider,
            {
                LayoutOrder = 1,
                knob = React.createElement(
                    Knob,
                    {size = Foundation.Enums.InputSize.Large}
                ),
                knobVisibility = Foundation.Enums.Visibility.Always,
                onValueChanged = v4,
                size = Foundation.Enums.InputSize.XSmall,
                range = NumberRange.new(Constants.StickerOverlay.MinStickerSize, Constants.StickerOverlay.MaxStickerSize),
                value = math.clamp(v5 or Constants.StickerOverlay.DefaultStickerSize, Constants.StickerOverlay.MinStickerSize, Constants.StickerOverlay.MaxStickerSize),
                variant = Foundation.Enums.SliderVariant.Standard,
            }
        ),
    }
    local createElement_4 = React.createElement
    local v14 = {
        BackButton = React.createElement(
            Button,
            {
                LayoutOrder = 1,
                fillBehavior = Foundation.Enums.FillBehavior.Fit,
                text = v3.GeneralCtaBack,
                variant = Foundation.Enums.ButtonVariant.Text,
                onActivated = v8,
                size = Foundation.Enums.InputSize.Medium,
            }
        ),
    }
    local createElement_6 = React.createElement
    local v15 = {
        LayoutOrder = 2,
        flexItem = {FlexMode = Enum.UIFlexMode.Fill},
        Size = UDim2.fromOffset(0, v2.Size.Size_1000),
        layout = {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = if not v9 then
                Enum.HorizontalAlignment.Left
            else
                Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, v2.Padding.Small),
            SortOrder = Enum.SortOrder.LayoutOrder,
        },
    }
    local v16 = {
        ScrollingDirection = Enum.ScrollingDirection.X,
        AutomaticCanvasSize = Enum.AutomaticSize.X,
        CanvasSize = UDim2.fromOffset(0, 0),
    }
    local None = if not v9 then
        Foundation.Enums.Visibility.Auto
    else
        Foundation.Enums.Visibility.None
    v16.scrollBarVisibility = None
    v15.scroll = v16
    v14.StickerRow = createElement_6(ScrollView, v15, v10)
    v14.DoneButton = React.createElement(
        Button,
        {
            LayoutOrder = 3,
            fillBehavior = Foundation.Enums.FillBehavior.Fit,
            text = v3.GeneralCtaDone,
            variant = Foundation.Enums.ButtonVariant.Text,
            onActivated = v6,
            size = Foundation.Enums.InputSize.Medium,
        }
    )
    v13.Nav = createElement_4(
        View,
        {
            LayoutOrder = 2,
            tag = "row flex-x-between align-x-center align-y-center gap-medium size-full-0 auto-y",
        },
        v14
    )

    return createElement(View, v12, v13)
end