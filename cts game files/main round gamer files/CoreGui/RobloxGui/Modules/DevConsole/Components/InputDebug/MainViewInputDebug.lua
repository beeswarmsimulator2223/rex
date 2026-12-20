-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.InputDebug.MainViewInputDebug
-- Decompile time: 9.15 ms

local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local Parent_2 = script.Parent.Parent
local UtilAndTab = require(Parent_2.UtilAndTab)
local InputDebugApi = require(script.Parent.InputDebugApi)
local InputDebugUtils = require(script.Parent.InputDebugUtils)
local InputEnumerationContent = require(script.Parent.InputEnumerationContent)
local InputInspectionContent = require(script.Parent.InputInspectionContent)
local MainRowPadding = (require(script.Parent.Parent.Parent.Constants)).GeneralFormatting.MainRowPadding
local u53 = {{id = "Enumeration", text = "Enumeration"}, {id = "Inspection", text = "Inspection"}}
local u56 = {Keyboard = {}, Mouse = {}, Gamepad = {}}

local function keepIfEqual(a1) -- Line: 38; upvalues: InputDebugUtils (val)
    return function(a1_2) -- Line: 39; upvalues: InputDebugUtils (upval), a1 (val); types: a1_2: userdata
        if InputDebugUtils.deepEqual(a1_2, a1) then
            return a1_2
        end

        return a1
    end
end

return function(a1)
    -- Line: 44
    -- upvalues: InputDebugApi (val), RunService (val), React (val), u56 (val), InputDebugUtils (val)
    -- upvalues: InputEnumerationContent (val), InputInspectionContent (val), MainRowPadding (val), UtilAndTab (val)
    -- upvalues: Foundation (val), u53 (val)
    -- types: a1: table
    local inputDebugApi = a1.inputDebugApi

    if not inputDebugApi then
        inputDebugApi = InputDebugApi
    end

    local runService = a1.runService

    if not runService then
        runService = RunService
    end

    local Enumeration, Enumeration_2 = React.useState("Enumeration")
    local v1, u15 = React.useState({})
    local v2, u20 = React.useState(u56)
    local v3, u25 = React.useState(0)
    local u29 = React.useRef(nil)

    React.useEffect(
        function() -- Line: 54; upvalues: u29 (val), u25 (val)
            local current = u29.current
            local u17 = nil

            if current then
                u25(current.Size.Y.Offset)

                u17 = (current:GetPropertyChangedSignal("Size")):Connect(function()
                    -- Line: 58
                    -- upvalues: u25 (upval), current (val)
                    u25(current.Size.Y.Offset)
                end)
            end

            return function() -- Line: 64; upvalues: u17 (ref)
                if u17 then
                    u17:Disconnect()
                end
            end
        end,
        {}
    )

    local v4 = {inputDebugApi}
    React.useEffect(
        function() -- Line: 71; upvalues: inputDebugApi (val)
            inputDebugApi.setMonitoringEnabled(true)
            return function() -- Line: 73; upvalues: inputDebugApi (upval)
                inputDebugApi.setMonitoringEnabled(false)
            end
        end,
        v4
    )

    v4 = {inputDebugApi, runService, Enumeration}
    React.useEffect(
        function()
            -- Line: 79
            -- upvalues: Enumeration (val), u15 (val), inputDebugApi (val), InputDebugUtils (upval), u20 (val)
            -- upvalues: runService (val)
            local v1

            local function poll()
                -- Line: 80
                -- upvalues: Enumeration (upval), u15 (upval), inputDebugApi (upval), InputDebugUtils (upval)
                -- upvalues: u20 (upval)
                local v1

                if Enumeration == "Enumeration" then
                    v1 = u15
                    local u4 = inputDebugApi.getDevices()

                    v1(function(a1) -- Line: 39; upvalues: InputDebugUtils (upval), u4 (val); types: a1: userdata
                        if InputDebugUtils.deepEqual(a1, u4) then
                            return a1
                        end

                        return u4
                    end)

                    return
                end

                if Enumeration == "Inspection" then
                    v1 = u20
                    local u11 = inputDebugApi.getStates()

                    v1(function(a1) -- Line: 39; upvalues: InputDebugUtils (upval), u11 (val); types: a1: userdata
                        if InputDebugUtils.deepEqual(a1, u11) then
                            return a1
                        end

                        return u11
                    end)
                end
            end

            if Enumeration == "Enumeration" then
                v1 = u15
                local u5 = inputDebugApi.getDevices()

                v1(function(a1) -- Line: 39; upvalues: InputDebugUtils (upval), u5 (val); types: a1: userdata
                    if InputDebugUtils.deepEqual(a1, u5) then
                        return a1
                    end

                    return u5
                end)
            elseif Enumeration == "Inspection" then
                v1 = u20
                local u12 = inputDebugApi.getStates()

                v1(function(a1) -- Line: 39; upvalues: InputDebugUtils (upval), u12 (val); types: a1: userdata
                    if InputDebugUtils.deepEqual(a1, u12) then
                        return a1
                    end

                    return u12
                end)
            end

            local u15_2 = 0
            local u21 = runService.Heartbeat:Connect(function(a1)
                -- Line: 89
                -- upvalues: u15_2 (ref), Enumeration (upval), u15 (upval), inputDebugApi (upval)
                -- upvalues: InputDebugUtils (upval), u20 (upval)
                -- types: a1: number
                local v1
                u15_2 = u15_2 + a1

                if Enumeration == "Enumeration" and not (u15_2 >= 0.5) then
                    return
                end

                u15_2 = 0

                if Enumeration == "Enumeration" then
                    v1 = u15
                    local u11 = inputDebugApi.getDevices()

                    v1(function(a1) -- Line: 39; upvalues: InputDebugUtils (upval), u11 (val); types: a1: userdata
                        if InputDebugUtils.deepEqual(a1, u11) then
                            return a1
                        end

                        return u11
                    end)

                    return
                end

                if Enumeration == "Inspection" then
                    v1 = u20
                    local u18 = inputDebugApi.getStates()

                    v1(function(a1) -- Line: 39; upvalues: InputDebugUtils (upval), u18 (val); types: a1: userdata
                        if InputDebugUtils.deepEqual(a1, u18) then
                            return a1
                        end

                        return u18
                    end)
                end
            end)

            return function() -- Line: 96; upvalues: u21 (val)
                u21:Disconnect()
            end
        end,
        v4
    )

    local v5 = React.useCallback(
        function(a1) -- Line: 101; upvalues: Enumeration_2 (val)
            Enumeration_2(a1)
        end,
        {}
    )
    local v6 = nil

    if Enumeration == "Enumeration" then
        v6 = React.createElement(
            InputEnumerationContent,
            {devices = v1}
        )
    elseif Enumeration == "Inspection" then
        v6 = React.createElement(
            InputInspectionContent,
            {keys = v2.Keyboard, mice = v2.Mouse, gamepads = v2.Gamepad}
        )
    end

    local size = a1.size
    local createElement_3 = React.createElement
    local v7 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                Padding = UDim.new(0, MainRowPadding),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        UtilAndTab = React.createElement(
            UtilAndTab,
            {
                layoutOrder = 1,
                windowWidth = size.X.Offset,
                formFactor = a1.formFactor,
                tabList = a1.tabList,
                refForParent = u29,
                onHeightChanged = u25,
            }
        ),
    }
    local v8 = false

    if v3 > 0 then
        v8 = React.createElement(
            "Frame",
            {LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, -v3)},
            {
                Foundation = React.createElement(
                    Foundation.FoundationProvider,
                    {colorMode = Foundation.Enums.ColorMode.Dark},
                    {
                        Layout = React.createElement(
                            Foundation.View,
                            {tag = "col gap-small size-full"},
                            {
                                Subtabs = React.createElement(
                                    Foundation.SegmentedControl,
                                    {
                                        testId = "InputDebugSubtabs",
                                        LayoutOrder = 1,
                                        segments = u53,
                                        value = Enumeration,
                                        onActivated = v5,
                                        size = Foundation.Enums.InputSize.Small,
                                    }
                                ),
                                Content = React.createElement(
                                    "ScrollingFrame",
                                    {
                                        LayoutOrder = 2,
                                        BackgroundTransparency = 1,
                                        BorderSizePixel = 0,
                                        ScrollBarThickness = 8,
                                        Size = UDim2.fromScale(1, 0),
                                        VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
                                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                                        CanvasSize = UDim2.new(),
                                    },
                                    {
                                        Fill = React.createElement(
                                            "UIFlexItem",
                                            {FlexMode = Enum.UIFlexMode.Fill}
                                        ),
                                        Body = v6,
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end

    v7.Body = v8

    return createElement_3(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 3, Size = size},
        v7
    )
end