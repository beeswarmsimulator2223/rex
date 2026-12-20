-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Components.AppShortcutBar
-- Decompile time: 4.38 ms

local UserInputService = game:GetService("UserInputService")
local AppShortcutBar_2 = script:FindFirstAncestor("AppShortcutBar")
local Parent = AppShortcutBar_2.Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local UIBlox = require(Parent.UIBlox)
local useFocusedTextBox = require(Parent.FocusNavigationUtils).useFocusedTextBox
local ShortcutBar = UIBlox.App.Navigation.ShortcutBar
local u32 = game:DefineFastFlag("DisableAppShortcutBarAndroidTV", false)
local FFlagEnableStickyShortcutBarOnAllPlatformsIxpEnabled = require(AppShortcutBar_2.Flags).FFlagEnableStickyShortcutBarOnAllPlatformsIxpEnabled
local FFlagUnifyShortcutBarUnifiedIXPExposure = require(Parent.SharedFlags).FFlagUnifyShortcutBarUnifiedIXPExposure
local useStickyShortcutBarExposureLogging = require(AppShortcutBar_2.Hooks.useStickyShortcutBarExposureLogging)

function AppShortcutBar(a1)
    -- Line: 25
    -- upvalues: useFocusedTextBox (val), Responsive (val), React (val), UserInputService (val), u32 (val)
    -- upvalues: FFlagEnableStickyShortcutBarOnAllPlatformsIxpEnabled (val)
    -- upvalues: FFlagUnifyShortcutBarUnifiedIXPExposure (val), useStickyShortcutBarExposureLogging (val)
    -- upvalues: ShortcutBar (val)
    -- types: a1: table
    local Position = if not a1.Position then UDim2.fromScale(0.5, 0) else a1.Position
    local AnchorPoint = if not a1.AnchorPoint then Vector2.new(0.5, 0) else a1.AnchorPoint
    local v1 = useFocusedTextBox()
    local u18 = Responsive.useLastInput()
    local useState = React.useState
    local v2 = true

    if u18 == Responsive.Input.Directional then
        v2 = UserInputService:GamepadSupports(UserInputService:GetLastInputType(), Enum.KeyCode.Thumbstick1)
    end

    local v3, u37 = useState(v2)

    if u32 then
        local v4 = {u18}
        React.useEffect(
            function() -- Line: 36; upvalues: UserInputService (upval), u37 (val), u18 (val), Responsive (upval)
                local u5 = UserInputService.LastInputTypeChanged:Connect(function()
                    -- Line: 37
                    -- upvalues: u37 (upval), u18 (upval), Responsive (upval), UserInputService (upval)
                    local v1 = u37
                    local v2 = true

                    if u18 == Responsive.Input.Directional then
                        v2 = UserInputService:GamepadSupports(UserInputService:GetLastInputType(), Enum.KeyCode.Thumbstick1)
                    end

                    v1(v2)
                end)
                return function() -- Line: 46; upvalues: u5 (val)
                    u5:Disconnect()
                end
            end,
            v4
        )
    end

    local v5 = false

    if #a1.items > 0 then
        v5 = not v1 and (not u32 or v3)
    end

    local v6 = not Responsive.useBreakpointXOrSmaller(Responsive.Keys.Small)
    local v7 = Responsive.useBreakpointYOrSmaller(Responsive.Keys.XSmall)
    v5 = v5 and v6 and not v7

    if FFlagEnableStickyShortcutBarOnAllPlatformsIxpEnabled and not FFlagUnifyShortcutBarUnifiedIXPExposure then
        useStickyShortcutBarExposureLogging(v5)
    end

    local createElement = React.createElement
    local v8 = {BackgroundTransparency = 1, Position = UDim2.fromScale(0, 0)}
    local Size = if not a1.Size then UDim2.fromScale(1, 1) else a1.Size
    v8.Size = Size

    return createElement(
        "Frame",
        v8,
        if not v5 then
            nil
        else
            React.createElement(
                ShortcutBar,
                {items = a1.items, position = Position, anchorPoint = AnchorPoint}
            )
    )
end

return AppShortcutBar