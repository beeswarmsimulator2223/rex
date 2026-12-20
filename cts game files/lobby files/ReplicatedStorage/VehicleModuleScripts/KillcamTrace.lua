-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.KillcamTrace
-- Decompile time: 19.22 ms

local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local u10 = {}
local u14 = setmetatable(
    {},
    {__mode = "k"}
)
local u18 = setmetatable(
    {},
    {__mode = "v"}
)
local u19 = 0
local u22 = RunService:IsServer()

function u10.enabled() -- Line: 20
    return workspace:GetAttribute("killcam") == true
end

local function chassisOf(a1) -- Line: 24
    if typeof(a1) ~= "Instance" then
        return nil
    end

    local Vehicles = workspace:FindFirstChild("Vehicles")

    if not Vehicles then
        return nil
    end

    local Parent = a1

    while Parent do
        if not Parent.Parent then
            break
        end

        if Parent.Parent == Vehicles then
            return Parent
        end

        Parent = Parent.Parent
    end

    local Attribute = a1:GetAttribute("Owner")

    if type(Attribute) ~= "string" then
        return nil
    end

    local v1 = "Chassis" .. Attribute
    local v2 = Vehicles:FindFirstChild(v1)

    if not v2 then
        return nil
    end

    if not v2:GetAttribute("Dead") then
        return v2
    end

    local v3 = nil

    for i, v in ipairs(Vehicles:GetChildren()) do
        if v.Name == v1 then
            if not v:GetAttribute("Dead") then
                return v
            end

            v3 = v
        end
    end

    return v3
end

local function hullOf(a1) -- Line: 64
    local HullNode
    local Parent = a1.Parent

    while Parent do
        if Parent == workspace or Parent == game then
            break
        end

        HullNode = Parent:FindFirstChild("HullNode")

        if HullNode and HullNode:IsA("BasePart") then
            return HullNode
        end

        Parent = Parent.Parent
    end

    return nil
end

function u10.pose(a1) -- Line: 76
    local HullNode = a1 and a1:FindFirstChild("HullNode")

    if HullNode and HullNode:IsA("BasePart") then
        local CFrame_2 = HullNode.CFrame
        local v1 = a1:FindFirstChild("TurretStr")
        local GunStr = a1:FindFirstChild("GunStr")
        local v2 = a1:FindFirstChild("Turret")
        local Gun = a1:FindFirstChild("Gun")
        local v3 = v1 and v2 and v2:FindFirstChild(v1.Value)
        v2 = GunStr and Gun and Gun:FindFirstChild(GunStr.Value)
        local Mantlet = v3 and v3:FindFirstChild("Mantlet")
        local PrimaryPart = v3 and v3:IsA("Model") and v3.PrimaryPart or nil
        local PrimaryPart_2 = v2 and v2:IsA("Model") and v2.PrimaryPart
            or Mantlet and Mantlet:IsA("Model") and Mantlet.PrimaryPart or nil
        local v4 = PrimaryPart and CFrame_2:ToObjectSpace(PrimaryPart.CFrame) or nil
        local v5 = PrimaryPart_2 and CFrame_2:ToObjectSpace(PrimaryPart_2.CFrame) or nil

        return CFrame_2, v4, v5
    end

    return nil
end

local function thin(a1) -- Line: 92
    local v1 = #a1
    local v2 = {a1[1]}
    local v3 = v1 - 1

    for i = 3, v3, 2 do
        v2[#v2 + 1] = a1[i]
    end

    v2[#v2 + 1] = a1[v1]
    table.clear(a1)
    table.move(v2, 1, #v2, 1, a1)
end

function u10.begin(a1, a2, a3, a4, a5)
    -- Line: 103
    -- upvalues: u10 (val), u19 (ref), u14 (val), HttpService (val), u18 (val)
    if a1 and u10.enabled() then
        if typeof(a3) == "Vector3" and typeof(a4) == "Vector3" and not (a4.Magnitude < 0.001) then
            local v1 = os.clock()
            u19 = u19 + 1

            if u19 % 32 == 0 then
                for k, v in pairs(u14) do
                    if 20 < v1 - v.t0 then
                        u14[k] = nil
                    end
                end
            end

            local Attribute = a1:GetAttribute("uniqueid")

            if type(Attribute) ~= "string" or Attribute == "" then
                Attribute = HttpService:GenerateGUID(false)
            end

            local v2, v3, v4 = u10.pose(a2)
            local v5 = {
                t0 = v1,
                sid = Attribute,
                o = a3,
                d = a4.Unit,
                s = v2,
                st = v3,
                sg = v4,
                pts = {a3},
                span = {},
                victims = {},
                spall = {},
            }
            u14[a1] = v5

            if a5 ~= nil then
                u18[a5] = v5
            end

            return v5
        end

        return nil
    end

    return nil
end

function u10.spall(a1, a2, a3, a4) -- Line: 144; upvalues: u18 (val), chassisOf (val), hullOf (val)
    local v1 = false

    if a1 ~= nil then
        v1 = u18[a1]
    end

    if v1
        and typeof(a2) == "Vector3"
        and typeof(a3) == "Vector3"
        and typeof(a4) == "Instance"
        and not ((a3 - a2).Magnitude < 0.05) then
        local CFrame, kind, pts, v2
        local v3 = chassisOf(a4)
        local v4 = v3 and hullOf(a4)

        if not v4 then
            return
        end

        local v5 = v1.spall[v3]

        if not v5 then
            v1.spall[v3] = {hit = 0, inert = 0, pts = {}, kind = {}}
        end

        v3 = a4:GetAttribute("Health")
        v1 = false

        if type(v3) == "number" then
            v1 = v3 > 0
        end

        if v1 then
            if 64 <= v5.hit then
                return
            end

            v5.hit = v5.hit + 1
            CFrame = v4.CFrame
            pts = v5.pts
            pts[#pts + 1] = (CFrame:PointToObjectSpace(a2))
            pts[#pts + 1] = (CFrame:PointToObjectSpace(a3))
            kind = v5.kind
            v2 = #v5.kind + 1
            kind[v2] = if not v1 then "0" else "1"

            return
        end

        if 40 <= v5.inert then
            return
        end

        v5.inert = v5.inert + 1
        CFrame = v4.CFrame
        pts = v5.pts
        pts[#pts + 1] = (CFrame:PointToObjectSpace(a2))
        pts[#pts + 1] = (CFrame:PointToObjectSpace(a3))
        kind = v5.kind
        v2 = #v5.kind + 1
        kind[v2] = if not v1 then "0" else "1"
    end
end

local function takeSpall(a1, a2) -- Line: 179
    local v1 = a2 and a1.spall[a2]

    if v1 and #v1.kind ~= 0 then
        local pts = v1.pts
        local v2 = table.concat(v1.kind)
        v1.pts = {}
        v1.kind = {}

        return pts, v2
    end

    return nil, nil
end

local function encodeSpall(a1) -- Line: 190
    local v1, v2, v3
    local v4 = buffer.create(#a1 * 6)

    for i, v in ipairs(a1) do
        v3 = (i - 1) * 6
        v2 = math.clamp(math.round(v.X * 100), -32768, 32767)

        buffer.writei16(v4, v3, v2)

        v1 = v3 + 2
        v2 = math.clamp(math.round(v.Y * 100), -32768, 32767)

        buffer.writei16(v4, v1, v2)

        v1 = v3 + 4
        v2 = math.clamp(math.round(v.Z * 100), -32768, 32767)

        buffer.writei16(v4, v1, v2)
    end

    return v4
end

local function sendSpall(a1, a2) -- Line: 201; upvalues: takeSpall (val), u22 (val), encodeSpall (val)
    local v1, v2 = takeSpall(a1, a2)

    if v1 and not u22 then
        local KillcamSpall = game.ReplicatedStorage:FindFirstChild("KillcamSpall")
        local HullNode = a2:FindFirstChild("HullNode")
        local Attribute = HullNode and HullNode:GetAttribute("Owner")

        if KillcamSpall and KillcamSpall:IsA("RemoteEvent") and type(Attribute) == "string" then
            KillcamSpall:FireServer(a1.sid, Attribute, encodeSpall(v1), v2)
            return nil, nil, #v2
        end

        return nil, nil, nil
    end

    return v1, v2, nil
end

function u10.step(a1, a2) -- Line: 216; upvalues: thin (val)
    if a1 and typeof(a2) == "Vector3" then
        local pts = a1.pts
        local span = a1.span
        local v1 = #span

        if v1 > 0 then
            local v2 = pts[#pts]
            local v3 = a2 - v2
            local v4 = v3:Dot(v3)
            local v5 = v1 >= 48

            if not v5 and v4 > 1e-06 then
                local v6

                for i = 1, v1 do
                    v6 = span[i] - v2

                    if 0.25 < (v6 - v3 * math.clamp(v6:Dot(v3) / v4, 0, 1)).Magnitude then
                        v5 = true
                        break
                    end
                end
            end

            if v5 then
                pts[#pts + 1] = span[v1]
                table.clear(span)

                if #pts >= 40 then
                    thin(pts)
                end
            end
        end

        span[#span + 1] = a2
    end
end

function u10.contact(a1, a2, a3, a4) -- Line: 248; upvalues: chassisOf (val), u10 (val)
    if a1 and typeof(a3) == "Vector3" then
        local v1 = chassisOf(a2)

        if v1 and not a1.victims[v1] then
            local v2, v3, v4 = u10.pose(v1)

            if not v2 then
                return
            end

            local v5 = table.clone(a1.pts)

            if 0.05 < (v5[#v5] - a3).Magnitude then
                v5[#v5 + 1] = a3
            end

            local victims = a1.victims
            local v6 = {v = v2, vt = v3, vg = v4, h = a3}
            v6.hd = not (typeof(a4) ~= "Vector3") and 0.001 < a4.Magnitude and a4.Unit
                or nil
            v6.hr = tonumber((a2:GetAttribute("PartRef")))
            v6.p = v5
            victims[v1] = v6
        end
    end
end

function u10.packet(a1, a2, a3, a4) -- Line: 275; upvalues: u14 (val), chassisOf (val), u10 (val), sendSpall (val)
    local v1 = a1 and u14[a1]

    if not v1 then
        return nil
    end

    local v2 = chassisOf(a2)
    local v3 = v2 and v1.victims[v2]

    if v2 and not v3 then
        u10.contact(v1, a2, a3, a4)

        v3 = v1.victims[v2]
    end

    local v4, v5, v6 = sendSpall(v1, v2)

    if v3 and not v3.sent then
        v3.sent = true
        return {
            sp = v4,
            sk = v5,
            sn = v6,
            sid = v1.sid,
            v = v3.v,
            vt = v3.vt,
            vg = v3.vg,
            h = v3.h,
            hd = v3.hd,
            hr = v3.hr,
            p = v3.p,
            o = v1.o,
            d = v1.d,
            s = v1.s,
            st = v1.st,
            sg = v1.sg,
        }
    end

    return {sid = v1.sid, sp = v4, sk = v5, sn = v6}
end

return u10