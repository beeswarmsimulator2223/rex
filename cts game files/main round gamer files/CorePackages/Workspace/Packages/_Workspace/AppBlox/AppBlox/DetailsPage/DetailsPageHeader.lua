-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPage.DetailsPageHeader
-- Decompile time: 19.12 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local withStyle = UIBlox.Core.Style.withStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local LoadableImage = UIBlox.App.Loading.LoadableImage
local ActionBar = UIBlox.App.Button.ActionBar
local DeviceType = require(Parent.RobloxAppEnums).DeviceType
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local DetailsPageTitleContent = require(script.Parent.DetailsPageTitleContent)
local FFlagLuaAppFixDetailsPageThumbnailRenderInPhone = require(Parent.SharedFlags).FFlagLuaAppFixDetailsPageThumbnailRenderInPhone
local u53 = game:DefineFastFlag("LuaAppBottomAlignDetailsHeaderInfoFrame", false)
local FFlagUIBloxEnableActionBarButtonOverride = require(Parent.SharedFlags).UIBlox.FFlagUIBloxEnableActionBarButtonOverride
local FFlagUIBloxAddTestIdToActionBar = require(Parent.SharedFlags).UIBlox.FFlagUIBloxAddTestIdToActionBar
local v1 = Roact.PureComponent:extend("DetailsPageHeader")
v1.defaultProps = {
    thumbnailHeight = 200,
    actionBarHeight = 48,
    actionBarWidth = 380,
    thumbnailAspectRatio = Vector2.new(1, 1),
}
v1.validateProps = t.strictInterface({
    thumbnailImageUrl = t.optional(t.string),
    thumbnailAspectRatio = t.optional(t.Vector2),
    thumbnailHeight = t.optional(t.number),
    titleText = t.optional(t.string),
    subTitleText = t.optional(t.string),
    actionBarLabelText = t.optional(t.string),
    renderInfoContent = t.optional(t.callback),
    renderCustomHeader = t.optional(t.callback),
    headerBarBackgroundHeight = t.optional(t.number),
    sideMargin = t.optional(t.number),
    itemPadding = t.optional(t.number),
    bottomMargin = t.optional(t.number),
    gradientHeight = t.optional(t.number),
    thumbnailShadowHeight = t.optional(t.number),
    actionBarHeight = t.optional(t.number),
    actionBarWidth = t.optional(t.number),
    maxContentWidth = t.optional(t.number),
    actionBarProps = t.optional(t.table),
    renderActionBarLabelImpressionsDetector = t.optional(t.callback),
    scrollViewPositionChangedSignal = t.optional(t.table),
    deviceType = t.optional(t.string),
})

function v1.init(a1) -- Line: 81; upvalues: Roact (val)
    a1.actionBarLabelRef = Roact.createRef()
end

function v1:renderThumbnail(a2, a3, a4, a5)
    -- Line: 85
    -- upvalues: Roact (val), LoadableImage (val), ImageSetLabel (val), Images (val)
    return Roact.createElement(
        "Frame",
        {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(a4, a5),
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
        },
        {
            ThumbnailTile = Roact.createElement(
                LoadableImage,
                {
                    cornerRadius = UDim.new(0, 8),
                    Size = UDim2.fromScale(1, 1),
                    Image = self.props.thumbnailImageUrl,
                }
            ),
            DropShadow = if not (a3 > 0) then
                nil
            else
                Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 28),
                        Position = UDim2.fromScale(0, 1),
                        Image = Images["component_assets/dropshadow_thumbnail_28"],
                        ImageColor3 = a2.Theme.DropShadow.Color,
                        ImageTransparency = a2.Theme.DropShadow.Transparency,
                        ScaleType = Enum.ScaleType.Slice,
                        SliceCenter = Rect.new(32, 0, 33, 1),
                    }
                ),
        }
    )
end

function v1:renderDesktopMode(a2)
    -- Line: 113
    -- upvalues: Roact (val), u53 (val), DetailsPageTitleContent (val), ActionBar (val)
    -- upvalues: FFlagUIBloxEnableActionBarButtonOverride (val), FFlagUIBloxAddTestIdToActionBar (val)
    -- upvalues: normalizeFontFace (val)
    local v1, v2
    local thumbnailHeight = self.props.thumbnailHeight
    local v3 = thumbnailHeight
        * (self.props.thumbnailAspectRatio.X / self.props.thumbnailAspectRatio.Y)
    local v4 = self.props.sideMargin or 48
    local v5 = self.props.itemPadding or 24
    local thumbnailShadowHeight = 28

    if self.props.thumbnailShadowHeight ~= nil then
        thumbnailShadowHeight = self.props.thumbnailShadowHeight
    end

    local createElement = Roact.createElement
    local v6 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(1, -(v3 + v4 * 2), 1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }

    if not self.props.renderCustomHeader then
        local v7
        v1 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    VerticalAlignment = if not u53 then
                        Enum.VerticalAlignment.Top
                    else
                        Enum.VerticalAlignment.Bottom,
                    Padding = UDim.new(0, 16),
                }
            ),
        }
        v1.TitleInfo = Roact.createElement(
            DetailsPageTitleContent,
            {
                layoutOrder = 1,
                titleText = self.props.titleText,
                subTitleText = self.props.subTitleText,
                renderInfoContent = self.props.renderInfoContent,
                verticalAlignment = Enum.VerticalAlignment.Top,
            }
        )
        local createElement_4 = Roact.createElement
        local v8 = {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromOffset(self.props.actionBarWidth, self.props.actionBarHeight),
        }
        local v9 = {}

        if not self.props.actionBarProps then
            v7 = nil
        else
            local createElement_5 = Roact.createElement
            v7 = createElement_5(
                ActionBar,
                {
                    enableButtonAtStart = true,
                    button = self.props.actionBarProps.button,
                    buttonOverride = if not FFlagUIBloxEnableActionBarButtonOverride then
                        nil
                    else
                        self.props.actionBarProps.buttonOverride,
                    icons = self.props.actionBarProps.icons,
                    iconSize = self.props.actionBarProps.iconSize,
                    buttonHeight = self.props.actionBarProps.buttonHeight,
                    buttonPadding = self.props.actionBarProps.buttonPadding,
                    textButtons = self.props.actionBarProps.textButtons,
                    marginOverride = {left = 0, right = 0, top = 0, bottom = 0},
                    horizontalAlignment = Enum.HorizontalAlignment.Left,
                    testId = if not FFlagUIBloxAddTestIdToActionBar then nil else "--experience-details",
                }
            )
                or nil
        end

        v9.ActionBar = v7
        v1.ActonBarFrame = createElement_4("Frame", v8, v9)

        if not self.props.actionBarLabelText then
            v2 = nil
        else
            local createElement_6 = Roact.createElement
            v8 = {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = self.props.actionBarLabelText,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextWrapped = true,
                BackgroundTransparency = 1,
                FontFace = normalizeFontFace(a2.Tokens.Typography.BodyLarge.Font),
                TextSize = a2.Tokens.FontSize.FontSize_350,
                TextColor3 = a2.Tokens.Color.Content.Emphasis.Color3,
                TextTransparency = a2.Tokens.Color.Content.Emphasis.Transparency,
                LayoutOrder = 3,
            }
            v8[Roact.Ref] = self.actionBarLabelRef
            v2 = createElement_6("TextLabel", v8)
        end

        v1.ActionBarLabel = v2
        v1.ActionBarLabelImpressionsDetector = if not self.props.actionBarLabelText then
            nil
        else
            if not self.props.renderActionBarLabelImpressionsDetector then
                nil
            else
                self.props.renderActionBarLabelImpressionsDetector(self.actionBarLabelRef, self.props.scrollViewPositionChangedSignal)
    else
        v1 = self.props.renderCustomHeader()
    end

    local v10 = createElement("Frame", v6, v1)
    local v11 = {
        Padding = Roact.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, v4),
                PaddingRight = UDim.new(0, v4),
                PaddingBottom = UDim.new(0, 16),
            }
        ),
    }
    local createElement_8 = Roact.createElement
    v2 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.fromScale(0.5, 1),
        AnchorPoint = Vector2.new(0.5, 1),
    }
    local v12 = if not self.props.renderCustomHeader then
        {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Bottom,
                    Padding = UDim.new(0, v5),
                }
            ),
            ThumbnailTileFrame = self:renderThumbnail(a2, thumbnailShadowHeight, v3, thumbnailHeight),
            InfoFrame = v10,
        }
    else
        {CustomHeader = self.props.renderCustomHeader()}
    v12.UISizeConstraint = if not self.props.maxContentWidth then
        nil
    else
        Roact.createElement(
            "UISizeConstraint",
            {MaxSize = Vector2.new(self.props.maxContentWidth, (1 / 0))}
        )
    v11.ContentFrame = createElement_8("Frame", v2, v12)

    return v11
end

function v1:renderisPhone(a2)
    -- Line: 250
    -- upvalues: Roact (val), FFlagLuaAppFixDetailsPageThumbnailRenderInPhone (val)
    local thumbnailHeight = self.props.thumbnailHeight
    local v1 = thumbnailHeight
        * (self.props.thumbnailAspectRatio.X / self.props.thumbnailAspectRatio.Y)
    local v2 = self.props.sideMargin or 24

    if self.props.renderCustomHeader then
        return {
            Padding = Roact.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, v2),
                    PaddingRight = UDim.new(0, v2),
                    PaddingBottom = UDim.new(0, 16),
                }
            ),
            ContentFrame = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.fromScale(0, 1),
                },
                {Content = self.props.renderCustomHeader()}
            ),
        }
    end

    local v3 = {
        Padding = Roact.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, v2),
                PaddingRight = UDim.new(0, v2),
                PaddingBottom = UDim.new(0, 16),
            }
        ),
    }
    local v4 = if not FFlagLuaAppFixDetailsPageThumbnailRenderInPhone then
        self:renderThumbnail(a2, v1, thumbnailHeight)
    else
        self:renderThumbnail(a2, 0, v1, thumbnailHeight)
    v3.ThumbnailTileFrame = v4

    return v3
end

function v1.render(a1) -- Line: 288; upvalues: DeviceType (val), withStyle (val), Roact (val)
    local u6 = a1.props.deviceType == DeviceType.Phone
    local thumbnailHeight = a1.props.thumbnailHeight
    local u12 = a1.props.headerBarBackgroundHeight or 80
    local gradientHeight = a1.props.gradientHeight

    if not gradientHeight then
        gradientHeight = thumbnailHeight + 16 - u12 + 44
    end

    local bottomMargin = a1.props.bottomMargin

    return withStyle(function(a1_2)
        -- Line: 298
        -- upvalues: Roact (upval), gradientHeight (val), u12 (val), u6 (val), a1 (val), thumbnailHeight (val)
        -- upvalues: bottomMargin (val)
        local Theme = a1_2.Theme
        local createElement = Roact.createElement
        local v1 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
        local v2 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    VerticalAlignment = Enum.VerticalAlignment.Bottom,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                }
            ),
        }
        v2.GradientBar = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, gradientHeight),
                BackgroundColor3 = Theme.BackgroundDefault.Color,
                AnchorPoint = Vector2.new(0, 1),
            },
            {
                Gradient = Roact.createElement(
                    "UIGradient",
                    {
                        Rotation = 270,
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0),
                            NumberSequenceKeypoint.new(0.5, 0.25),
                            (NumberSequenceKeypoint.new(1, 1)),
                        }),
                    }
                ),
            }
        )
        v2.BackgroundBar = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, u12),
                Position = UDim2.fromScale(0, 1),
                AnchorPoint = Vector2.new(0, 1),
                BackgroundColor3 = Theme.BackgroundDefault.Color,
                BackgroundTransparency = Theme.BackgroundDefault.Transparency,
            },
            u6 and a1:renderisPhone(a1_2, thumbnailHeight) or a1:renderDesktopMode(a1_2, thumbnailHeight)
        )
        v2.Padding = if not bottomMargin then
            nil
        else
            Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 3,
                    Size = UDim2.new(1, 0, 0, bottomMargin),
                }
            )

        return createElement("Frame", v1, v2)
    end)
end

return v1