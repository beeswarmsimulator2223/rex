-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.Components.Overscan10ft.Edges
-- Decompile time: 13.58 ms

local CorePackages = game:GetService("CorePackages")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local u16 = settings():FindFirstChild("Game Options")
local UserInputService = game:GetService("UserInputService")
local u22 = nil

pcall(function() -- Line: 8; upvalues: u22 (ref)
    u22 = game:GetService("PlatformService")
end)

local Modules = game:GetService("CoreGui").RobloxGui.Modules
local React = require(CorePackages.Packages.React)
local Utility = require(Modules.Shell.Utility)
local ContextActionEvent = require(Modules.Shell.Components.ContextActionEvent)
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection
local RenderStep = require(Modules.Shell.Components.RenderStep)
local EngineFeature = game:GetEngineFeature("MigrateOverscanToGameBasicSettings")
local u65 = Vector2.new(0.85, 0.85)
local u69 = Vector2.new(0.9, 0.9)
local u73 = Vector2.new(1920, 1080)
local u77 = Vector2.new(0, 0)

local function EdgeImage(a1) -- Line: 28; upvalues: React (val)
    return React.createElement(
        "ImageLabel",
        {
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/Shell/ScreenAdjustment/ScreenAdjustmentArrow.png",
            Size = UDim2.new(0, 95, 0, 95),
            Position = a1.Position,
            AnchorPoint = a1.AnchorPoint,
            Rotation = a1.Rotation,
        }
    )
end

local v1 = React.Component:extend("Edges")

function v1.init(a1)
    -- Line: 41
    -- upvalues: Utility (val), u65 (val), u73 (val), u77 (val), EngineFeature (val), UserGameSettings (val), u16 (val)
    -- upvalues: u69 (val), UserInputService (val)
    local function getCurrentEdgePercent(a1) -- Line: 42; upvalues: Utility (upval), u65 (upval)
        return Utility.ClampVector2(u65, Vector2.new(1, 1), a1)
    end

    local function getCurrentEdgeSize(a1) -- Line: 46; upvalues: u73 (upval), Utility (upval), u77 (upval)
        local v1 = a1 * u73
        return Utility.ClampVector2(u77, u73, Vector2.new(Utility.Round(v1.X / 2), Utility.Round(v1.Y / 2)) * 2)
    end

    function a1.onAdjustThumbstick(a1_2, a2, a3) -- Line: 52; upvalues: a1 (val), Utility (upval)
        a1._stickPosition = Utility.GamepadLinearToCurve(Vector2.new(a3.Position.X, -a3.Position.Y), 0.2)
    end

    function a1.onAccept()
        -- Line: 56
        -- upvalues: EngineFeature (upval), UserGameSettings (upval), a1 (val), u16 (upval)
        pcall(function()
            -- Line: 57
            -- upvalues: EngineFeature (upval), UserGameSettings (upval), a1 (upval), u16 (upval)
            if EngineFeature then
                UserGameSettings.Overscan = Vector2.new(math.min(1, a1._edgePercent.X), (math.min(1, a1._edgePercent.Y)))
                return
            end

            u16.OverscanPX = math.min(1, a1._edgePercent.X)
            u16.OverscanPY = math.min(1, a1._edgePercent.Y)
        end)

        if a1.props.onSetEdges then
            a1.props.onSetEdges()
        end
    end

    function a1.onRenderStep() -- Line: 73; upvalues: a1 (val), u77 (upval), Utility (upval), u65 (upval), u73 (upval)
        local v1 = tick()

        if a1._lastUpdate then
            if a1._stickPosition == u77 then
                a1._acceleration = 1
            else
                local v2 = v1 - a1._lastUpdate
                local v3 = a1._stickPosition * a1._acceleration * v2 * 0.05
                    + a1._edgePercent
                a1._edgePercent = Utility.ClampVector2(u65, Vector2.new(1, 1), v3)
                a1._acceleration = math.min(a1._acceleration + v2 * 1, 3)
                v3 = {}
                local v4 = a1._edgePercent * u73
                local v5 = Vector2.new(Utility.Round(v4.X / 2), Utility.Round(v4.Y / 2))
                    * 2
                v3.currentSize = Utility.ClampVector2(u77, u73, v5)

                a1:setState(v3)
            end
        end

        a1._lastUpdate = v1
    end

    function a1.onSuspended()
        -- Line: 92
        -- upvalues: EngineFeature (upval), UserGameSettings (upval), a1 (val), u16 (upval)
        pcall(function()
            -- Line: 93
            -- upvalues: EngineFeature (upval), UserGameSettings (upval), a1 (upval), u16 (upval)
            if EngineFeature then
                UserGameSettings.Overscan = Vector2.new(a1._lastSavedOverscan.X, a1._lastSavedOverscan.Y)
                return
            end

            u16.OverscanPX = a1._lastSavedOverscan.X
            u16.OverscanPY = a1._lastSavedOverscan.Y
        end)
    end

    local u17 = Utility.ClampVector2(u65, Vector2.new(1, 1), u69)
    local v1 = u17 * u73
    local v2 = Vector2.new(Utility.Round(v1.X / 2), Utility.Round(v1.Y / 2))
        * 2
    local u40 = Utility.ClampVector2(u77, u73, v2)

    if (UserInputService:GetPlatform()) == Enum.Platform.XBoxOne then
        pcall(function()
            -- Line: 106
            -- upvalues: EngineFeature (upval), UserGameSettings (upval), u17 (ref), Utility (upval), u65 (upval)
            -- upvalues: u40 (ref), u73 (upval), u77 (upval), a1 (val), u16 (upval)
            local v1, v2, v3

            if EngineFeature then
                if 0 < UserGameSettings.Overscan.x and 0 < UserGameSettings.Overscan.y then
                    u17 = Vector2.new(UserGameSettings.Overscan.x, UserGameSettings.Overscan.y)
                    v1 = u17
                    u17 = Utility.ClampVector2(u65, Vector2.new(1, 1), v1)
                    v2 = u17 * u73
                    v3 = Vector2.new(Utility.Round(v2.X / 2), Utility.Round(v2.Y / 2))
                        * 2
                    u40 = Utility.ClampVector2(u77, u73, v3)
                    a1._lastSavedOverscan = Vector2.new(UserGameSettings.Overscan.x, UserGameSettings.Overscan.y)
                    UserGameSettings.Overscan = Vector2.new(1, 1)

                    return
                end

                return
            end

            if 0 < u16.OverscanPX and 0 < u16.OverscanPY then
                u17 = Vector2.new(u16.OverscanPX, u16.OverscanPY)
                v1 = u17
                u17 = Utility.ClampVector2(u65, Vector2.new(1, 1), v1)
                v2 = u17 * u73
                v3 = Vector2.new(Utility.Round(v2.X / 2), Utility.Round(v2.Y / 2))
                    * 2
                u40 = Utility.ClampVector2(u77, u73, v3)
                a1._lastSavedOverscan = Vector2.new(u16.OverscanPX, u16.OverscanPY)
                u16.OverscanPX = 1
                u16.OverscanPY = 1
            end
        end)
    end

    a1._stickPosition = u77
    a1._edgePercent = u17
    a1._lastUpdate = nil
    a1._acceleration = 1
    a1._seenAPressed = false
    a1.state = {currentSize = u40}
end

function v1.render(a1)
    -- Line: 145
    -- upvalues: React (val), EdgeImage (val), RenderStep (val), ContextActionEvent (val), u22 (ref)
    -- upvalues: ExternalEventConnection (val)
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, a1.state.currentSize.X, 0, a1.state.currentSize.Y),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
        },
        {
            SelectionImage = React.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    Image = "rbxasset://textures/ui/Shell/ScreenAdjustment/ScreenRangeOverlay.png",
                    Size = UDim2.new(1, 2, 1, 2),
                    Position = UDim2.new(0, -1, 0, -1),
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(21, 21, 41, 41),
                }
            ),
            TopLeft = React.createElement(
                EdgeImage,
                {
                    Rotation = 0,
                    Position = UDim2.new(0, 0, 0, 0),
                    AnchorPoint = Vector2.new(0, 0),
                }
            ),
            TopRight = React.createElement(
                EdgeImage,
                {
                    Rotation = 90,
                    Position = UDim2.new(1, 0, 0, 0),
                    AnchorPoint = Vector2.new(1, 0),
                }
            ),
            BottomRight = React.createElement(
                EdgeImage,
                {
                    Rotation = 180,
                    Position = UDim2.new(1, 0, 1, 0),
                    AnchorPoint = Vector2.new(1, 1),
                }
            ),
            BottomLeft = React.createElement(
                EdgeImage,
                {
                    Rotation = 270,
                    Position = UDim2.new(0, 0, 1, 0),
                    AnchorPoint = Vector2.new(0, 1),
                }
            ),
            Render = React.createElement(
                RenderStep,
                {
                    name = "UpdateAdjustmentScreen",
                    priority = Enum.RenderPriority.Input.Value,
                    callback = a1.onRenderStep,
                }
            ),
            AdjustConnectorThumbstick = React.createElement(
                ContextActionEvent,
                {
                    name = "ThumbstickAdjustmentScreen",
                    callback = a1.onAdjustThumbstick,
                    binds = {Enum.KeyCode.Thumbstick2},
                }
            ),
            SuspendedCn = u22
                and React.createElement(
                    ExternalEventConnection,
                    {event = u22.Suspended, callback = a1.onSuspended}
                ),
        }
    )
end

return v1