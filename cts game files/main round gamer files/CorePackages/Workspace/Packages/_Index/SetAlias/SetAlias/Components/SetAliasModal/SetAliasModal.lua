-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias.Components.SetAliasModal.SetAliasModal
-- Decompile time: 14.00 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local dependencies = require(Parent_2.dependencies)
local TextKeys = require(Parent_2.Common.TextKeys)
local Analytics = require(Parent_2.Analytics)
local EventNames = Analytics.EventNames
local useAnalytics = Analytics.useAnalytics
local React = dependencies.React
local UIBlox = dependencies.UIBlox
local Foundation = dependencies.Foundation
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local RoactFitComponents = dependencies.RoactFitComponents
local useLocalization = dependencies.Hooks.useLocalization
local SocialLibraries = dependencies.SocialLibraries
local RoactUtils = require(Parent.RoactUtils)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local InputHandlers = require(Parent.InputHandlers)

require(Parent.ReactFocusNavigation)

local FitFrameVertical = RoactFitComponents.FitFrameVertical
local FitTextLabel = RoactFitComponents.FitTextLabel
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useStyle = UIBlox.Core.Style.useStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local IconSize = UIBlox.App.Constant.IconSize
local useEffectOnce = RoactUtils.Hooks.useEffectOnce
local CallbackInputBox = SocialLibraries.Components.CallbackInputBox
local FFlagSetAliasFixFocusNavigation = require(Parent_2.Flags.FFlagSetAliasFixFocusNavigation)

return function(a1)
    -- Line: 62
    -- upvalues: React (val), useEffectOnce (val), useStyle (val), useLocalization (val), TextKeys (val)
    -- upvalues: useAnalytics (val), EventNames (val), FFlagSetAliasFixFocusNavigation (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), InteractiveAlert (val), FitFrameVertical (val)
    -- upvalues: FitTextLabel (val), Skeleton (val), Radius (val), ImageSetLabel (val), Images (val)
    -- upvalues: CallbackInputBox (val), IconSize (val), ButtonType (val), FocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val)
    -- types: a1: table
    local v1
    local u4 = React.useRef(nil)
    local u11, u12 = React.useState(Vector2.new(0, 0))
    local u16, u17 = React.useState(a1.alias)
    local u23 = a1.alias and utf8.len(a1.alias) or 0
    local u28, u29 = React.useState(u23)
    local v2 = a1.isLoading == false

    useEffectOnce(
        function() -- Line: 69; upvalues: u17 (val), a1 (val), u29 (val), u23 (val)
            u17(a1.alias)
            u29(u23)
        end,
        v2
    )

    local v3 = useStyle()
    local Font = v3.Font
    local Theme = v3.Theme
    local u48 = Font.BaseSize * Font.Body.RelativeSize
    local u74 = useLocalization({
        titleText = TextKeys.CUSTOMIZE_NAME_MODAL_TITLE,
        cancelButtonText = TextKeys.CANCEL_BUTTON,
        saveButtonText = TextKeys.SAVE_BUTTON,
        descriptionText = if not a1.displayName then
            TextKeys.SET_CUSTOM_NAME_NO_DISPLAY_NAME_DESCRIPTION
        else
            {TextKeys.SET_CUSTOM_NAME_DESCRIPTION, displayName = a1.displayName},
        recognizeFriendsByCustomNameText = TextKeys.RECOGNIZE_FRIENDS_BY_CUSTOM_NAME_DESCRIPTION,
        customNamePlaceholderText = TextKeys.CUSTOM_NAME_PLACEHOLDER,
        invalidAliasErrorText = TextKeys.INVALID_ALIAS_ERROR,
    })
    local u76 = useAnalytics()
    local u80 = React.useRef(false)
    local v4 = not a1.hasSaveAliasError
    local v5 = {u11}
    local u95 = React.useCallback(
        function(a1) -- Line: 97; upvalues: u11 (val), u12 (val)
            if u11.X ~= a1.AbsoluteSize.X then
                u12(a1.AbsoluteSize)
            end
        end,
        v5
    )

    function v5() -- Line: 107; upvalues: u76 (val), EventNames (upval), a1 (val)
        if u76 then
            u76.fireAnalyticsEvent(EventNames.CustomizeNameModalClosed)
        end

        a1.cancelOnActivated()
    end

    local function u101(a1_2)
        -- Line: 114
        -- upvalues: u28 (val), u16 (val), u4 (val), u29 (val), u17 (val), a1 (val), u76 (val), EventNames (upval)
        -- upvalues: u80 (val)
        -- types: a1_2: string
        local v1 = utf8.len(a1_2)

        if v1 == nil then
            return
        end

        local v2 = v1

        if v2 > 20 then
            a1_2 = if u28 ~= 20 then
                string.sub(a1_2, 1, (utf8.offset(a1_2, 21)) - 1)
            else
                u16
            v2 = 20

            if u4 and u4.current then
                u4.current.Text = a1_2
            end
        end

        u29(v2)
        u17(a1_2)

        if a1.onTextChanged then
            a1.onTextChanged()
        end

        if v2 == 0 and u76 then
            u76.fireAnalyticsEvent(EventNames.CustomizeNameClearedInput)
        end

        if v2 == 20 and u76 and not u80.current then
            u80.current = true
            u76.fireAnalyticsEvent(
                EventNames.CustomizeNameMaximumCharLimitTyped,
                {alias = a1_2}
            )
        end
    end

    if not FFlagSetAliasFixFocusNavigation then
        v1 = nil
    else
        local v6 = {v5}
        v1 = React.useMemo(
            function()
                -- Line: 164
                -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u76 (val), EventNames (upval)
                -- upvalues: a1 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1_2)
                        -- Line: 167
                        -- upvalues: u76 (upval), EventNames (upval), a1 (upval)
                        if u76 then
                            u76.fireAnalyticsEvent(EventNames.CustomizeNameModalClosed)
                        end

                        a1.cancelOnActivated()
                        a1_2:cancel()
                    end),
                }

                return v1
            end,
            v6
        )
    end

    local v7 = React.createElement(
        InteractiveAlert,
        {
            title = u74.titleText,
            screenSize = a1.screenSize,
            anchorPoint = Vector2.new(0.5, 0),
            position = UDim2.new(0.5, 0, 0, u11.Y),
            middleContent = function()
                -- Line: 181
                -- upvalues: React (upval), FitFrameVertical (upval), u95 (val), FitTextLabel (upval), u11 (val)
                -- upvalues: Font (val), u74 (val), Theme (val), a1 (val), Skeleton (upval), u48 (val), Radius (upval)
                -- upvalues: ImageSetLabel (upval), Images (upval), CallbackInputBox (upval), IconSize (upval)
                -- upvalues: u101 (val), u4 (val), u28 (val)
                local v1
                local createElement = React.createElement
                local v2 = FitFrameVertical
                local v3 = {
                    BackgroundTransparency = 1,
                    width = UDim.new(1, 0),
                    FillDirection = Enum.FillDirection.Vertical,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    contentPadding = UDim.new(0, 16),
                    [React.Change.AbsoluteSize] = u95,
                }
                local v4 = {}
                local createElement_2 = React.createElement
                local v5 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                }
                local v6 = {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                }
                v6.Description = React.createElement(
                    FitTextLabel,
                    {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        TextWrapped = true,
                        RichText = true,
                        width = FitTextLabel.Width.FitToText,
                        maximumWidth = u11.X,
                        Font = Font.Body.Font,
                        Text = u74.descriptionText,
                        TextSize = Font.BaseSize * Font.Body.RelativeSize,
                        TextColor3 = Theme.TextDefault.Color,
                    }
                )
                local createElement_5 = React.createElement
                local v7 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                }
                local v8 = {
                    UIPadding = React.createElement(
                        "UIPadding",
                        {PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 24)}
                    ),
                }
                local createElement_7 = React.createElement
                local v9 = FitTextLabel
                local v10 = {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    width = FitTextLabel.Width.FitToText,
                    maximumWidth = u11.X,
                    Font = Font.CaptionBody.Font,
                    Text = u74.recognizeFriendsByCustomNameText,
                    TextSize = Font.BaseSize * Font.CaptionBody.RelativeSize,
                    TextColor3 = Theme.TextDefault.Color,
                }
                v8.RecognizeFriendsByCustomName = createElement_7(v9, v10)
                v6.RecognizeFriendsByCustomNameContainer = createElement_5("Frame", v7, v8)
                v6.LoadingShimmer = if not a1.isLoading then
                    nil
                else
                    React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 3,
                            Size = UDim2.new(1, 0, 0, u48 + 20),
                            radius = Radius.Medium,
                        }
                    )

                if a1.isLoading then
                    v1 = nil
                else
                    local createElement_9 = React.createElement
                    v7 = {
                        BackgroundTransparency = 1,
                        LayoutOrder = 3,
                        Size = UDim2.new(1, 0, 0, u48 + 20),
                        Image = Images["component_assets/circle_21"],
                        ImageColor3 = Theme.UIMuted.Color,
                        ImageTransparency = Theme.UIMuted.Transparency,
                        ScaleType = Enum.ScaleType.Slice,
                        SliceCenter = Rect.new(8, 8, 9, 9),
                    }
                    v8 = {}
                    local createElement_10 = React.createElement
                    v10 = {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Size = UDim2.new(1, 0, 0, u48 + 20),
                        Image = Images["component_assets/circle_21_stroke_1"],
                    }
                    local Color = if not a1.hasSaveAliasError then
                        Theme.Divider.Color
                    else
                        Theme.Alert.Color
                    v10.ImageColor3 = Color
                    v10.ScaleType = Enum.ScaleType.Slice
                    v10.SliceCenter = Rect.new(8, 8, 9, 9)
                    local v11 = {
                        Padding = React.createElement(
                            "UIPadding",
                            {
                                PaddingLeft = UDim.new(0, 12),
                                PaddingRight = UDim.new(0, 12),
                            }
                        ),
                        Textbox = React.createElement(
                            CallbackInputBox,
                            {
                                captureFocusOnMount = true,
                                clearButtonDisabled = false,
                                inputTextXAlignment = Enum.TextXAlignment.Left,
                                inputTextColor3 = Theme.TextDefault.Color,
                                inputTextTransparency = Theme.TextDefault.Transparency,
                                inputTextSize = u48,
                                initialInputText = a1.alias,
                                placeholderText = u74.customNamePlaceholderText,
                                placeholderTextColor3 = Theme.TextDefault.Color,
                                clearIcon = Images["icons/actions/edit/clear_small"],
                                clearIconColor3 = Theme.IconEmphasis.Color,
                                clearIconTransparency = Theme.IconEmphasis.Transparency,
                                clearButtonSize = IconSize.Small,
                                textChangedCallback = u101,
                                inputBoxRef = u4,
                            }
                        ),
                    }
                    v8.InputBorder = createElement_10(ImageSetLabel, v10, v11)
                    v1 = createElement_9(ImageSetLabel, v7, v8)
                end

                v6.InputBackground = v1
                v4.InputGroup = createElement_2("Frame", v5, v6)
                local createElement_13 = React.createElement
                v5 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                }
                v6 = {}
                local createElement_14 = React.createElement
                v7 = {BackgroundTransparency = 1}
                v7.width = FitTextLabel.Width.FitToText
                v7.maximumWidth = u11.X
                v7.Font = Font.CaptionBody.Font
                local invalidAliasErrorText = if not a1.hasSaveAliasError then
                    string.format("%d/%d", u28, 20)
                else
                    u74.invalidAliasErrorText
                v7.Text = invalidAliasErrorText
                v7.TextSize = Font.BaseSize * Font.CaptionBody.RelativeSize
                local Color_2 = if u28 == 20 then
                    Theme.Alert.Color
                else
                    if not a1.hasSaveAliasError then
                        Theme.TextMuted.Color
                    else
                        Theme.Alert.Color
                v7.TextColor3 = Color_2
                local Transparency = if u28 == 20 then
                    Theme.Alert.Transparency
                else
                    if not a1.hasSaveAliasError then
                        Theme.TextMuted.Transparency
                    else
                        Theme.Alert.Transparency
                v7.TextTransparency = Transparency
                v8 = if not a1.hasSaveAliasError then
                    Vector2.new(1, 0.5)
                else
                    Vector2.new(0, 0.5)
                v7.AnchorPoint = v8
                v7.Position = if not a1.hasSaveAliasError then UDim2.fromScale(1, 0) else nil
                v8 = {
                    UISizeConstraint = React.createElement(
                        "UISizeConstraint",
                        {
                            MaxSize = Vector2.new((1 / 0), Font.BaseSize * Font.CaptionBody.RelativeSize * 2),
                        }
                    ),
                }
                v6[1] = createElement_14(FitTextLabel, v7, v8)
                v4.Counter = createElement_13("Frame", v5, v6)

                return createElement(v2, v3, v4)
            end,
            buttonStackInfo = {
                buttonHeight = 48,
                marginBetween = 6,
                buttons = {
                    {
                        buttonType = ButtonType.Secondary,
                        props = {onActivated = v5, text = u74.cancelButtonText},
                    },
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            onActivated = function() -- Line: 103; upvalues: a1 (val), u16 (val)
                                a1.saveOnActivated(u16)
                            end,
                            text = u74.saveButtonText,
                            isDisabled = not v4,
                        },
                    },
                },
                forcedFillDirection = Enum.FillDirection.Horizontal,
            },
        }
    )

    if FFlagSetAliasFixFocusNavigation then
        return React.createElement(
            FocusRoot,
            {
                isAutoFocusRoot = true,
                isIsolated = true,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                eventHandlers = v1,
            },
            {Alert = v7}
        )
    end

    return v7
end