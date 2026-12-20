-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive
-- Decompile time: 7.83 ms

local Responsive = require(script.Responsive)
local React = require(script.Parent.React)
local StandardBreakpoints = require(script.CommonConfigs.StandardBreakpoints)
local ContainerRef = require(script.Context.ContainerRef)
local FindFirstAncestorWithTag = require(script.FindFirstAncestorWithTag)
local useResponsiveImpl = require(script.Hooks.useResponsiveImpl)
local InputMode = require(script.InputMode)
local UIScaleOptions = require(script.UIScaleOptions)
local HardwareSafeAreaInsets = require(script.HardwareSafeAreaInsets)
local useDeviceInsets = require(script.Hooks.useDeviceInsets)
local GetInputModeStore = require(script.Stores.GetInputModeStore)
local useIsInFullScreen = require(script.Hooks.useIsInFullScreen)
local useIsSpatial = require(script.Hooks.useIsSpatial)
local useLastInput = require(script.Hooks.useLastInput)
local usePreferredInput = require(script.Hooks.usePreferredInput)
local getVirtualResolutionScale = require(script.getVirtualResolutionScale)
local getIsCompactTouch = require(script.getIsCompactTouch)

function breakpointCompare(a1, a2) -- Line: 26; upvalues: StandardBreakpoints (val), Responsive (val)
    local keyIndex = StandardBreakpoints.keyIndex

    if a1 ~= Responsive.DefaultKey
        and a2 ~= Responsive.DefaultKey
        and keyIndex[a1] ~= nil
        and keyIndex[a2] ~= nil then
        local v1 = keyIndex[a1]
        return keyIndex[a2] <= v1
    end

    return false
end

function ResponsiveProvider(a1) -- Line: 34; upvalues: React (val), ContainerRef (val)
    return React.createElement(
        ContainerRef.Provider,
        {value = React.useRef(nil)},
        a1.children
    )
end

return {
    UIScaleOptions = UIScaleOptions,
    HardwareSafeAreaInsets = HardwareSafeAreaInsets,
    useDeviceInsets = useDeviceInsets,
    Keys = StandardBreakpoints.Enum,
    Input = InputMode.Enum,
    BreakpointConfig = StandardBreakpoints,
    DefaultKey = Responsive.DefaultKey,
    ContainerRef = ContainerRef,
    ResponsiveProvider = ResponsiveProvider,
    ResponsiveContainerFrame = function(a1) -- Line: 41; upvalues: React (val), ContainerRef (val)
        local v1 = React.useContext(ContainerRef)
        local createElement = React.createElement
        local v2 = {
            BackgroundTransparency = 1,
            Visible = false,
            ZIndex = if not a1 then -100 else if not a1.ZIndex then -100 else a1.ZIndex,
        }
        local Size = if not a1 then
            UDim2.new(1, 0, 1, 0)
        else
            if not a1.Size then UDim2.new(1, 0, 1, 0) else a1.Size
        v2.Size = Size
        v2.ref = v1

        return createElement("Frame", v2)
    end,
    FindFirstAncestorWithTag = FindFirstAncestorWithTag,
    useBreakpointX = useResponsiveImpl,
    useBreakpointXOrLarger = function(a1) -- Line: 65; upvalues: useResponsiveImpl (val)
        return useResponsiveImpl(
            function(a1_2) -- Line: 66; upvalues: a1 (val)
                return breakpointCompare(a1_2, a1)
            end,
            nil
        )
    end,
    useBreakpointXOrSmaller = function(a1) -- Line: 70; upvalues: useResponsiveImpl (val)
        return useResponsiveImpl(
            function(a1_2) -- Line: 71; upvalues: a1 (val)
                return breakpointCompare(a1, a1_2)
            end,
            nil
        )
    end,
    useBreakpointY = function() -- Line: 75; upvalues: useResponsiveImpl (val)
        return useResponsiveImpl(nil, nil, "Y")
    end,
    useBreakpointYOrLarger = function(a1) -- Line: 78; upvalues: useResponsiveImpl (val)
        return useResponsiveImpl(
            function(a1_2) -- Line: 79; upvalues: a1 (val)
                return breakpointCompare(a1_2, a1)
            end,
            nil,
            "Y"
        )
    end,
    useBreakpointYOrSmaller = function(a1) -- Line: 83; upvalues: useResponsiveImpl (val)
        return useResponsiveImpl(
            function(a1_2) -- Line: 84; upvalues: a1 (val)
                return breakpointCompare(a1, a1_2)
            end,
            nil,
            "Y"
        )
    end,
    useOrientation = function() -- Line: 88; upvalues: useResponsiveImpl (val)
        return useResponsiveImpl(nil, nil, "Orientation")
    end,
    useResponsive = function(a1) -- Line: 91; upvalues: useResponsiveImpl (val)
        return useResponsiveImpl(nil, a1)
    end,
    usePreferredInput = usePreferredInput,
    useLastInput = useLastInput,
    useIsInFullScreen = useIsInFullScreen,
    useIsSpatial = useIsSpatial,
    bindContainer = Responsive.bindContainer,
    ["jest.config"] = script["jest.config"],
    getVirtualResolutionScale = getVirtualResolutionScale,
    GetInputModeStore = GetInputModeStore,
    getIsCompactTouch = getIsCompactTouch,
}