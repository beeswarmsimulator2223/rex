-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.createTeamCreateFreeCamera
-- Decompile time: 62.09 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FFlagBuildExperienceWorldJoystick = require(Parent.SharedFlags).FFlagBuildExperienceWorldJoystick

require(BuildExperience.WorldTouchControls.createWorldTouchInput)

local joystickMath = require(BuildExperience.WorldTouchControls.joystickMath)
local viewerCameraMath = require(BuildExperience.ViewerCamera.viewerCameraMath)
local viewerWorldRaycast = require(BuildExperience.ViewerCamera.viewerWorldRaycast)
local u26 = {}

function u26.pick(a1, a2) -- Line: 59; upvalues: viewerWorldRaycast (val); types: a1: userdata, a2: userdata
    local v1 = viewerWorldRaycast(a1, workspace, a2)

    if v1 == nil then
        return nil
    end

    return {position = v1.Position, normal = v1.Normal, part = v1.Instance}
end

function u26.getRayDirection(a1, a2) -- Line: 66; types: a1: userdata, a2: userdata
    return a1:ScreenPointToRay(a2.X, a2.Y).Direction.Unit
end

local function createInputAction(a1, a2, a3, a4) -- Line: 92; types: a1: userdata, a2: string, a4: table
    local Down, InputBinding, KeyCode, Left, PrimaryModifier, Right, Up, Vector2Scale
    local InputAction = Instance.new("InputAction")
    InputAction.Name = a2
    InputAction.Type = a3
    local v1 = nil
    local v2 = nil

    for i, j in a4, v1, v2 do
        InputBinding = Instance.new("InputBinding")
        KeyCode = j.KeyCode or Enum.KeyCode.None
        InputBinding.KeyCode = KeyCode
        PrimaryModifier = j.PrimaryModifier or Enum.KeyCode.None
        InputBinding.PrimaryModifier = PrimaryModifier
        Up = j.Up or Enum.KeyCode.None
        InputBinding.Up = Up
        Down = j.Down or Enum.KeyCode.None
        InputBinding.Down = Down
        Left = j.Left or Enum.KeyCode.None
        InputBinding.Left = Left
        Right = j.Right or Enum.KeyCode.None
        InputBinding.Right = Right
        Vector2Scale = j.Vector2Scale or Vector2.one
        InputBinding.Vector2Scale = Vector2Scale
        InputBinding.Parent = InputAction
    end

    InputAction.Parent = a1

    return InputAction
end

local function getFocusCFrame(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 116
    -- types: a1: vector, a2: number, a3: CFrame?, a4: userdata, a5: number, a6: userdata?, a7: boolean
    local Rotation = CFrame.lookAt(Vector3.new(0.5, 0.5, 1), (Vector3.new(0, 0, 0))).Rotation

    if a3 ~= nil and not (a4.X <= 1) and not (a4.Y <= 1) then
        local Width = a3.Width
        local Height = a3.Height

        if not (Width <= 1) and not (Height <= 1) then
            local v1 = math.min(32, Width / 4, Height / 4)
            local v2 = math.tan((math.rad(a5)) / 2) * 2 / a4.Y
            local v3 = (a3.Min.X + v1 - a4.X / 2) * v2
            local v4 = (a3.Max.X - v1 - a4.X / 2) * v2
            local v5 = (a4.Y / 2 - a3.Max.Y + v1) * v2
            local v6 = (a4.Y / 2 - a3.Min.Y - v1) * v2
            local v7 = (v3 + v4) / 2
            local v8 = (v5 + v6) / 2
            local v9 = math.max(10, a2 * math.sqrt(1 + v3 * v3) / (v7 - v3), a2 * math.sqrt(1 + v4 * v4) / (v4 - v7), a2 * math.sqrt(1 + v5 * v5) / (v8 - v5), a2 * math.sqrt(1 + v6 * v6) / (v6 - v8))

            if a7 and a6 ~= nil then
                local v10
                local BoundingBox, BoundingBox_2 = a6:GetBoundingBox()
                local v11 = 10

                for i = -1, 1, 2 do
                    for j = -1, 1, 2 do
                        for k = -1, 1, 2 do
                            v10 = Rotation:VectorToObjectSpace((BoundingBox:PointToWorldSpace(BoundingBox_2 * (Vector3.new(i, j, k)) / 2)) - a1)
                            v11 = math.max(v11, v10.Z + 1, (-v10.X - v3 * v10.Z) / (v7 - v3), (v10.X + v4 * v10.Z) / (v4 - v7), (-v10.Y - v5 * v10.Z) / (v8 - v5), (v10.Y + v6 * v10.Z) / (v6 - v8))
                        end
                    end
                end

                v9 = math.max(v9 / 1.5, v11)
            end

            return CFrame.new(a1 - (Rotation:VectorToWorldSpace((Vector3.new(v7 * v9, v8 * v9, -v9)))))
                * Rotation
        end

        return nil
    end

    local v12 = math.max(10, a2 * 2.5)

    return CFrame.lookAt(a1 + Vector3.new(v12 * 0.5, v12 * 0.5, v12), a1)
end

local function getRecenteredCFrame(a1, a2, a3, a4, a5)
    -- Line: 175
    -- types: a1: vector, a2: Vector2, a3: CFrame, a4: userdata, a5: number
    local v1 = -a2:PointToObjectSpace(a1).Z

    if not (v1 <= 0)
        and not (a3.Width <= 1)
        and not (a3.Height <= 1)
        and not (a4.X <= 1)
        and not (a4.Y <= 1) then
        local v2 = math.tan((math.rad(a5)) / 2) * 2 / a4.Y
        local v3 = (a3.Min + a3.Max) / 2
        local Rotation = a2.Rotation

        return CFrame.new(a1 - (Rotation:VectorToWorldSpace((Vector3.new((v3.X - a4.X / 2) * v2 * v1, (a4.Y / 2 - v3.Y) * v2 * v1, -v1)))))
            * Rotation
    end

    return nil
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 199
    -- upvalues: createInputAction (val), u26 (val), FFlagBuildExperienceWorldJoystick (val), viewerCameraMath (val)
    -- upvalues: getRecenteredCFrame (val), getFocusCFrame (val), joystickMath (val)
    -- types: a1: userdata, a2: userdata, a3: table, a4: userdata?, a5: function?, a7: table?
    local GuiService = a4

    if not GuiService then
        GuiService = game:GetService("GuiService")
    end

    local v1 = a5 or createInputAction
    a1.CameraType = Enum.CameraType.Scriptable
    a1.CFrame = (CFrame.new(0, 150, 300)) * CFrame.Angles(-0.2617993877991494, 0, 0)
    local u30 = 0
    local u34, u35 = a1.CFrame:ToEulerAnglesYXZ()
    local u36 = nil
    local u37 = 0
    local u38 = nil
    local u39 = false
    local u40 = false
    local u41 = nil
    local u42 = nil
    local ViewportSize = a1.ViewportSize
    local FieldOfView = a1.FieldOfView
    local u45 = 0
    local u46 = false
    local u47 = nil
    local u48 = nil
    local u49 = {}
    local u50 = nil
    local u51 = nil
    local u52 = nil
    local u53 = false
    local u54 = 0
    local u55 = nil
    local u56 = false

    local function rotateBy(a1_2)
        -- Line: 238
        -- upvalues: u39 (ref), u41 (ref), u35 (ref), u34 (ref), a1 (val)
        -- types: a1_2: userdata
        if 0 < a1_2.Magnitude then
            u39 = false
            u41 = nil
        end

        u35 = u35 - a1_2.X * 0.003
        u34 = math.clamp(u34 - a1_2.Y * 0.003, -1.5676547341413067, 1.5676547341413067)
        a1.CFrame = (CFrame.new(a1.CFrame.Position))
            * CFrame.fromEulerAnglesYXZ(u34, u35, 0)
    end

    local function getWorldPick() -- Line: 248; upvalues: a7 (val), u26 (upval)
        return a7 or u26
    end

    local function startLook(a1_2, a2)
        -- Line: 252
        -- upvalues: u50 (ref), u51 (ref), a3 (val), a7 (val), u26 (upval), a1 (val), u52 (ref)
        -- types: a1_2: userdata, a2: boolean
        u50 = a1_2
        local v1 = Vector2.new(a1_2.Position.X, a1_2.Position.Y)
        u51 = v1
        local isWorldItem = a3.isWorldItem
        local v2 = if not a2 or isWorldItem == nil then nil else (a7 or u26).pick(a1, v1)
        u52 = if v2 == nil then
            nil
        else
            if isWorldItem == nil then nil else if not isWorldItem(v2.part) then nil else v2
    end

    local function endLook() -- Line: 261; upvalues: u50 (ref), u51 (ref), u52 (ref)
        u50 = nil
        u51 = nil
        u52 = nil
    end

    local function isTouchOver(a1) -- Line: 267; types: a1: userdata
        local v1 = true

        if a1.UserInputState ~= Enum.UserInputState.End then
            v1 = a1.UserInputState == Enum.UserInputState.Cancel
        end

        return v1
    end

    local function countFreeTouches() -- Line: 271; upvalues: u49 (val)
        local v1 = 0

        for i, j in u49 do
            if not j then
                v1 = v1 + 1
            end
        end

        return v1
    end

    local function isInputBlocked() -- Line: 281; upvalues: a3 (val), a2 (val)
        return a3.getIsOpen() or a2:GetFocusedTextBox() ~= nil
    end

    local function isChatUsingInput() -- Line: 287; upvalues: a3 (val), GuiService (val), a2 (val)
        local X, v1

        if not a3.getIsChatOpen() then
            return false
        end

        if GuiService.SelectedObject ~= nil then
            return true
        end

        local v2 = a3.getWorldChatTop()
        local v3 = a3.getWorldChatLeft()
        local GuiInset = GuiService:GetGuiInset()
        local MouseLocation = a2:GetMouseLocation()

        if v2 == nil then
            v1 = false

            if v3 ~= nil then
                X = MouseLocation.X
                v1 = v3 + GuiInset.X <= X
            end
        else
            v1 = true
            local Y = MouseLocation.Y

            if not (v2 + GuiInset.Y <= Y) then
                v1 = false

                if v3 ~= nil then
                    X = MouseLocation.X
                    v1 = v3 + GuiInset.X <= X
                end
            end
        end

        return v1
    end

    local InputContext = Instance.new("InputContext")
    InputContext.Name = "TeamCreateFreeCamera"
    InputContext.Priority = 1000
    InputContext.Sink = true
    local v2 = a3.getIsOpen() or a2:GetFocusedTextBox() ~= nil
    InputContext.Enabled = not v2
    InputContext.Parent = game:GetService("CoreGui")
    local u113 = v1(
        InputContext,
        "Move",
        Enum.InputActionType.Direction2D,
        {
            {
                Up = Enum.KeyCode.W,
                Down = Enum.KeyCode.S,
                Left = Enum.KeyCode.A,
                Right = Enum.KeyCode.D,
            },
            {
                Up = Enum.KeyCode.Up,
                Down = Enum.KeyCode.Down,
                Left = Enum.KeyCode.Left,
                Right = Enum.KeyCode.Right,
            },
            {KeyCode = Enum.KeyCode.Thumbstick1},
        }
    )
    local u125 = v1(
        InputContext,
        "Elevate",
        Enum.InputActionType.Direction1D,
        {
            {Up = Enum.KeyCode.E, Down = Enum.KeyCode.Q},
            {Up = Enum.KeyCode.ButtonR2, Down = Enum.KeyCode.ButtonL2},
        }
    )
    local u135 = v1(
        InputContext,
        "Sprint",
        Enum.InputActionType.Bool,
        {
            {KeyCode = Enum.KeyCode.LeftShift},
            {KeyCode = Enum.KeyCode.RightShift},
        }
    )
    local u143 = v1(
        InputContext,
        "Look",
        Enum.InputActionType.Bool,
        {{KeyCode = Enum.KeyCode.MouseRightButton}}
    )
    local u168 = v1(
        InputContext,
        "Pan",
        Enum.InputActionType.Direction2D,
        {
            {
                KeyCode = Enum.KeyCode.MouseDelta,
                PrimaryModifier = Enum.KeyCode.MouseRightButton,
                Vector2Scale = Vector2.new(-0.003, -0.003),
            },
            {
                KeyCode = Enum.KeyCode.TrackpadPan,
                Vector2Scale = Vector2.new(-0.042, -0.042),
            },
            {
                KeyCode = Enum.KeyCode.Thumbstick2,
                Vector2Scale = Vector2.new(-2.5, 2.5),
            },
        }
    )

    local function isTouchGestureBlocked(a1) -- Line: 339; upvalues: u49 (val); types: a1: boolean
        for i, j in u49 do
            if j then
                return true
            end
        end

        return a1
    end

    local u187 = a2.TouchStarted:Connect(function(a1, a2_2)
        -- Line: 349
        -- upvalues: u56 (ref), FFlagBuildExperienceWorldJoystick (upval), a6 (val), u49 (val), u50 (ref), u51 (ref)
        -- upvalues: u52 (ref), a3 (val), a2 (val), u48 (ref), u47 (ref), startLook (val)
        -- types: a1: userdata, a2_2: boolean
        if u56 then
            return
        end

        if FFlagBuildExperienceWorldJoystick and a6 ~= nil then
            local v1
            local v2 = u49
            local v3 = nil
            local v4 = nil

            for i in v2, v3, v4 do
                v1 = true

                if i.UserInputState ~= Enum.UserInputState.End then
                    v1 = i.UserInputState == Enum.UserInputState.Cancel
                end

                if v1 then
                    u49[i] = nil
                end
            end

            if u50 ~= nil then
                v3 = u50
                v2 = true

                if v3.UserInputState ~= Enum.UserInputState.End then
                    v2 = v3.UserInputState == Enum.UserInputState.Cancel
                end

                if v2 then
                    u50 = nil
                    u51 = nil
                    u52 = nil
                end
            end
        end

        u49[a1] = a2_2 or a3.getIsOpen() or a2:GetFocusedTextBox() ~= nil

        if u49[a1] then
            u48 = nil
            u47 = nil
        end

        if FFlagBuildExperienceWorldJoystick and a6 ~= nil and not u49[a1] and u50 == nil then
            startLook(a1, true)
        end
    end)
    local u192 = a2.TouchEnded:Connect(function(a1)
        -- Line: 374
        -- upvalues: u49 (val), FFlagBuildExperienceWorldJoystick (upval), u50 (ref), u51 (ref), u52 (ref), a3 (val)
        -- types: a1: userdata
        u49[a1] = nil

        if FFlagBuildExperienceWorldJoystick and a1 == u50 then
            local isWorldItem, v1
            u50 = nil
            u51 = nil
            u52 = nil
            local v2 = nil
            local v3 = nil

            for i, j in u49, v2, v3 do
                if not j then
                    v1 = true

                    if i.UserInputState ~= Enum.UserInputState.End then
                        v1 = i.UserInputState == Enum.UserInputState.Cancel
                    end

                    if not v1 then
                        u50 = i
                        u51 = Vector2.new(i.Position.X, i.Position.Y)
                        isWorldItem = a3.isWorldItem
                        u52 = nil

                        return
                    end
                end
            end
        end
    end)
    local u199 = if not FFlagBuildExperienceWorldJoystick or a6 == nil then
        nil
    else
        a2.WindowFocusReleased:Connect(function() -- Line: 389; upvalues: u49 (val), u50 (ref), u51 (ref), u52 (ref)
            table.clear(u49)

            u50 = nil
            u51 = nil
            u52 = nil
        end)
    local u239 = if not FFlagBuildExperienceWorldJoystick or a6 == nil then
        nil
    else
        a2.InputChanged:Connect(function(a1_2)
            -- Line: 398
            -- upvalues: u56 (ref), u50 (ref), u51 (ref), u47 (ref), a3 (val), a2 (val), u49 (val), u52 (ref)
            -- upvalues: rotateBy (val), viewerCameraMath (upval), a1 (val), a7 (val), u26 (upval), u39 (ref), u41 (ref)
            -- types: a1_2: userdata
            if not u56 and a1_2 == u50 and u51 ~= nil then
                local v1 = Vector2.new(a1_2.Position.X, a1_2.Position.Y)
                local v2 = v1 - u51
                u51 = v1

                if u47 == nil then
                    local v3 = a3.getIsOpen() or a2:GetFocusedTextBox() ~= nil

                    if not v3 then
                        v3 = 0
                        local v4 = u49

                        for i, j in v4 do
                            if not j then
                                v3 = v3 + 1
                            end
                        end

                        if v3 == 1 then
                            v3 = u52

                            if v3 == nil then
                                rotateBy(v2)
                                return
                            end

                            local v5 = a7 or u26
                            v4 = viewerCameraMath.grab(a1.CFrame, v3.position, v3.normal, v5.getRayDirection(a1, v1))

                            if v4 ~= nil then
                                u39 = false
                                u41 = nil
                                a1.CFrame = v4
                            end

                            return
                        end
                    end
                end

                u52 = nil
            end
        end)
    local u276 = a2.TouchPan:Connect(function(a1_2, a2_2, a3_2, a4, a5)
        -- Line: 430
        -- upvalues: FFlagBuildExperienceWorldJoystick (upval), a6 (val), u56 (ref), u49 (val), a3 (val), a2 (val)
        -- upvalues: u47 (ref), u48 (ref), u39 (ref), u41 (ref), u35 (ref), u34 (ref), a1 (val)
        -- types: a1_2: table, a2_2: userdata, a3_2: userdata, a5: boolean
        if FFlagBuildExperienceWorldJoystick and a6 ~= nil then
            return
        end

        if not u56 then
            local v1

            for i, j in u49 do
                if j then
                    v1 = true

                    if not v1 then
                        v1 = a3.getIsOpen() or a2:GetFocusedTextBox() ~= nil

                        if not v1
                            and #a1_2 == 1
                            and u47 == nil
                            and a4 ~= Enum.UserInputState.End
                            and a4 ~= Enum.UserInputState.Cancel then
                            if a4 == Enum.UserInputState.Begin then
                                u48 = a2_2
                                return
                            end

                            if a4 == Enum.UserInputState.Change and u48 ~= nil then
                                v1 = a2_2 - u48
                                u48 = a2_2

                                if 0 < v1.Magnitude then
                                    u39 = false
                                    u41 = nil
                                end

                                u35 = u35 - v1.X * 0.003
                                u34 = math.clamp(u34 - v1.Y * 0.003, -1.5676547341413067, 1.5676547341413067)
                                a1.CFrame = (CFrame.new(a1.CFrame.Position))
                                    * CFrame.fromEulerAnglesYXZ(u34, u35, 0)
                            end

                            return
                        end
                    end

                    u48 = nil

                    return
                end
            end

            v1 = a5

            if not v1 then
                v1 = a3.getIsOpen() or a2:GetFocusedTextBox() ~= nil

                if not v1
                    and #a1_2 == 1
                    and u47 == nil
                    and a4 ~= Enum.UserInputState.End
                    and a4 ~= Enum.UserInputState.Cancel then
                    if a4 == Enum.UserInputState.Begin then
                        u48 = a2_2
                        return
                    end

                    if a4 == Enum.UserInputState.Change and u48 ~= nil then
                        v1 = a2_2 - u48
                        u48 = a2_2

                        if 0 < v1.Magnitude then
                            u39 = false
                            u41 = nil
                        end

                        u35 = u35 - v1.X * 0.003
                        u34 = math.clamp(u34 - v1.Y * 0.003, -1.5676547341413067, 1.5676547341413067)
                        a1.CFrame = (CFrame.new(a1.CFrame.Position))
                            * CFrame.fromEulerAnglesYXZ(u34, u35, 0)
                    end

                    return
                end
            end
        end

        u48 = nil
    end)
    local u286 = a2.TouchPinch:Connect(function(a1_2, a2_2, a3_2, a4, a5)
        -- Line: 470
        -- upvalues: u56 (ref), u49 (val), a3 (val), a2 (val), u47 (ref), u48 (ref), a1 (val), u36 (ref), u39 (ref)
        -- upvalues: u41 (ref)
        -- types: a1_2: table, a2_2: number, a3_2: number, a5: boolean
        if not u56 then
            local v1

            for i, j in u49 do
                if j then
                    v1 = true

                    if not v1 then
                        v1 = a3.getIsOpen() or a2:GetFocusedTextBox() ~= nil

                        if not v1
                            and a4 ~= Enum.UserInputState.End
                            and a4 ~= Enum.UserInputState.Cancel then
                            if a2_2 > 0 and a2_2 < (1 / 0) then
                                if a4 ~= Enum.UserInputState.Begin then
                                    if a4 == Enum.UserInputState.Change and u47 ~= nil then
                                        if a2_2 ~= u47.scale then
                                            u39 = false
                                            u41 = nil
                                        end

                                        v1 = math.clamp(u47.distance * (u47.scale / a2_2) ^ 0.35, 1, 100000)
                                        a1.CFrame = (CFrame.new(u47.cframe.Position + u47.cframe.LookVector * (u47.distance - v1)))
                                            * u47.cframe.Rotation
                                    end

                                    return
                                end

                                u48 = nil
                                u47 = {
                                    cframe = a1.CFrame,
                                    distance = if u36 == nil then
                                        300
                                    else
                                        math.max(1, (a1.CFrame.Position - u36).Magnitude),
                                    scale = a2_2,
                                }

                                return
                            end

                            return
                        end
                    end

                    u47 = nil

                    return
                end
            end

            v1 = a5

            if not v1 then
                v1 = a3.getIsOpen() or a2:GetFocusedTextBox() ~= nil

                if not v1
                    and a4 ~= Enum.UserInputState.End
                    and a4 ~= Enum.UserInputState.Cancel then
                    if a2_2 > 0 and a2_2 < (1 / 0) then
                        if a4 ~= Enum.UserInputState.Begin then
                            if a4 == Enum.UserInputState.Change and u47 ~= nil then
                                if a2_2 ~= u47.scale then
                                    u39 = false
                                    u41 = nil
                                end

                                v1 = math.clamp(u47.distance * (u47.scale / a2_2) ^ 0.35, 1, 100000)
                                a1.CFrame = (CFrame.new(u47.cframe.Position + u47.cframe.LookVector * (u47.distance - v1)))
                                    * u47.cframe.Rotation
                            end

                            return
                        end

                        u48 = nil
                        u47 = {
                            cframe = a1.CFrame,
                            distance = if u36 == nil then
                                300
                            else
                                math.max(1, (a1.CFrame.Position - u36).Magnitude),
                            scale = a2_2,
                        }

                        return
                    end

                    return
                end
            end
        end

        u47 = nil
    end)

    local function reportSettling(a1)
        -- Line: 516
        -- upvalues: u30 (ref), u54 (ref), a3 (val), u53 (ref), u36 (ref), u39 (ref), u46 (ref), u41 (ref), u55 (ref)
        -- types: a1: function
        if u30 ~= u54 then
            u54 = u30
            local v1 = a3.getFocusRequest()
            local v2 = false

            if u36 ~= nil then
                local v3 = false

                if v1 ~= nil then
                    v3 = v1.isInWorld == true
                end

                v2 = not v3
            end

            u53 = v2
        end

        if not u39 or not u46 and u41 == nil then
            u53 = false
        end

        if u55 ~= u53 then
            u55 = u53
            a1(u53)
        end
    end

    return {
        step = function(a1_2)
            -- Line: 531
            -- upvalues: u56 (ref), a3 (val), a1 (val), GuiService (val), a2 (val), u42 (ref), ViewportSize (ref)
            -- upvalues: FieldOfView (ref), u45 (ref), u46 (ref), u36 (ref), u38 (ref), u39 (ref), u41 (ref), u30 (ref)
            -- upvalues: u37 (ref), u40 (ref), u47 (ref), u48 (ref), getRecenteredCFrame (upval), getFocusCFrame (upval)
            -- upvalues: u34 (ref), u35 (ref), FFlagBuildExperienceWorldJoystick (upval), a6 (val), reportSettling (val)
            -- upvalues: InputContext (val), isChatUsingInput (val), u143 (val), u168 (val), u135 (val), u113 (val)
            -- upvalues: u125 (val), joystickMath (upval)
            -- types: a1_2: number
            local v1, v2, v3, v4, v5, v6, v7

            if u56 then
                return
            end

            local v8 = a3.getWorldViewportRect()
            local v9 = a3.getWorldChatTop()
            local v10 = a3.getWorldChatLeft()
            local ViewportSize_2 = a1.ViewportSize
            local v11 = nil

            if v8 ~= nil then
                local GuiInset = GuiService:GetGuiInset()
                v8 = Rect.new(v8.Min + GuiInset, v8.Max + GuiInset)

                if v9 ~= nil then
                    v9 = v9 + GuiInset.Y
                end

                if v10 ~= nil then
                    v10 = v10 + GuiInset.X
                end

                v5 = Vector2.new(math.clamp(v8.Min.X, 0, ViewportSize_2.X), (math.clamp(v8.Min.Y, 0, ViewportSize_2.Y)))
                v6 = math.max(v5.X, (math.min(ViewportSize_2.X, v8.Max.X, v10 or (1 / 0))))
                v7 = math.min(ViewportSize_2.Y, v8.Max.Y)
                v8 = Rect.new(v5, Vector2.new(v6, (math.max(v5.Y, (math.min(v7, v9 or (1 / 0)))))))
                local Y_6 = if not a2.OnScreenKeyboardVisible then
                    0
                else
                    a2.OnScreenKeyboardSize.Y
                v2 = math.min(v7, if v9 == nil then (1 / 0) else v9 + Y_6)
                v11 = Rect.new(v5, Vector2.new(v6, (math.max(v2, (math.min(v7, v5.Y + (v7 - v5.Y) * 0.3))))))
            end

            if v8 ~= u42 or ViewportSize_2 ~= ViewportSize then
                u42 = v8
                ViewportSize = ViewportSize_2
                FieldOfView = a1.FieldOfView
                u45 = 0
                u46 = true
            elseif a1.FieldOfView == FieldOfView then
                u45 = u45 + a1_2
            else
                u42 = v8
                ViewportSize = ViewportSize_2
                FieldOfView = a1.FieldOfView
                u45 = 0
                u46 = true
            end

            local v12 = a3.getFocusRequest()

            if v12 == nil then
                u36 = nil
                u38 = nil
                u39 = false
                u41 = nil
            end

            v5 = false

            if v12 ~= nil then
                v5 = v12.token ~= u30
            end

            if v5 and v12 ~= nil then
                u30 = v12.token
                u41 = nil
                u36 = v12.position
                u37 = v12.radius
                u38 = v12.model
                u39 = true
                u40 = false
                u46 = true
                u47 = nil
                u48 = nil
                u45 = 0
            end

            v6 = false

            if v8 ~= nil then
                v6 = not a3.getIsChatOpen()

                if not v6 then
                    v6 = true

                    if v9 == nil then
                        v6 = v10 ~= nil
                    end
                end
            end

            if u36 ~= nil and v6 and u39 and u46 and u45 >= 0.1 then
                u46 = false
                u47 = nil
                u48 = nil

                if not u40 then
                    v7 = getFocusCFrame
                    local FieldOfView_2 = a1.FieldOfView
                    v4 = true

                    if v9 == nil then
                        v4 = v10 ~= nil
                    end

                    v7 = v7(u36, u37, v11, ViewportSize_2, FieldOfView_2, u38, v4)
                else
                    v7 = getRecenteredCFrame
                    local target = if u41 == nil then a1.CFrame else u41.target
                    v7 = v7(u36, target, v8, ViewportSize_2, a1.FieldOfView)
                end

                if v7 ~= nil then
                    u40 = true
                    u41 = {elapsed = 0, start = a1.CFrame, target = v7}
                end
            end

            if u41 ~= nil then
                v7 = u41
                v7.elapsed = v7.elapsed + a1_2
                v7 = math.clamp(u41.elapsed / 0.25, 0, 1)
                v1 = v7 * v7 * (3 - v7 * 2)
                local target_2 = if v7 ~= 1 then
                    u41.start:Lerp(u41.target, v1)
                else
                    u41.target
                a1.CFrame = target_2
                v2, v3 = a1.CFrame:ToEulerAnglesYXZ()
                u34 = v2
                u35 = v3

                if v7 == 1 then
                    u41 = nil
                end
            end

            local setWorldCameraSettling = a3.setWorldCameraSettling

            if FFlagBuildExperienceWorldJoystick and a6 ~= nil and setWorldCameraSettling ~= nil then
                reportSettling(setWorldCameraSettling)
            end

            v1 = a3.getIsOpen() or a2:GetFocusedTextBox() ~= nil
            InputContext.Enabled = not v1 and not isChatUsingInput()

            if not InputContext.Enabled then
                if v1 then
                    u47 = nil
                    u48 = nil
                end

                a2.MouseBehavior = Enum.MouseBehavior.Default

                return
            end

            a2.MouseBehavior = if not (u143:GetState()) then
                Enum.MouseBehavior.Default
            else
                Enum.MouseBehavior.LockCurrentPosition
            v3 = u168:GetState() * a1_2

            if 0 < v3.Magnitude then
                u39 = false
                u41 = nil
            end

            u35 = u35 + v3.X
            u34 = math.clamp(u34 + v3.Y, -1.5676547341413067, 1.5676547341413067)
            local v13 = CFrame.fromEulerAnglesYXZ(u34, u35, 0)
            local v14 = a1_2 * 50
            local v15 = v14 * (if not u135:GetState() then 1 else 5)
            local State_2 = u113:GetState()
            v4 = a1.CFrame.Position
                + (v13.RightVector * State_2.X + v13.LookVector * State_2.Y
                    + Vector3.new(0, 1, 0) * u125:GetState())
                    * v15

            if FFlagBuildExperienceWorldJoystick and a6 ~= nil then
                local v16 = joystickMath.combineMove(State_2, a6.getMove())
                local v17 = math.clamp((u125:GetState()) + a6.getElevate(), -1, 1)
                v4 = a1.CFrame.Position
                    + (v13.RightVector * v16.X + v13.LookVector * v16.Y
                        + Vector3.new(0, 1, 0) * v17)
                        * v15
            end

            if v4 ~= a1.CFrame.Position then
                u39 = false
                u41 = nil
            end

            a1.CFrame = CFrame.new(v4) * v13
        end,
        destroy = function()
            -- Line: 708
            -- upvalues: u56 (ref), InputContext (val), u41 (ref), u47 (ref), u48 (ref), u49 (val)
            -- upvalues: FFlagBuildExperienceWorldJoystick (upval), u239 (val), u50 (ref), u51 (ref), u52 (ref)
            -- upvalues: u199 (val), u187 (val), u192 (val), u276 (val), u286 (val), a2 (val)
            u56 = true
            InputContext:Destroy()

            u41 = nil
            u47 = nil
            u48 = nil

            table.clear(u49)

            if FFlagBuildExperienceWorldJoystick and u239 ~= nil then
                u239:Disconnect()

                u50 = nil
                u51 = nil
                u52 = nil
            end

            if FFlagBuildExperienceWorldJoystick and u199 ~= nil then
                u199:Disconnect()
            end

            u187:Disconnect()
            u192:Disconnect()
            u276:Disconnect()
            u286:Disconnect()

            a2.MouseBehavior = Enum.MouseBehavior.Default
        end,
    }
end