-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.FullscreenPageWithSafeArea
-- Decompile time: 8.96 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local Roact = require(Parent.Roact)
local RoactRodux = require(Parent.RoactRodux)
local getSafeAreaSize = require(Parent.InputUi).getSafeAreaSize
local IsVRAppBuild = require(Parent.AppCommonLib).IsVRAppBuild
local Constants = require(Parent.AppSystemBar).Constants
local v1 = Roact.PureComponent:extend("FullscreenPageWithSafeArea")
local useSignalState = require(Parent.SignalsReact).useSignalState
local Display = require(Parent.Display)
local Cryo = require(Parent.Cryo)
local FFlagExtendScrollingFramesBySafeInsets = require(Parent.SharedFlags).FFlagExtendScrollingFramesBySafeInsets
local u48 = game:DefineFastFlag("FixFullscreenPageDeviceSafePadding", false)

function v1.render(a1)
    -- Line: 19
    -- upvalues: u48 (val), Roact (val), FFlagExtendScrollingFramesBySafeInsets (val), getSafeAreaSize (val)
    -- upvalues: Display (val), IsVRAppBuild (val), Constants (val)
    local statusBarHeight = a1.props.statusBarHeight
    local screenSize = a1.props.screenSize
    local globalGuiInset = a1.props.globalGuiInset
    local BackgroundColor3 = a1.props.BackgroundColor3
    local BackgroundTransparency = a1.props.BackgroundTransparency
    local includeStatusBar = a1.props.includeStatusBar
    local includeBottomBar = a1.props.includeBottomBar
    local countSystemBarsOnce = if not u48 then nil else a1.props.countSystemBarsOnce
    local renderFullscreenBackground = a1.props.renderFullscreenBackground
    local v1 = a1.props[Roact.Children]
    local buttonRef = a1.props.buttonRef
    local deviceSafePadding = if not FFlagExtendScrollingFramesBySafeInsets then
        nil
    else
        a1.props.deviceSafePadding

    if screenSize.X ~= 0 and screenSize.Y ~= 0 then
        local v2 = getSafeAreaSize(screenSize, globalGuiInset)

        if FFlagExtendScrollingFramesBySafeInsets
            and u48
            and countSystemBarsOnce
            and Display.shouldUseDeviceSafeInsets then
            v2 = UDim2.fromOffset(screenSize.X - globalGuiInset.left - deviceSafePadding.left - deviceSafePadding.right, screenSize.Y - globalGuiInset.top - deviceSafePadding.top - deviceSafePadding.bottom)
        end

        local top = globalGuiInset.top
        local v3 = top + (FFlagExtendScrollingFramesBySafeInsets and deviceSafePadding.top or 0)
        local useFullScalePage = a1.props.useFullScalePage or IsVRAppBuild()

        if includeStatusBar then
            v2 = UDim2.new(0, v2.X.Offset, 0, v2.Y.Offset - statusBarHeight)
            v3 = v3 + statusBarHeight
        end

        if includeBottomBar then
            v2 = UDim2.new(0, v2.X.Offset, 0, v2.Y.Offset - Constants.BOTTOM_BAR_SIZE)
        end

        local createElement = Roact.createElement
        local v4 = {}
        local v5 = if not useFullScalePage then
            UDim2.new(0, -globalGuiInset.left - (FFlagExtendScrollingFramesBySafeInsets and deviceSafePadding.left or 0), 0, -globalGuiInset.top - (FFlagExtendScrollingFramesBySafeInsets and deviceSafePadding.top or 0))
        else
            UDim2.new(0, 0, 0, 0)
        v4.Position = v5
        v5 = if not useFullScalePage then
            UDim2.new(0, screenSize.X, 0, screenSize.Y)
        else
            UDim2.new(1, 0, 1, 0)
        v4.Size = v5
        v4.BackgroundColor3 = BackgroundColor3
        v4.BackgroundTransparency = BackgroundTransparency
        v4.Active = true
        v4.BorderSizePixel = 0
        v4.ClipsDescendants = not FFlagExtendScrollingFramesBySafeInsets
        v4[Roact.Ref] = buttonRef
        v5 = {Background = renderFullscreenBackground and renderFullscreenBackground(v3)}
        local createElement_2 = Roact.createElement
        local v6 = {BackgroundTransparency = 1}
        local v7 = if not useFullScalePage then
            UDim2.new(0, globalGuiInset.left + (FFlagExtendScrollingFramesBySafeInsets and deviceSafePadding.left or 0), 0, v3)
        else
            UDim2.new(0, 0, 0, 0)
        v6.Position = v7
        v6.Size = if not useFullScalePage then v2 else UDim2.new(1, 0, 1, 0)
        v6.ZIndex = if not renderFullscreenBackground then 1 else 2
        v5.SafeAreaFrame = createElement_2("Frame", v6, v1)

        return createElement("Frame", v4, v5)
    end

    return nil
end

local u54 = RoactRodux.connect(function(a1, a2) -- Line: 101
    return {
        statusBarHeight = a1.TopBar.statusBarHeight,
        screenSize = a1.ScreenSize,
        globalGuiInset = a1.GlobalGuiInset,
    }
end)(v1)

if FFlagExtendScrollingFramesBySafeInsets then
    return function(a1)
        -- Line: 110
        -- upvalues: useSignalState (val), Display (val), Cryo (val), Roact (val), u54 (val)
        return Roact.createElement(
            u54,
            (Cryo.Dictionary.join(
                a1,
                {
                    deviceSafePadding = useSignalState(Display.GetDisplayStore().getDeviceSafePadding),
                }
            ))
        )
    end
end

return u54