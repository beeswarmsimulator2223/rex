-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Radar.RadarLayout
-- Decompile time: 24.89 ms

local u0 = {}
local u4 = UDim2.fromScale(0.7, 0.7)
local u8 = UDim2.fromScale(0.5, 0.5)
local u12 = Vector2.new(0.5, 0.5)
local u16 = setmetatable(
    {},
    {__mode = "k"}
)
local _shared = shared
local radarScopes_2 = shared.radarScopes or setmetatable(
    {},
    {__mode = "k"}
)
_shared.radarScopes = radarScopes_2
local radarScopes = shared.radarScopes

local function defaultScale() -- Line: 22
    local UserInputService = game:GetService("UserInputService")

    if not UserInputService.TouchEnabled then
        return 0.8
    end

    if UserInputService.MouseEnabled and not game:GetService("RunService"):IsStudio() then
        return 0.8
    end

    return 1
end

local function radarScale() -- Line: 30
    local v1 = tonumber(shared.RadarScale)

    if v1 then
        return (math.clamp(v1, 0.5, 2))
    end

    local UserInputService = game:GetService("UserInputService")

    if not UserInputService.TouchEnabled then
        return 0.8
    end

    if UserInputService.MouseEnabled and not game:GetService("RunService"):IsStudio() then
        return 0.8
    end

    return 1
end

local function scaledSize(a1, a2) -- Line: 36
    local v1
    local v2 = tonumber(shared.RadarScale)

    if v2 then
        v1 = math.clamp(v2, 0.5, 2)
    else
        local UserInputService = game:GetService("UserInputService")
        v1 = if not UserInputService.TouchEnabled then
            0.8
        else
            if not UserInputService.MouseEnabled then
                1
            else
                if not game:GetService("RunService"):IsStudio() then 0.8 else 1
    end

    local v3 = v1 * (a2 or 1)

    return UDim2.new(a1.X.Scale * v3, a1.X.Offset * v3, a1.Y.Scale * v3, a1.Y.Offset * v3)
end

function u0.scale(a1) -- Line: 41; upvalues: radarScopes (val)
    if not a1 then
        return
    end

    local v1 = radarScopes[a1]

    if not v1 then
        radarScopes[a1] = {expanded = false, cap = 1, size = a1.Size}
    end

    if not v1.expanded then
        local v2
        local size = v1.size
        local cap = v1.cap
        local v3 = tonumber(shared.RadarScale)

        if v3 then
            v2 = math.clamp(v3, 0.5, 2)
        else
            local UserInputService = game:GetService("UserInputService")
            v2 = if not UserInputService.TouchEnabled then
                0.8
            else
                if not UserInputService.MouseEnabled then
                    1
                else
                    if not game:GetService("RunService"):IsStudio() then 0.8 else 1
        end

        local v4 = v2 * (cap or 1)
        a1.Size = UDim2.new(size.X.Scale * v4, size.X.Offset * v4, size.Y.Scale * v4, size.Y.Offset * v4)
    end
end

local _shared_2 = shared

function _shared_2.refreshRadarScale() -- Line: 53; upvalues: radarScopes (val), u0 (val)
    for k in next, radarScopes do
        if k.Parent then
            u0.scale(k)
        end
    end
end

local function leftOverhang(a1, a2) -- Line: 61
    local v1, v2
    local X = a1.AbsoluteSize.X
    local v3 = 0

    for i, v in ipairs(a2) do
        if v.Parent == a1 then
            v2 = v.Size.X.Scale * X + v.Size.X.Offset
            v1 = v.Position.X.Scale * X + v.Position.X.Offset
                - v.AnchorPoint.X * v2

            if v1 < v3 then
                v3 = v1
            end
        end
    end

    return v3
end

local function shownIn(a1, a2) -- Line: 74
    local Parent = a1

    while Parent do
        if Parent == a2 then
            break
        end

        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        Parent = Parent.Parent
    end

    return true
end

local function footprint(a1) -- Line: 85; upvalues: shownIn (val)
    local Y = a1.AbsolutePosition.Y
    local v1 = Y + a1.AbsoluteSize.Y

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("GuiObject") and 0 < v.AbsoluteSize.Y and shownIn(v, a1) then
            Y = math.min(Y, v.AbsolutePosition.Y)
            v1 = math.max(v1, v.AbsolutePosition.Y + v.AbsoluteSize.Y)
        end
    end

    return Y, v1
end

shared.radarFootprint = footprint

local function dockReserve() -- Line: 99
    local radarDockReserve = shared.radarDockReserve

    if type(radarDockReserve) ~= "function" then
        return 0, 0
    end

    local success, err, v1 = pcall(radarDockReserve)

    if not success then
        return 0, 0
    end

    return tonumber(err) or 0, tonumber(v1) or 0
end

local function clearRing(a1, a2) -- Line: 111; upvalues: footprint (val), radarScopes (val)
    local ringHudTop = shared.ringHudTop and shared.ringHudTop()
    local Parent = a1.Parent

    if ringHudTop and Parent and Parent:IsA("GuiBase2d") then
        local v1, v2, v3
        local radarDockReserve = shared.radarDockReserve

        if type(radarDockReserve) == "function" then
            local err, success
            success, err, v3 = pcall(radarDockReserve)

            if success then
                v1 = tonumber(err) or 0
                v2 = tonumber(v3) or 0
            else
                v1 = 0
                v2 = 0
            end
        else
            v1 = 0
            v2 = 0
        end

        local Y = a1.AbsolutePosition.Y
        local v4, v5 = footprint(a1)
        v3 = Parent.AbsolutePosition.Y + a2.yScale * Parent.AbsoluteSize.Y
            + a2.yOffset
            - a1.AnchorPoint.Y * a1.AbsoluteSize.Y
        local v6 = ringHudTop - 6 - v2
        v2 = 4 + v1
        local v7 = math.min(0, v6 - (v3 + v5 - Y))
        local v8 = v2 - (v3 + v7 + v4 - Y)

        if v1 > 0 and v8 > 0 then
            v7 = v7 + math.min(v8, (math.max(0, v6 - (v3 + v7 + v5 - Y))))
        end

        v8 = radarScopes[a1]

        if v8 and not v8.expanded then
            v1 = v5 - v4
            local v9 = v6 - v2
            local v10 = v8.cap or 1
            local v11 = v10

            if not (v1 > 0) then
                if v10 < 1 and v1 > 0 then
                    v11 = math.min(1, v10 * v9 / v1)
                end
            elseif v3 + v7 + v4 - Y < v2 then
                v11 = math.max(0.2, v10 * v9 / v1)
            elseif v10 < 1 and v1 > 0 then
                v11 = math.min(1, v10 * v9 / v1)
            end

            if 0.01 < (math.abs(v11 - v10)) then
                local v12
                v8.cap = v11
                local size = v8.size
                v1 = tonumber(shared.RadarScale)

                if v1 then
                    v12 = math.clamp(v1, 0.5, 2)
                else
                    local UserInputService = game:GetService("UserInputService")
                    v12 = if not UserInputService.TouchEnabled then
                        0.8
                    else
                        if not UserInputService.MouseEnabled then
                            1
                        else
                            if not game:GetService("RunService"):IsStudio() then 0.8 else 1
                end

                v9 = v12 * (v11 or 1)
                a1.Size = UDim2.new(size.X.Scale * v9, size.X.Offset * v9, size.Y.Scale * v9, size.Y.Offset * v9)
            end
        end

        return (math.floor(a2.yOffset + v7))
    end

    return a2.yOffset
end

local _shared_3 = shared

function _shared_3.repinRadar() -- Line: 147; upvalues: u16 (val)
    for k, v in pairs(u16) do
        if k.Parent and v.apply then
            v.apply()
        end
    end
end

local function prune() -- Line: 155; upvalues: u16 (val), radarScopes (val)
    for k in next, u16 do
        if not k.Parent then
            u16[k] = nil
        end
    end

    for k2 in next, radarScopes do
        if not k2.Parent then
            radarScopes[k2] = nil
        end
    end
end

function u0.pinLeft(a1) -- Line: 168; upvalues: prune (val), leftOverhang (val), clearRing (val), u16 (val)
    if not a1 then
        return nil
    end

    prune()

    local u4 = {}

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("GuiObject") then
            table.insert(u4, v)
        end
    end

    local u19 = {
        active = true,
        yScale = a1.Position.Y.Scale,
        yOffset = a1.Position.Y.Offset,
    }

    function u19.apply()
        -- Line: 183
        -- upvalues: u19 (val), a1 (val), leftOverhang (upval), u4 (val), clearRing (upval)
        if not u19.active then
            return
        end

        a1.AnchorPoint = Vector2.new(0, a1.AnchorPoint.Y)
        a1.Position = UDim2.new(0, math.ceil(5 - (leftOverhang(a1, u4))), u19.yScale, (clearRing(a1, u19)))
    end

    u16[a1] = u19

    u19.apply()

    if shared.dockRadar then
        shared.dockRadar(a1)
    end

    return (a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(u19.apply)
end

function u0.init(a1, a2) -- Line: 199; upvalues: u16 (val), radarScopes (val), u12 (val), u4 (val), u8 (val)
    if a1 and a2 then
        local Size = a1.Size
        local Position = a1.Position
        local AnchorPoint = a1.AnchorPoint
        local u5 = false

        local function setExpanded(a1_2)
            -- Line: 207
            -- upvalues: u5 (ref), u16 (upval), a1 (val), radarScopes (upval), u12 (upval), u4 (upval), u8 (upval)
            -- upvalues: Size (val), AnchorPoint (val), Position (val), a2 (val)
            u5 = a1_2
            local v1 = u16[a1]
            local v2 = radarScopes[a1]

            if v2 then
                v2.expanded = a1_2
            end

            if not u5 then
                local v3

                if not v2 then
                    v3 = Size
                else
                    local v4
                    local size = v2.size
                    local cap = v2.cap
                    local v5 = tonumber(shared.RadarScale)

                    if v5 then
                        v4 = math.clamp(v5, 0.5, 2)
                    else
                        local UserInputService = game:GetService("UserInputService")
                        v4 = if not UserInputService.TouchEnabled then
                            0.8
                        else
                            if not UserInputService.MouseEnabled then
                                1
                            else
                                if not game:GetService("RunService"):IsStudio() then 0.8 else 1
                    end

                    local v6 = v4 * (cap or 1)
                    v3 = UDim2.new(size.X.Scale * v6, size.X.Offset * v6, size.Y.Scale * v6, size.Y.Offset * v6)
                        or Size
                end

                a1.Size = v3

                if not v1 then
                    a1.AnchorPoint = AnchorPoint
                    a1.Position = Position
                else
                    v1.active = true
                    v1.apply()
                end

                a1.Background.Transparency = 0.2
                a1.parent.Transparency = 1
            else
                if v1 then
                    v1.active = false
                end

                a1.AnchorPoint = u12
                a1.Size = u4
                a1.Position = u8
                a1.Background.Transparency = 0
                a1.parent.Transparency = 0
            end

            a2.Text = if not u5 then "[+]" else "[-]"
        end

        a2.InputBegan:Connect(function(a1) -- Line: 234; upvalues: setExpanded (val), u5 (ref)
            if a1.UserInputType == Enum.UserInputType.MouseButton1 then
                setExpanded(not u5)
            end
        end)
    end
end

return u0