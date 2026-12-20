-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.SearchTopBar
-- Decompile time: 12.50 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SocialLibraries = require(AppChat.SocialLibraries)
local Roact = require(Parent.Roact)
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local Text = require(Parent.AppCommonLib).Text
local memoize = require(Parent.AppCommonLib).memoize
local TextButton = UIBlox.App.Button.TextButton
local Images = UIBlox.App.ImageSet.Images
local IconSize = UIBlox.App.Constant.IconSize
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigationService = ReactFocusNavigation.FocusNavigationService
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local CoreGui = ReactFocusNavigation.EngineInterface.CoreGui
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local CallbackInputBox = SocialLibraries.Components.CallbackInputBox
local u62 = Images["icons/common/search"]
local u63 = Images["icons/actions/edit/clear_small"]
local u64 = {Image = Images["squircles/fill"]}
u64.SliceCenter = Rect.new(8, 8, 9, 9)
local u76 = Roact.PureComponent:extend("SearchTopBar")
u76.defaultProps = {
    cancelText = "CancelPlaceholder",
    searchPlaceholderText = "PlaceholderText",
    filterBoxPaddingTop = 6,
    filterBoxPaddingBottom = 6,
    filterBoxPaddingLeft = 0,
    filterBoxPaddingRight = 0,
    captureFocusOnMount = false,
    shouldShowCancel = true,
    LayoutOrder = 1,
    resetOnMount = function() -- Line: 54
    end,
    onSelectCallback = function() -- Line: 59
    end,
}

function u76.init(a1) -- Line: 66; upvalues: Roact (val), memoize (val), Text (val)
    a1.focusNavigationService = a1.props.focusNavigationService
    local inputBoxRef = a1.props.inputBoxRef or Roact.createRef()
    a1.inputBoxRef = inputBoxRef
    local containerRef = a1.props.containerRef or Roact.createRef()
    a1.containerRef = containerRef

    a1.props.onSelectCallback()

    function a1.focusInputBox() -- Line: 72; upvalues: a1 (val)
        if a1.inputBoxRef and a1.inputBoxRef.current then
            a1.inputBoxRef.current:CaptureFocus()
        end
    end

    a1.getTextWidth = memoize(function(a1, a2, a3) -- Line: 78; upvalues: Text (upval)
        return Text.GetTextWidth(a1, a2, a3)
    end)
end

function u76.didMount(a1) -- Line: 83
    if a1.props.captureFocusOnMount
        and a1.containerRef.current
        and a1.focusNavigationService
        and a1.focusNavigationService.focusedGuiObject:getValue() ~= nil then
        a1.focusNavigationService:focusGuiObject(a1.containerRef.current)
    end

    if a1.inputBoxRef.current then
        a1.inputBoxRef.current.Selectable = false
    end

    a1.props.resetOnMount()
end

function u76.willUnmount(a1) -- Line: 98
    if a1.focusNavigationService then
        a1.focusNavigationService:teardown()
    end
end

function u76.render(a1)
    -- Line: 104
    -- upvalues: UIBlox (val), Roact (val), TextButton (val), withSelectionCursorProvider (val), Foundation (val)
    -- upvalues: CursorKind (val), ImageSetLabel (val), u64 (val), IconSize (val), u62 (val), CallbackInputBox (val)
    -- upvalues: u63 (val)
    local function u1(a1_2) -- Line: 105; upvalues: a1 (val)
        if (not a1_2 or not (#a1_2 > 0))
            and a1.focusNavigationService
            and a1.inputBoxRef.current then
            if a1.focusNavigationService.focusedGuiObject:getValue() == nil then
                a1.focusNavigationService:focusGuiObject(a1.inputBoxRef.current)
            else
                a1.focusNavigationService:focusGuiObject(a1.containerRef.current)
                a1.focusInputBox()
            end
        end

        if a1.props.textChangedCallback then
            a1.props.textChangedCallback(a1_2)
        end
    end

    return UIBlox.Style.withStyle(function(a1_2)
        -- Line: 122
        -- upvalues: a1 (val), Roact (upval), TextButton (upval), withSelectionCursorProvider (upval)
        -- upvalues: Foundation (upval), CursorKind (upval), ImageSetLabel (upval), u64 (upval), IconSize (upval)
        -- upvalues: u62 (upval), CallbackInputBox (upval), u63 (upval), u1 (val)
        local cancelText = a1.props.cancelText
        local Header2 = a1_2.Font.Header2
        local v1 = a1_2.Font.BaseSize * Header2.RelativeSize
        local v2 = a1.getTextWidth(cancelText, Header2.Font, v1)
        local Left = Enum.HorizontalAlignment.Left
        local v3 = UDim.new(0, 4)
        local u37 = UDim2.new(1, 0, 1, 0)

        if a1.props.shouldShowCancel then
            u37 = UDim2.new(1, -v2 - 12, 1, 0)
        end

        local u44 = a1_2.Font.BaseSize * a1_2.Font.Body.RelativeSize
        local createElement = Roact.createElement
        local v4 = {
            BackgroundTransparency = a1_2.Tokens.Color.None.Transparency,
            BackgroundColor3 = a1_2.Theme.BackgroundDefault.Color,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            LayoutOrder = a1.props.LayoutOrder,
        }
        v4[Roact.Ref] = a1.props.focusNavigationEventHandlerRef

        return (createElement(
            "Frame",
            v4,
            {
                layout = Roact.createElement(
                    "UIListLayout",
                    {
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        HorizontalAlignment = Left,
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = v3,
                    }
                ),
                padding = Roact.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, a1.props.filterBoxPaddingTop),
                        PaddingBottom = UDim.new(0, a1.props.filterBoxPaddingBottom),
                        PaddingLeft = UDim.new(0, a1.props.filterBoxPaddingLeft),
                        PaddingRight = UDim.new(0, a1.props.filterBoxPaddingRight),
                    }
                ),
                cancel = if not a1.props.shouldShowCancel then
                    nil
                else
                    Roact.createElement(
                        TextButton,
                        {
                            layoutOrder = 2,
                            text = cancelText,
                            onActivated = a1.props.cancelCallback,
                        }
                    ),
                filterBoxContainer = withSelectionCursorProvider(function(a1_3)
                    -- Line: 174
                    -- upvalues: Roact (upval), Foundation (upval), u37 (ref), CursorKind (upval), a1 (upval)
                    -- upvalues: ImageSetLabel (upval), u64 (upval), a1_2 (val), IconSize (upval), u62 (upval)
                    -- upvalues: CallbackInputBox (upval), u44 (val), u63 (upval), u1 (upval)
                    return Roact.createElement(
                        Foundation.View,
                        {
                            LayoutOrder = 1,
                            Size = u37,
                            selection = {
                                Selectable = true,
                                SelectionImageObject = a1_3(CursorKind.RoundedRect),
                            },
                            onActivated = a1.focusInputBox,
                            ref = a1.containerRef,
                        },
                        {
                            filterBoxBackground = Roact.createElement(
                                ImageSetLabel,
                                {
                                    BackgroundTransparency = 1,
                                    BorderSizePixel = 0,
                                    Selectable = false,
                                    Size = UDim2.fromScale(1, 1),
                                    Image = u64.Image,
                                    ImageColor3 = a1_2.Theme.UIDefault.Color,
                                    ImageTransparency = a1_2.Theme.UIDefault.Transparency,
                                    ScaleType = Enum.ScaleType.Slice,
                                    SliceCenter = u64.SliceCenter,
                                },
                                {
                                    layout = Roact.createElement(
                                        "UIListLayout",
                                        {
                                            VerticalAlignment = Enum.VerticalAlignment.Center,
                                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                            FillDirection = Enum.FillDirection.Horizontal,
                                            SortOrder = Enum.SortOrder.LayoutOrder,
                                            Padding = UDim.new(0, 4),
                                        }
                                    ),
                                    padding = Roact.createElement(
                                        "UIPadding",
                                        {
                                            PaddingLeft = UDim.new(0, 12),
                                            PaddingRight = UDim.new(0, 12),
                                        }
                                    ),
                                    filterBoxIcon = Roact.createElement(
                                        ImageSetLabel,
                                        {
                                            BackgroundTransparency = 1,
                                            LayoutOrder = 1,
                                            Size = UDim2.new(0, IconSize.Small, 0, IconSize.Small),
                                            Image = u62,
                                            ImageColor3 = a1_2.Theme.IconEmphasis.Color,
                                            ImageTransparency = a1_2.Theme.IconEmphasis.Transparency,
                                        }
                                    ),
                                    filterBoxContainer = Roact.createElement(
                                        "Frame",
                                        {
                                            BackgroundTransparency = 1,
                                            LayoutOrder = 2,
                                            Size = UDim2.new(1, -(IconSize.Small + 4), 1, 0),
                                        },
                                        {
                                            filterBox = Roact.createElement(
                                                CallbackInputBox,
                                                {
                                                    clearButtonDisabled = false,
                                                    initialInputText = a1.props.initialInputText,
                                                    inputTextColor3 = a1_2.Theme.TextEmphasis.Color,
                                                    inputTextFont = a1_2.Tokens.Typography.BodyLarge.Font,
                                                    inputTextSize = u44,
                                                    inputTextTransparency = a1_2.Theme.TextEmphasis.Transparency,
                                                    inputTextXAlignment = Enum.TextXAlignment.Left,
                                                    placeholderText = a1.props.searchPlaceholderText,
                                                    placeholderTextColor3 = a1_2.Theme.TextDefault.Color,
                                                    placeholderTextTransparency = a1_2.Theme.TextDefault.Transparency,
                                                    captureFocusOnMount = a1.props.captureFocusOnMount,
                                                    clearIcon = u63,
                                                    clearIconColor3 = a1_2.Theme.IconEmphasis.Color,
                                                    clearIconTransparency = a1_2.Theme.IconEmphasis.Transparency,
                                                    clearButtonSize = IconSize.Small,
                                                    textChangedCallback = u1,
                                                    onSelectCallback = a1.props.onSelectCallback,
                                                    inputBoxRef = a1.inputBoxRef,
                                                    clearButtonSelectionImageObject = a1_3(CursorKind.RoundedRect),
                                                }
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    )
                end),
            }
        ))
    end)
end

function FocusableSearchTopBar(a1)
    -- Line: 260
    -- upvalues: React (val), FocusNavigationService (val), CoreGui (val), ReactFocusNavigation (val)
    -- upvalues: FocusNavigationEventNameEnum (val), Roact (val), u76 (val), Cryo (val)
    local u4 = React.useRef(nil)
    local v1 = React.useRef(nil)
    local u12 = FocusNavigationService.new(CoreGui)
    local cancelCallback = a1.cancelCallback

    return Roact.createElement(
        u76,
        Cryo.Dictionary.join(
            {
                inputBoxRef = v1,
                containerRef = u4,
                focusNavigationEventHandlerRef = ReactFocusNavigation.useEventHandler(
                    FocusNavigationEventNameEnum.NavigateBack,
                    function(a1) -- Line: 268; upvalues: u12 (val), u4 (val), cancelCallback (val)
                        if a1.eventData
                            and (u12.focusedGuiObject:getValue()) == u4.current
                            and a1.eventData.KeyCode ~= Enum.KeyCode.None then
                            a1:cancel()

                            if cancelCallback then
                                cancelCallback()
                            end
                        end
                    end,
                    "Bubble",
                    nil
                ),
                focusNavigationService = u12,
            },
            a1
        )
    )
end

return FocusableSearchTopBar