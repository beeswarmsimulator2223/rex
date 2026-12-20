-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.FullScreenDropDownButton
-- Decompile time: 5.39 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui").RobloxGui
local Roact = require(CorePackages.Packages.Roact)
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection
local Constants = require(script.Parent.Parent.Constants)
local DropDownEntryHeight = Constants.GeneralFormatting.DropDownEntryHeight
local DropDownArrowHeight = Constants.GeneralFormatting.DropDownArrowHeight
local u31 = DropDownArrowHeight / 2
local DownArrow = Constants.Image.DownArrow
local v1 = Roact.Component:extend("FullScreenDropDownButton")

function v1.init(a1) -- Line: 19; upvalues: RobloxGui (val)
    function a1.startDropDownView() -- Line: 20; upvalues: a1 (val)
        a1:setState({selectionScreenExpanded = true})
    end

    function a1.noSelection(a1_2, a2) -- Line: 26; upvalues: a1 (val)
        if a2.UserInputType == Enum.UserInputType.MouseButton1
            or a2.UserInputType == Enum.UserInputType.Touch
                and a2.UserInputState == Enum.UserInputState.End then
            a1:setState({selectionScreenExpanded = false})
        end
    end

    a1.state = {selectionScreenExpanded = false, guiSizeY = RobloxGui.AbsoluteSize.Y}
end

function v1.render(a1)
    -- Line: 43
    -- upvalues: Roact (val), Constants (val), DropDownEntryHeight (val), ExternalEventConnection (val), RobloxGui (val)
    -- upvalues: DropDownArrowHeight (val), u31 (val), DownArrow (val)
    local v1
    local buttonSize = a1.props.buttonSize
    local dropDownList = a1.props.dropDownList
    local selectedIndex = a1.props.selectedIndex
    local onSelection = a1.props.onSelection
    local layoutOrder = a1.props.layoutOrder
    local selectionScreenExpanded = a1.state.selectionScreenExpanded
    local portalTarget = a1.props.portalTarget
    local v2 = {}
    local v3 = 16

    if selectionScreenExpanded then
        v2.UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                FillDirection = Enum.FillDirection.Vertical,
            }
        )

        if dropDownList then
            local SelectedGray, createElement_2

            for i, v in ipairs(dropDownList) do
                SelectedGray = not (i ~= selectedIndex) and Constants.Color.SelectedGray
                    or Constants.Color.UnselectedGray
                createElement_2 = Roact.createElement
                v1 = {
                    Text = v,
                    Font = Constants.Font.TabBar,
                    TextSize = Constants.DefaultFontSize.DropDownTabBar,
                    TextColor3 = Constants.Color.Text,
                    AutoButtonColor = false,
                    Size = UDim2.new(1, 0, 0, DropDownEntryHeight),
                    BackgroundColor3 = SelectedGray,
                    LayoutOrder = i,
                    BorderSizePixel = 0,
                }

                v1[Roact.Event.Activated] = function(a1_2) -- Line: 80; upvalues: a1 (val), onSelection (val), i (val)
                    a1:setState({selectionScreenExpanded = false})
                    onSelection(i)
                end

                v2[i] = (createElement_2("TextButton", v1))
                v3 = v3 + DropDownEntryHeight
            end
        end
    end

    local v4 = v3 - 16 - a1.state.guiSizeY
    local createElement_3 = Roact.createElement
    local v5 = {
        Size = buttonSize,
        BackgroundColor3 = Constants.Color.UnselectedGray,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = layoutOrder,
    }
    v5[Roact.Event.Activated] = a1.startDropDownView
    local v6 = {
        SizeChangeEvent = Roact.createElement(
            ExternalEventConnection,
            {
                event = RobloxGui:GetPropertyChangedSignal("AbsoluteSize"),
                callback = function() -- Line: 106; upvalues: a1 (val), RobloxGui (upval)
                    a1:setState({guiSizeY = RobloxGui.AbsoluteSize.Y})
                end,
            }
        ),
    }
    v6.text = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, -DropDownArrowHeight - u31, 1, 0),
            Text = dropDownList[selectedIndex],
            Font = Constants.Font.TabBar,
            TextSize = Constants.DefaultFontSize.DropDownTabBar,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextColor3 = Constants.Color.Text,
        }
    )
    local createElement_6 = Roact.createElement
    local v7 = {
        BackgroundTransparency = 1,
        Image = DownArrow,
        Size = UDim2.new(0, DropDownArrowHeight, 0, DropDownArrowHeight),
        Position = UDim2.new(1, -DropDownArrowHeight - u31, 0.5, -u31),
    }
    v6.arrow = createElement_6("ImageLabel", v7)
    local v8 = selectionScreenExpanded

    if v8 then
        local createElement_7 = Roact.createElement
        local Portal = Roact.Portal
        v7 = {
            target = not (portalTarget == nil) and portalTarget or game:GetService("CoreGui").DevConsoleMaster,
        }
        v1 = {}
        local createElement_8 = Roact.createElement
        local v9 = {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = Constants.Color.Black,
            BackgroundTransparency = 0.36,
            Active = true,
        }
        v9[Roact.Event.InputEnded] = a1.noSelection
        v1.GreyOutFrame = createElement_8(
            "Frame",
            v9,
            {
                BorderFrame = Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        Size = UDim2.new(0, 375, 0, v3),
                        Position = UDim2.new(0.5, -187.5, 0, 0),
                        BackgroundColor3 = Constants.Color.UnselectedGray,
                    },
                    {
                        SelectionFrame = Roact.createElement(
                            "ScrollingFrame",
                            {
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                ScrollBarThickness = 0,
                                Size = UDim2.new(1, -30, 1, -16),
                                Position = UDim2.new(0, 15, 0, 8),
                                CanvasSize = UDim2.new(1, -30, 1, v4),
                            },
                            v2
                        ),
                    }
                ),
            }
        )
        v8 = createElement_7(Portal, v7, v1)
    end

    v6.selectionView = v8

    return createElement_3("TextButton", v5, v6)
end

return v1