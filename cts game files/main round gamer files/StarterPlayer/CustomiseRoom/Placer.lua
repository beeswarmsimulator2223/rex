-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.CustomiseRoom.Placer
-- Decompile time: 33.93 ms

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Vehicle = require(script.Parent.Vehicle)
local u15 = {}
local u16 = {
    on = false,
    busy = false,
    rot = 0,
    touch = false,
    conns = {},
    faded = {},
}
local u19 = true
local u20 = false
local u22 = RaycastParams.new()
u22.FilterType = Enum.RaycastFilterType.Include

function u15.touchMode() -- Line: 41; upvalues: UserInputService (val), RunService (val)
    if shared.isMobile ~= true
        and (UserInputService:GetLastInputType()) ~= Enum.UserInputType.Touch then
        if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
            return true
        end

        return UserInputService.TouchEnabled
            and (not UserInputService.MouseEnabled or RunService:IsStudio())
    end

    return true
end

local function aimRay(a1) -- Line: 51; upvalues: u22 (val), Vehicle (val), u16 (val)
    u22.FilterDescendantsInstances = Vehicle.targets(u16.v)
    local v1 = workspace:Raycast(a1.Origin, a1.Direction * 400, u22)

    if v1 then
        return v1.Instance, v1.Position, v1.Normal
    end

    return nil
end

local function pose(a1, a2) -- Line: 60; upvalues: u16 (val), Vehicle (val)
    local v1
    local ghost = u16.ghost
    local PrimaryPart = ghost.PrimaryPart
    local AttachPoint = PrimaryPart:FindFirstChild("AttachPoint")
    local v2 = (CFrame.lookAt(a1, a1 + a2)) * CFrame.Angles(0, 0, u16.rot)

    if not AttachPoint or not AttachPoint:IsA("Attachment") then
        v1 = v2 * CFrame.Angles(-1.5707963267948966, 0, 0)
    else
        local Orientation = AttachPoint.Orientation
        v1 = v2
            * CFrame.Angles(-1.5707963267948966 - math.rad(Orientation.X), -math.rad(Orientation.Y), -math.rad(Orientation.Z))
            * CFrame.new(-AttachPoint.Position)
    end

    Vehicle.setPrimary(ghost, v1)

    return PrimaryPart.CFrame
end

local function setReady(a1) -- Line: 76; upvalues: u16 (val)
    if u16.ready ~= a1 then
        u16.ready = a1

        if u16.ctx and u16.ctx.ready then
            u16.ctx.ready(a1)
        end
    end
end

local function update() -- Line: 85; upvalues: u16 (val), UserInputService (val), u22 (val), Vehicle (val), pose (val)
    if u16.on and u16.ghost then
        local part = nil
        local v1 = nil
        local v2 = nil

        if not u16.touch then
            local CurrentCamera = workspace.CurrentCamera
            local MouseLocation = UserInputService:GetMouseLocation()

            if CurrentCamera then
                local Instance, Normal, Position
                local v3 = CurrentCamera:ViewportPointToRay(MouseLocation.X, MouseLocation.Y)
                u22.FilterDescendantsInstances = Vehicle.targets(u16.v)
                local v4 = workspace:Raycast(v3.Origin, v3.Direction * 400, u22)

                if not v4 then
                    Instance = nil
                    Position = nil
                    Normal = nil
                else
                    Instance = v4.Instance
                    Position = v4.Position
                    Normal = v4.Normal
                end

                part = Instance
                v1 = Position
                v2 = Normal
            end
        else
            local pin = u16.pin

            if pin and pin.part.Parent then
                part = pin.part
                v1 = part.CFrame:PointToWorldSpace(pin.pos)
                v2 = part.CFrame:VectorToWorldSpace(pin.normal)
            end
        end

        local v5 = part and Vehicle.surfaceOf(u16.v, part)

        if not v5 then
            u16.hit = nil

            if u16.ghost.Parent then
                u16.ghost.Parent = nil
            end
        else
            u16.hit = {surface = v5, cf = pose(v1, v2)}

            if u16.ghost.Parent ~= u16.v.model then
                u16.ghost.Parent = u16.v.model
            end
        end

        local v6 = u16.hit ~= nil

        if u16.ready ~= v6 then
            u16.ready = v6

            if u16.ctx and u16.ctx.ready then
                u16.ctx.ready(v6)
            end
        end
    end
end

local function fine() -- Line: 119; upvalues: u20 (ref), u16 (val)
    return u20 and not u16.touch
end

local function step(a1) -- Line: 123; upvalues: u20 (ref), u16 (val), UserInputService (val), update (val)
    local v1 = u20 and not u16.touch

    if v1 and not UserInputService:GetFocusedTextBox() then
        v1 = (if not UserInputService:IsKeyDown(Enum.KeyCode.E) then 0 else 1)
            - (if not UserInputService:IsKeyDown(Enum.KeyCode.Q) then 0 else 1)

        if v1 ~= 0 then
            u16.rot = (u16.rot + 1.0471975511965976 * v1 * a1) % 6.283185307179586
        end
    end

    update()
end

local function fade(a1) -- Line: 133; upvalues: u16 (val), u19 (ref)
    local decors = u16.v and u16.v.decors or {}
    local v1 = nil
    local v2 = nil

    for i, j in decors, v1, v2 do
        if j.model then
            for k, n in j.model:GetDescendants() do
                if n:IsA("BasePart") then
                    if a1 then
                        u16.faded[n] = true
                        n.LocalTransparencyModifier = if not u19 then 0 else 0.6
                    elseif u16.faded[n] then
                        n.LocalTransparencyModifier = 0
                    end
                end
            end
        end
    end

    if not a1 then
        table.clear(u16.faded)
    end
end

local function ghostly(a1) -- Line: 153; upvalues: u19 (ref)
    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") then
            j.LocalTransparencyModifier = if not u19 then 0 else 0.5
        end
    end
end

local function ghostOf(a1, a2) -- Line: 161; upvalues: Vehicle (val), ghostly (val)
    local v1 = Vehicle.decorModel(a1, nil)

    if not v1 then
        return nil
    end

    local scale = a2.scale

    if scale and scale ~= 1 then
        v1:ScaleTo((v1:GetScale()) * scale)
    end

    Vehicle.tint(a2, v1)
    ghostly(v1)

    return v1
end

function u15.active() -- Line: 175; upvalues: u16 (val)
    return u16.on, u16.name
end

function u15.seeThrough() -- Line: 179; upvalues: u19 (ref)
    return u19
end

function u15.setSeeThrough(a1) -- Line: 183; upvalues: u19 (ref), u16 (val), fade (val), ghostly (val)
    u19 = a1 == true

    if not u16.on then
        return
    end

    fade(true)

    if u16.ghost then
        ghostly(u16.ghost)
    end
end

function u15.smooth() -- Line: 194; upvalues: u20 (ref)
    return u20
end

function u15.setSmooth(a1) -- Line: 198; upvalues: u20 (ref), u16 (val), update (val)
    u20 = a1 == true

    if u16.on and not u20 then
        u16.rot = math.floor(u16.rot / 0.5235987755982988 + 0.5) * 0.5235987755982988
            % 6.283185307179586
        update()
    end
end

function u15.turn(a1) -- Line: 206; upvalues: u16 (val), u20 (ref), update (val)
    if not u16.on then
        return
    end

    local v1 = u20 and not u16.touch

    if not v1 then
        v1 = u16.rot / 0.5235987755982988
        local v2 = a1 > 0 and math.floor(v1 + 1e-06) + 1
            or math.ceil(v1 - 1e-06) - 1
        u16.rot = v2 * 0.5235987755982988 % 6.283185307179586
    else
        u16.rot = (u16.rot + 0.017453292519943295 * a1) % 6.283185307179586
    end

    update()
end

function u15.place() -- Line: 220; upvalues: u16 (val), Vehicle (val), fade (val), update (val), u15 (val)
    if u16.on and u16.hit and not u16.busy then
        local v1 = Vehicle.surfaceRef(u16.v, u16.hit.surface)

        if not v1 then
            return
        end

        local v2 = v1.CFrame:ToObjectSpace(u16.hit.cf)
        v1 = u16.v.scale or 1

        if v1 ~= 1 then
            v2 = (CFrame.new(v2.Position / v1)) * v2.Rotation
        end

        local surface = u16.hit.surface
        local name = u16.name
        u16.busy = true
        v1 = u16.ctx.commit(
            name,
            surface,
            {v2:GetComponents()}
        )
        u16.busy = false

        if u16.on and u16.name == name then
            if not v1 then
                u15.stop()
                return
            end

            u16.pin = nil
            fade(true)
            update()
        end
    end
end

function u15.tap(a1) -- Line: 249; upvalues: u16 (val), u22 (val), Vehicle (val), update (val)
    if u16.on and u16.touch then
        local Instance, Normal, Position
        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return
        end

        local v1 = CurrentCamera:ScreenPointToRay(a1.X, a1.Y)
        u22.FilterDescendantsInstances = Vehicle.targets(u16.v)
        local v2 = workspace:Raycast(v1.Origin, v1.Direction * 400, u22)

        if not v2 then
            Instance = nil
            Position = nil
            Normal = nil
        else
            Instance = v2.Instance
            Position = v2.Position
            Normal = v2.Normal
        end

        if Instance and Vehicle.surfaceOf(u16.v, Instance) then
            u16.pin = {
                part = Instance,
                pos = Instance.CFrame:PointToObjectSpace(Position),
                normal = Instance.CFrame:VectorToObjectSpace(Normal),
            }
            update()
        end
    end
end

local function bind(a1, a2) -- Line: 268; upvalues: u16 (val)
    table.insert(u16.conns, (a1:Connect(a2)))
end

function u15.start(a1, a2, a3)
    -- Line: 272
    -- upvalues: u15 (val), ghostOf (val), u16 (val), fade (val), UserInputService (val), u20 (ref), RunService (val)
    -- upvalues: step (val), update (val)
    u15.stop()

    local v1 = ghostOf(a1, a2)

    if not v1 then
        return false
    end

    u16.on = true
    u16.name = a1
    u16.v = a2
    u16.ghost = v1
    u16.ctx = a3
    u16.rot = 0
    u16.hit = nil
    u16.pin = nil
    u16.ready = nil
    u16.touch = u15.touchMode()

    fade(true)

    local InputBegan = UserInputService.InputBegan
    table.insert(
        u16.conns,
        (InputBegan:Connect(function(a1, a2) -- Line: 290; upvalues: u16 (upval), a3 (val), u20 (upval), u15 (upval)
            if a2 then
                return
            end

            local UserInputType = a1.UserInputType

            if UserInputType == Enum.UserInputType.MouseButton1 and not u16.touch then
                if a3.blocked
                    and a3.blocked(Vector2.new(a1.Position.X, a1.Position.Y)) then
                    return
                end

                u16.press = Vector2.new(a1.Position.X, a1.Position.Y)

                return
            end

            if UserInputType == Enum.UserInputType.Keyboard and (not u20 or u16.touch) then
                if a1.KeyCode == Enum.KeyCode.Q then
                    u15.turn(-1)
                    return
                end

                if a1.KeyCode ~= Enum.KeyCode.E then
                    return
                end

                u15.turn(1)

                return
            end

            if UserInputType == Enum.UserInputType.Touch then
                u16.touch = true
                return
            end

            if UserInputType == Enum.UserInputType.MouseMovement then
                u16.touch = false
            end
        end))
    )

    local InputChanged = UserInputService.InputChanged
    table.insert(
        u16.conns,
        (InputChanged:Connect(function(a1) -- Line: 313; upvalues: u16 (upval), UserInputService (upval)
            if a1.UserInputType == Enum.UserInputType.MouseMovement
                and u16.touch
                and not UserInputService.TouchEnabled then
                u16.touch = false
            end
        end))
    )

    local InputEnded = UserInputService.InputEnded
    table.insert(
        u16.conns,
        (InputEnded:Connect(function(a1) -- Line: 319; upvalues: u16 (upval), u15 (upval)
            if a1.UserInputType == Enum.UserInputType.MouseButton1 and u16.press then
                local press = u16.press
                u16.press = nil

                if (Vector2.new(a1.Position.X, a1.Position.Y) - press).Magnitude
                    <= 6 then
                    task.spawn(u15.place)
                end
            end
        end))
    )

    local TouchTapInWorld = UserInputService.TouchTapInWorld
    table.insert(
        u16.conns,
        (TouchTapInWorld:Connect(function(a1, a2) -- Line: 330; upvalues: u16 (upval), u15 (upval)
            if a2 then
                return
            end

            u16.touch = true
            u15.tap(a1)
        end))
    )

    RunService:BindToRenderStep("customiseplace", 3002, step)
    update()

    return true
end

function u15.stop() -- Line: 343; upvalues: u16 (val), RunService (val), fade (val)
    local on = u16.on
    u16.on = false

    pcall(RunService.UnbindFromRenderStep, RunService, "customiseplace")

    for i, j in u16.conns do
        j:Disconnect()
    end

    table.clear(u16.conns)
    fade(false)

    if u16.ghost then
        u16.ghost:Destroy()

        u16.ghost = nil
    end

    local ctx = u16.ctx
    u16.name = nil
    u16.hit = nil
    u16.pin = nil
    u16.press = nil
    u16.v = nil
    u16.ctx = nil
    u16.ready = nil

    if on and ctx and ctx.stopped then
        ctx.stopped()
    end
end

function u15.wheel(a1) -- Line: 369; upvalues: u16 (val), u15 (val)
    if u16.on and not u16.touch then
        u15.turn(if not (a1 > 0) then -1 else 1)
        return true
    end

    return false
end

return u15