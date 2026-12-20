-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Components.TextEntryField
-- Decompile time: 12.62 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local GetTextSize = require(CorePackages.Workspace.Packages.Style).GetTextSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local t = require(CorePackages.Packages.t)
local Parent = script.Parent.Parent
local Assets = require(Parent.Resources.Assets)
local Dependencies = require(Parent.Dependencies)
local ThemedTextLabel = require(Dependencies.ThemedTextLabel)
local FillCircle = require(Parent.Components.FillCircle)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local withStyle = UIBlox.Core.Style.withStyle
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local u66 = Roact.PureComponent:extend("TextEntryField")
u66.validateProps = t.strictInterface({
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

function u66.init(a1) -- Line: 49; upvalues: Roact (val)
    local textBoxRef = a1.props.textBoxRef or Roact.createRef()
    a1.textBoxRef = textBoxRef
    a1.state = {textBoxWidth = 100, scrollingFrameHeight = 100, canvasPosition = 0, cursorPosition = 0}
end

function u66:calculateNeedsRescroll(a2, a3) -- Line: 60; upvalues: GetTextSize (val)
    self:setState(function(a1, a2_2) -- Line: 61; upvalues: a3 (val), a2 (val), GetTextSize (upval)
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

function u66.renderWithSelectionCursor(a1, a2)
    -- Line: 84
    -- upvalues: withStyle (val), GetTextSize (val), Roact (val), ImageSetLabel (val), Assets (val)
    -- upvalues: normalizeFontFace (val), CursorKind (val), ThemedTextLabel (val), FillCircle (val)
    return withStyle(function(a1_2)
        -- Line: 85
        -- upvalues: a1 (val), GetTextSize (upval), Roact (upval), ImageSetLabel (upval), Assets (upval)
        -- upvalues: normalizeFontFace (upval), a2 (val), CursorKind (upval), ThemedTextLabel (upval)
        -- upvalues: FillCircle (upval)
        local TextDefault = a1_2.Theme.TextDefault
        local Body = a1_2.Font.Body
        local v1 = Vector2.new(a1.state.textBoxWidth, 10000)
        local v2 = GetTextSize(
            a1.props.text,
            Body.RelativeSize * a1_2.Font.BaseSize,
            a1_2.Tokens.Typography.BodyLarge.Font,
            v1,
            {addTemporaryPadding = false}
        )
        local createElement = Roact.createElement
        local v3 = ImageSetLabel
        local v4 = {
            BackgroundTransparency = 1,
            Image = Assets.Images.RoundedRect.Image,
            ImageColor3 = a1_2.Theme.BackgroundMuted.Color,
            ImageTransparency = a1_2.Theme.BackgroundMuted.Transparency,
            Position = a1.props.Position,
            ScaleType = Assets.Images.RoundedRect.ScaleType,
            Size = a1.props.Size,
            SliceCenter = Assets.Images.RoundedRect.SliceCenter,
            LayoutOrder = a1.props.LayoutOrder,
        }
        local v5 = {}
        local createElement_2 = Roact.createElement
        local v6 = {
            Size = UDim2.new(1, -24, 1, -14),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 7),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            CanvasSize = UDim2.new(1, -24, 0, v2.Y),
            ScrollBarThickness = 8,
            VerticalScrollBarInset = Enum.ScrollBarInset.Always,
            CanvasPosition = Vector2.new(0, a1.state.canvasPosition),
            Selectable = false,
        }

        v6[Roact.Change.CanvasPosition] = function(a1_2) -- Line: 114; upvalues: a1 (upval)
            a1:setState({canvasPosition = a1_2.CanvasPosition.Y})
        end

        v6[Roact.Change.AbsoluteSize] = function(a1_3) -- Line: 120; upvalues: a1 (upval), a1_2 (val), Body (val)
            a1:setState(
                {scrollingFrameHeight = a1_3.AbsoluteSize.Y},
                function() -- Line: 121; upvalues: a1 (upval), a1_2 (upval), Body (upval)
                    a1:calculateNeedsRescroll(a1_2, Body)
                end
            )
        end

        local v7 = {}
        local createElement_3 = Roact.createElement
        local v8 = {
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
            MultiLine = true,
            SelectionImageObject = a2(CursorKind.InputFields),
        }
        v8[Roact.Ref] = a1.textBoxRef

        v8[Roact.Change.Text] = function(a1_3) -- Line: 146; upvalues: a1 (upval), a1_2 (val), Body (val)
            local success, err = pcall(function() -- Line: 147; upvalues: a1_3 (val)
                return utf8.len(utf8.nfcnormalize(a1_3.Text))
            end)

            if success and not (a1.props.maxTextLength < err) then
                a1.props.textChanged(a1_3.Text)

                a1:setState(
                    {cursorPosition = a1_3.CursorPosition},
                    function() -- Line: 156; upvalues: a1 (upval), a1_2 (upval), Body (upval)
                        a1:calculateNeedsRescroll(a1_2, Body)
                    end
                )

                return
            end

            a1_3.Text = a1.props.text
        end

        v8[Roact.Change.AbsoluteSize] = function(a1_3) -- Line: 161; upvalues: a1 (upval), a1_2 (val), Body (val)
            a1:setState(
                {textBoxWidth = a1_3.AbsoluteSize.X},
                function() -- Line: 162; upvalues: a1 (upval), a1_2 (upval), Body (upval)
                    a1:calculateNeedsRescroll(a1_2, Body)
                end
            )
        end

        v8[Roact.Change.CursorPosition] = function(a1_3) -- Line: 167; upvalues: a1 (upval), a1_2 (val), Body (val)
            a1:setState(
                {cursorPosition = a1_3.CursorPosition},
                function() -- Line: 168; upvalues: a1 (upval), a1_2 (upval), Body (upval)
                    a1:calculateNeedsRescroll(a1_2, Body)
                end
            )
        end

        local v9 = {}
        local createElement_4 = Roact.createElement
        local v10 = {
            themeKey = "TextDefault",
            fontKey = "Body",
            TextTransparency = 0.5,
            TextWrapped = true,
            Text = a1.props.PlaceholderText,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            Visible = a1.props.text == "",
        }
        v9.PlaceholderText = createElement_4(ThemedTextLabel, v10)
        v7.TextBox = createElement_3("TextBox", v8, v9)
        v5.ScrollingFrame = createElement_2("ScrollingFrame", v6, v7)
        v5.TextAmmountIndicator = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                ZIndex = 1,
                Position = UDim2.new(1, -10, 1, -16),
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
        )

        return createElement(v3, v4, v5)
    end)
end

function u66.render(a1) -- Line: 211; upvalues: withSelectionCursorProvider (val)
    return withSelectionCursorProvider(function(a1_2) -- Line: 212; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

function u66.didUpdate(a1, a2, a3) -- Line: 217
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

return Roact.forwardRef(function(a1, a2) -- Line: 230; upvalues: Roact (val), u66 (val), Cryo (val)
    return Roact.createElement(
        u66,
        Cryo.Dictionary.join(
            a1,
            {textBoxRef = a2}
        )
    )
end)