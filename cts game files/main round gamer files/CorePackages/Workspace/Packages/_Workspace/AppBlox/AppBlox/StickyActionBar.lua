-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.StickyActionBar
-- Decompile time: 16.12 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local UIBlox = require(Parent.UIBlox)
local t = require(Parent.t)
local Roact = require(Parent.Roact)
local GetTextSize = require(Parent.Style).GetTextSize
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local validateImage = UIBlox.Core.ImageSet.Validator.validateImage
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local getIconSize = UIBlox.App.ImageSet.getIconSize
local withStyle = UIBlox.Core.Style.withStyle
local ActionBar = UIBlox.App.Button.ActionBar
local FFlagUIBloxEnableActionBarButtonOverride = (require(Parent.SharedFlags)).UIBlox.FFlagUIBloxEnableActionBarButtonOverride
local u53 = game:DefineFastFlag("LuaAppFixUnifiedPlayButtonStickyActionBar", false)
    and FFlagUIBloxEnableActionBarButtonOverride
local u56 = getIconSize(IconSize.Large)
local v1 = Roact.PureComponent:extend("StickyActionBar")
v1.validateProps = t.strictInterface({
    actionBarProps = t.optional(t.table),
    actionBarWidth = t.optional(t.number),
    infoProps = t.optional(
        t.strictInterface({
            title = t.string,
            icon = t.optional(validateImage),
            enableInfoAtStart = t.optional(t.boolean),
            infoSectionWidth = t.optional(t.integer),
        })
    ),
    width = t.optional(t.integer),
    layoutOrder = t.optional(t.integer),
})
v1.defaultProps = {actionBarWidth = 380, layoutOrder = 1}

function v1.init(a1) -- Line: 77; upvalues: GetTextSize (val)
    a1.state = {}

    function a1.onContainerSizeChange(a1_2) -- Line: 81; upvalues: a1 (val)
        a1:setState(function(a1, a2) -- Line: 82; upvalues: a1_2 (val)
            return {containerWidth = a1_2.AbsoluteSize.X}
        end)
    end

    local function v1() -- Line: 89; upvalues: a1 (val)
        return UDim2.fromOffset(a1.props.actionBarWidth, 48)
    end

    local function v2(a1_2, a2, a3) -- Line: 93; upvalues: a1 (val); types: a1_2: number
        if a3 and a3.infoSectionWidth then
            return a3.infoSectionWidth
        end

        local Offset = (UDim2.fromOffset(a1.props.actionBarWidth, 48)).X.Offset

        return a2 and a1_2 - 80 - Offset or a1_2 - 80
    end

    local function u5(a1_2, a2, a3, a4) -- Line: 104; upvalues: a1 (val); types: a1_2: number
        if not a4 and a3 then
            local v1 = if not (a1_2 < 1280) then 80 else 24
            local Offset = UDim2.fromOffset(a1.props.actionBarWidth, 48).X.Offset

            return {
                right = 24,
                left = (math.max(Offset + v1, (a1_2 - a2) / 2)) - Offset,
            }
        end

        return {left = 24, right = 24, horizontalAlignment = Enum.HorizontalAlignment.Left}
    end

    local function v3(a1, a2, a3) -- Line: 128; upvalues: GetTextSize (upval)
        local v1 = a2.RelativeSize * a3.Font.BaseSize
        local v2 = Vector2.new(10000, 10000)

        return GetTextSize(a1, v1, a2.Font, v2).X
    end

    function a1.getLayoutConfig(a1_2, a2, a3, a4, a5, a6, a7)
        -- Line: 135
        -- upvalues: a1 (val), GetTextSize (upval), u5 (val)
        local infoSectionWidth
        local v1 = if not a1.props.infoProps then
            false
        else
            not not a1.props.infoProps.enableInfoAtStart
        local v2 = a6.RelativeSize * a7.Font.BaseSize
        local v3 = Vector2.new(10000, 10000)
        local v4 = GetTextSize(a5, v2, a6.Font, v3).X + a4
        local v5 = {
            layoutOrder = v1 and {infoSection = 1, actionBarSection = 2} or {infoSection = 2, actionBarSection = 1},
            infoHorizontalAlignment = Enum.HorizontalAlignment.Left,
        }

        if not a3 or not a3.infoSectionWidth then
            local Offset = (UDim2.fromOffset(a1.props.actionBarWidth, 48)).X.Offset
            infoSectionWidth = a2 and a1_2 - 80 - Offset or a1_2 - 80
        else
            infoSectionWidth = a3.infoSectionWidth
        end

        v5.infoSectionWidth = infoSectionWidth
        v5.infoSectionPadding = u5(a1_2, v4 + (if not (a4 > 0) then 0 else 12), a2, v1)
        v5.actionBarSectionSize = UDim2.fromOffset(a1.props.actionBarWidth, 48)
        v5.actionBarSectionMarginOverride = {left = 0, right = 0, top = 0, bottom = 0}

        return v5
    end
end

function v1.render(a1)
    -- Line: 176
    -- upvalues: withStyle (val), u56 (val), Roact (val), ActionBar (val), u53 (val), ImageSetLabel (val)
    -- upvalues: StyledTextLabel (val)
    local u4 = a1.props.actionBarProps ~= nil
    local u9 = a1.props.infoProps ~= nil
    local width = a1.props.width

    if not width then
        width = a1.state.containerWidth
    end

    assert(u4 or u9, "Either actionbar or info should be present!")

    return withStyle(function(a1_2)
        -- Line: 181
        -- upvalues: u9 (val), a1 (val), u56 (upval), width (val), u4 (val), Roact (upval), ActionBar (upval)
        -- upvalues: u53 (upval), ImageSetLabel (upval), StyledTextLabel (upval)
        local v1, v2, v3
        local v4 = u9 and a1.props.infoProps.icon and u56 or 0
        local title = u9 and a1.props.infoProps.title or ""
        local Header2 = a1_2.Font.Header2
        local v5 = a1.getLayoutConfig(width or 0, u4, a1.props.infoProps, v4, title, Header2, a1_2)
        local v6 = {layoutOrder = a1.props.layoutOrder}
        local v7 = a1.props.width and UDim2.new(0, a1.props.width, 1, 0)
            or UDim2.fromScale(1, 1)
        v6.size = v7
        v6.onContainerSizeChange = a1.onContainerSizeChange
        v6.horizontalAlignment = Enum.HorizontalAlignment.Left
        v6.padding = {left = 56, right = 24}
        v7 = {}

        if not u4 then
            v3 = nil
        else
            v1 = {
                layoutOrder = v5.layoutOrder.actionBarSection,
                size = v5.actionBarSectionSize,
                horizontalAlignment = Enum.HorizontalAlignment.Left,
            }
            v2 = {}
            local createElement = Roact.createElement
            local v8 = {
                enableButtonAtStart = true,
                button = a1.props.actionBarProps.button,
                buttonOverride = if not u53 then nil else a1.props.actionBarProps.buttonOverride,
                icons = a1.props.actionBarProps.icons,
                marginOverride = v5.actionBarSectionMarginOverride,
            }
            v2.ActionBar = createElement(ActionBar, v8)
            v3 = a1:renderHorizontalLayout(v1, v2) or nil
        end

        v7.ActionBarSection = v3
        v3 = u9

        if v3 then
            v3 = false

            if width ~= nil then
                v1 = {
                    internalSpacing = 12,
                    layoutOrder = v5.layoutOrder.infoSection,
                    width = v5.infoSectionWidth,
                    horizontalAlignment = v5.infoHorizontalAlignment,
                    padding = v5.infoSectionPadding,
                }
                v2 = {}
                local v9 = a1.props.infoProps.icon
                    and Roact.createElement(
                        ImageSetLabel,
                        {
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(0, v4, 0, v4),
                            Position = UDim2.new(0, 0, 0, 0),
                            Image = a1.props.infoProps.icon,
                            ScaleType = Enum.ScaleType.Crop,
                        },
                        {
                            RoundCorner = Roact.createElement(
                                "UICorner",
                                {CornerRadius = UDim.new(0, 8)}
                            ),
                        }
                    )
                    or nil
                v2.Icon = v9
                v2.Title = Roact.createElement(
                    StyledTextLabel,
                    {
                        layoutOrder = 2,
                        fluidSizing = false,
                        textWrapped = true,
                        size = UDim2.new(0, 0, 0, 48),
                        automaticSize = Enum.AutomaticSize.X,
                        text = title,
                        textXAlignment = Enum.TextXAlignment.Left,
                        colorStyle = a1_2.Theme.TextEmphasis,
                        fontStyle = Header2,
                        textTruncate = Enum.TextTruncate.AtEnd,
                    }
                )
                v3 = a1:renderHorizontalLayout(v1, v2)
            end
        end

        v7.InfoSection = v3

        return a1:renderHorizontalLayout(v6, v7)
    end)
end

function v1.renderHorizontalLayout(a1, a2, a3) -- Line: 255; upvalues: Roact (val)
    local createElement = Roact.createElement
    local v1 = {}
    local size = a2.size and a2.size or UDim2.new(0, a2.width, 0, 0)
    v1.Size = size
    v1.AutomaticSize = Enum.AutomaticSize.Y
    v1.BackgroundTransparency = 1
    v1.LayoutOrder = a2.layoutOrder
    v1[Roact.Change.AbsoluteSize] = a2.onContainerSizeChange

    return createElement(
        "Frame",
        v1,
        {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = a2.horizontalAlignment,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, a2.internalSpacing or 0),
                }
            ),
            Padding = if not a2.padding then
                nil
            else
                Roact.createElement(
                    "UIPadding",
                    {
                        PaddingLeft = UDim.new(0, a2.padding.left or 0),
                        PaddingRight = UDim.new(0, a2.padding.right or 0),
                        PaddingTop = UDim.new(0, a2.padding.top or 0),
                        PaddingBottom = UDim.new(0, a2.padding.bottom or 0),
                    }
                ),
            Elements = Roact.createFragment(a3),
        }
    )
end

return v1