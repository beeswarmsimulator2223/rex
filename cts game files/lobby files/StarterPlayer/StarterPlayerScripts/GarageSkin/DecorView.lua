-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageSkin.DecorView
-- Decompile time: 18.30 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local u15 = {}
u15.__index = u15
local u16 = {
    "BackgroundColor3",
    "BackgroundTransparency",
    "Size",
    "Position",
    "AnchorPoint",
    "ZIndex",
    "ImageColor3",
    "ImageTransparency",
    "Ambient",
    "LightColor",
}

local function windowOf(a1) -- Line: 29
    local AbsolutePosition, AbsolutePosition_2, AbsoluteSize, AbsoluteSize_2
    local v1 = (-1 / 0)
    local v2 = (-1 / 0)
    local v3 = (1 / 0)
    local v4 = (1 / 0)
    local Parent = a1

    while Parent do
        if Parent:IsA("LayerCollector") then
            if not Parent.Enabled then
                return nil
            end

            AbsolutePosition = Parent.AbsolutePosition
            AbsoluteSize = Parent.AbsoluteSize
            v1 = math.max(v1, AbsolutePosition.X)
            v2 = math.max(v2, AbsolutePosition.Y)
            v3 = math.min(v3, AbsolutePosition.X + AbsoluteSize.X)
            v4 = math.min(v4, AbsolutePosition.Y + AbsoluteSize.Y)

            if not (v3 <= v1) and not (v4 <= v2) then
                return v1, v2, v3, v4
            end

            return nil
        end

        if Parent:IsA("GuiObject") then
            if not Parent.Visible then
                return nil
            end

            if Parent == a1 or Parent.ClipsDescendants or Parent:IsA("ScrollingFrame") then
                AbsolutePosition_2 = Parent.AbsolutePosition
                AbsoluteSize_2 = Parent.AbsoluteSize
                v1 = math.max(v1, AbsolutePosition_2.X)
                v2 = math.max(v2, AbsolutePosition_2.Y)
                v3 = math.min(v3, AbsolutePosition_2.X + AbsoluteSize_2.X)
                v4 = math.min(v4, AbsolutePosition_2.Y + AbsoluteSize_2.Y)
            end
        end

        Parent = Parent.Parent
    end

    return nil
end

function u15.new(a1) -- Line: 59; upvalues: ReplicatedStorage (val), Players (val), u15 (val), RunService (val)
    local SpringModule = ReplicatedStorage:FindFirstChild("SpringModule")

    if not SpringModule then
        return nil
    end

    local success, err = pcall(require, SpringModule)

    if success and type(err) == "table" and type(err.new) == "function" then
        local v1 = {
            skin = a1,
            spring = err,
            mouse = Players.LocalPlayer:GetMouse(),
            groups = {},
            views = {},
            pending = {},
            mirrors = setmetatable(
                {},
                {__mode = "k"}
            ),
        }
        local u34 = setmetatable(v1, u15)

        a1:connect(
            RunService.Heartbeat,
            function(a1) -- Line: 77; upvalues: u34 (val)
                u34:tick(a1)
            end
        )

        a1:onRevert(function() -- Line: 80; upvalues: u34 (val)
            u34:release()
        end)

        return u34
    end

    return nil
end

function u15:watch(a2) -- Line: 86
    local v1 = self.groups[a2]

    if v1 then
        return v1
    end

    local u7 = {dirty = true, stamp = 0, views = {}, shown = {}}
    self.groups[a2] = u7

    local function mark() -- Line: 93; upvalues: u7 (ref)
        u7.dirty = true
    end

    if a2:IsA("ScrollingFrame") then
        self.skin:connect(a2:GetPropertyChangedSignal("CanvasPosition"), mark)
    end

    self.skin:connect(a2.ChildRemoved, mark)

    local UIGridStyleLayout = a2:FindFirstChildWhichIsA("UIGridStyleLayout")

    if UIGridStyleLayout then
        self.skin:connect(UIGridStyleLayout:GetPropertyChangedSignal("AbsoluteContentSize"), mark)
    end

    return u7
end

function u15.add(a1, a2, a3) -- Line: 107
    if a3:IsA("GuiButton") and not a1.views[a3] and not a1.pending[a3] then
        a1:watch(a2)

        a1.pending[a3] = {tries = 0, list = a2}
    end
end

function u15:adopt(a2, a3) -- Line: 115; upvalues: u16 (val)
    local u3 = nil

    for i, j in a2:GetChildren() do
        if j:IsA("ViewportFrame") and not self.mirrors[j] then
            u3 = j
            break
        end
    end

    local CurrentCamera = u3 and u3.CurrentCamera
    local Model = u3 and u3:FindFirstChildWhichIsA("Model")
    local PrimaryPart = Model and Model.PrimaryPart
    local AttachPoint = PrimaryPart and PrimaryPart:FindFirstChild("AttachPoint")

    if CurrentCamera
        and CurrentCamera.Parent == u3
        and AttachPoint
        and AttachPoint:IsA("Attachment") then
        local v1
        local u69 = self.skin:make(
            "ViewportFrame",
            {
                BorderSizePixel = 0,
                Visible = false,
                Name = u3.Name,
                LightDirection = u3.LightDirection,
            }
        )

        for k, n in u16 do
            u69[n] = u3[n]
        end

        local Camera = Instance.new("Camera")
        Camera.FieldOfView = CurrentCamera.FieldOfView
        Camera.CFrame = CurrentCamera.CFrame
        Camera.Parent = u69
        u69.CurrentCamera = Camera
        u69.Parent = a2
        self.mirrors[u69] = true
        Model.Parent = u69
        u3.Parent = nil
        local v2 = self.spring.new(Vector3.new(0, 0, 0), (Vector3.new(0, 0, 0)))
        v2.omega = 5
        v2.zeta = 1
        v2.pos = Vector3.new(200, 0, 0)
        v2.target = Vector3.new(200, 0, 0)
        _, v1 = CurrentCamera.CFrame:ToEulerAnglesYXZ()
        local u113 = self:watch(a3)
        local v3 = {
            last = 0,
            button = a2,
            list = a3,
            vp = u3,
            model = Model,
            mirror = u69,
            eye = Camera,
            spring = v2,
            turn = v1 % 6.283185307179586,
            origin = AttachPoint.WorldPosition,
            conns = {},
        }

        for m, i5 in u16 do
            table.insert(
                v3.conns,
                ((u3:GetPropertyChangedSignal(i5)):Connect(function()
                    -- Line: 171
                    -- upvalues: u69 (val), i5 (val), u3 (ref)
                    u69[i5] = u3[i5]
                end))
            )
        end

        table.insert(
            v3.conns,
            ((a2:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 178; upvalues: u113 (val)
                u113.dirty = true
            end))
        )

        self.views[a2] = v3
        u113.views[a2] = v3
        u113.dirty = true

        return true
    end

    return false
end

function u15:drop(a2) -- Line: 188
    for i, j in a2.conns do
        j:Disconnect()
    end

    table.clear(a2.conns)

    self.views[a2.button] = nil
    local v1 = self.groups[a2.list]

    if v1 then
        v1.views[a2.button] = nil
    end
end

function u15:restore(a2) -- Line: 200
    self:drop(a2)

    local button = a2.button
    local vp = a2.vp
    local mirror = a2.mirror
    local model = a2.model

    if not button.Parent then
        return
    end

    local success, err = pcall(function() -- Line: 206; upvalues: vp (val), mirror (val), button (val), model (val)
        vp.BackgroundTransparency = mirror.BackgroundTransparency
        vp.Parent = button

        if model.Parent == mirror then
            model.Parent = vp
        end
    end)

    if not success then
        warn("[GarageSkin] decor view: " .. tostring(err))
    end
end

function u15:release() -- Line: 218
    local v1 = {}

    for i, j in self.views do
        table.insert(v1, j)
    end

    for k, n in v1 do
        self:restore(n)
    end

    table.clear(self.pending)

    for m, i5 in self.groups do
        table.clear(i5.shown)
    end
end

function u15:cull(a2, a3) -- Line: 232
    local AbsolutePosition, AbsoluteSize, v1, v2, v3
    a2.dirty = false
    a2.stamp = a3

    table.clear(a2.shown)

    local window = a2.window
    local views = a2.views
    local v4 = nil
    local v5 = nil
    local v6, v7 = self, a2

    for i, j in views, v4, v5 do
        if i.Parent then
            v3 = false

            if window and i.Visible then
                AbsolutePosition = i.AbsolutePosition
                AbsoluteSize = i.AbsoluteSize
                v1 = false

                if 0 < AbsoluteSize.X then
                    v1 = false

                    if 0 < AbsoluteSize.Y then
                        v1 = false
                        v2 = AbsolutePosition.X + AbsoluteSize.X

                        if window[1] < v2 then
                            v1 = false

                            if AbsolutePosition.X < window[3] then
                                v1 = false
                                v2 = AbsolutePosition.Y + AbsoluteSize.Y

                                if window[2] < v2 then
                                    v1 = AbsolutePosition.Y < window[4]
                                end
                            end
                        end
                    end
                end

                v3 = v1
            end

            if j.mirror.Visible ~= v3 then
                j.mirror.Visible = v3
            end

            if v3 then
                table.insert(v7.shown, j)
            end
        else
            v6:drop(j)
        end
    end
end

function u15.step(a1, a2, a3, a4, a5, a6) -- Line: 256
    local mirror = a2.mirror
    local AbsolutePosition = mirror.AbsolutePosition
    local AbsoluteSize = mirror.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local spring = a2.spring
        local v1 = false

        if AbsolutePosition.X - AbsoluteSize.X * 0.02 < a5 then
            v1 = false

            if a5 < AbsolutePosition.X + AbsoluteSize.X * 1.02 then
                v1 = false

                if AbsolutePosition.Y - AbsoluteSize.Y * 0.02 < a6 then
                    v1 = a6 < AbsolutePosition.Y + AbsoluteSize.Y * 1.02
                end
            end
        end

        spring.target = if not v1 then Vector3.new(200, 0, 0) else Vector3.new(400, 1, 0)
        a2.turn = a2.turn + a3 / 5

        if 6.283185307179586 < a2.turn then
            a2.turn = a2.turn - 6.283185307179586
        end

        local Y = spring.pos.Y
        local v2 = a2.turn * (1 - Y)
            - 3.141592653589793 * (a5 - AbsolutePosition.X) / (AbsoluteSize.X / 2) * Y
        local v3 = -0.5235987755982988 * (1 - Y)
            + (3.141592653589793 * (AbsolutePosition.Y - a6) / (AbsoluteSize.Y / 2)
                + 3.141592653589793)
                * Y

        spring:update(a3)

        if not v1
            and a4 - a2.last < 0.03
            and (spring.pos - Vector3.new(200, 0, 0)).Magnitude < 0.05
            and spring.velocity.Magnitude < 0.05 then
            return
        end

        a2.last = a4
        mirror.LightDirection = a2.origin - a2.eye.CFrame.Position
            + Vector3.new(40, 20, 40)
        a2.eye.CFrame = (CFrame.new(a2.origin)) * CFrame.Angles(0, v2, 0)
            * CFrame.Angles(v3, 0, 0)
            * CFrame.new(0, 0, spring.pos.X)
    end
end

function u15:tick(a2) -- Line: 289; upvalues: windowOf (val)
    local list, v1, v2, v3, v4, window

    if not self.skin.on then
        return
    end

    local pending = self.pending
    local v5 = nil
    local v6 = nil
    local v7, v8 = self, a2

    for i, j in pending, v5, v6 do
        if not i.Parent then
            v7.pending[i] = nil
        else
            list = j.list

            if not v7:adopt(i, list) then
                j.tries = j.tries + 1

                if 300 < j.tries then
                    v7.pending[i] = nil
                end
            else
                v7.pending[i] = nil
            end
        end
    end

    if _G.testing then
        return
    end

    local v9 = os.clock()
    local v10 = nil
    local v11 = nil

    for k, n in v7.groups, v10, v11 do
        v1, v2, v3, v4 = windowOf(k)
        window = n.window

        if not v1 then
            if window then
                n.window = nil
                n.dirty = true
            end
        elseif not window
            or window[1] ~= v1
            or window[2] ~= v2
            or window[3] ~= v3
            or window[4] ~= v4 then
            n.window = {v1, v2, v3, v4}
            n.dirty = true
        end

        if n.dirty or n.window and 0.5 < v9 - n.stamp then
            v7:cull(n, v9)
        end

        for m, i5 in n.shown do
            v7:step(i5, v8, v9, v7.mouse.X, v7.mouse.Y)
        end
    end
end

return u15