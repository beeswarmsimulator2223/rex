-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Navigation.SystemBar
-- Decompile time: 17.67 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local Cryo = require(Parent_2.Cryo)
local StatusIndicator = (require(Parent_2.Foundation)).StatusIndicator
local withStyle = require(Parent.Core.Style.withStyle)
local ControlState = require(Parent.Core.Control.Enum.ControlState)
local ImageSetComponent = require(Parent.Core.ImageSet.ImageSetComponent)
local validateImageSetData = require(Parent.Core.ImageSet.Validator.validateImageSetData)
local BadgeVariant = require(Parent.App.Indicator.Enum.BadgeVariant)
local BadgeStates = require(Parent.App.Indicator.Enum.BadgeStates)
local IconSize = require(Parent.App.ImageSet.Enum.IconSize)
local getIconSize = require(Parent.App.ImageSet.getIconSize)
local InteractableList = require(Parent.Core.Control.InteractableList)
local withAnimation = require(Parent.Core.Animation.withAnimation)
local migrateBadgeVariant = require(Parent.Utility.migrateBadgeVariant)
local Placement = require(script.Parent.Enum.Placement)
local u83 = {frequency = 3}
local u86 = getIconSize(IconSize.Medium)
local u87 = u86 + 8
local u89 = (u87 - u86) / 2
local u91 = (u87 - u86) / 2
local u92 = u89 + 4
local u93 = u91 - 4
local u97 = 12 + (64 - u87) / 2
local u100 = 4 + (64 - u87)
local v1 = Roact.PureComponent:extend("SystemBar")
local strictInterface = t.strictInterface
local v2 = {
    itemList = t.array(
        t.strictInterface({
            iconOn = t.optional(validateImageSetData),
            iconOff = t.optional(validateImageSetData),
            iconImageComponent = t.optional(t.union(t.table, t.callback)),
            iconComponent = t.optional(t.union(t.table, t.callback)),
            onActivated = t.callback,
            badgeValue = t.optional(t.union(t.integer, t.string, BadgeStates.isEnumValue)),
            itemSize = t.optional(t.UDim2),
            bottomAligned = t.optional(t.boolean),
        })
    ),
    selection = t.optional(t.integer),
    placement = t.optional(Placement.isEnumValue),
    hidden = t.optional(t.boolean),
    onSafeAreaChanged = t.optional(t.callback),
    size = t.optional(t.UDim2),
    position = t.optional(t.UDim2),
    layoutOrder = t.optional(t.integer),
    layoutPaddingOffset = t.optional(t.UDim),
    firstItemPaddingOffset = t.optional(t.UDim),
    lastItemPaddingOffset = t.optional(t.UDim),
}
v2[Roact.Children] = (t.optional(t.any))
v2.roundCorners = t.optional(t.boolean)
v2.buttonStroke = t.optional(t.boolean)
v2.bgTransparency = t.optional(t.integer)
v2.sortOrder = t.optional(t.enum(Enum.SortOrder))
v2.clipsDescendants = t.optional(t.boolean)
v2.experimentalTabSizePortraitY = t.optional(t.number)
v1.validateProps = strictInterface(v2)
v1.defaultProps = {
    clipsDescendants = true,
    experimentalTabSizePortraitY = 48,
    placement = Placement.Auto,
    layoutPaddingOffset = UDim.new(0, 0),
    firstItemPaddingOffset = UDim.new(0, 0),
    lastItemPaddingOffset = UDim.new(0, 0),
}

function v1:isPortrait() -- Line: 145; upvalues: Placement (val)
    if self.props.placement == Placement.Left then
        return false
    end

    if self.props.placement == Placement.Bottom then
        return true
    end

    return self.state.portrait
end

function v1:renderItem(a2, a3, a4, a5)
    -- Line: 155
    -- upvalues: ControlState (val), Placement (val), Roact (val), BadgeStates (val), t (val), u89 (val), u91 (val)
    -- upvalues: u93 (val), u92 (val), withAnimation (val), withStyle (val), ImageSetComponent (val), u86 (val)
    -- upvalues: u86 (val), StatusIndicator (val), migrateBadgeVariant (val), BadgeVariant (val), u83 (val)
    local v1

    if a2.iconOn == nil then
        v1 = true

        if a2.iconImageComponent == nil then
            v1 = a2.iconComponent ~= nil
        end
    else
        v1 = true

        if a2.iconOff == nil then
            v1 = true

            if a2.iconImageComponent == nil then
                v1 = a2.iconComponent ~= nil
            end
        end
    end

    assert(v1, "items must define either iconOn and iconOff or iconImageComponent or iconComponent")

    local u23 = a3 == ControlState.Pressed
    v1 = u23 or a3 == ControlState.Hover

    if a2.iconComponent then
        local Bottom = if not self:isPortrait() then Placement.Left else Placement.Bottom
        return (Roact.createElement(
            a2.iconComponent,
            {
                placement = Bottom,
                hovered = v1,
                selected = a4,
                pressed = u23,
                badgeValue = a2.badgeValue,
            }
        )), {LayoutOrder = a5}
    end

    local u87 = if not a2.badgeValue then
        false
    else
        if a2.badgeValue ~= BadgeStates.isEmpty then
            if not t.string(a2.badgeValue) then 0 < a2.badgeValue else true
        else
            true
    local v2 = u89
    local v3 = u91

    if v1 then
        if not self:isPortrait() then
            v2 = u92
        else
            v3 = u93
        end
    end

    return (withAnimation(
        {positionX = v2, positionY = v3},
        function(a1)
            -- Line: 208
            -- upvalues: withStyle (upval), Roact (upval), a2 (val), ImageSetComponent (upval), u86 (upval), u86 (upval)
            -- upvalues: self (val), a4 (val), u23 (val), u87 (ref), StatusIndicator (upval), BadgeStates (upval)
            -- upvalues: migrateBadgeVariant (upval), BadgeVariant (upval)
            return withStyle(function(a1_2)
                -- Line: 209
                -- upvalues: Roact (upval), a2 (upval), ImageSetComponent (upval), a1 (val), u86 (upval), u86 (upval)
                -- upvalues: self (upval), a4 (upval), u23 (upval), u87 (upval), StatusIndicator (upval)
                -- upvalues: BadgeStates (upval), migrateBadgeVariant (upval), BadgeVariant (upval)
                local Theme = a1_2.Theme
                local createElement = Roact.createElement
                local iconImageComponent = a2.iconImageComponent or ImageSetComponent.Label
                local v1 = {
                    Position = UDim2.fromOffset(math.floor(a1.positionX + 0.5), (math.floor(a1.positionY + 0.5))),
                    Size = UDim2.fromOffset(u86, u86),
                }
                v1.BackgroundTransparency = if not self.props.buttonStroke then 1 else 0.99
                local iconOn = a4 and a2.iconOn or a2.iconOff
                v1.Image = iconOn
                v1.ImageColor3 = Theme.IconDefault.Color
                v1.ImageTransparency = if not u23 then 0 else 0.5
                local v2 = {}
                local v3 = u87

                if v3 then
                    local createElement_2 = Roact.createElement
                    local v4 = {}
                    local v5 = if a2.badgeValue ~= BadgeStates.isEmpty then
                        UDim2.fromOffset(18, -2)
                    else
                        UDim2.fromOffset(22, 2)
                    v4.position = v5
                    v4.value = tonumber(a2.badgeValue)
                    v4.variant = migrateBadgeVariant(BadgeVariant.Default)
                    v4.max = if not tonumber(a2.badgeValue) then nil else 99
                    v3 = createElement_2(StatusIndicator, v4)
                end

                v2.Badge = v3
                v3 = self.props.roundCorners
                    and Roact.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0.15, 0)}
                    )
                    or nil
                v2.UICorner = v3
                v3 = self.props.buttonStroke
                    and Roact.createElement(
                        "UIStroke",
                        {Transparency = 0, Thickness = 1, Color = Color3.new(0.4, 0.4, 0.4)}
                    )
                    or nil
                v2.UIStroke = v3

                return createElement(iconImageComponent, v1, v2)
            end)
        end,
        u83
    )), {LayoutOrder = a5}
end

function v1:renderPortrait(a2, a3)
    -- Line: 244
    -- upvalues: withAnimation (val), Roact (val), Cryo (val), u87 (val), u83 (val)
    return withAnimation(
        {
            offset = if not self.props.hidden then -self.props.experimentalTabSizePortraitY else 0,
        },
        function(a1) -- Line: 247; upvalues: Roact (upval), Cryo (upval), a2 (val), self (val), u87 (upval), a3 (val)
            return Roact.createElement(
                "Frame",
                Cryo.Dictionary.join(
                    a2,
                    {
                        ZIndex = 99,
                        Position = UDim2.new(0, 0, 1, (math.floor(a1.offset + 0.5))),
                        Size = UDim2.new(1, 0, 0, self.props.experimentalTabSizePortraitY),
                    }
                ),
                {
                    Layout = Roact.createElement(
                        "UIListLayout",
                        {HorizontalAlignment = Enum.HorizontalAlignment.Center}
                    ),
                    InnerFrame = Roact.createElement(
                        "Frame",
                        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                        Cryo.Dictionary.join(
                            {
                                Constraint = Roact.createElement(
                                    "UISizeConstraint",
                                    {
                                        MaxSize = Vector2.new(600, self.props.experimentalTabSizePortraitY),
                                    }
                                ),
                                Layout = Roact.createElement(
                                    "UIListLayout",
                                    {
                                        FillDirection = Enum.FillDirection.Horizontal,
                                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                        VerticalAlignment = Enum.VerticalAlignment.Center,
                                        Padding = self.props.layoutPaddingOffset
                                            + UDim.new(1 / #self.props.itemList, -u87),
                                        SortOrder = self.props.sortOrder,
                                    },
                                    {}
                                ),
                            },
                            a3
                        )
                    ),
                }
            )
        end,
        u83
    )
end

function v1:renderLandscape(a2, a3, a4)
    -- Line: 283
    -- upvalues: withAnimation (val), Roact (val), Cryo (val), u97 (val), u100 (val), u83 (val)
    return withAnimation(
        {offset = if not self.props.hidden then 0 else -64},
        function(a1)
            -- Line: 286
            -- upvalues: Roact (upval), Cryo (upval), a2 (val), a4 (val), self (val), u97 (upval), u100 (upval)
            -- upvalues: a3 (val)
            return Roact.createElement(
                "Frame",
                Cryo.Dictionary.join(
                    a2,
                    {
                        ZIndex = 99,
                        Position = UDim2.new(0, math.floor(a1.offset + 0.5), 0, 0),
                        Size = UDim2.new(0, 64, 1, 0),
                        BackgroundTransparency = if not a4 then nil else 1,
                    }
                ),
                Cryo.Dictionary.join(
                    {
                        Padding = Roact.createElement(
                            "UIPadding",
                            {
                                PaddingTop = if a4 then
                                    nil
                                else
                                    self.props.firstItemPaddingOffset + UDim.new(0, u97),
                                PaddingBottom = if not a4 then
                                    nil
                                else
                                    self.props.lastItemPaddingOffset + UDim.new(0, u100),
                            }
                        ),
                        Layout = Roact.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Vertical,
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                VerticalAlignment = if not a4 then nil else Enum.VerticalAlignment.Bottom,
                                Padding = self.props.layoutPaddingOffset + UDim.new(0, u100),
                                SortOrder = self.props.sortOrder,
                            }
                        ),
                    },
                    a3
                )
            )
        end,
        u83
    )
end

function v1:renderBackground(a2, a3) -- Line: 316; upvalues: Cryo (val), Roact (val)
    if self:isPortrait() then
        return self:renderPortrait(a2, a3)
    end

    local v1 = Cryo.List.filter(
        a3,
        function(a1, a2) -- Line: 320; upvalues: self (val)
            return not self.props.itemList[a2].bottomAligned
        end
    )
    local v2 = Cryo.List.filter(
        a3,
        function(a1, a2) -- Line: 323; upvalues: self (val)
            return self.props.itemList[a2].bottomAligned
        end
    )
    local v3 = self:renderLandscape(a2, v1)

    if #v2 > 0 then
        v3 = Roact.createFragment({NavBar = v3, BottomAlignedNavBar = self:renderLandscape(a2, v2, true)})
    end

    return v3
end

function v1:renderSafeArea() -- Line: 337; upvalues: Roact (val)
    local v1, v2

    if self.props.hidden then
        v1 = UDim2.new(0, 0, 0, 0)
        v2 = UDim2.new(1, 0, 1, 0)
    elseif not self:isPortrait() then
        v1 = UDim2.new(0, 64, 0, 0)
        v2 = UDim2.new(1, -64, 1, 0)
    else
        v1 = UDim2.new(0, 0, 0, 0)
        v2 = UDim2.new(1, 0, 1, -self.props.experimentalTabSizePortraitY)
    end

    local createElement = Roact.createElement
    local v3 = {Position = v1, Size = v2, BackgroundTransparency = 1}
    v3[Roact.Change.AbsoluteSize] = self.onSafeAreaEvent
    v3[Roact.Change.AbsolutePosition] = self.onSafeAreaEvent

    return createElement("Frame", v3, self.props[Roact.Children])
end

function v1.renderList(a1, a2, a3) -- Line: 358; upvalues: withStyle (val), Cryo (val), Roact (val)
    return withStyle(function(a1_2) -- Line: 359; upvalues: Cryo (upval), a2 (val), a3 (val), Roact (upval), a1 (val)
        local Theme = a1_2.Theme
        local v1 = Cryo.List.map(
            a2,
            function(a1, a2) -- Line: 361; upvalues: a3 (upval)
                return a3(a2)
            end
        )
        local createElement = Roact.createElement
        local v2 = {}
        local position = a1.props.position or UDim2.new(0, 0, 0, 0)
        v2.Position = position
        local size = a1.props.size or UDim2.new(1, 0, 1, 0)
        v2.Size = size
        v2.BackgroundColor3 = Color3.new(0, 0, 0)
        v2.ClipsDescendants = a1.props.clipsDescendants
        v2.LayoutOrder = a1.props.layoutOrder
        v2.BackgroundTransparency = a1.props.bgTransparency or 1

        v2[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 371; upvalues: a1 (upval)
            if a1.state.portrait and a1_2.AbsoluteSize.Y < a1_2.AbsoluteSize.X then
                a1:setState({portrait = false})
                return
            end

            if not a1.state.portrait
                and a1_2.AbsoluteSize.X < a1_2.AbsoluteSize.Y then
                a1:setState({portrait = true})
            end
        end

        local v3 = {
            NavBar = a1:renderBackground(
                {
                    BorderSizePixel = 0,
                    BackgroundColor3 = Theme.NavigationBar.Color,
                    BackgroundTransparency = if not a1.props.roundCorners then Theme.NavigationBar.Transparency else 1,
                },
                v1
            ),
            SafeArea = a1:renderSafeArea(),
        }
        local v4 = {}
        local v5 = a1.props.roundCorners
            and Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0.15, 0) or nil}
            )
            or nil
        v4.UICorner = v5

        return createElement("Frame", v2, v3, v4)
    end)
end

function v1.init(a1) -- Line: 397
    a1:setState({portrait = true})

    function a1.onSelectionChanged(a1_2) -- Line: 401; upvalues: a1 (val)
        if #a1_2 > 0 then
            local v1 = a1.props.itemList[a1_2[1]]

            if v1 and v1.onActivated then
                v1.onActivated()
            end
        end
    end

    function a1.onSafeAreaEvent(a1_2) -- Line: 409; upvalues: a1 (val)
        if a1.props.onSafeAreaChanged then
            a1.props.onSafeAreaChanged({
                Position = a1_2.Position,
                AbsolutePosition = a1_2.AbsolutePosition,
                Size = a1_2.Size,
                AbsoluteSize = a1_2.AbsoluteSize,
            })
        end
    end
end

function v1.render(a1) -- Line: 421; upvalues: Roact (val), InteractableList (val), u87 (val), u87 (val)
    local itemList = a1.props.itemList
    local selection = a1.props.selection

    if selection then
        selection = if itemList[selection] ~= nil then {selection} else nil
    end

    return Roact.createElement(
        InteractableList,
        {
            itemList = itemList,
            selection = selection,
            itemSize = UDim2.fromOffset(u87, u87),
            renderList = function(...) -- Line: 437; upvalues: a1 (val)
                return a1:renderList(...)
            end,
            renderItem = function(...) -- Line: 440; upvalues: a1 (val)
                return a1:renderItem(...)
            end,
            sortOrder = a1.props.sortOrder,
            onSelectionChanged = a1.onSelectionChanged,
        }
    )
end

return v1