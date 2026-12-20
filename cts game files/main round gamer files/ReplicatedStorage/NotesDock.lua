-- Script path: game:GetService("ReplicatedStorage").NotesDock
-- Decompile time: 47.24 ms

local u10 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local u11 = {"Notifications", "Notifications"}
local u14 = {
    {"TopBar", "FrameBar", "FrameBarBG"},
    {"TopBar", "FrameBar", "ViewServerButton"},
    {"gameplay", "top", "points"},
    {"gameplay", "top", "center", "timer", "status"},
    {"GameGui", "Caps", deep = true},
    {"Other", "compass", deep = true},
}
local u41 = {}
local u42 = nil

local function find(a1) -- Line: 25; upvalues: u10 (val)
    local v1 = u10

    for i, v in ipairs(a1) do
        v1 = v1:FindFirstChild(v)

        if not v1 then
            return nil
        end
    end

    return v1
end

local function onScreen(a1) -- Line: 36; upvalues: u10 (val)
    local Parent = a1

    while Parent do
        if Parent == u10 then
            break
        end

        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        if Parent:IsA("LayerCollector") and not Parent.Enabled then
            return false
        end

        Parent = Parent.Parent
    end

    return Parent ~= nil
end

local function draws(a1) -- Line: 47
    if not a1:IsA("TextLabel") and not a1:IsA("TextButton") then
        if not a1:IsA("ImageLabel") and not a1:IsA("ImageButton") then
            return a1.BackgroundTransparency < 1
        end

        if a1.Image ~= "" and a1.ImageTransparency < 1 then
            return true
        end

        return a1.BackgroundTransparency < 1
    end

    if a1.Text ~= "" and a1.TextTransparency < 1 then
        return true
    end

    return a1.BackgroundTransparency < 1
end

local function rect(a1) -- Line: 60; upvalues: onScreen (val)
    if a1 and a1:IsA("GuiObject") and onScreen(a1) then
        local AbsolutePosition = a1.AbsolutePosition
        local AbsoluteSize = a1.AbsoluteSize

        if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
            return {
                AbsolutePosition.X,
                AbsolutePosition.Y,
                AbsolutePosition.X + AbsoluteSize.X,
                AbsolutePosition.Y + AbsoluteSize.Y,
            }
        end

        return nil
    end

    return nil
end

function u41.blockers() -- Line: 71; upvalues: rect (val), u10 (val)
    local Container, Detached, Detached_2, RadarDock, RadarDock_2, Scope, Side, Side_2, VP1, VP1_2, left, right,
        top_2, v1, v2, v3
    local u0 = {}

    local function add(a1, a2) -- Line: 73; upvalues: rect (upval), u0 (val)
        local v1 = rect(a1)

        if v1 then
            if not a2 or v1[3] - v1[1] < a2 then
                table.insert(u0, v1)
            end
        end
    end

    local function addKids(a1, a2) -- Line: 79; upvalues: rect (upval), u0 (val)
        if a1 then
            local v1
            local v2 = a2

            for i, j in a1:GetChildren() do
                v1 = rect(j)

                if v1 then
                    if not v2 or v1[3] - v1[1] < v2 then
                        table.insert(u0, v1)
                    end
                end
            end
        end
    end

    local CurrentCamera = workspace.CurrentCamera
    local v4 = if not CurrentCamera then (1 / 0) else CurrentCamera.ViewportSize.X / 2
    local v5 = u10:FindFirstChild("spawn")

    if v5 and v5:IsA("ScreenGui") and v5.Enabled then
        local top = v5:FindFirstChild("top")

        if top then
            for i, j in top:GetChildren() do
                v1 = rect(j)

                if v1 then
                    if not v4 or v1[3] - v1[1] < v4 then
                        table.insert(u0, v1)
                    end
                end
            end
        end

        local mid = top and top:FindFirstChild("mid")

        if mid then
            for k, n in mid:GetChildren() do
                v2 = rect(n)

                if v2 then
                    if not v4 or v2[3] - v2[1] < v4 then
                        table.insert(u0, v2)
                    end
                end
            end
        end

        local side, side_2 = v5:FindFirstChild("side")

        if side then
            local v6

            for m, i5 in side:GetChildren() do
                v6 = rect(i5)

                if v6 then
                    if not side_2 or v6[3] - v6[1] < side_2 then
                        table.insert(u0, v6)
                    end
                end
            end
        end

        local sel = v5:FindFirstChild("sel")

        if rect(sel) and sel then
            for i6, i7 in sel:GetChildren() do
                v2 = rect(i7)

                if v2 then
                    table.insert(u0, v2)
                end
            end
        end
    end

    for i8, i9 in u10:GetChildren() do
        if i9:IsA("ScreenGui") and i9.Enabled then
            if i9.Name == "SSG" then
                Detached, Detached_2 = i9:FindFirstChild("Detached")

                if Detached then
                    for i16, i17 in Detached:GetChildren() do
                        v5 = rect(i17)

                        if v5 then
                            if not Detached_2 or v5[3] - v5[1] < Detached_2 then
                                table.insert(u0, v5)
                            end
                        end
                    end
                end

                RadarDock, RadarDock_2 = i9:FindFirstChild("RadarDock")
                v2 = rect(RadarDock)

                if v2 then
                    if not RadarDock_2 or v2[3] - v2[1] < RadarDock_2 then
                        table.insert(u0, v2)
                    end
                end
            elseif i9.Name == "gameplay" then
                top_2 = i9:FindFirstChild("top")
                left = top_2 and top_2:FindFirstChild("left")

                if left then
                    for i12, i13 in left:GetChildren() do
                        v3 = rect(i13)

                        if v3 then
                            if not v4 or v3[3] - v3[1] < v4 then
                                table.insert(u0, v3)
                            end
                        end
                    end
                end

                right = top_2 and top_2:FindFirstChild("right")

                if right then
                    for i14, i15 in right:GetChildren() do
                        v3 = rect(i15)

                        if v3 then
                            if not v4 or v3[3] - v3[1] < v4 then
                                table.insert(u0, v3)
                            end
                        end
                    end
                end
            elseif i9.Name == "HitCam" then
                VP1, VP1_2 = i9:FindFirstChild("VP1")
                v2 = rect(VP1)

                if v2 then
                    if not VP1_2 or v2[3] - v2[1] < VP1_2 then
                        table.insert(u0, v2)
                    end
                end
            elseif i9.Name ~= "Prompts" then
                Container = i9:FindFirstChild("Container")
                Scope = Container and Container:FindFirstChild("Scope")
                v2 = rect(Scope)

                if v2 then
                    table.insert(u0, v2)
                end
            else
                Side, Side_2 = i9:FindFirstChild("Side")

                if Side then
                    for i10, i11 in Side:GetChildren() do
                        v3 = rect(i11)

                        if v3 then
                            if not Side_2 or v3[3] - v3[1] < Side_2 then
                                table.insert(u0, v3)
                            end
                        end
                    end
                end
            end
        end
    end

    local GameGui = u10:FindFirstChild("GameGui")
    local secondaryobjectives = GameGui and GameGui:FindFirstChild("secondaryobjectives")

    if secondaryobjectives then
        for i18, i19 in secondaryobjectives:GetChildren() do
            v1 = rect(i19)

            if v1 then
                table.insert(u0, v1)
            end
        end
    end

    return u0
end

function u41.line() -- Line: 123; upvalues: find (val), u11 (val), rect (val), u14 (val), onScreen (val), draws (val)
    local v1 = find(u11)

    if v1 and v1:IsA("GuiObject") then
        local v2, v3, v4
        local X = v1.AbsolutePosition.X
        local u95 = X + v1.AbsoluteSize.X
        local u73 = nil

        local function take(a1) -- Line: 131; upvalues: rect (upval), u95 (val), X (val), u73 (ref)
            local v1 = rect(a1)

            if v1 and v1[1] < u95 and X < v1[3] then
                u73 = math.max(u73 or v1[4], v1[4])
            end
        end

        local v5 = nil
        local v6 = nil

        for i, j in u14, v5, v6 do
            v4 = find(j)

            if v4 and v4:IsA("GuiObject") and onScreen(v4) then
                if not j.deep then
                    v2 = rect(v4)

                    if v2 and v2[1] < u95 and X < v2[3] then
                        u73 = math.max(u73 or v2[4], v2[4])
                    end
                else
                    for k, n in v4:GetDescendants() do
                        if n:IsA("GuiObject") and draws(n) then
                            v3 = rect(n)

                            if v3 and v3[1] < u95 and X < v3[3] then
                                u73 = math.max(u73 or v3[4], v3[4])
                            end
                        end
                    end
                end
            end
        end

        return if not u73 then nil else u73 + 6
    end

    return nil
end

local function unbind() -- Line: 154; upvalues: u42 (ref)
    local v1 = u42

    if not v1 then
        return
    end

    u42 = nil

    for i, j in v1.conns do
        j:Disconnect()
    end

    if v1.frame.Parent then
        v1.frame.Position = v1.base
        v1.frame.Size = v1.size

        if v1.layout then
            v1.layout.VerticalAlignment = v1.align
        end

        if v1.grad then
            v1.grad.Rotation = v1.rotation
        end

        for k, n in v1.frame:GetChildren() do
            if n:IsA("GuiObject") then
                n.LayoutOrder = 0
            end
        end
    end
end

local function bind(a1) -- Line: 180; upvalues: u42 (ref), unbind (val), u41 (val)
    if u42 and u42.frame == a1 then
        return
    end

    unbind()

    local u6 = {frame = a1, base = a1.Position, size = a1.Size}
    u6.conns = {}
    local UIListLayout = a1:FindFirstChildOfClass("UIListLayout")

    if UIListLayout then
        local VerticalAlignment = UIListLayout.VerticalAlignment
        u6.layout = UIListLayout
        u6.align = VerticalAlignment
        UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    end

    local UIGradient = a1:FindFirstChildOfClass("UIGradient")

    if UIGradient then
        local Rotation = UIGradient.Rotation
        u6.grad = UIGradient
        u6.rotation = Rotation
        UIGradient.Rotation = 90
    end

    local u25 = 0

    local function order(a1) -- Line: 197; upvalues: u25 (ref), u6 (val), u42 (upval), u41 (upval)
        if a1:IsA("GuiObject") then
            u25 = u25 + 1
            a1.LayoutOrder = -u25

            if not u6.queued then
                u6.queued = true
                task.defer(function() -- Line: 203; upvalues: u6 (upval), u42 (upval), u41 (upval)
                    u6.queued = false

                    if u42 == u6 then
                        u41.place(u6.arg)
                    end
                end)
            end
        end
    end

    for i, j in a1:GetChildren() do
        order(j)
    end

    table.insert(u6.conns, (a1.ChildAdded:Connect(order)))

    u42 = u6
end

function u41.place(a1) -- Line: 219; upvalues: find (val), u11 (val), u42 (ref), unbind (val), bind (val), u41 (val)
    local v1 = find(u11)

    if v1 and v1:IsA("GuiObject") and v1.Parent and v1.Parent:IsA("LayerCollector") then
        bind(v1)

        u42.arg = a1
        local base = u42.base
        local size = u42.size
        local v2 = v1.AbsolutePosition.Y
            - (v1.Position.Y.Offset - base.Y.Offset)
        local v3 = a1 or v2 + v1.AbsoluteSize.Y - 20
        local v4 = UDim2.new(base.X.Scale, base.X.Offset, base.Y.Scale, base.Y.Offset + math.round(v3 - v2))
        v2 = size
        local v5 = v1.AbsolutePosition.X + v1.AbsoluteSize.X * v1.AnchorPoint.X
        local v6 = v1.Parent.AbsoluteSize.X * size.X.Scale + size.X.Offset
        local v7 = v6 / 2
        local v8 = 0

        for i, j in v1:GetChildren() do
            if j:IsA("GuiObject") and j:GetAttribute("Fading") ~= true then
                v8 = v8 + 1
            end
        end

        local v9 = v3 + math.min(v1.AbsoluteSize.Y, (math.max(1, v8)) * 20)

        for k, n in u41.blockers() do
            if v3 < n[4] + 8 and n[2] - 8 < v9 then
                if n[3] <= v5 then
                    v7 = math.min(v7, v5 - n[3] - 8)
                elseif v5 <= n[1] then
                    v7 = math.min(v7, n[1] - 8 - v5)
                end
            end
        end

        if v7 * 2 < v6 then
            v2 = UDim2.new(0, math.max(160, (math.floor(v7 * 2))), size.Y.Scale, size.Y.Offset)
        end

        if v1.Position ~= v4 then
            v1.Position = v4
        end

        if v1.Size ~= v2 then
            v1.Size = v2
        end

        return
    end

    if u42 and not u42.frame.Parent then
        unbind()
    end
end

function u41.release() -- Line: 264; upvalues: unbind (val)
    unbind()
end

return u41