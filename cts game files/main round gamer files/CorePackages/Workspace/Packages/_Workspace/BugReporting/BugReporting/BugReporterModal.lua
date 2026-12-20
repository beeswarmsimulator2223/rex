-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.BugReporterModal
-- Decompile time: 16.55 ms

local Parent = script:FindFirstAncestor("BugReporting").Parent
local React = require(Parent.React)

require(Parent.AppCommonLib)

local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace

require(Parent.SystemInfoProtocol)

local ButtonType = UIBlox.App.Button.Enum.ButtonType
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local VerticalScrollView = UIBlox.App.Container.VerticalScrollView
local Checkbox = Foundation.Checkbox

require(script.Parent.BugReporterTypes)

local FFlagInAppBugReporterReportMenuEntry = require(Parent.SharedFlags).FFlagInAppBugReporterReportMenuEntry
local FFlagBugReporterInExpShowBeforeScreenshot = require(script.Parent.Flags.FFlagBugReporterInExpShowBeforeScreenshot)

return function(a1)
    -- Line: 49
    -- upvalues: React (val), PartialPageModal (val), ButtonType (val), VerticalScrollView (val)
    -- upvalues: FFlagBugReporterInExpShowBeforeScreenshot (val), FFlagInAppBugReporterReportMenuEntry (val)
    -- upvalues: Checkbox (val), normalizeFontFace (val)
    -- types: a1: table
    local localizedStrings = a1.localizedStrings
    local localizedDeviceSummary = a1.localizedDeviceSummary
    local screenSize = a1.screenSize
    local bottomInset = a1.bottomInset
    local designTokens = a1.designTokens
    local v1 = {
        modalTitleHeight = designTokens.Size.Size_1200,
        modalPadding = designTokens.Size.Size_1200,
        modalButtonHeight = designTokens.Size.Size_900,
        contentPadding = designTokens.Size.Size_600,
        labelPadding = designTokens.Size.Size_300,
        screenShotHeight = designTokens.Size.Size_2200,
    }
    local screenshotContentId = a1.screenshotContentId
    local scrollContentHeight = a1.scrollContentHeight
    local onListLayoutSizeChange = a1.onListLayoutSizeChange
    local commentText = a1.commentText
    local commentErrorMessage = a1.commentErrorMessage
    local onCommentTextChange = a1.onCommentTextChange
    local canSubmit = a1.canSubmit
    local onSubmit = a1.onSubmit
    local onClose = a1.onClose
    local Y = a1.onScreenKeyboardSize.Y
    local u32 = Y > 0
    local v2 = -Y + bottomInset
    local modalPadding = if not u32 then v1.modalPadding else 0
    local v3 = screenSize.Y - Y - v1.modalTitleHeight - v1.modalPadding * 2
        - v1.modalButtonHeight
        - modalPadding
    local u61 = v1.screenShotHeight + v1.contentPadding * 2 + v1.labelPadding
    local u65 = React.useRef(nil)
    local v4 = {u32, u61}

    React.useEffect(
        function() -- Line: 86; upvalues: u65 (val), u32 (val), u61 (val)
            local current = u65.current

            if current and u32 then
                current.CanvasPosition = Vector2.new(0, u61)
            end
        end,
        v4
    )

    React.useEffect(
        function() -- Line: 96; upvalues: a1 (val)
            a1.onLoad()
        end,
        {}
    )

    local createElement = React.createElement
    v4 = {marginSize = 0, title = localizedStrings.title, screenSize = screenSize}
    v4.buttonStackProps = {
        buttons = {
            {
                buttonType = ButtonType.PrimaryContextual,
                props = {
                    onActivated = onSubmit,
                    isDisabled = canSubmit == false,
                    text = localizedStrings.submit,
                },
            },
        },
    }
    v4.onCloseClicked = onClose
    v4.position = u32 and UDim2.new(0.5, 0, 1, v2) or nil
    v4.anchorPoint = u32 and Vector2.new(0.5, 1) or nil

    return createElement(
        PartialPageModal,
        v4,
        {
            Content = React.createElement(
                VerticalScrollView,
                {
                    useAutomaticCanvasSize = true,
                    size = UDim2.new(1, 0, 0, (math.min(scrollContentHeight + 2 * v1.contentPadding, v3))),
                    canvasSizeY = UDim.new(),
                    elasticBehavior = Enum.ElasticBehavior.Never,
                    scrollingFrameRef = u65,
                },
                {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            Padding = UDim.new(0, v1.contentPadding),
                            [React.Change.AbsoluteContentSize] = onListLayoutSizeChange,
                        }
                    ),
                    ContentPadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, v1.contentPadding),
                            PaddingBottom = UDim.new(0, v1.contentPadding),
                            PaddingLeft = UDim.new(0, v1.contentPadding),
                            PaddingRight = UDim.new(0, v1.contentPadding),
                        }
                    ),
                    ScreenshotContainer = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.new(1, 0, 0, 0),
                        },
                        {
                            UIListLayout = React.createElement(
                                "UIListLayout",
                                {
                                    Padding = UDim.new(0, v1.labelPadding),
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                    VerticalAlignment = Enum.VerticalAlignment.Bottom,
                                    ItemLineAlignment = Enum.ItemLineAlignment.End,
                                }
                            ),
                            Screenshot = React.createElement(
                                "ImageLabel",
                                {
                                    BackgroundTransparency = 0,
                                    LayoutOrder = 1,
                                    BackgroundColor3 = if not FFlagBugReporterInExpShowBeforeScreenshot then
                                        nil
                                    else
                                        designTokens.Color.Surface.Surface_200.Color3,
                                    Size = UDim2.new(1, 0, 0, v1.screenShotHeight),
                                    Image = screenshotContentId,
                                    ScaleType = Enum.ScaleType.Tile,
                                    SizeConstraint = Enum.SizeConstraint.RelativeYY,
                                },
                                {
                                    UIAspectRatioConstraint = React.createElement(
                                        "UIAspectRatioConstraint",
                                        {
                                            AspectRatio = (math.max(1, screenSize.X))
                                                / math.max(1, screenSize.Y),
                                        }
                                    ),
                                }
                            ),
                            ScreenshotIncluded = if not FFlagInAppBugReporterReportMenuEntry then
                                nil
                            else
                                React.createElement(
                                    Checkbox,
                                    {
                                        label = "",
                                        LayoutOrder = 2,
                                        testId = "BugReporterScreenshotIncluded",
                                        isChecked = a1.isScreenshotIncluded,
                                        onActivated = a1.onScreenshotIncludedChange,
                                    }
                                ),
                            ScreenshotAnnotation = React.createElement(
                                "TextLabel",
                                {
                                    BackgroundTransparency = 1,
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                    Size = UDim2.new(1, 0, 0, 0),
                                    FontFace = normalizeFontFace(designTokens.Typography.BodyLarge.Font),
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    Text = localizedStrings.screenshotAnnotation,
                                    TextSize = designTokens.Typography.BodyLarge.FontSize,
                                    TextColor3 = designTokens.Color.Content.Default.Color3,
                                    TextTransparency = designTokens.Color.Content.Default.Transparency,
                                    LineHeight = designTokens.LineHeight.LineHeight_120,
                                    LayoutOrder = if not FFlagInAppBugReporterReportMenuEntry then 2 else 3,
                                }
                            ),
                        }
                    ),
                    CommentContainer = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.new(1, 0, 0, 0),
                        },
                        {
                            UIListLayout = React.createElement(
                                "UIListLayout",
                                {
                                    FillDirection = Enum.FillDirection.Vertical,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                    Padding = UDim.new(0, v1.labelPadding),
                                }
                            ),
                            CommmentLabel = React.createElement(
                                "TextLabel",
                                {
                                    BackgroundTransparency = 1,
                                    TextWrapped = true,
                                    LayoutOrder = 1,
                                    Text = localizedStrings.commentLabel,
                                    TextSize = designTokens.Typography.BodyLarge.FontSize,
                                    TextColor3 = designTokens.Color.Content.Emphasis.Color3,
                                    TextTransparency = designTokens.Color.Content.Emphasis.Transparency,
                                    FontFace = normalizeFontFace(designTokens.Typography.BodyLarge.Font),
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                    Size = UDim2.new(1, 0, 0, 0),
                                }
                            ),
                            Commment = React.createElement(
                                "Frame",
                                {
                                    BorderSizePixel = 1,
                                    LayoutOrder = 2,
                                    BackgroundColor3 = designTokens.Color.Surface.Surface_200.Color3,
                                    BackgroundTransparency = designTokens.Color.Surface.Surface_200.Transparency,
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                    Size = UDim2.new(1, 0, 0, 0),
                                },
                                {
                                    UICorner = React.createElement(
                                        "UICorner",
                                        {
                                            CornerRadius = UDim.new(0, designTokens.Radius.Small),
                                        }
                                    ),
                                    UIPadding = React.createElement(
                                        "UIPadding",
                                        {
                                            PaddingTop = UDim.new(0, designTokens.Size.Size_200),
                                            PaddingBottom = UDim.new(0, designTokens.Size.Size_200),
                                            PaddingLeft = UDim.new(0, designTokens.Size.Size_200),
                                            PaddingRight = UDim.new(0, designTokens.Size.Size_200),
                                        }
                                    ),
                                    TextBox = React.createElement(
                                        "TextBox",
                                        {
                                            Text = commentText,
                                            PlaceholderText = localizedStrings.commentPlaceholder,
                                            PlaceholderColor3 = designTokens.Color.Content.Default.Color3,
                                            Size = UDim2.new(1, 0, 0, designTokens.Size.Size_2400),
                                            TextXAlignment = Enum.TextXAlignment.Left,
                                            TextYAlignment = Enum.TextYAlignment.Top,
                                            ClearTextOnFocus = false,
                                            MultiLine = true,
                                            TextWrapped = true,
                                            ClipsDescendants = true,
                                            OverlayNativeInput = true,
                                            TextColor3 = designTokens.Color.Content.Emphasis.Color3,
                                            TextTransparency = designTokens.Color.Content.Emphasis.Transparency,
                                            BackgroundColor3 = designTokens.Color.Surface.Surface_200.Color3,
                                            BackgroundTransparency = designTokens.Color.Surface.Surface_200.Transparency,
                                            FontFace = normalizeFontFace(designTokens.Typography.BodyLarge.Font),
                                            TextSize = designTokens.Typography.BodyLarge.FontSize,
                                            AutomaticSize = Enum.AutomaticSize.Y,
                                            BorderSizePixel = 0,
                                            [React.Change.Text] = onCommentTextChange,
                                        }
                                    ),
                                }
                            ),
                            CharacterCount = React.createElement(
                                "TextLabel",
                                {
                                    BackgroundTransparency = 1,
                                    TextWrapped = true,
                                    LayoutOrder = 3,
                                    Text = localizedStrings.commentCharacterCount,
                                    TextSize = designTokens.Typography.BodyLarge.FontSize,
                                    TextColor3 = designTokens.Color.Content.Emphasis.Color3,
                                    TextTransparency = designTokens.Color.Content.Emphasis.Transparency,
                                    FontFace = normalizeFontFace(designTokens.Typography.BodyLarge.Font),
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                    Size = UDim2.new(1, 0, 0, 0),
                                }
                            ),
                        }
                    ),
                    HelperText = if commentErrorMessage == nil then
                        nil
                    else
                        React.createElement(
                            "TextLabel",
                            {
                                TextWrapped = true,
                                BackgroundTransparency = 1,
                                LayoutOrder = 3,
                                Text = commentErrorMessage,
                                TextTransparency = designTokens.Color.ActionAlert.Foreground.Transparency,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                TextYAlignment = Enum.TextYAlignment.Top,
                                TextColor3 = designTokens.Color.ActionAlert.Foreground.Color3,
                                FontFace = normalizeFontFace(designTokens.Typography.CaptionSmall.Font),
                                TextSize = designTokens.Typography.CaptionSmall.FontSize,
                                LineHeight = designTokens.Typography.CaptionSmall.FontSize,
                                Size = UDim2.new(1, 0, 0, 0),
                                AutomaticSize = Enum.AutomaticSize.Y,
                            }
                        ),
                    DeviceSummary = React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            TextWrapped = true,
                            LayoutOrder = 4,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.new(1, 0, 0, 0),
                            FontFace = normalizeFontFace(designTokens.Typography.BodyLarge.Font),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            Text = localizedDeviceSummary,
                            TextSize = designTokens.Typography.BodyLarge.FontSize,
                            TextColor3 = designTokens.Color.Content.Muted.Color3,
                            TextTransparency = designTokens.Color.Content.Muted.Transparency,
                            LineHeight = designTokens.LineHeight.LineHeight_120,
                        }
                    ),
                }
            ),
        }
    )
end