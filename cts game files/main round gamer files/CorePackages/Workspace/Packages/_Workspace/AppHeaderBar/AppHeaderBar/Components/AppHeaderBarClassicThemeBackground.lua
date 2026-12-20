-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppHeaderBar.AppHeaderBar.Components.AppHeaderBarClassicThemeBackground
-- Decompile time: 20.41 ms

local GuiService = game:GetService("GuiService")
local Workspace = game:GetService("Workspace")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local AppNavBar = require(Parent_2.AppNavBar)
local Foundation = require(Parent_2.Foundation)
local React = require(Parent_2.React)
local Responsive = require(Parent_2.Responsive)
local SignalsReact = require(Parent_2.SignalsReact)
local FFlagSplitPaneFixClassicThemeHeader = require(Parent_2.SharedFlags).FFlagSplitPaneFixClassicThemeHeader
local FFlagClassicThemeHeaderGradientFromTokens = require(Parent.Flags.FFlagClassicThemeHeaderGradientFromTokens)
local SplitPane = if not FFlagSplitPaneFixClassicThemeHeader then nil else require(Parent_2.SplitPane)
local SplitPaneStore = if not FFlagSplitPaneFixClassicThemeHeader then nil else SplitPane.SplitPaneStore
local useNavBarPlacement = AppNavBar.useNavBarPlacement
local useNavBarSize = AppNavBar.useNavBarSize
local Placement = AppNavBar.Placement
local useTokens = Foundation.Hooks.useTokens
local Image = Foundation.Image
local View = Foundation.View

local function getScreenWidth() -- Line: 41; upvalues: Workspace (val), GuiService (val)
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera then
        return CurrentCamera.ViewportSize.X
    end

    return GuiService:GetScreenResolution().X
end

return React.memo(function(a1)
    -- Line: 46
    -- upvalues: useTokens (val), Responsive (val), useNavBarPlacement (val), useNavBarSize (val), Placement (val)
    -- upvalues: FFlagSplitPaneFixClassicThemeHeader (val), SplitPaneStore (val), SignalsReact (val), SplitPane (val)
    -- upvalues: React (val), Workspace (val), GuiService (val), View (val)
    -- upvalues: FFlagClassicThemeHeaderGradientFromTokens (val), Image (val)
    -- types: a1: table
    local u42, v1
    local v2 = useTokens()
    local u5 = Responsive.useDeviceInsets()
    local v3 = useNavBarPlacement()
    local v4 = useNavBarSize()
    local u13 = if v3 ~= Placement.Left then 0 else v4
    local u28 = nil
    local u34 = nil

    if FFlagSplitPaneFixClassicThemeHeader then
        v1 = SplitPaneStore.getStore()
        u28 = (SignalsReact.useSignalState(v1.getSupportPaneModeIfActive))
            == SplitPane.SupportPaneMode.Normal
        u34 = SignalsReact.useSignalState(v1.getContentRegionRect)
    end

    v1, u42 = React.useBinding(UDim2.fromOffset(0, 0))
    local v5, u50 = React.useBinding(UDim2.fromOffset(0, 0))
    local u54 = React.useRef(nil)
    local useCallback = React.useCallback
    local v6 = {}
    local containerRef = a1.containerRef
    local left = u5.left
    local top = u5.top
    local right = u5.right
    v6[1] = u13
    v6[2] = containerRef
    v6[3] = left
    v6[4] = top
    v6[5] = right
    v6[6] = if not FFlagSplitPaneFixClassicThemeHeader then nil else u28
    v6[7] = if not FFlagSplitPaneFixClassicThemeHeader then nil else u34
    local u102 = useCallback(
        function(a1_2)
            -- Line: 71
            -- upvalues: u54 (val), a1 (val), u5 (val), u13 (val), FFlagSplitPaneFixClassicThemeHeader (upval)
            -- upvalues: u28 (ref), u34 (ref), Workspace (upval), GuiService (upval), u42 (val), u50 (val)
            -- types: a1_2: userdata?
            local v1

            if not a1_2 then
                return
            end

            u54.current = a1_2
            local current = a1.containerRef.current

            if not current then
                return
            end

            local v2 = Vector2.new(-u5.left + u13, -u5.top)
            local v3 = v2 - a1_2.AbsolutePosition

            if not FFlagSplitPaneFixClassicThemeHeader or not u28 or not u34 then
                local CurrentCamera = Workspace.CurrentCamera
                local X = if not CurrentCamera then
                    GuiService:GetScreenResolution().X
                else
                    CurrentCamera.ViewportSize.X
                v1 = X + u5.left + u5.right - u13
            else
                v1 = u34.Max.X - v2.X
            end

            local v4 = current.AbsolutePosition.Y + current.AbsoluteSize.Y - v2.Y
            u42(UDim2.fromOffset(a1_2.Position.X.Offset + v3.X, a1_2.Position.Y.Offset + v3.Y))
            u50(UDim2.fromOffset(v1, v4))
        end,
        v6
    )
    local useEffect = React.useEffect
    local v7 = {a1.containerRef, u102}

    useEffect(
        function() -- Line: 109; upvalues: u102 (val), u54 (val), Workspace (upval), a1 (val)
            u102(u54.current)

            local v1 = {}
            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera then
                table.insert(v1, (CurrentCamera:GetPropertyChangedSignal("ViewportSize")))
            end

            local current = a1.containerRef.current

            if current then
                table.insert(v1, (current:GetPropertyChangedSignal("AbsolutePosition")))
                table.insert(v1, (current:GetPropertyChangedSignal("AbsoluteSize")))
            end

            local u32 = {}

            for i, j in v1 do
                table.insert(
                    u32,
                    (j:Connect(function() -- Line: 127; upvalues: u102 (upval), u54 (upval)
                        u102(u54.current)
                    end))
                )
            end

            return function() -- Line: 133; upvalues: u32 (val)
                for i, j in u32 do
                    j:Disconnect()
                end
            end
        end,
        v7
    )

    return (React.createElement(
        View,
        {tag = "size-0", ZIndex = -1},
        {
            Background = React.createElement(
                View,
                {
                    tag = "clip",
                    testId = "--app-header-bar-classic-theme-background",
                    Position = v1,
                    Size = v5,
                    backgroundStyle = v2.Color.Extended.White.White_100,
                    ref = u102,
                },
                {
                    Gradient = React.createElement(
                        "UIGradient",
                        {
                            Rotation = 90,
                            Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, if not FFlagClassicThemeHeaderGradientFromTokens then a1.config.gradientColor else v2.Color.Common.NavigationBar.Color3),
                                ColorSequenceKeypoint.new(0.33, if not FFlagClassicThemeHeaderGradientFromTokens then a1.config.gradientColor else v2.Color.Common.NavigationBar.Color3),
                                (ColorSequenceKeypoint.new(1, v2.Color.Surface.Surface_0.Color3)),
                            }),
                        }
                    ),
                    CenterImage = React.createElement(
                        Image,
                        {
                            tag = "position-top-center anchor-top-center size-full",
                            Image = a1.config.centerImage,
                            ScaleType = Enum.ScaleType.Stretch,
                            sizeConstraint = {
                                MinSize = Vector2.new(960, 0),
                                MaxSize = Vector2.new(1920, (1 / 0)),
                            },
                        }
                    ),
                }
            ),
        }
    ))
end)