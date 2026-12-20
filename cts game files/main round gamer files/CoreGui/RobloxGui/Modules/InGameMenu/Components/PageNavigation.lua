-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.PageNavigation
-- Decompile time: 11.10 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Otter = InGameMenuDependencies.Otter
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local UIBlox = InGameMenuDependencies.UIBlox
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Foundation = require(CorePackages.Packages.Foundation)
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local withCursorMigration = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.withSelectionCursorProvider
else
    Foundation.UNSTABLE.withCursorMigration
local CursorType = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.CursorKind
else
    Foundation.Enums.CursorType
local Parent = script.Parent.Parent
local SetCurrentPage = require(Parent.Actions.SetCurrentPage)
local Pages = require(script.Parent.Pages)
local ThemedTextLabel = require(script.Parent.ThemedTextLabel)
local Divider = require(script.Parent.Divider)
local withLocalization = require(Parent.Localization.withLocalization)
local divideTransparency = require(Parent.Utility.divideTransparency)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)
local u92 = Roact.PureComponent:extend("NavigationButton")

function u92.init(a1, a2) -- Line: 55; upvalues: Roact (val), Otter (val)
    local v1
    local v2, u10 = Roact.createBinding(if not a2.selected then 0 else 1)
    a1.fillSize = v2:map(function(a1) -- Line: 59
        return UDim2.new(a1, 0, 1, 0)
    end)
    local v3, v4 = Roact.createBinding(0)
    a1.hoverTransparency = v3
    a1.setHoverTransparency = v4
    a1.motor = Otter.createGroupMotor({hoverTransparency = 0, fillProgress = v1})

    a1.motor:onStep(function(a1_2) -- Line: 71; upvalues: u10 (val), a1 (val)
        u10(a1_2.fillProgress)
        a1.setHoverTransparency(a1_2.hoverTransparency)
    end)

    a1:setState({hovering = false, pressing = false})
end

function u92:renderWithSelectionCursor(a2)
    -- Line: 82
    -- upvalues: withLocalization (val), withFoundationOrUIBloxStyle (val), Roact (val), CursorType (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Icon (val), IconSize (val), divideTransparency (val)
    -- upvalues: ImageSetLabel (val), ThemedTextLabel (val)
    local props = self.props
    return withLocalization({text = props.text})(function(a1)
        -- Line: 87
        -- upvalues: withFoundationOrUIBloxStyle (upval), self (val), props (val), Roact (upval), a2 (val)
        -- upvalues: CursorType (upval), FFlagCoreUiMigrateUIBloxToFoundation (upval), Icon (upval), IconSize (upval)
        -- upvalues: divideTransparency (upval), ImageSetLabel (upval), ThemedTextLabel (upval)
        return withFoundationOrUIBloxStyle(
            function(a1) -- Line: 88
                return {
                    Theme = {
                        BackgroundOnPress = {
                            Color = a1.Color.State.Press.Color3,
                            Transparency = a1.Color.State.Press.Transparency,
                        },
                        BackgroundOnHover = {
                            Color = a1.Color.State.Hover.Color3,
                            Transparency = a1.Color.State.Hover.Transparency,
                        },
                        IconEmphasis = {
                            Color = a1.Color.Content.Emphasis.Color3,
                            Transparency = a1.Color.Content.Emphasis.Transparency,
                        },
                        TextEmphasis = {
                            Color = a1.Color.Content.Emphasis.Color3,
                            Transparency = a1.Color.Content.Emphasis.Transparency,
                        },
                        BackgroundMuted = {
                            Color = a1.Color.Surface.Surface_200.Color3,
                            Transparency = a1.Color.Surface.Surface_200.Transparency,
                        },
                    },
                }
            end,
            function(a1_2)
                -- Line: 98
                -- upvalues: self (upval), props (upval), Roact (upval), a2 (upval), CursorType (upval)
                -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Icon (upval), IconSize (upval)
                -- upvalues: divideTransparency (upval), ImageSetLabel (upval), ThemedTextLabel (upval), a1 (val)
                local v1, v2
                local pressing = self.state.pressing and not props.selected
                local BackgroundOnPress = {Transparency = 1, Color = Color3.new(1, 1, 1)}

                if self.state.pressing then
                    BackgroundOnPress = a1_2.Theme.BackgroundOnPress
                elseif self.state.hovering then
                    BackgroundOnPress = a1_2.Theme.BackgroundOnHover
                end

                local createElement = Roact.createElement
                local v3 = {
                    AutoButtonColor = false,
                    BackgroundTransparency = BackgroundOnPress.Transparency,
                    BackgroundColor3 = BackgroundOnPress.Color,
                    BorderSizePixel = 0,
                    LayoutOrder = props.LayoutOrder,
                    Size = UDim2.new(1, 0, 0, 70),
                    Text = "",
                    SelectionImageObject = a2(CursorType.Square),
                }
                v3[Roact.Event.Activated] = props.onActivated
                local Ref = Roact.Ref
                v3[Ref] = not (props.LayoutOrder ~= 1) and props.mainPageFirstButtonRef or nil

                v3[Roact.Event.MouseEnter] = function() -- Line: 122; upvalues: self (upval)
                    self:setState({hovering = true})
                end

                v3[Roact.Event.MouseLeave] = function() -- Line: 127; upvalues: self (upval)
                    self:setState({hovering = false, pressing = false})
                end

                v3[Roact.Event.InputBegan] = function(a1, a2) -- Line: 133; upvalues: self (upval)
                    if a2.UserInputType == Enum.UserInputType.MouseButton1
                        or a2.UserInputType == Enum.UserInputType.Touch then
                        self:setState({pressing = true})
                    end
                end

                v3[Roact.Event.InputEnded] = function(a1, a2) -- Line: 143; upvalues: self (upval)
                    if a2.UserInputType == Enum.UserInputType.MouseButton1
                        or a2.UserInputType == Enum.UserInputType.Touch then
                        self:setState({pressing = false})
                    end
                end

                local v4 = {}
                local createElement_2 = Roact.createElement
                local v5 = {
                    ZIndex = 3,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                }
                local v6 = {}

                if not FFlagCoreUiMigrateUIBloxToFoundation then
                    local createElement_4 = Roact.createElement
                    v2 = {
                        BackgroundTransparency = 1,
                        ZIndex = 3,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Image = props.icon,
                        ImageColor3 = a1_2.Theme.IconEmphasis.Color,
                        ImageTransparency = divideTransparency(a1_2.Theme.IconEmphasis.Transparency, if not pressing then 1 else 2),
                        Position = UDim2.new(0, 28, 0.5, 0),
                        Size = UDim2.new(0, 36, 0, 36),
                    }
                    v1 = createElement_4(ImageSetLabel, v2)
                else
                    local createElement_3 = Roact.createElement
                    v2 = {
                        ZIndex = 3,
                        AnchorPoint = Vector2.new(0, 0.5),
                        name = props.icon,
                        size = IconSize.Medium,
                        style = {
                            Color3 = a1_2.Theme.IconEmphasis.Color,
                            Transparency = divideTransparency(a1_2.Theme.IconEmphasis.Transparency, if not pressing then 1 else 2),
                        },
                        Position = UDim2.new(0, 28, 0.5, 0),
                    }
                    v1 = createElement_3(Icon, v2)
                end

                v6.Icon = v1
                local createElement_5 = Roact.createElement
                v2 = {
                    fontKey = "Header1",
                    themeKey = "TextEmphasis",
                    ZIndex = 3,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 80, 0.5, 0),
                    Size = UDim2.new(1, -104, 1, 0),
                    Text = a1.text,
                    TextTransparency = divideTransparency(a1_2.Theme.TextEmphasis.Transparency, if not pressing then 1 else 2),
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
                v6.Text = createElement_5(ThemedTextLabel, v2)
                v4.ContentContainer = createElement_2("Frame", v5, v6)
                v4.SelectedFill = Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        Size = self.fillSize,
                        BackgroundColor3 = a1_2.Theme.BackgroundMuted.Color,
                    }
                )

                return createElement("TextButton", v3, v4)
            end
        )
    end)
end

function u92.render(a1) -- Line: 213; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 214; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

function u92.didUpdate(a1) -- Line: 219; upvalues: Otter (val)
    a1.motor:setGoal({
        fillProgress = Otter.spring(
            if not a1.props.selected then 0 else 1,
            {frequency = 2.5}
        ),
        hoverTransparency = Otter.spring(
            if not a1.state.hovering then 0 else 1,
            {frequency = 5}
        ),
    })
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 275
        return {currentPage = a1.menuPage}
    end,
    function(a1) -- Line: 279; upvalues: SetCurrentPage (val), SendAnalytics (val), Constants (val)
        return {
            setCurrentPage = function(a1_2)
                -- Line: 281
                -- upvalues: a1 (val), SetCurrentPage (upval), SendAnalytics (upval), Constants (upval)
                a1(SetCurrentPage(a1_2))

                SendAnalytics(
                    "open_" .. a1_2 .. "_tab",
                    Constants.AnalyticsMenuActionName,
                    {}
                )
            end,
        }
    end
)(function(a1) -- Line: 230; upvalues: Roact (val), Pages (val), Constants (val), u92 (val), Divider (val)
    local createElement_3, v1, v2
    local v3 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
            }
        ),
    }
    local v4 = #Pages.pagesByIndex
    local v5 = 1

    for i, v in ipairs(Pages.pagesByIndex) do
        if v.parentPage == Constants.MainPagePageKey then
            v2 = "Page" .. v.key
            createElement_3 = Roact.createElement
            v1 = {icon = v.icon, LayoutOrder = v5}
            v1.selected = a1.currentPage == v.key
            v1.text = v.title

            function v1.onActivated() -- Line: 248; upvalues: a1 (val), v (val)
                a1.setCurrentPage(v.key)
            end

            v1.mainPageFirstButtonRef = not (v5 ~= 1) and a1.mainPageFirstButtonRef or nil
            v3[v2] = (createElement_3(u92, v1))
            v5 = v5 + 1

            if i < v4 then
                v2 = "Divider" .. v5
                v3[v2] = (Roact.createElement(
                    Divider,
                    {LayoutOrder = v5, Size = UDim2.new(1, -24, 0, 1)}
                ))
                v5 = v5 + 1
            end
        end
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Position = a1.Position,
            Size = UDim2.new(1, -Constants.Zone.ContentOffset, 0, v4 * 70 + (v4 - 1)),
        },
        v3
    )
end)