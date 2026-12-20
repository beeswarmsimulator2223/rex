-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreGuiCommon.CoreGuiCommon.Components.HealthBar
-- Decompile time: 7.71 ms

local StarterGui = game:GetService("StarterGui")
local CoreGuiCommon = script:FindFirstAncestor("CoreGuiCommon")
local Parent = CoreGuiCommon.Parent
local Constants = require(CoreGuiCommon.Constants)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local GetLocalHumanoidStore = (require(CoreGuiCommon.Stores)).GetLocalHumanoidStore
local View = Foundation.View
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation
local useTokens = Foundation.Hooks.useTokens
local HealthBarColors = Constants.HealthBarColors

local function getHealthBarColor(a1) -- Line: 25; upvalues: HealthBarColors (val)
    local v1, v2, v3

    if a1 <= HealthBarColors.Red.Fraction then
        return HealthBarColors.Red.Color
    end

    if HealthBarColors.Green.Fraction <= a1 then
        return HealthBarColors.Green.Color
    end

    local v4 = Vector3.new(0, 0, 0)
    local v5 = 0

    for i, j in HealthBarColors do
        v3 = Vector3.new(j.Color.R, j.Color.G, j.Color.B)
        v1 = a1 - j.Fraction

        if v1 == 0 then
            return Color3.new(v3.X, v3.Y, v3.Z)
        end

        v2 = 1 / (v1 * v1)
        v4 = v4 + v2 * v3
        v5 = v5 + v2
    end

    local v6 = v4 / v5

    return Color3.new(v6.X, v6.Y, v6.Z)
end

return React.memo(function(a1)
    -- Line: 54
    -- upvalues: StarterGui (val), useTokens (val), useDeviceOrientation (val), SignalsReact (val)
    -- upvalues: GetLocalHumanoidStore (val), React (val), Constants (val), Signals (val), View (val)
    -- upvalues: RobloxAppEnums (val), getHealthBarColor (val)
    -- types: a1: table
    local mockStarterGui = a1.mockStarterGui

    if not mockStarterGui then
        mockStarterGui = StarterGui
    end

    local v1 = useTokens()
    local v2 = useDeviceOrientation()
    local u10 = SignalsReact.useSignalState(GetLocalHumanoidStore)
    local v3, u19 = React.useState(mockStarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Health))
    local v4, u25 = React.useBinding(Constants.InitialHealth)
    local v5, u31 = React.useBinding(Constants.InitialHealth)
    local v6, u36 = React.useBinding(false)
    local v7 = React.joinBindings({v4, v5, v6}):map(function(a1) -- Line: 67
        local v1 = a1[1]
        local v2 = a1[2]
        local v3 = 1

        if a1[3] then
            return 0
        end

        if v2 > 0 then
            v3 = math.clamp(v1 / v2, 0, 1)
        end

        return v3
    end)
    local v8 = React.joinBindings({v4, v5}):map(function(a1) -- Line: 82; types: a1: table
        return a1[1] < a1[2]
    end)
    local v9 = {u10}

    React.useEffect(
        function()
            -- Line: 86
            -- upvalues: Signals (upval), u10 (val), u25 (val), Constants (upval), u31 (val), u36 (val)
            -- upvalues: mockStarterGui (val), u19 (val)
            local u3 = Signals.createEffect(function(a1)
                -- Line: 87
                -- upvalues: u10 (upval), u25 (upval), Constants (upval), u31 (upval), u36 (upval)
                local v1 = u10.getHealthValue(a1)
                u25(v1.health or Constants.InitialHealth)
                u31(v1.maxHealth or Constants.InitialHealth)
                u36(v1.isDead or false)
            end)
            local u9 = mockStarterGui.CoreGuiChangedSignal:Connect(function(a1, a2)
                -- Line: 96
                -- upvalues: u19 (upval)
                -- types: a2: boolean
                if a1 == Enum.CoreGuiType.Health or a1 == Enum.CoreGuiType.All then
                    u19(a2)
                end
            end)

            return function() -- Line: 103; upvalues: u3 (val), u9 (val)
                u3()
                u9:Disconnect()
            end
        end,
        v9
    )

    if v3 then
        return (React.createElement(
            View,
            {
                tag = "anchor-top-right position-top-right",
                testId = "health-bar",
                Visible = v8,
                Size = UDim2.fromOffset(if v2 ~= RobloxAppEnums.DeviceOrientationMode.Portrait then v1.Size.Size_3000 else v1.Size.Size_2000, v1.Size.Size_400),
                LayoutOrder = a1.layoutOrder,
            },
            {
                HealthBar = React.createElement(
                    View,
                    {
                        tag = "bg-surface-300 radius-medium size-full",
                        backgroundStyle = {
                            Transparency = 0.2,
                            Color3 = v1.Color.Extended.Gray.Gray_700.Color3,
                        },
                        stroke = {
                            Transparency = 0.2,
                            Thickness = v1.Stroke.Thicker,
                            BorderStrokePosition = Enum.BorderStrokePosition.Outer,
                        },
                        Position = UDim2.fromScale(0, 0.5),
                        AnchorPoint = Vector2.new(0, 0.5),
                    },
                    {
                        Fill = React.createElement(
                            View,
                            {
                                tag = "anchor-left-center radius-medium",
                                testId = "health-bar-fill",
                                backgroundStyle = v7:map(function(a1) -- Line: 138; upvalues: getHealthBarColor (upval)
                                    return {Transparency = 0, Color3 = getHealthBarColor(a1)}
                                end),
                                Size = v7:map(function(a1) -- Line: 144
                                    return UDim2.fromScale(a1, 1)
                                end),
                            }
                        ),
                    }
                ),
            }
        ))
    end

    return nil
end)