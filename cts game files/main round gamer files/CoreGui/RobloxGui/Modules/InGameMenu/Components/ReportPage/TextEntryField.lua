-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ReportPage.TextEntryField
-- Decompile time: 13.11 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local Cryo = InGameMenuDependencies.Cryo
local GetTextSize = require(CorePackages.Workspace.Packages.Style).GetTextSize
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Images = UIBlox.App.ImageSet.Images
local Foundation = require(CorePackages.Packages.Foundation)
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local withCursorMigration = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.withSelectionCursorProvider
else
    Foundation.UNSTABLE.withCursorMigration
local CursorType = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.CursorKind
else
    Foundation.Enums.CursorType
local Parent = script.Parent.Parent.Parent
local Assets = require(Parent.Resources.Assets)
local FillCircle = require(script.Parent.FillCircle)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Image = Foundation.Image
local u82 = Roact.PureComponent:extend("TextEntryField")
local u85 = Images["component_assets/circle_17"]
u82.validateProps = t.strictInterface({
    enabled = t.boolean,
    text = t.string,
    textChanged = t.callback,
    maxTextLength = t.integer,
    autoFocusOnEnabled = t.boolean,
    PlaceholderText = t.string,
    LayoutOrder = t.optional(t.integer),
    Size = t.UDim2,
    Position = t.optional(t.UDim2),
    textBoxRef = t.optional(t.table),
})

function u82.init(a1) -- Line: 64; upvalues: Roact (val)
    local textBoxRef = a1.props.textBoxRef or Roact.createRef()
    a1.textBoxRef = textBoxRef
    a1.state = {textBoxWidth = 100, scrollingFrameHeight = 100, canvasPosition = 0, cursorPosition = 0}
end

function u82:calculateNeedsRescroll(a2, a3) -- Line: 75; upvalues: GetTextSize (val)
    self:setState(function(a1, a2_2) -- Line: 76; upvalues: a3 (val), a2 (val), GetTextSize (upval)
        if a1.cursorPosition == -1 then
            return nil
        end

        local v1 = a2_2.text:sub(1, a1.cursorPosition - 1)
        local v2 = a3.RelativeSize * a2.Font.BaseSize
        local v3 = Vector2.new(a2_2.textBoxWidth, 10000)
        local v4 = GetTextSize(
            v1,
            v2,
            a2.Tokens.Typography.BodyLarge.Font,
            v3,
            {addTemporaryPadding = false}
        )
        local Y = v4.Y

        if a1.scrollingFrameHeight + a1.canvasPosition < Y then
            return {canvasPosition = v4.Y - a1.scrollingFrameHeight}
        end

        if v4.Y - v2 < a1.canvasPosition then
            return {canvasPosition = v4.Y - v2}
        end

        return nil
    end)
end

function u82.renderWithSelectionCursor(a1, a2)
    -- Line: 100
    -- upvalues: withFoundationOrUIBloxStyle (val), GetTextSize (val), u85 (val), Roact (val), normalizeFontFace (val)
    -- upvalues: CursorType (val), ThemedTextLabel (val), Images (val), FillCircle (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val), Assets (val), ImageSetLabel (val)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 101
            return {
                Tokens = a1,
                Theme = {
                    TextDefault = {
                        Color = a1.Color.Content.Default.Color3,
                        Transparency = a1.Color.Content.Default.Transparency,
                    },
                    BackgroundMuted = {
                        Color = a1.Color.Surface.Surface_200.Color3,
                        Transparency = a1.Color.Surface.Surface_200.Transparency,
                    },
                },
                Font = {
                    BaseSize = 1,
                    Body = {
                        Font = a1.Typography.BodyLarge.Font,
                        RelativeSize = a1.Typography.BodyLarge.FontSize,
                    },
                },
            }
        end,
        function(a1_2)
            -- Line: 122
            -- upvalues: GetTextSize (upval), a1 (val), u85 (upval), Roact (upval), normalizeFontFace (upval), a2 (val)
            -- upvalues: CursorType (upval), ThemedTextLabel (upval), Images (upval), FillCircle (upval)
            -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Image (upval), Assets (upval)
            -- upvalues: ImageSetLabel (upval)
            local TextDefault = a1_2.Theme.TextDefault
            local Body = a1_2.Font.Body
            local v1 = GetTextSize(
                a1.props.text,
                Body.RelativeSize * a1_2.Font.BaseSize,
                a1_2.Tokens.Typography.BodyLarge.Font,
                Vector2.new(a1.state.textBoxWidth, 10000),
                {addTemporaryPadding = false}
            )
            local ImageRectSize = u85.ImageRectSize
            local ImageRectOffset = u85.ImageRectOffset
            local X = ImageRectSize.X
            local v2 = X / 2
            local v3 = {}
            local createElement = Roact.createElement
            local v4 = {
                Size = UDim2.new(1, -24, 1, -44),
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0.5, 0, 0, 7),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                CanvasSize = UDim2.new(1, -24, 0, v1.Y),
                ScrollBarThickness = 8,
                VerticalScrollBarInset = Enum.ScrollBarInset.Always,
                CanvasPosition = Vector2.new(0, a1.state.canvasPosition),
                Selectable = false,
            }

            v4[Roact.Change.CanvasPosition] = function(a1_2) -- Line: 152; upvalues: a1 (upval)
                a1:setState({canvasPosition = a1_2.CanvasPosition.Y})
            end

            v4[Roact.Change.AbsoluteSize] = function(a1_3) -- Line: 158; upvalues: a1 (upval), a1_2 (val), Body (val)
                a1:setState(
                    {scrollingFrameHeight = a1_3.AbsoluteSize.Y},
                    function() -- Line: 159; upvalues: a1 (upval), a1_2 (upval), Body (upval)
                        a1:calculateNeedsRescroll(a1_2, Body)
                    end
                )
            end

            local v5 = {}
            local createElement_2 = Roact.createElement
            local v6 = {
                Size = UDim2.new(1, -2, 1, 0),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Text = a1.props.text,
                ClearTextOnFocus = false,
                TextEditable = a1.props.enabled,
                BackgroundTransparency = 1,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                TextColor3 = TextDefault.Color,
                TextTransparency = TextDefault.Transparency,
                FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                TextSize = Body.RelativeSize * a1_2.Font.BaseSize,
                TextWrapped = true,
                SelectionImageObject = a2(CursorType.InputFields),
            }
            v6[Roact.Ref] = a1.textBoxRef

            v6[Roact.Change.Text] = function(a1_3) -- Line: 184; upvalues: a1 (upval), a1_2 (val), Body (val)
                local v1 = utf8.len(utf8.nfcnormalize(a1_3.Text))

                if a1.props.maxTextLength < v1 then
                    a1_3.Text = string.sub(a1_3.Text, 1, (utf8.offset(a1_3.Text, a1.props.maxTextLength + 1)) - 1)
                    return
                end

                a1.props.textChanged(a1_3.Text)

                a1:setState(
                    {cursorPosition = a1_3.CursorPosition},
                    function() -- Line: 191; upvalues: a1 (upval), a1_2 (upval), Body (upval)
                        a1:calculateNeedsRescroll(a1_2, Body)
                    end
                )
            end

            v6[Roact.Change.AbsoluteSize] = function(a1_3) -- Line: 196; upvalues: a1 (upval), a1_2 (val), Body (val)
                a1:setState(
                    {textBoxWidth = a1_3.AbsoluteSize.X},
                    function() -- Line: 197; upvalues: a1 (upval), a1_2 (upval), Body (upval)
                        a1:calculateNeedsRescroll(a1_2, Body)
                    end
                )
            end

            v6[Roact.Change.CursorPosition] = function(a1_3)
                -- Line: 202
                -- upvalues: a1 (upval), a1_2 (val), Body (val)
                a1:setState(
                    {cursorPosition = a1_3.CursorPosition},
                    function() -- Line: 203; upvalues: a1 (upval), a1_2 (upval), Body (upval)
                        a1:calculateNeedsRescroll(a1_2, Body)
                    end
                )
            end

            local v7 = {}
            local createElement_3 = Roact.createElement
            local v8 = {
                themeKey = "TextDefault",
                fontKey = "Body",
                TextTransparency = 0.5,
                Text = a1.props.PlaceholderText,
                Size = UDim2.new(1, 0, 1, 0),
                Position = UDim2.new(0, 0, 0, 0),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                Visible = a1.props.text == "",
            }
            v7.PlaceholderText = createElement_3(ThemedTextLabel, v8)
            v5.TextBox = createElement_2("TextBox", v6, v7)
            v3.ScrollingFrame = createElement("ScrollingFrame", v4, v5)
            v3.BottomBar = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    ImageTransparency = 0,
                    Image = u85.Image,
                    ImageColor3 = a1_2.Theme.BackgroundMuted.Color,
                    ScaleType = Enum.ScaleType.Slice,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 32),
                    SliceCenter = Rect.new(v2 - 1, 0, v2 + 1, 1),
                    SliceScale = 1 / Images.ImagesResolutionScale,
                    ImageRectSize = Vector2.new(X, v2),
                    ImageRectOffset = ImageRectOffset + Vector2.new(0, v2),
                },
                {
                    TextAmmountIndicator = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            Position = UDim2.new(1, -10, 0.5, 0),
                            AnchorPoint = Vector2.new(1, 0.5),
                            Size = UDim2.new(0, 20, 0, 20),
                        },
                        {
                            Roact.createElement(
                                FillCircle,
                                {
                                    popCircleFraction = 1,
                                    Position = UDim2.new(0.5, 0, 0.5, 0),
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    fillFraction = (utf8.len(utf8.nfcnormalize(a1.props.text)))
                                        / (a1.props.maxTextLength - 10),
                                    largerCircleFraction = (a1.props.maxTextLength - 20) / a1.props.maxTextLength,
                                    shakeCircleFraction = a1.props.maxTextLength / (a1.props.maxTextLength - 10),
                                    BackgroundColor = a1_2.Theme.BackgroundMuted.Color,
                                }
                            ),
                        }
                    ),
                }
            )

            if FFlagCoreUiMigrateUIBloxToFoundation then
                return Roact.createElement(
                    Image,
                    {
                        Image = Assets.Images.RoundedRectImageKey,
                        imageStyle = {
                            Color3 = a1_2.Theme.BackgroundMuted.Color,
                            Transparency = a1_2.Theme.BackgroundMuted.Transparency,
                        },
                        Position = a1.props.Position,
                        Size = a1.props.Size,
                        LayoutOrder = a1.props.LayoutOrder,
                        slice = {center = Rect.new(8, 8, 9, 9)},
                    },
                    v3
                )
            end

            return Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    Image = Assets.Images.RoundedRect.Image,
                    ImageColor3 = a1_2.Theme.BackgroundMuted.Color,
                    ImageTransparency = a1_2.Theme.BackgroundMuted.Transparency,
                    Position = a1.props.Position,
                    ScaleType = Assets.Images.RoundedRect.ScaleType,
                    Size = a1.props.Size,
                    SliceCenter = Assets.Images.RoundedRect.SliceCenter,
                    LayoutOrder = a1.props.LayoutOrder,
                },
                v3
            )
        end
    )
end

function u82.render(a1) -- Line: 287; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 288; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

function u82.didUpdate(a1, a2, a3) -- Line: 293
    if not a1.props.enabled and a2.enabled then
        if a1.textBoxRef.current and a1.textBoxRef.current:IsFocused() then
            a1.textBoxRef.current:ReleaseFocus()
            return
        end

        return
    end

    if a1.props.enabled
        and not a2.enabled
        and a1.props.autoFocusOnEnabled
        and a1.textBoxRef.current then
        a1.textBoxRef.current:CaptureFocus()
    end
end

return Roact.forwardRef(function(a1, a2) -- Line: 306; upvalues: Roact (val), u82 (val), Cryo (val)
    return Roact.createElement(
        u82,
        Cryo.Dictionary.join(
            a1,
            {textBoxRef = a2}
        )
    )
end)