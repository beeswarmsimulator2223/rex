-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.DropDown
-- Decompile time: 8.18 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui").RobloxGui
local Roact = require(CorePackages.Packages.Roact)
local u20 = game:DefineFastFlag("DevConsoleDropdownFlipFix", false)
local u26 = game:DefineFastFlag("DevConsoleDropdownMultiSelect", false)
local Constants = require(script.Parent.Parent.Constants)
local UtilBar = Constants.Font.UtilBar
local UtilBar_2 = Constants.DefaultFontSize.UtilBar
local DropDownArrowHeight = Constants.GeneralFormatting.DropDownArrowHeight
local u39 = DropDownArrowHeight / 2
local DownArrow = Constants.Image.DownArrow
local v1 = Roact.Component:extend("DropDown")

function v1.init(a1) -- Line: 19; upvalues: u20 (val), Roact (val)
    if u20 then
        a1.guiInset = game:GetService("GuiService"):GetGuiInset()
    end

    function a1.onMainButtonPressed(a1_2, a2) -- Line: 24; upvalues: a1 (val)
        a1:setState({showDropDown = true})
    end

    function a1.nonDropDownSelection(a1_2, a2) -- Line: 30; upvalues: a1 (val)
        if a2.UserInputType == Enum.UserInputType.MouseButton1
            or a2.UserInputType == Enum.UserInputType.Touch
                and a2.UserInputState == Enum.UserInputState.End then
            a1:setState({showDropDown = false})
        end
    end

    a1.state = {showDropDown = false}
    a1.ref = Roact.createRef()
end

function v1.render(a1)
    -- Line: 48
    -- upvalues: u26 (val), Roact (val), Constants (val), UtilBar_2 (val), UtilBar (val), u20 (val), DownArrow (val)
    -- upvalues: DropDownArrowHeight (val), u39 (val)
    local v1, v2
    local buttonSize = a1.props.buttonSize
    local dropDownList = a1.props.dropDownList
    local selectedIndex = a1.props.selectedIndex
    local onSelection = a1.props.onSelection
    local layoutOrder = a1.props.layoutOrder
    local selectedSet = a1.props.selectedSet
    local onToggle = a1.props.onToggle
    local u288 = u26

    if u288 then
        u288 = onToggle ~= nil
    end

    local dropDownTargetParent = a1.props.dropDownTargetParent
    local current = a1.ref.current and a1.state.showDropDown
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = 0
    local X = 0

    if a1.ref.current and current then
        local SelectedGray, createElement_2, v7, v8
        local AbsolutePosition = a1.ref.current.AbsolutePosition
        local AbsoluteSize = a1.ref.current.AbsoluteSize
        X = AbsoluteSize.X
        v3.UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Top,
            }
        )

        for k, v in pairs(dropDownList) do
            if not u288 then
                v2 = k == selectedIndex
            else
                v7 = false

                if selectedSet ~= nil then
                    v7 = selectedSet[k] == true
                end

                v2 = v7
            end

            SelectedGray = v2 and Constants.Color.SelectedGray
                or Constants.Color.UnselectedGray
            createElement_2 = Roact.createElement
            v8 = {
                Size = buttonSize,
                Text = v,
                TextColor3 = Constants.Color.Text,
                TextSize = UtilBar_2,
                Font = UtilBar,
                AutoButtonColor = false,
                BackgroundColor3 = SelectedGray,
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                LayoutOrder = k,
            }

            v8[Roact.Event.Activated] = function()
                -- Line: 106
                -- upvalues: u288 (val), onToggle (val), k (val), onSelection (val), a1 (val)
                if u288 then
                    onToggle(k)
                    return
                end

                onSelection(k)
                a1:setState({showDropDown = false})
            end

            v3[v] = (createElement_2("TextButton", v8))
            v6 = v6 + AbsoluteSize.Y
        end

        v1 = v6 + 24

        if not u20 then
            v5 = UDim2.new(0, X + 24, 0, v6 + 24)
            v4 = UDim2.new(0, AbsolutePosition.X, 0, AbsolutePosition.Y + AbsoluteSize.Y)
        else
            local CurrentCamera = workspace.CurrentCamera
            local v9 = (CurrentCamera and CurrentCamera.ViewportSize.Y or (1 / 0))
                - a1.guiInset.Y
                - (AbsolutePosition.Y + AbsoluteSize.Y)
            v2 = false

            if v9 < v1 then
                v2 = v9 < AbsolutePosition.Y
            end

            v5 = UDim2.new(0, X + 24, 0, v1)
            v4 = if not v2 then
                UDim2.new(0, AbsolutePosition.X, 0, AbsolutePosition.Y + AbsoluteSize.Y)
            else
                UDim2.new(0, AbsolutePosition.X, 0, AbsolutePosition.Y - v1)
        end
    end

    local createElement_3 = Roact.createElement
    v1 = {}
    v1.Size = buttonSize
    v1.Position = if not u20 then nil else a1.props.position or UDim2.new() or nil
    local summaryText = if not u288 then
        dropDownList[selectedIndex]
    else
        a1.props.summaryText or ""
    v1.Text = summaryText
    v1.TextColor3 = Constants.Color.Text
    v1.TextSize = UtilBar_2
    v1.Font = UtilBar
    v1.AutoButtonColor = false
    v1.BackgroundColor3 = Constants.Color.UnselectedGray
    v1.BackgroundTransparency = 0
    v1.LayoutOrder = layoutOrder
    v1[Roact.Event.Activated] = a1.onMainButtonPressed
    v1[Roact.Ref] = a1.ref
    local v10 = {}
    local createElement_4 = Roact.createElement
    local v11 = {
        BackgroundTransparency = 1,
        Image = DownArrow,
        Size = UDim2.new(0, DropDownArrowHeight, 0, DropDownArrowHeight),
        Position = UDim2.new(1, -DropDownArrowHeight - u39, 0.5, -u39),
    }
    v10.arrow = createElement_4("ImageLabel", v11)
    local v12 = current

    if v12 then
        local createElement_5 = Roact.createElement
        local Portal = Roact.Portal
        v11 = {
            target = not (dropDownTargetParent == nil) and dropDownTargetParent
                or game:GetService("CoreGui").DevConsoleMaster,
        }
        v2 = {}
        local createElement_6 = Roact.createElement
        local v13 = {
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundTransparency = 1,
        }
        v13[Roact.Event.InputEnded] = a1.nonDropDownSelection
        v2.InputCatcher = createElement_6(
            "Frame",
            v13,
            {
                OuterFrame = Roact.createElement(
                    "ImageButton",
                    {
                        AutoButtonColor = false,
                        BackgroundTransparency = 0,
                        Size = v5,
                        Position = v4,
                        BackgroundColor3 = Constants.Color.TextBoxGray,
                    },
                    {
                        innerFrame = Roact.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                Position = UDim2.new(0, 12, 0, 12),
                                Size = UDim2.new(0, X, 0, v6),
                            },
                            v3
                        ),
                    }
                ),
            }
        )
        v12 = createElement_5(Portal, v11, v2)
    end

    v10.DropDown = v12

    return createElement_3("TextButton", v1, v10)
end

return v1