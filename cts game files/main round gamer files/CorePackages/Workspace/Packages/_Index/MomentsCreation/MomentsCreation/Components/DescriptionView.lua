-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.DescriptionView
-- Decompile time: 7.22 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local SharedFlags = require(Parent.SharedFlags)
local FFlagMomentsComments = require(Parent.SharedFlags).FFlagMomentsComments
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputPlacement = Foundation.Enums.InputPlacement
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local Toggle = Foundation.Toggle
local View = Foundation.View
local useCallback = React.useCallback
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useSignalState = SignalsReact.useSignalState
local useTokens = Foundation.Hooks.useTokens
local GetCreationFlowStore = require(MomentsCreation.Stores.GetCreationFlowStore)
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local GeneratedTextFeedbackContainer = require(MomentsCreation.Components.GeneratedTextFeedback.GeneratedTextFeedbackContainer)
local Constants = require(MomentsCreation.Constants)
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)
local EventNames = MomentsCommon.Analytics.EventNames
local SessionManager = MomentsCommon.Analytics.SessionManager
local FunnelEventNames = MomentsCommon.Analytics.FunnelEventNames
local FFlagMomentTextGenerationFilteredSignal = MomentsCommon.Flags.FFlagMomentTextGenerationFilteredSignal
local GetFFlagMomentsUseUploadPostAsync = MomentsCommon.Flags.GetFFlagMomentsUseUploadPostAsync
local FFlagMomentsRenderCreatePostStatus = SharedFlags.FFlagMomentsRenderCreatePostStatus
local FFlagMomentsCommentsCreatorControl = require(MomentsCreation.Flags.FFlagMomentsCommentsCreatorControl)

local function AllowCommentsToggle(a1)
    -- Line: 56
    -- upvalues: useCreationFlowStrings (val), GetCreationFlowStore (val), useSignalState (val), useCallback (val)
    -- upvalues: FFlagMomentsComments (val), SessionManager (val), FunnelEventNames (val), fireAnalyticsEvent (val)
    -- upvalues: EventNames (val), Cryo (val), makeCreationEventFields (val), React (val), Toggle (val)
    -- upvalues: InputPlacement (val), InputSize (val)
    -- types: a1: table
    local v1 = useCreationFlowStrings()
    local u5 = GetCreationFlowStore(false)

    return React.createElement(
        Toggle,
        {
            testId = "moments-allow-comments-toggle",
            isChecked = useSignalState(u5.getCommentsEnabled),
            label = v1.PublishingAllowComments,
            LayoutOrder = a1.layoutOrder,
            onActivated = useCallback(
                function(a1)
                    -- Line: 61
                    -- upvalues: u5 (val), FFlagMomentsComments (upval), SessionManager (upval)
                    -- upvalues: FunnelEventNames (upval), fireAnalyticsEvent (upval), EventNames (upval), Cryo (upval)
                    -- upvalues: makeCreationEventFields (upval)
                    -- types: a1: boolean
                    u5.updateCommentsEnabled(a1)

                    if FFlagMomentsComments then
                        local v1 = SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow)
                        fireAnalyticsEvent(
                            EventNames.MomentCommentsSettingToggled,
                            Cryo.Dictionary.join(
                                makeCreationEventFields.makeCreationBaseFields(v1),
                                {commentsEnabled = tostring(a1)}
                            )
                        )
                    end
                end,
                {u5.updateCommentsEnabled}
            ),
            placement = InputPlacement.End,
            size = InputSize.Medium,
        }
    )
end

return function(a1)
    -- Line: 85
    -- upvalues: useDeviceInsets (val), useTokens (val), useCreationFlowStrings (val), GetCreationFlowStore (val)
    -- upvalues: React (val), useSignalState (val), FFlagMomentsCommentsCreatorControl (val)
    -- upvalues: GetFFlagMomentsUseUploadPostAsync (val), useCallback (val), SessionManager (val)
    -- upvalues: FunnelEventNames (val), fireAnalyticsEvent (val), EventNames (val), Cryo (val)
    -- upvalues: makeCreationEventFields (val), View (val), Constants (val), AllowCommentsToggle (val)
    -- upvalues: FFlagMomentTextGenerationFilteredSignal (val), GeneratedTextFeedbackContainer (val), Button (val)
    -- upvalues: Foundation (val), FFlagMomentsRenderCreatePostStatus (val), InputSize (val), ButtonVariant (val)
    -- upvalues: Text (val)
    -- types: a1: table
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local v3 = useCreationFlowStrings()
    local u9 = GetCreationFlowStore(false)
    local u13 = React.useRef(nil)
    local PublishingCtaSecondary = v3.PublishingCtaSecondary
    local u17 = useSignalState(u9.getDescription)
    local v4 = {u17}

    React.useEffect(
        function() -- Line: 98; upvalues: u13 (val), u17 (val)
            local current = u13.current

            if current ~= nil then
                current.Text = u17
            end
        end,
        v4
    )

    local v5 = FFlagMomentsCommentsCreatorControl and GetFFlagMomentsUseUploadPostAsync()
    local v6 = {u9.updateDescription}
    local v7 = useCallback(
        function()
            -- Line: 108
            -- upvalues: u13 (val), u9 (val), SessionManager (upval), FunnelEventNames (upval)
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), Cryo (upval), makeCreationEventFields (upval)
            local current = u13.current
            u9.updateDescription(if current == nil then "" else current.Text)

            local v1 = SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow)
            fireAnalyticsEvent(EventNames.EditingFlowDescriptionEdited, Cryo.Dictionary.join(makeCreationEventFields.makeToolFieldFromKind("description"), makeCreationEventFields.makeCreationBaseFields(v1)))
        end,
        v6
    )
    v4 = useCallback(
        function(a1) -- Line: 124; types: a1: userdata
            local v1 = a1.Text:gsub("[\r\n]+", " ")
            local v2 = utf8.len(v1)

            if v2 ~= nil and v2 >= 140 then
                v1 = string.sub(v1, 1, (utf8.offset(v1, 141)) - 1)
            end

            if v1 ~= a1.Text then
                a1.Text = v1
            end
        end,
        {}
    )
    local createElement = React.createElement
    local v8 = {tag = "align-x-center size-full-0 auto-y", LayoutOrder = a1.layoutOrder}
    v8.padding = {
        top = UDim.new(0, v2.Padding.Large),
        bottom = UDim.new(0, (math.max(v1.bottom, v2.Padding.Large))),
        left = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
        right = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
    }
    local v9 = {}
    local createElement_2 = React.createElement
    local v10 = {
        tag = "col align-x-center gap-large size-full-0 auto-y",
        sizeConstraint = {MaxSize = Constants.BottomBarSizeConstraint},
    }
    local v11 = {
        TextBoxContainer = React.createElement(
            View,
            {tag = "size-full-2100 padding-medium radius-medium bg-surface-100"},
            {
                TextBox = React.createElement(
                    "TextBox",
                    {
                        Size = UDim2.fromScale(1, 1),
                        BackgroundTransparency = 1,
                        ClearTextOnFocus = false,
                        ClipsDescendants = true,
                        Font = Enum.Font.BuilderSans,
                        MaxVisibleGraphemes = 140,
                        MultiLine = false,
                        PlaceholderColor3 = v2.Color.Content.Muted.Color3,
                        PlaceholderText = v3.PublishingDescription,
                        ref = u13,
                        ShowNativeInput = true,
                        TextColor3 = v2.Color.ActionStandard.Foreground.Color3,
                        TextSize = v2.FontSize.FontSize_400,
                        TextWrapped = true,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        [React.Change.Text] = v4,
                        [React.Event.FocusLost] = v7,
                    }
                ),
            }
        ),
    }
    v11.AllowComments = if not v5 then
        nil
    else
        React.createElement(
            AllowCommentsToggle,
            {layoutOrder = 1}
        )
    v11.GeneratedTextFeedback = if not FFlagMomentTextGenerationFilteredSignal then
        nil
    else
        React.createElement(
            GeneratedTextFeedbackContainer,
            {layoutOrder = if not v5 then 1 else 2}
        )
    v11.CTAs = React.createElement(
        View,
        {
            tag = "row align-x-center align-y-bottom gap-small position-bottom-center anchor-bottom-center size-full-0 auto-y",
            LayoutOrder = if not v5 then 2 else 3,
        },
        {
            PostButton = React.createElement(
                Button,
                {
                    LayoutOrder = 1,
                    testId = "moments-publish-button",
                    fillBehavior = Foundation.Enums.FillBehavior.Fill,
                    isDisabled = if not FFlagMomentsRenderCreatePostStatus then nil else a1.isPublishing,
                    isLoading = if not FFlagMomentsRenderCreatePostStatus then nil else a1.isPublishing,
                    onActivated = a1.onPublish,
                    size = InputSize.Medium,
                    text = v3.PublishingCtaPrimary,
                    variant = ButtonVariant.Emphasis,
                    width = UDim.new(0.5, 0),
                }
            ),
            ReturnToEditingButton = React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    fillBehavior = Foundation.Enums.FillBehavior.Fill,
                    text = PublishingCtaSecondary,
                    variant = ButtonVariant.Standard,
                    width = UDim.new(0.5, 0),
                    onActivated = a1.onReturnToEditing,
                    size = InputSize.Medium,
                }
            ),
        }
    )
    v11.Disclaimer = React.createElement(
        Text,
        {
            tag = "auto-xy text-body-small text-align-x-center text-align-y-top content-neutral",
            LayoutOrder = if not v5 then 3 else 4,
            Text = v3.CreationTooltip,
        }
    )
    v9.SizeConstraint = createElement_2(View, v10, v11)

    return createElement(View, v8, v9)
end