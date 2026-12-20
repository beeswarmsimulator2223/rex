-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.AssetDescriptionTextBox
-- Decompile time: 13.17 ms

local CorePackages = game:GetService("CorePackages")
local PublishAssetPrompt = script:FindFirstAncestor("PublishAssetPrompt")
local FFlagUseSignalsForPublishAssetPrompt = require(PublishAssetPrompt.Flags.FFlagUseSignalsForPublishAssetPrompt)
local connectIECPromptWrapper = require(PublishAssetPrompt.connectIECPromptWrapper)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Focusable = RoactGamepad.Focusable
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local GetTextSize = require(CorePackages.Workspace.Packages.Style).GetTextSize
local withStyle = UIBlox.Style.withStyle
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local FFlagPublishAssetPromptHandleInvalidUtf8 = require(script.Parent.Parent.Flags.FFlagPublishAssetPromptHandleInvalidUtf8)
local u76 = Images["component_assets/circle_17_stroke_1"]
local u82 = Rect.new(8, 8, 8, 8)
local v1 = Roact.PureComponent:extend("AssetDescriptionTextBox")
v1.validateProps = t.strictInterface({
    Size = t.optional(t.UDim2),
    Position = t.optional(t.UDim2),
    onAssetDescriptionUpdated = t.callback,
    descriptionTextBoxRef = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    assetType = t.optional(t.enum(Enum.AssetType)),
    defaultDescription = t.optional(t.string),
})

local function getStringLength(a1) -- Line: 56; types: a1: string
    local v1 = utf8.len(utf8.nfcnormalize(a1))

    if v1 == nil then
        return 0
    end

    return v1
end

local function isDescriptionTooLong(a1, a2) -- Line: 65; types: a1: string, a2: number
    local v1 = utf8.len(utf8.nfcnormalize(a1))
    return a2 < (if v1 ~= nil then v1 else 0)
end

function v1.init(a1) -- Line: 69; upvalues: FFlagPublishAssetPromptHandleInvalidUtf8 (val)
    a1:setState({
        descriptionLength = 0,
        scrollingFrameHeight = 100,
        canvasHeight = 100,
        canvasPosition = 0,
        cursorPosition = 0,
        textBoxWidth = 100,
        lastValidDescription = FFlagPublishAssetPromptHandleInvalidUtf8 and a1.props.defaultDescription or "",
        assetDescription = a1.props.defaultDescription or "",
    })

    a1.wasInitiallyFocused = false

    function a1.tryFocusTextBox() -- Line: 87; upvalues: a1 (val)
        if a1.wasInitiallyFocused then
            return
        end

        local v1 = a1.props.descriptionTextBoxRef:getValue()

        if v1 and v1:IsDescendantOf(game) then
            v1:CaptureFocus()

            a1.wasInitiallyFocused = true
        end
    end
end

function v1:calculateNeedsRescroll(a2, a3) -- Line: 101; upvalues: GetTextSize (val); types: self: table, a3: table
    if self.state.cursorPosition == -1 then
        return
    end

    local v1 = (self.state.assetDescription or ""):sub(1, self.state.cursorPosition - 1)
    local v2 = a3.RelativeSize * a2.Font.BaseSize
    local v3 = GetTextSize(
        v1,
        v2,
        a2.Tokens.Typography.BodySmall.Font,
        Vector2.new(self.state.textBoxWidth, 10000),
        {addTemporaryPadding = false}
    )
    local Y = v3.Y

    if self.state.scrollingFrameHeight + self.state.canvasPosition < Y then
        self:setState({canvasPosition = v3.Y - self.state.scrollingFrameHeight})
        return
    end

    if v3.Y - v2 < self.state.canvasPosition then
        self:setState({canvasPosition = v3.Y - v2})
    end
end

function v1:onTextChanged(a2, a3, a4)
    -- Line: 140
    -- upvalues: FFlagPublishAssetPromptHandleInvalidUtf8 (val), GetTextSize (val)
    -- types: self: table, a4: table
    local Text = a2.Text
    local v1 = FFlagPublishAssetPromptHandleInvalidUtf8 and utf8.len(Text) == nil
    local lastValidDescription = self.state.lastValidDescription

    if v1 then
        a2.Text = lastValidDescription
    else
        local v2 = utf8.len(utf8.nfcnormalize(Text))

        if not (1000 < (if v2 ~= nil then v2 else 0)) then
            lastValidDescription = a2.Text
        else
            a2.Text = lastValidDescription
        end
    end

    local v3 = utf8.len(utf8.nfcnormalize(Text))
    self:setState({
        lastValidDescription = lastValidDescription,
        assetDescription = Text,
        descriptionLength = if v3 ~= nil then v3 else 0,
        canvasHeight = math.max(
            100,
            (GetTextSize(
                Text,
                a4.RelativeSize * a3.Font.BaseSize,
                a3.Tokens.Typography.BodySmall.Font,
                Vector2.new(self.state.textBoxWidth, 10000),
                {addTemporaryPadding = false}
            )).Y
        ),
    })

    self.props.onAssetDescriptionUpdated(Text)
end

function v1:renderWithProviders(a2, a3)
    -- Line: 181
    -- upvalues: Roact (val), ImageSetLabel (val), u76 (val), u82 (val), Focusable (val), normalizeFontFace (val)
    -- upvalues: RobloxTranslator (val), CursorKind (val)
    local Font = a2.Font
    local CaptionBody = Font.CaptionBody
    local Theme = a2.Theme
    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Size = self.props.Size,
        Position = self.props.Position,
    }
    local v2 = {}
    local createElement_2 = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Image = u76,
        ImageColor3 = Theme.UIDefault.Color,
        ImageTransparency = Theme.UIDefault.Transparency,
        ScaleType = Enum.ScaleType.Slice,
        Size = UDim2.new(1, 0, 1, -15),
        SliceCenter = u82,
    }
    local v4 = {}
    local createElement_3 = Roact.createElement
    local v5 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        CanvasPosition = Vector2.new(0, self.state.canvasPosition),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 12,
        BorderSizePixel = 0,
    }

    v5[Roact.Change.CanvasPosition] = function(a1) -- Line: 210; upvalues: self (val); types: a1: userdata
        self:setState({canvasPosition = a1.CanvasPosition.Y})
    end

    v5[Roact.Change.AbsoluteSize] = function(a1)
        -- Line: 216
        -- upvalues: self (val), a2 (val), CaptionBody (val)
        -- types: a1: userdata
        self:setState({scrollingFrameHeight = a1.AbsoluteSize.Y})
        self:calculateNeedsRescroll(a2, CaptionBody)
    end

    local v6 = {}
    local createElement_4 = Roact.createElement
    local TextBox = Focusable.TextBox
    local v7 = {
        Text = self.state.assetDescription,
        BackgroundTransparency = 1,
        ClearTextOnFocus = false,
        FontFace = normalizeFontFace(a2.Tokens.Typography.TitleLarge.Font),
        TextSize = Font.BaseSize * CaptionBody.RelativeSize,
        PlaceholderColor3 = Theme.PlaceHolder.Color,
        PlaceholderText = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.AssetDescriptionPlaceholder"),
        Position = UDim2.fromOffset(6, 0),
        Size = UDim2.new(1, -24, 0, self.state.canvasHeight),
        MultiLine = true,
        TextColor3 = Theme.TextDefault.Color,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        OverlayNativeInput = true,
        NextSelectionUp = self.props.NextSelectionUp,
    }
    v7[Roact.Change.TextFits] = self.onTextFitsChanged
    v7.SelectionImageObject = a3(CursorKind.InputFields)
    v7[Roact.Ref] = self.props.descriptionTextBoxRef
    v7[Roact.Event.AncestryChanged] = self.tryFocusTextBox

    v7[Roact.Change.Text] = function(a1) -- Line: 249; upvalues: self (val), a2 (val), CaptionBody (val)
        self:onTextChanged(a1, a2, CaptionBody)
    end

    v7[Roact.Change.AbsoluteSize] = function(a1) -- Line: 253; upvalues: self (val), a2 (val), CaptionBody (val)
        self:setState({textBoxWidth = a1.AbsoluteSize.X})
        self:calculateNeedsRescroll(a2, CaptionBody)
    end

    v7[Roact.Change.CursorPosition] = function(a1) -- Line: 260; upvalues: self (val), a2 (val), CaptionBody (val)
        self:setState({cursorPosition = a1.CursorPosition})
        self:calculateNeedsRescroll(a2, CaptionBody)
    end

    v6.Textbox = createElement_4(TextBox, v7)
    v4.ScrollingFrame = createElement_3("ScrollingFrame", v5, v6)
    v2.TextboxContainer = createElement_2(ImageSetLabel, v3, v4)
    v2.LengthDisplay = if not (0.9 < self.state.descriptionLength / 1000) then
        nil
    else
        Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 15),
                AnchorPoint = Vector2.new(1, 1),
                Position = UDim2.fromScale(1, 1),
                Text = self.state.descriptionLength .. "/" .. 1000,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextColor3 = Theme.TextDefault.Color,
            }
        )

    return createElement("Frame", v1, v2)
end

function v1.render(a1) -- Line: 285; upvalues: withStyle (val), withSelectionCursorProvider (val)
    return withStyle(function(a1_2) -- Line: 286; upvalues: withSelectionCursorProvider (upval), a1 (val)
        return withSelectionCursorProvider(function(a1_3) -- Line: 287; upvalues: a1 (upval), a1_2 (val)
            return a1:renderWithProviders(a1_2, a1_3)
        end)
    end)
end

function v1.didMount(a1) -- Line: 293
    a1.tryFocusTextBox()
end

if FFlagUseSignalsForPublishAssetPrompt then
    return (connectIECPromptWrapper(function(a1, a2) -- Line: 303
        return {assetType = a1.getAssetType(a2)}
    end)(v1))
end

return (RoactRodux.connect(function(a1) -- Line: 297
    return {assetType = a1.promptRequest.promptInfo.assetType}
end)(v1))