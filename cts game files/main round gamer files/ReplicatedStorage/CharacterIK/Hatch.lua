-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Hatch
-- Decompile time: 28.79 ms

local u0 = {}
local CollectionService = game:GetService("CollectionService")
local new = Vector3.new
u0.REACH = 0.6
u0.DUR = 1.15

local function smoother(a1) -- Line: 29
    local v1 = math.clamp(a1, 0, 1)
    return v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
end

local function doorOf(a1) -- Line: 34; types: a1: userdata
    return a1:FindFirstChild("Door")
end

local function pivotOf(a1) -- Line: 38; types: a1: userdata
    return a1:IsA("Model") and a1:GetPivot() or a1.CFrame
end

local function attachment(a1, a2) -- Line: 42; types: a1: userdata, a2: string
    for i, j in a1:GetDescendants() do
        if j.Name == a2 and j:IsA("Attachment") then
            return j
        end
    end

    return nil
end

local u16 = setmetatable(
    {},
    {__mode = "k"}
)

local function relOf(a1) -- Line: 54; upvalues: u16 (val), attachment (val); types: a1: userdata
    local v1 = u16[a1]

    if v1 then
        return v1
    end

    local Door = a1:FindFirstChild("Door")
    local v2 = Door and attachment(Door, "Hinge")
    local v3 = Door and attachment(Door, "Handle")

    if Door and v2 and v3 then
        local Pivot = Door:IsA("Model") and Door:GetPivot() or Door.CFrame
        v1 = {
            hinge = Pivot:ToObjectSpace(v2.WorldCFrame),
            handle = Pivot:ToObjectSpace(v3.WorldCFrame).Position,
        }
        u16[a1] = v1

        return v1
    end

    return nil
end

u0.relOf = relOf

function u0.angle(a1, a2) -- Line: 72; upvalues: u0 (val); types: a1: userdata, a2: number
    local v1 = math.rad((a1:GetAttribute("OpenAngle")) or 110)
    local v2 = a1:GetAttribute("Open") == true
    local Attribute_2 = a1:GetAttribute("T0")

    if typeof(Attribute_2) ~= "number" then
        return v2 and v1 or 0, false
    end

    local v3 = a2 - Attribute_2

    if v3 < 0 then
        return if not v2 then v1 else 0, false
    end

    local v4 = math.clamp(v3 / u0.DUR, 0, 1)
    local v5 = v4 * v4 * v4 * (v4 * (v4 * 6 - 15) + 10)

    if not v2 then
        v4 = v1 * (1 - v5)
        return v4, v3 < u0.DUR
    end

    v4 = v1 * v5
    local v6 = v3 - u0.DUR

    if v6 > 0 then
        v4 = v1 * (1 - math.exp(-7 * v6) * 0.035 * math.sin(17 * v6))
    end

    return v4, v3 < u0.DUR + 0.7
end

function u0.doorCF(a1, a2) -- Line: 97; upvalues: relOf (val); types: a1: userdata, a2: number
    local v1 = relOf(a1)
    local Attribute = a1:GetAttribute("ClosedCF")

    if v1 and typeof(Attribute) == "CFrame" then
        local v2 = Attribute * v1.hinge
        return v2 * CFrame.Angles(a2, 0, 0) * v2:Inverse() * Attribute
    end

    return nil
end

local u20 = {}
local u21 = {}

local function watch(a1) -- Line: 111; upvalues: u21 (val)
    (a1:GetAttributeChangedSignal("T0")):Connect(function() -- Line: 112; upvalues: u21 (upval), a1 (val)
        u21[a1] = true
    end)

    if typeof((a1:GetAttribute("T0"))) == "number" then
        u21[a1] = true
    end
end

if not game:GetService("RunService"):IsServer() then
    (CollectionService:GetInstanceAddedSignal("hatch")):Connect(watch)

    for i, j in CollectionService:GetTagged("hatch") do
        watch(j)
    end
end

function u0.step() -- Line: 125; upvalues: u21 (val), u20 (val), u0 (val)
    local Attribute, Door, v1, v2

    if next(u21) == nil then
        return
    end

    local ServerTimeNow = workspace:GetServerTimeNow()
    local v3 = nil
    local v4 = nil

    for i in u21, v3, v4 do
        if i.Parent then
            Attribute = i:GetAttribute("T0")

            if typeof(Attribute) ~= "number"
                or not (ServerTimeNow - Attribute < u0.DUR + 0.7 + 0.1) then
                if u20[i] or typeof(Attribute) == "number" and Attribute <= ServerTimeNow then
                    u20[i] = nil
                    u21[i] = nil
                    v1 = u0.doorCF(i, (u0.angle(i, ServerTimeNow)))
                    Door = i:FindFirstChild("Door")

                    if v1 and Door then
                        if not Door:IsA("Model") then
                            Door.CFrame = v1
                        else
                            Door:PivotTo(v1)
                        end
                    end
                end
            elseif Attribute - 0.05 < ServerTimeNow then
                v1 = u0.angle(i, ServerTimeNow)
                v2 = u0.doorCF(i, v1)
                v1 = i:FindFirstChild("Door")

                if v2 and v1 then
                    if not v1:IsA("Model") then
                        v1.CFrame = v2
                    else
                        v1:PivotTo(v2)
                    end

                    u20[i] = true
                end
            elseif u20[i] or typeof(Attribute) == "number" and Attribute <= ServerTimeNow then
                u20[i] = nil
                u21[i] = nil
                v1 = u0.doorCF(i, (u0.angle(i, ServerTimeNow)))
                Door = i:FindFirstChild("Door")

                if v1 and Door then
                    if not Door:IsA("Model") then
                        Door.CFrame = v1
                    else
                        Door:PivotTo(v1)
                    end
                end
            end
        else
            u21[i] = nil
            u20[i] = nil
        end
    end
end

function u0.handle(a1, a2) -- Line: 166; upvalues: relOf (val), u0 (val); types: a1: userdata, a2: number
    local v1 = relOf(a1)
    local v2 = u0.doorCF(a1, (u0.angle(a1, a2)))

    return v1 and v2 and v2 * v1.handle or nil
end

function u0.arm(a1, a2, a3, a4)
    -- Line: 174
    -- upvalues: CollectionService (val), u0 (val), new (val)
    -- types: a2: userdata, a3: number
    local IKUse = a1.model:FindFirstChild("IKUse")
    local Value = IKUse and IKUse.Value
    local hatch = a1.hatch

    if Value and CollectionService:HasTag(Value, "hatch") then
        local Attribute = Value:GetAttribute("T0")

        if typeof(Attribute) ~= "number" then
            return nil
        end

        local ServerTimeNow = workspace:GetServerTimeNow()
        local v1 = u0.handle(Value, ServerTimeNow)

        if not v1 then
            return nil
        end

        local v2 = a2:PointToObjectSpace((a1.space:p(v1)))

        if not hatch or hatch.model ~= Value or hatch.t0 ~= Attribute then
            a1.hatch = {
                w = 0,
                model = Value,
                t0 = Attribute,
                side = if not (v2.X < 0) then "R" else "L",
            }
        end

        v1 = ServerTimeNow - (Attribute - u0.REACH)
        local v3 = a1.stance.arms[hatch.side]
        local v4 = v3 and v3.l1 + v3.l2 or 1.7
        local v5 = Vector3.new(0, 1.2999999523162842, 0)

        if v3 then
            local parent = v3.thigh.parent
            a1.stance.skel:fk(parent)

            v5 = parent.Pc + parent.G * v3.thigh.offset
        end

        local Magnitude = (v2 - v5).Magnitude
        local v6 = math.clamp(v1 / (u0.REACH * 0.85), 0, 1)
        v5 = v6 * v6 * v6 * (v6 * (v6 * 6 - 15) + 10)
        v6 = u0.REACH < v1

        if hatch.gone then
            hatch.gone = u0.REACH * 0.9 < v1
            v5 = 0
        elseif not v6 then
            if u0.REACH + u0.DUR + 0.15 < v1 then
                hatch.gone = u0.REACH * 0.9 < v1
                v5 = 0
            end
        elseif v4 * 1.08 < Magnitude or u0.REACH + u0.DUR + 0.15 < v1 then
            hatch.gone = u0.REACH * 0.9 < v1
            v5 = 0
        end

        hatch.w = hatch.w + (v5 - hatch.w) * (1 - math.exp(a3 * -14))

        if 0.01 < hatch.w then
            v6 = if hatch.side ~= "L" then 1 else -1
            a4[hatch.side] = {
                onWall = true,
                weight = hatch.w,
                target = v2,
                pole = new(v6 * 0.8, -1, 0.4),
            }
        end

        v1 = (math.clamp((-2 - v2.Y) / 0.6, 0, 1)) * hatch.w
        a1.reachSquat = v1
        v5 = (math.clamp((-0.8 - 0.625 * v1 - v2.Y) / 1.6, 0, 1.25)) * hatch.w
        v2 = Magnitude - v4 * 0.85
        v1 = -math.clamp(v2 * 60, 0, 30) * hatch.w

        return math.max(v5, (math.clamp(v2 * 1.6, 0, 0.9)) * hatch.w), v1
    end

    a1.reachSquat = 0

    if hatch then
        hatch.w = math.max(hatch.w - a3 * 4, 0)

        if hatch.w <= 0 then
            a1.hatch = nil
        end
    end

    return nil
end

return u0