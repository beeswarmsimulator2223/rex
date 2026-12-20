-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.DescriptionView
-- Decompile time: 3.81 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local View = Foundation.View
local DescriptionUpdated = require(MomentsCreationFlow.Actions.DescriptionUpdated)
local useCallback = React.useCallback
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useDispatch = MomentsCommon.Hooks.useDispatch
local useSelector = MomentsCommon.Hooks.useSelector
local useState = React.useState
local useTokens = Foundation.Hooks.useTokens
local CreationFlowContext = require(MomentsCreationFlow.Context.CreationFlowContext)
local Constants = require(MomentsCreationFlow.Constants)
local CreationFlowLocalization = require(MomentsCreationFlow.Enums.CreationFlowLocalization)
local EventNames = require(MomentsCreationFlow.Analytics.EventNames)

return function(a1)
    -- Line: 37
    -- upvalues: useDispatch (val), useDeviceInsets (val), useTokens (val), React (val), CreationFlowContext (val)
    -- upvalues: useSelector (val), Constants (val), useState (val), useCallback (val), DescriptionUpdated (val)
    -- upvalues: EventNames (val), View (val), CreationFlowLocalization (val), Button (val), Foundation (val)
    -- upvalues: InputSize (val), ButtonVariant (val), Text (val)
    -- types: a1: table
    local u2 = useDispatch()
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local u10 = React.useContext(CreationFlowContext)
    local u16, u17 = useState(
        (useSelector(function(a1) -- Line: 43; upvalues: Constants (upval)
            return a1[Constants.RoduxKey].CreationFlow.description
        end))
    )

    return React.createElement(
        View,
        {tag = "align-x-center auto-y size-full-0", LayoutOrder = a1.layoutOrder},
        {
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, v2.Padding.Large),
                    PaddingBottom = UDim.new(0, (math.max(v1.bottom, v2.Padding.Large))),
                    PaddingLeft = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
                    PaddingRight = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
                }
            ),
            SizeConstraint = React.createElement(
                View,
                {
                    tag = "align-x-center auto-y col gap-large size-full-0",
                    sizeConstraint = {MaxSize = Constants.BottomBarSizeConstraint},
                },
                {
                    TextBoxContainer = React.createElement(
                        View,
                        {tag = "size-full-2100 bg-surface-100 padding-medium radius-medium"},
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
                                    PlaceholderText = u10.getLocalization(CreationFlowLocalization.PublishingDescription),
                                    ShowNativeInput = true,
                                    Text = u16,
                                    TextColor3 = v2.Color.ActionStandard.Foreground.Color3,
                                    TextSize = v2.FontSize.FontSize_400,
                                    TextWrapped = true,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    TextYAlignment = Enum.TextYAlignment.Top,
                                    [React.Change.Text] = useCallback(
                                        function(a1) -- Line: 54; upvalues: u17 (val)
                                            local v1 = a1.Text:gsub("[\r\n]+", " ")
                                            local v2 = utf8.len(v1)

                                            if v2 ~= nil and v2 >= 140 then
                                                local v3 = string.sub(v1, 1, (utf8.offset(v1, 141)) - 1)
                                                u17(v3)

                                                a1.Text = v3

                                                return
                                            end

                                            u17(v1)

                                            a1.Text = v1
                                        end,
                                        {}
                                    ),
                                    [React.Event.FocusLost] = useCallback(
                                        function()
                                            -- Line: 49
                                            -- upvalues: u2 (val), DescriptionUpdated (upval), u16 (val), u10 (val)
                                            -- upvalues: EventNames (upval)
                                            u2(DescriptionUpdated(u16))
                                            u10.fireEvent(EventNames.EditingFlowDescriptionEdited)
                                        end,
                                        {u16}
                                    ),
                                }
                            ),
                        }
                    ),
                    CTAs = React.createElement(
                        View,
                        {
                            LayoutOrder = 2,
                            tag = "align-x-center auto-y align-y-bottom anchor-bottom-center gap-small position-bottom-center row size-full-0",
                        },
                        {
                            PostButton = React.createElement(
                                Button,
                                {
                                    LayoutOrder = 1,
                                    fillBehavior = Foundation.Enums.FillBehavior.Fill,
                                    onActivated = a1.onPublish,
                                    size = InputSize.Medium,
                                    text = u10.getLocalization(CreationFlowLocalization.PublishingCtaPrimary),
                                    variant = ButtonVariant.Emphasis,
                                    width = UDim.new(0.5, 0),
                                }
                            ),
                            ReturnToEditingButton = React.createElement(
                                Button,
                                {
                                    LayoutOrder = 2,
                                    fillBehavior = Foundation.Enums.FillBehavior.Fill,
                                    text = u10.getLocalization(CreationFlowLocalization.PublishingCtaSecondary),
                                    variant = ButtonVariant.Standard,
                                    width = UDim.new(0.5, 0),
                                    onActivated = a1.onReturnToEditing,
                                    size = InputSize.Medium,
                                }
                            ),
                        }
                    ),
                    Disclaimer = React.createElement(
                        Text,
                        {
                            LayoutOrder = 3,
                            tag = "auto-xy text-body-small content-neutral text-align-x-center text-align-y-top",
                            Text = u10.getLocalization(CreationFlowLocalization.CreationTooltip),
                        }
                    ),
                }
            ),
        }
    )
end