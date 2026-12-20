-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.DropDownSelection
-- Decompile time: 19.21 ms

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Assets = require(Parent.Resources.Assets)
local divideTransparency = require(Parent.Utility.divideTransparency)
local ThemedButton = require(script.Parent.ThemedButton)
local ThemedTextLabel = require(script.Parent.ThemedTextLabel)
local Divider = require(script.Parent.Divider)
local BarOnTopScrollingFrame = require(script.Parent.BarOnTopScrollingFrame)
local FocusHandler = require(script.Parent.Connection.FocusHandler)
local withLocalization = require(Parent.Localization.withLocalization)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local v1 = Roact.PureComponent:extend("DropDownSelection")
v1.validateProps = t.intersection(
    t.strictInterface({
        Size = t.UDim2,
        Position = t.optional(t.UDim2),
        LayoutOrder = t.optional(t.integer),
        placeHolderText = t.optional(t.string),
        selectedIndex = t.numberMin(0),
        selections = t.array(t.string),
        localize = t.boolean,
        enabled = t.boolean,
        truncate = t.optional(t.boolean),
        selectionChanged = t.callback,
        canOpen = t.optional(t.boolean),
        canCaptureFocus = t.optional(t.boolean),
        selectionParentName = t.optional(t.string),
        ButtonRef = t.optional(t.table),
    }),
    function(a1) -- Line: 54
        local selectedIndex = a1.selectedIndex

        if #a1.selections < selectedIndex then
            return false, "selectedIndex must not be greater than the number of selections"
        end

        return true
    end
)
v1.defaultProps = {canOpen = true}

function v1.init(a1) -- Line: 67; upvalues: Roact (val)
    a1.rootRef = Roact.createRef()
    a1.firstOptionRef = Roact.createRef()
    local ButtonRef = a1.props.ButtonRef or Roact.createRef()
    a1.openDropDownButtonRef = ButtonRef
    a1.state = {
        isOpen = false,
        dropDownItemHeight = 10,
        absolutePositionX = 0,
        absolutePositionY = 0,
        screenSizeX = 0,
        screenSizeY = 0,
    }
    a1.ancestryConnection = nil
    a1.sizeConnection = nil
end

function v1.getDerivedStateFromProps(a1) -- Line: 86
    if not a1.canOpen then
        return {isOpen = false}
    end

    return nil
end

function v1:renderDropDownList(a2, a3)
    -- Line: 95
    -- upvalues: Roact (val), ThemedButton (val), Assets (val), divideTransparency (val), ImageSetLabel (val)
    -- upvalues: ThemedTextLabel (val), Divider (val)
    local createElement_2, v1, v2
    local v3 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }

    for i, v in ipairs(self.props.selections) do
        local u31 = v

        if self.props.localize then
            u31 = a3[i]
        end

        local u37 = -25

        if self.props.truncate and i == 1 then
            u37 = -48
        end

        v1 = "button" .. i
        createElement_2 = Roact.createElement
        v2 = {
            normalThemeKey = "BackgroundUIDefault",
            hoverThemeKey = "BackgroundOnHover",
            Size = UDim2.new(1, 0, 0, self.state.dropDownItemHeight - 1),
            LayoutOrder = i * 2,
            onActivated = function() -- Line: 119; upvalues: self (val), i (val)
                self:setState({isOpen = false})
                self.props.selectionChanged(i)
            end,
        }
        v2.ButtonRef = not (i ~= 1) and self.firstOptionRef or nil
        v2.imageProps = Assets.Images.WhiteSquare

        function v2.renderChildren(a1, a2_2, a3)
            -- Line: 130
            -- upvalues: a2 (val), divideTransparency (upval), Roact (upval), ImageSetLabel (upval), Assets (upval)
            -- upvalues: self (val), i (val), ThemedTextLabel (upval), u37 (ref), u31 (ref)
            local IconOnHover = a2_2 and a2.Theme.IconOnHover or a2.Theme.IconDefault
            local Color = IconOnHover.Color
            local v1 = divideTransparency(IconOnHover.Transparency, if not a3 then 1 else 2)
            local v2 = {}
            local createElement = Roact.createElement
            local v3 = {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(1, 0.5),
                Size = UDim2.new(0, 15, 0, 12),
                Position = UDim2.new(1, -25, 0.5, 0),
                Image = Assets.Images.SelectedCheck,
                ImageColor3 = Color,
                ImageTransparency = v1,
                Visible = self.props.selectedIndex == i,
            }
            v2.SelectedIcon = createElement(ImageSetLabel, v3)
            local createElement_2 = Roact.createElement
            v3 = {
                fontKey = "Header2",
                themeKey = "TextEmphasis",
                Position = UDim2.new(0, 25, 0, 0),
                Size = UDim2.new(1, u37, 1, 0),
                Text = u31,
                TextTruncate = if not self.props.truncate then
                    Enum.TextTruncate.None
                else
                    Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
            v2.TextLabel = createElement_2(ThemedTextLabel, v3)

            return v2
        end

        v3[v1] = (createElement_2(ThemedButton, v2))

        if i < #self.props.selections then
            v1 = "divider" .. i
            v3[v1] = (Roact.createElement(
                Divider,
                {LayoutOrder = i * 2 + 1}
            ))
        end
    end

    return v3
end

function v1:renderFocusHandler()
    -- Line: 170
    -- upvalues: Roact (val), FocusHandler (val), ContextActionService (val), GuiService (val)
    local v1

    if not self.props.selectionParentName then
        v1 = nil
    else
        local createElement = Roact.createElement
        local v2 = {}
        local canOpen = self.props.canOpen and self.state.isOpen
        v2.isFocused = canOpen

        function v2.didFocus() -- Line: 175; upvalues: ContextActionService (upval), self (val), GuiService (upval)
            local v1 = ContextActionService
            local ButtonB = Enum.KeyCode.ButtonB

            v1:BindCoreAction(
                "settings_dropdown_close_action",
                function(a1, a2) -- Line: 176; upvalues: self (upval)
                    if a2 ~= Enum.UserInputState.End then
                        return Enum.ContextActionResult.Pass
                    end

                    self:setState({isOpen = false})

                    return Enum.ContextActionResult.Sink
                end,
                false,
                ButtonB
            )

            if self.props.canCaptureFocus then
                GuiService:RemoveSelectionGroup(self.props.selectionParentName)
                GuiService:AddSelectionParent(self.props.selectionParentName, self.rootRef.current)

                GuiService.SelectedCoreObject = self.firstOptionRef.current
            end
        end

        function v2.didBlur() -- Line: 191; upvalues: ContextActionService (upval), GuiService (upval), self (val)
            ContextActionService:UnbindCoreAction("settings_dropdown_close_action")
            GuiService:RemoveSelectionGroup(self.props.selectionParentName)

            if self.props.canOpen
                and not self.state.isOpen
                and self.props.canCaptureFocus then
                GuiService.SelectedCoreObject = self.openDropDownButtonRef.current
            end
        end

        v1 = createElement(FocusHandler, v2) or nil
    end

    return v1
end

function v1.render(a1)
    -- Line: 203
    -- upvalues: withFoundationOrUIBloxStyle (val), withLocalization (val), Assets (val), Roact (val)
    -- upvalues: ThemedButton (val), divideTransparency (val), ImageSetLabel (val), ThemedTextLabel (val)
    -- upvalues: BarOnTopScrollingFrame (val)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 204
            return {
                Theme = {
                    BackgroundUIDefault = {
                        Color = a1.Color.Surface.Surface_300.Color3,
                        Transparency = a1.Color.Surface.Surface_300.Transparency,
                    },
                    IconDefault = {
                        Color = a1.Color.Content.Default.Color3,
                        Transparency = a1.Color.Content.Default.Transparency,
                    },
                    IconOnHover = {
                        Color = a1.Color.Content.Emphasis.Color3,
                        Transparency = a1.Color.Content.Emphasis.Transparency,
                    },
                },
            }
        end,
        function(a1_2)
            -- Line: 212
            -- upvalues: withLocalization (upval), a1 (val), Assets (upval), Roact (upval), ThemedButton (upval)
            -- upvalues: divideTransparency (upval), ImageSetLabel (upval), ThemedTextLabel (upval)
            -- upvalues: BarOnTopScrollingFrame (upval)
            return withLocalization(
                a1.props.localize and a1.props.selections or {}
            )(function(a1_3)
                -- Line: 213
                -- upvalues: a1 (upval), Assets (upval), a1_2 (val), Roact (upval), ThemedButton (upval)
                -- upvalues: divideTransparency (upval), ImageSetLabel (upval), ThemedTextLabel (upval)
                -- upvalues: BarOnTopScrollingFrame (upval)
                local placeHolderText = a1.props.placeHolderText

                if 0 < a1.props.selectedIndex then
                    placeHolderText = if not a1.props.localize then
                        a1.props.selections[a1.props.selectedIndex]
                    else
                        a1_3[a1.props.selectedIndex]
                end

                local Size = Assets.Images.Shadow.Size
                local v1 = math.min(#a1.props.selections, 7.5) * 44
                local v2 = a1:renderDropDownList(a1_2, a1_3)
                local createElement = Roact.createElement
                local v3 = {
                    Size = a1.props.Size,
                    Position = a1.props.Position,
                    LayoutOrder = a1.props.LayoutOrder,
                    BackgroundTransparency = 1,
                }
                v3[Roact.Ref] = a1.rootRef

                v3[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 235; upvalues: a1 (upval)
                    a1:setState({dropDownItemHeight = a1_2.AbsoluteSize.Y})
                end

                v3[Roact.Change.AbsolutePosition] = function(a1_2) -- Line: 241; upvalues: a1 (upval)
                    a1:setState({
                        absolutePositionX = a1_2.AbsolutePosition.X,
                        absolutePositionY = a1_2.AbsolutePosition.Y,
                    })
                end

                local v4 = {
                    OpenDropDownButton = Roact.createElement(
                        ThemedButton,
                        {
                            normalThemeKey = "SecondaryDefault",
                            hoverThemeKey = "SecondaryOnHover",
                            Size = UDim2.new(1, 0, 1, 0),
                            Visible = not a1.state.isOpen,
                            enabled = a1.props.enabled,
                            onActivated = function() -- Line: 252; upvalues: a1 (upval)
                                a1:setState({isOpen = true})
                            end,
                            imageProps = Assets.Images.RoundedRectBorder,
                            renderChildren = function(a1_3, a2, a3)
                                -- Line: 260
                                -- upvalues: a1_2 (upval), divideTransparency (upval), Roact (upval)
                                -- upvalues: ImageSetLabel (upval), Assets (upval), ThemedTextLabel (upval)
                                -- upvalues: placeHolderText (ref), a1 (upval)
                                local IconOnHover = a2 and a1_2.Theme.IconOnHover
                                    or a1_2.Theme.IconDefault
                                local Color = IconOnHover.Color
                                local v1 = divideTransparency(IconOnHover.Transparency, if not a3 then 1 else 2)
                                local v2 = {
                                    ButtonIcon = Roact.createElement(
                                        ImageSetLabel,
                                        {
                                            BackgroundTransparency = 1,
                                            Size = UDim2.new(0, 36, 0, 36),
                                            Position = UDim2.new(1, -16, 0.5, 0),
                                            AnchorPoint = Vector2.new(1, 0.5),
                                            Image = Assets.Images.ExpandArrow,
                                            ImageColor3 = Color,
                                            ImageTransparency = v1,
                                        }
                                    ),
                                }
                                local createElement_2 = Roact.createElement
                                local v3 = {
                                    themeKey = "SecondaryContent",
                                    fontKey = "Header2",
                                    Text = placeHolderText,
                                    Position = UDim2.new(0, 12, 0, 0),
                                    Size = UDim2.new(1, if not a1.props.truncate then -12 else -48, 1, 0),
                                    TextTransparency = a1_3,
                                    TextTruncate = if not a1.props.truncate then
                                        Enum.TextTruncate.None
                                    else
                                        Enum.TextTruncate.AtEnd,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                }
                                v2.ButtonText = createElement_2(ThemedTextLabel, v3)

                                return v2
                            end,
                            ButtonRef = a1.openDropDownButtonRef,
                        }
                    ),
                }
                local createElement_3 = Roact.createElement
                local v5 = {
                    BackgroundTransparency = 1,
                    Text = "",
                    Position = UDim2.new(0, -a1.state.absolutePositionX, 0, -a1.state.absolutePositionY),
                    Size = UDim2.new(0, a1.state.screenSizeX, 0, a1.state.screenSizeY),
                    Visible = a1.state.isOpen,
                    Selectable = false,
                }

                v5[Roact.Event.Activated] = function() -- Line: 299; upvalues: a1 (upval)
                    a1:setState({isOpen = false})
                end

                v5.ZIndex = 2
                v4.CloseDropDownArea = createElement_3("TextButton", v5)
                v4.DropDownShadow = Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        ZIndex = 3,
                        Image = Assets.Images.Shadow.Image,
                        Position = UDim2.new(0, -Size, 0, -Size),
                        Size = UDim2.new(1, Size * 2, 0, Size * 2 + 8 + v1),
                        ScaleType = Assets.Images.Shadow.ScaleType,
                        SliceCenter = Assets.Images.Shadow.SliceCenter,
                        Visible = a1.state.isOpen,
                    },
                    {
                        FocusHandler = a1:renderFocusHandler(),
                        DropDownBackground = Roact.createElement(
                            ImageSetLabel,
                            {
                                BackgroundTransparency = 1,
                                SliceScale = 0.5,
                                Image = Assets.Images.RoundedRect.Image,
                                ImageColor3 = a1_2.Theme.BackgroundUIDefault.Color,
                                ImageTransparency = a1_2.Theme.BackgroundUIDefault.Transparency,
                                ScaleType = Assets.Images.RoundedRect.ScaleType,
                                Size = UDim2.new(1, -(Size * 2), 1, -(Size * 2)),
                                Position = UDim2.new(0.5, 0, 0.5, 0),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                SliceCenter = Assets.Images.RoundedRect.SliceCenter,
                            },
                            {
                                DropDownList = Roact.createElement(
                                    BarOnTopScrollingFrame,
                                    {
                                        Position = UDim2.new(0, 0, 0, 4),
                                        Size = UDim2.new(1, 0, 1, -8),
                                        CanvasSize = UDim2.new(1, 0, 0, #a1.props.selections * a1.state.dropDownItemHeight),
                                    },
                                    v2
                                ),
                            }
                        ),
                    }
                )

                return (createElement("Frame", v3, v4))
            end)
        end
    )
end

function v1:watchLayerCollector(a2) -- Line: 342
    self:setState({screenSizeX = a2.AbsoluteSize.X, screenSizeY = a2.AbsoluteSize.Y})

    self.sizeConnection = (a2:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
        -- Line: 348
        -- upvalues: self (val), a2 (val)
        self:setState({screenSizeX = a2.AbsoluteSize.X, screenSizeY = a2.AbsoluteSize.Y})
    end)
end

function v1.didMount(a1) -- Line: 356
    local current = a1.rootRef.current
    local u6 = current:FindFirstAncestorWhichIsA("LayerCollector")

    if u6 ~= nil then
        a1:watchLayerCollector(u6)
    else
        a1.ancestryConnection = current.AncestryChanged:Connect(function()
            -- Line: 361
            -- upvalues: u6 (ref), current (val), a1 (val)
            u6 = current:FindFirstAncestorWhichIsA("LayerCollector")

            if u6 ~= nil then
                a1.ancestryConnection:Disconnect()

                a1.ancestryConnection = nil
                a1:watchLayerCollector(u6)
            end
        end)
    end
end

function v1.didUpdate(a1, a2) -- Line: 374; upvalues: Roact (val)
    if a2.ButtonRef ~= a1.props.ButtonRef then
        local ButtonRef = a1.props.ButtonRef or Roact.createRef()
        a1.openDropDownButtonRef = ButtonRef
    end

    if a1.state.isOpen and a2.canCaptureFocus ~= a1.props.canCaptureFocus then
        a1:setState({isOpen = false})
    end
end

function v1.willUnmount(a1) -- Line: 385
    if a1.ancestryConnection then
        a1.ancestryConnection:Disconnect()
    end

    if a1.sizeConnection then
        a1.sizeConnection:Disconnect()
    end
end

return v1