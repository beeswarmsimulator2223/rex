-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.CustomiseRoom.View
-- Decompile time: 23.04 ms

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local v1 = {}
local u11 = {
    on = false,
    yaw = 0,
    pitch = 0.24434609527920614,
    dist = 20,
    focus = Vector3.new(0, 0, 0),
    near = 6,
    far = 40,
    pan = 0,
    idle = 0,
    moved = 0,
}
u11.want = {yaw = 0, pitch = 0.24434609527920614, dist = 20}
u11.stick = Vector2.zero
u11.conns = {}
local u16 = RaycastParams.new()
u16.FilterType = Enum.RaycastFilterType.Include

local function clampWant() -- Line: 55; upvalues: u11 (val)
    local want = u11.want
    want.pitch = math.clamp(want.pitch, -0.06981317007977318, 1.0821041362364843)
    want.dist = math.clamp(want.dist, u11.near, u11.far)
end

local function overGui(a1) -- Line: 61; upvalues: u11 (val)
    local v1 = false

    if u11.block ~= nil then
        v1 = u11.block(Vector2.new(a1.X, a1.Y)) == true
    end

    return v1
end

function v1.setBlock(a1) -- Line: 65; upvalues: u11 (val)
    u11.block = a1
end

function v1.setHold(a1) -- Line: 69; upvalues: u11 (val)
    u11.hold = a1
end

local function touched() -- Line: 73; upvalues: u11 (val)
    u11.idle = 0
end

function v1.dragging() -- Line: 77; upvalues: u11 (val)
    local v1 = false

    if u11.drag ~= nil then
        v1 = 6 <= u11.moved
    end

    return v1
end

local function freeShare() -- Line: 81; upvalues: u11 (val)
    if u11.free then
        local v1, v2, v3 = u11.free()

        if v1 and v2 and v3 and v3 > 0 and v1 < v2 then
            return (math.clamp((v2 - v1) / v3, 0.2, 1)), (v1 + v2) / v3 - 1
        end
    end

    return 1, 0
end

function v1.frame(a1, a2, a3) -- Line: 91; upvalues: u11 (val)
    local v1, v2
    u11.focus = a1
    u11.room = a3
    local v3 = math.max(a2.X, a2.Z, a2.Y * 2) * 0.5
    local CurrentCamera = workspace.CurrentCamera
    local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize or Vector2.new(16, 9)

    if not u11.free then
        v1 = 1
    else
        local v4, v5
        v2, v4, v5 = u11.free()

        if not v2 or not v4 or not v5 or not (v5 > 0) or not (v2 < v4) then
            v1 = 1
        else
            v1 = math.clamp((v4 - v2) / v5, 0.2, 1)
            local v6 = (v2 + v4) / v5 - 1
        end
    end

    local v7 = v3
        / math.sin((math.atan((math.min(0.4663076581549986, 0.4663076581549986 * (0 < ViewportSize.Y and ViewportSize.X / ViewportSize.Y * v1 or 1))))))
        * 0.88
    v2 = math.min(v7, 32)
    u11.near = math.max(v3 * 1.05, v3 * 0.5 + 3)
    u11.far = math.max(math.min(v7 * 1.6, 44.8), u11.near + 4)
    u11.want.dist = math.clamp(v2, u11.near, u11.far)
    u11.dist = u11.want.dist
end

function v1.setFree(a1) -- Line: 108; upvalues: u11 (val)
    u11.free = a1
end

function v1.setZoomHook(a1) -- Line: 112; upvalues: u11 (val)
    u11.zoomHook = a1
end

local function reach(a1, a2, a3) -- Line: 116; upvalues: u11 (val), u16 (val)
    if not u11.room then
        return a3
    end

    u16.FilterDescendantsInstances = {u11.room}
    local Magnitude = a2.Magnitude
    local v1 = workspace:Spherecast(a1, 1.5, a2 * a3, u16)

    if v1 and Magnitude > 0 then
        return (math.max((v1.Distance - 1.5) / Magnitude, 3))
    end

    return a3
end

local function render(a1) -- Line: 129; upvalues: u11 (val), reach (val)
    local v1
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local want = u11.want
    u11.idle = u11.idle + a1

    if 0.2 < u11.stick.Magnitude then
        want.yaw = want.yaw - u11.stick.X * 2.443460952792061 * a1
        want.pitch = want.pitch + u11.stick.Y * 2.443460952792061 * 0.5 * a1
        local want_2 = u11.want
        want_2.pitch = math.clamp(want_2.pitch, -0.06981317007977318, 1.0821041362364843)
        want_2.dist = math.clamp(want_2.dist, u11.near, u11.far)
        u11.idle = 0
    end

    if u11.hold and u11.hold() then
        u11.idle = 0
    end

    if not (6 < u11.idle) or u11.drag then
        u11.swaying = false
    else
        if not u11.swaying then
            u11.swaying = true
            u11.home = want.yaw
            u11.phase = 0
            u11.swayT = 0
        end

        u11.swayT = u11.swayT + a1
        u11.phase = u11.phase + a1 * 0.10471975511965977
        want.yaw = u11.home
            + math.sin(u11.phase) * 0.3490658503988659
                * math.clamp(u11.swayT / 6, 0, 1)
        want.pitch = want.pitch
            + (0.24434609527920614 - want.pitch) * (1 - math.exp(-0.3 * a1))
    end

    local v2 = 1 - math.exp(-12 * a1)
    u11.yaw = u11.yaw + (want.yaw - u11.yaw) * v2
    u11.pitch = u11.pitch + (want.pitch - u11.pitch) * v2
    u11.dist = u11.dist + (want.dist - u11.dist) * v2
    v2 = Vector3.new((math.sin(u11.yaw)) * math.cos(u11.pitch), math.sin(u11.pitch), (math.cos(u11.yaw)) * (math.cos(u11.pitch)))
    local v3 = CFrame.lookAt(u11.focus + v2, u11.focus)
    local ViewportSize = CurrentCamera.ViewportSize

    if not u11.free then
        v1 = 0
    else
        local v4, v5, v6 = u11.free()

        if not v4 or not v5 or not v6 or not (v6 > 0) or not (v4 < v5) then
            v1 = 0
        else
            math.clamp((v5 - v4) / v6, 0.2, 1)

            v1 = (v4 + v5) / v6 - 1
        end
    end

    u11.pan = u11.pan + (v1 - u11.pan) * (1 - math.exp(-6 * a1))
    local v7 = v2
        - v3.RightVector
            * (u11.pan
                * (0.4663076581549986
                    * (0 < ViewportSize.Y and ViewportSize.X / ViewportSize.Y or 1)))
    v1 = reach(u11.focus, v7, u11.dist)
    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    CurrentCamera.FieldOfView = 50
    CurrentCamera.CFrame = (CFrame.new(u11.focus + v7 * v1)) * v3.Rotation
end

local function bind(a1, a2) -- Line: 179; upvalues: u11 (val)
    table.insert(u11.conns, (a1:Connect(a2)))
end

function v1.start(a1) -- Line: 183; upvalues: u11 (val), UserInputService (val), RunService (val), render (val)
    local v1

    if u11.on then
        return
    end

    u11.on = true
    u11.yaw = a1 or 0
    u11.want.yaw = u11.yaw
    u11.home = u11.yaw
    u11.phase = 0
    u11.pitch = 0.24434609527920614
    u11.want.pitch = 0.24434609527920614
    u11.idle = 0
    u11.swaying = false
    u11.pan = 0
    u11.drag = nil
    u11.stick = Vector2.zero

    if not u11.free then
        v1 = 0
    else
        local v2, v3, v4 = u11.free()

        if not v2 or not v3 or not v4 or not (v4 > 0) or not (v2 < v3) then
            v1 = 0
        else
            math.clamp((v3 - v2) / v4, 0.2, 1)

            v1 = (v2 + v3) / v4 - 1
        end
    end

    u11.pan = v1
    local InputBegan = UserInputService.InputBegan

    table.insert(
        u11.conns,
        (InputBegan:Connect(function(a1, a2) -- Line: 202; upvalues: u11 (upval)
            local UserInputType = a1.UserInputType

            if UserInputType ~= Enum.UserInputType.MouseButton1
                and UserInputType ~= Enum.UserInputType.MouseButton2 then
                if UserInputType == Enum.UserInputType.Gamepad1
                    and a1.KeyCode == Enum.KeyCode.ButtonR2 then
                    local want = u11.want
                    want.dist = want.dist * 0.88
                    local want_2 = u11.want
                    want_2.pitch = math.clamp(want_2.pitch, -0.06981317007977318, 1.0821041362364843)
                    want_2.dist = math.clamp(want_2.dist, u11.near, u11.far)
                    u11.idle = 0

                    return
                end

                if UserInputType == Enum.UserInputType.Gamepad1
                    and a1.KeyCode == Enum.KeyCode.ButtonL2 then
                    local want_3 = u11.want
                    want_3.dist = want_3.dist * 1.12
                    local want_4 = u11.want
                    want_4.pitch = math.clamp(want_4.pitch, -0.06981317007977318, 1.0821041362364843)
                    want_4.dist = math.clamp(want_4.dist, u11.near, u11.far)
                    u11.idle = 0
                end

                return
            end

            if not a2 then
                local Position = a1.Position
                local v1 = false

                if u11.block ~= nil then
                    v1 = u11.block(Vector2.new(Position.X, Position.Y)) == true
                end

                if not v1 then
                    u11.drag = {kind = UserInputType, last = a1.Position}
                    u11.moved = 0
                    u11.idle = 0
                end
            end
        end))
    )

    local InputChanged = UserInputService.InputChanged
    table.insert(
        u11.conns,
        (InputChanged:Connect(function(a1, a2) -- Line: 222; upvalues: u11 (upval)
            local UserInputType = a1.UserInputType

            if UserInputType == Enum.UserInputType.MouseMovement then
                u11.idle = 0
            end

            if UserInputType == Enum.UserInputType.MouseMovement and u11.drag then
                local Position = a1.Position
                local v1 = Position - u11.drag.last
                u11.drag.last = Position
                local v2 = u11
                v2.moved = v2.moved + ((math.abs(v1.X)) + math.abs(v1.Y))

                if 6 <= u11.moved then
                    local want = u11.want
                    want.yaw = want.yaw - v1.X * 0.005235987755982988
                    local want_2 = u11.want
                    want_2.pitch = want_2.pitch + v1.Y * 0.005235987755982988
                    local want_3 = u11.want
                    want_3.pitch = math.clamp(want_3.pitch, -0.06981317007977318, 1.0821041362364843)
                    want_3.dist = math.clamp(want_3.dist, u11.near, u11.far)
                end

                u11.idle = 0

                return
            end

            if UserInputType ~= Enum.UserInputType.MouseWheel then
                if UserInputType == Enum.UserInputType.Gamepad1
                    and a1.KeyCode == Enum.KeyCode.Thumbstick2 then
                    u11.stick = Vector2.new(a1.Position.X, a1.Position.Y)
                end

                return
            end

            if not a2 then
                local Position_2 = a1.Position
                local v3 = false

                if u11.block ~= nil then
                    v3 = u11.block(Vector2.new(Position_2.X, Position_2.Y)) == true
                end

                if not v3 then
                    if u11.zoomHook and u11.zoomHook(a1.Position.Z) then
                        u11.idle = 0
                        return
                    end

                    local want_4 = u11.want
                    want_4.dist = want_4.dist * (1 - 0.12 * a1.Position.Z)
                    local want_5 = u11.want
                    want_5.pitch = math.clamp(want_5.pitch, -0.06981317007977318, 1.0821041362364843)
                    want_5.dist = math.clamp(want_5.dist, u11.near, u11.far)
                    u11.idle = 0
                end
            end
        end))
    )

    local InputEnded = UserInputService.InputEnded
    table.insert(
        u11.conns,
        (InputEnded:Connect(function(a1) -- Line: 254; upvalues: u11 (upval)
            local UserInputType = a1.UserInputType

            if u11.drag and UserInputType == u11.drag.kind then
                u11.drag = nil
            end
        end))
    )

    local TouchPan = UserInputService.TouchPan
    table.insert(
        u11.conns,
        (TouchPan:Connect(function(a1, a2, a3, a4, a5) -- Line: 261; upvalues: u11 (upval)
            local v1, v2

            if a4 == Enum.UserInputState.Begin then
                u11.panLast = a2
                v1 = u11
                v2 = a5

                if not v2 then
                    v2 = true

                    if #a1 == 1 then
                        local v3 = a1[1]
                        v2 = false

                        if u11.block ~= nil then
                            v2 = u11.block(Vector2.new(v3.X, v3.Y)) == true
                        end
                    end
                end

                v1.panBlocked = v2

                return
            end

            if a4 ~= Enum.UserInputState.End and a4 ~= Enum.UserInputState.Cancel then
                v1 = u11.panLast or a2
                u11.panLast = a2

                if not u11.panBlocked and #a1 == 1 then
                    v2 = a2 - v1
                    local want = u11.want
                    want.yaw = want.yaw - v2.X * 0.007853981633974483
                    local want_2 = u11.want
                    want_2.pitch = want_2.pitch + v2.Y * 0.007853981633974483
                    local want_3 = u11.want
                    want_3.pitch = math.clamp(want_3.pitch, -0.06981317007977318, 1.0821041362364843)
                    want_3.dist = math.clamp(want_3.dist, u11.near, u11.far)
                    u11.idle = 0

                    return
                end

                return
            end

            u11.panBlocked = false
            u11.panLast = nil
        end))
    )

    local TouchPinch = UserInputService.TouchPinch
    table.insert(
        u11.conns,
        (TouchPinch:Connect(function(a1, a2, a3, a4, a5) -- Line: 284; upvalues: u11 (upval)
            if a5 then
                return
            end

            if a4 == Enum.UserInputState.Begin then
                u11.pinch = u11.want.dist
                return
            end

            if u11.pinch and a2 > 0 then
                u11.want.dist = u11.pinch / a2
                local want = u11.want
                want.pitch = math.clamp(want.pitch, -0.06981317007977318, 1.0821041362364843)
                want.dist = math.clamp(want.dist, u11.near, u11.far)
                u11.idle = 0
            end
        end))
    )

    RunService:BindToRenderStep("customiseview", 3001, render)
    render(0)
end

function v1.stop() -- Line: 301; upvalues: u11 (val), RunService (val)
    if not u11.on then
        return
    end

    u11.on = false
    pcall(RunService.UnbindFromRenderStep, RunService, "customiseview")

    for i, j in u11.conns do
        j:Disconnect()
    end

    table.clear(u11.conns)

    u11.drag = nil
    u11.room = nil
end

return v1