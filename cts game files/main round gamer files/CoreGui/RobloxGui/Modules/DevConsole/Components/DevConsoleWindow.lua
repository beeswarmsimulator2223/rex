-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.DevConsoleWindow
-- Decompile time: 8.36 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui").RobloxGui
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local setMouseVisibility = require(script.Parent.Parent.Util.setMouseVisibility)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)
local FrameHeight = Constants.TopBarFormatting.FrameHeight
local WindowPadding = Constants.Padding.WindowPadding
local MinSize = Constants.MainWindowInit.MinSize
local Components = Parent.Components
local DevConsoleTopBar = require(Components.DevConsoleTopBar)
local FFlagLuauHeapProfilerFoundationUI = require(Components.LuauHeap.FFlagLuauHeapProfilerFoundationUI)
local Actions = script.Parent.Parent.Actions
local ChangeDevConsoleSize = require(Actions.ChangeDevConsoleSize)
local SetDevConsoleVisibility = require(Actions.SetDevConsoleVisibility)
local SetDevConsoleMinimized = require(Actions.SetDevConsoleMinimized)
local v1 = Roact.PureComponent:extend("DevConsoleWindow")

function v1:onMinimizeClicked() -- Line: 31
    self.props.dispatchSetDevConsoleMinimized(true)
end

function v1:onMaximizeClicked() -- Line: 35
    self.props.dispatchSetDevConsoleMinimized(false)
end

function v1:onCloseClicked() -- Line: 39
    self.props.onCloseCallback(false)
    self.props.dispatchSetDevConsolVisibility(false)
end

function v1.init(a1)
    -- Line: 44
    -- upvalues: MinSize (val), UserInputService (val), FFlagLuauHeapProfilerFoundationUI (val), Roact (val)
    function a1:setDevConsoleSize(a2, a3) -- Line: 45; upvalues: MinSize (upval)
        local v1 = a3.X - a2.X
        local v2 = a3.Y - a2.Y
        v1 = v1 < MinSize.X and MinSize.X or v1
        v2 = v2 < MinSize.Y and MinSize.Y or v2

        self.props.dispatchChangeDevConsoleSize(UDim2.new(0, v1, 0, v2))
    end

    function a1.resizeInputBegan(a1_2, a2) -- Line: 55; upvalues: a1 (val), UserInputService (upval)
        if a2.UserInputType == Enum.UserInputType.MouseButton1 then
            local u4 = nil
            local u5 = nil
            u4 = (UserInputService.InputChanged:Connect(function(a1_2) -- Line: 59; upvalues: a1 (upval)
                local AbsolutePosition = a1.ref.current.AbsolutePosition
                local Position = a1_2.Position

                a1:setDevConsoleSize(AbsolutePosition, Position)
            end))
            u5 = (UserInputService.InputEnded:Connect(function(a1) -- Line: 65; upvalues: u4 (ref), u5 (ref)
                if a1.UserInputType == Enum.UserInputType.MouseButton1 then
                    u4:Disconnect()
                    u5:Disconnect()
                end
            end))
        end
    end

    function a1.doGamepadMenuButton(a1_2, a2)
        -- Line: 77
        -- upvalues: a1 (val), FFlagLuauHeapProfilerFoundationUI (upval)
        -- types: a1_2: userdata, a2: boolean
        if a1.props.isVisible then
            if FFlagLuauHeapProfilerFoundationUI
                and a2
                and a1_2.KeyCode == Enum.KeyCode.Escape then
                return
            end

            local v1 = true

            if a1_2.KeyCode ~= Enum.KeyCode.ButtonStart then
                v1 = a1_2.KeyCode == Enum.KeyCode.Escape
            end

            if v1 then
                a1.props.dispatchSetDevConsolVisibility(false)
            end
        end
    end

    a1.ref = Roact.createRef()
    a1.state = {resizing = false}
end

function v1.didMount(a1) -- Line: 96; upvalues: setMouseVisibility (val), UserInputService (val)
    delay(
        0,
        function() -- Line: 100; upvalues: a1 (val)
            if a1.ref.current then
                a1:setDevConsoleSize(a1.ref.current.AbsolutePosition, a1.ref.current.ResizeButton.AbsolutePosition)
            end
        end
    )

    setMouseVisibility(a1.props.isVisible)

    a1.gamepadMenuListener = UserInputService.InputBegan:Connect(a1.doGamepadMenuButton)
end

function v1.willUnmount(a1) -- Line: 112; upvalues: GuiService (val)
    if GuiService.SelectedCoreObject == a1.ref.current then
        GuiService.SelectedCoreObject = nil
    end

    a1.gamepadMenuListener:Disconnect()
end

function v1.didUpdate(a1, a2, a3)
    -- Line: 120
    -- upvalues: setMouseVisibility (val), GuiService (val), UserInputService (val)
    setMouseVisibility(a1.props.isVisible)

    if a1.props.isMinimized and GuiService.SelectedCoreObject == a1.ref.current then
        GuiService.SelectedCoreObject = nil
        return
    end

    if a1.props.isVisible == a2.isVisible
        and a1.props.currTabIndex == a2.currTabIndex then
        return
    end

    if Enum.UserInputType.Gamepad1 == (UserInputService:GetLastInputType())
        and a1.props.isVisible then
        GuiService.SelectedCoreObject = a1.ref.current
        return
    end

    GuiService.SelectedCoreObject = nil
end

function v1.render(a1)
    -- Line: 137
    -- upvalues: Constants (val), RobloxGui (val), Roact (val), WindowPadding (val), DevConsoleTopBar (val)
    -- upvalues: FrameHeight (val)
    local isVisible = a1.props.isVisible
    local formFactor = a1.props.formFactor
    local isDeveloperView = a1.props.isDeveloperView
    local currTabIndex = a1.props.currTabIndex
    local tabList = a1.props.tabList
    local isMinimized = a1.props.isMinimized
    local position = a1.props.position
    local size = a1.props.size
    local resizing = a1.state.resizing
    local v1 = size
    local v2 = UDim2.new()
    local v3 = {}
    local v4 = 16

    if formFactor ~= Constants.FormFactor.Large then
        local AbsoluteSize = RobloxGui.AbsoluteSize
        size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y)
        position = UDim2.new(0, 0, 0, 0)
        v2 = UDim2.new(0, 16, 0, 0)
        v1 = size + UDim2.new(0, -32, 0, 0)
        v4 = 0
    end

    local createElement = Roact.createElement
    local v5 = {
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        Padding = UDim.new(0, WindowPadding),
    }
    v3.UIListLayout = createElement("UIListLayout", v5)

    if isMinimized then
        v3.TopBar = Roact.createElement(
            DevConsoleTopBar,
            {
                LayoutOrder = 1,
                isMinimized = true,
                formFactor = formFactor,
                onMinimizeClicked = function() -- Line: 180; upvalues: a1 (val)
                    a1:onMinimizeClicked()
                end,
                onMaximizeClicked = function() -- Line: 183; upvalues: a1 (val)
                    a1:onMaximizeClicked()
                end,
                onCloseClicked = function() -- Line: 186; upvalues: a1 (val)
                    a1:onCloseClicked()
                end,
            }
        )
        local createElement_3 = Roact.createElement
        v5 = {
            Position = UDim2.new(1, -500, 1, -2 * FrameHeight),
            Size = UDim2.new(0, 500, 0, 2 * FrameHeight),
            BackgroundColor3 = Color3.new(0, 0, 0),
            Transparency = Constants.MainWindowInit.Transparency,
            Active = true,
            AutoLocalize = false,
            Visible = isVisible,
            Selectable = true,
            BorderColor3 = Constants.Color.BaseGray,
        }
        v5[Roact.Ref] = a1.ref

        return createElement_3("Frame", v5, v3)
    end

    v3.TopBar = Roact.createElement(
        DevConsoleTopBar,
        {
            LayoutOrder = 1,
            isMinimized = false,
            formFactor = formFactor,
            onMinimizeClicked = function() -- Line: 209; upvalues: a1 (val)
                a1:onMinimizeClicked()
            end,
            onMaximizeClicked = function() -- Line: 212; upvalues: a1 (val)
                a1:onMaximizeClicked()
            end,
            onCloseClicked = function() -- Line: 215; upvalues: a1 (val)
                a1:onCloseClicked()
            end,
        }
    )
    local v6 = v1 - (UDim2.new(0, 0, 0, FrameHeight + 2 * WindowPadding))

    if a1.ref.current and isVisible and tabList then
        local v7 = tabList[currTabIndex]

        if v7 then
            v3.MainView = Roact.createElement(
                v7.tab,
                {
                    size = v6,
                    formFactor = formFactor,
                    isDeveloperView = isDeveloperView,
                    tabList = tabList,
                }
            )
        end
    end

    local createElement_6 = Roact.createElement
    local v8 = {
        Position = position,
        Size = size,
        Visible = isVisible,
        BackgroundColor3 = Color3.new(0, 0, 0),
        Transparency = Constants.MainWindowInit.Transparency,
        BorderColor3 = Constants.Color.BaseGray,
        BorderSizePixel = v4,
        Active = true,
        AutoLocalize = false,
        Selectable = false,
    }
    v8[Roact.Ref] = a1.ref
    local v9 = {
        DevConsoleUI = Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = v1, Position = v2},
            v3
        ),
    }
    local createElement_8 = Roact.createElement
    local v10 = {
        Position = UDim2.new(1, 0, 1, 0),
        Size = UDim2.new(0, v4, 0, v4),
        BackgroundColor3 = Color3.new(0, 0, 0),
        Modal = true,
    }
    v10[Roact.Event.InputBegan] = a1.resizeInputBegan
    v9.ResizeButton = createElement_8("ImageButton", v10)

    return createElement_6("Frame", v8, v9)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 270
        return {
            isVisible = a1.DisplayOptions.isVisible,
            isMinimized = a1.DisplayOptions.isMinimized,
            position = a1.DisplayOptions.position,
            size = a1.DisplayOptions.size,
            isDeveloperView = a1.MainView.isDeveloperView,
            currTabIndex = a1.MainView.currTabIndex,
            tabList = a1.MainView.tabList,
        }
    end,
    function(a1)
        -- Line: 282
        -- upvalues: ChangeDevConsoleSize (val), SetDevConsoleVisibility (val), SetDevConsoleMinimized (val)
        return {
            dispatchChangeDevConsoleSize = function(a1_2) -- Line: 284; upvalues: a1 (val), ChangeDevConsoleSize (upval)
                a1(ChangeDevConsoleSize(a1_2))
            end,
            dispatchSetDevConsolVisibility = function(a1_2) -- Line: 287; upvalues: a1 (val), SetDevConsoleVisibility (upval)
                a1(SetDevConsoleVisibility(a1_2))
            end,
            dispatchSetDevConsoleMinimized = function(a1_2) -- Line: 290; upvalues: a1 (val), SetDevConsoleMinimized (upval)
                a1(SetDevConsoleMinimized(a1_2))
            end,
        }
    end
)(v1)