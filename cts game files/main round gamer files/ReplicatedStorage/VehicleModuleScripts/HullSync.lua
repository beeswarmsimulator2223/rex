-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HullSync
-- Decompile time: 138.08 ms

local RunService = game:GetService("RunService")
local HullSyncCodec = require(script.Parent:WaitForChild("HullSyncCodec"))
local u13 = {}
local Value = Enum.RenderPriority.First.Value
local u16 = {}
local u17 = 0
local u18 = false
local u19 = nil
local u20 = nil
local u21 = 0
local u22 = nil

local function finiteNum(a1) -- Line: 36
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 == a1 then
            v1 = (math.abs(a1)) < 1000000000
        end
    end

    return v1
end

local function finiteVec(a1) -- Line: 40
    local v1 = false

    if typeof(a1) == "Vector3" then
        local X = a1.X
        v1 = false

        if type(X) == "number" then
            v1 = false

            if X == X then
                v1 = (math.abs(X)) < 1000000000
            end
        end

        if v1 then
            local Y = a1.Y
            v1 = false

            if type(Y) == "number" then
                v1 = false

                if Y == Y then
                    v1 = (math.abs(Y)) < 1000000000
                end
            end

            if v1 then
                local Z = a1.Z
                v1 = false

                if type(Z) == "number" then
                    v1 = false

                    if Z == Z then
                        v1 = (math.abs(Z)) < 1000000000
                    end
                end

                if v1 then
                    v1 = a1.Magnitude < 1000000
                end
            end
        end
    end

    return v1
end

local function finiteCF(a1) -- Line: 44
    if typeof(a1) == "CFrame" then
        local Position = a1.Position
        local v1 = false

        if typeof(Position) == "Vector3" then
            local X = Position.X
            v1 = false

            if type(X) == "number" then
                v1 = false

                if X == X then
                    v1 = (math.abs(X)) < 1000000000
                end
            end

            if v1 then
                local Y = Position.Y
                v1 = false

                if type(Y) == "number" then
                    v1 = false

                    if Y == Y then
                        v1 = (math.abs(Y)) < 1000000000
                    end
                end

                if v1 then
                    local Z = Position.Z
                    v1 = false

                    if type(Z) == "number" then
                        v1 = false

                        if Z == Z then
                            v1 = (math.abs(Z)) < 1000000000
                        end
                    end

                    if v1 then
                        v1 = Position.Magnitude < 1000000
                    end
                end
            end
        end

        if v1 then
            local RightVector = a1.RightVector
            local v2 = false

            if typeof(RightVector) == "Vector3" then
                local X_2 = RightVector.X
                v2 = false

                if type(X_2) == "number" then
                    v2 = false

                    if X_2 == X_2 then
                        v2 = (math.abs(X_2)) < 1000000000
                    end
                end

                if v2 then
                    local Y_2 = RightVector.Y
                    v2 = false

                    if type(Y_2) == "number" then
                        v2 = false

                        if Y_2 == Y_2 then
                            v2 = (math.abs(Y_2)) < 1000000000
                        end
                    end

                    if v2 then
                        local Z_2 = RightVector.Z
                        v2 = false

                        if type(Z_2) == "number" then
                            v2 = false

                            if Z_2 == Z_2 then
                                v2 = (math.abs(Z_2)) < 1000000000
                            end
                        end

                        if v2 then
                            v2 = RightVector.Magnitude < 1000000
                        end
                    end
                end
            end

            if v2 then
                v2 = (math.abs(RightVector.Magnitude - 1)) < 0.05
            end

            return v2
        end
    end

    return false
end

local function enabled() -- Line: 52; upvalues: HullSyncCodec (val)
    if shared.hullSyncDisabled then
        return false
    end

    return HullSyncCodec.enabled()
end

local function hermite(a1, a2, a3, a4, a5, a6) -- Line: 59
    local v1 = a6 * a6
    local v2 = v1 * a6
    local v3 = 2 * v2 - 3 * v1 + 1
    local v4 = v2 - 2 * v1 + a6
    local v5 = -2 * v2 + 3 * v1
    local v6 = v2 - v1

    return a1 * v3 + a2 * (a5 * v4) + a3 * v5 + a4 * (a5 * v6)
end

local function copyRots(a1, a2) -- Line: 69
    local v1 = #a1

    for i = 1, v1 do
        a2[i] = a1[i]
    end

    local v2 = #a2
    v1 = #a1 + 1

    for j = v2, v1, -1 do
        a2[j] = nil
    end

    return a2
end

local function extrapolate(a1, a2, a3) -- Line: 79
    local v1 = a1.cf.Position + a1.lv * a2
    local Rotation = a1.cf.Rotation
    local Magnitude = a1.av.Magnitude

    if Magnitude > 0.0001 then
        Rotation = CFrame.fromAxisAngle(a1.av / Magnitude, Magnitude * a2) * Rotation
    end

    local v2 = CFrame.new(v1) * Rotation
    local lv = a1.lv
    local av = a1.av
    local j = a1.j
    local v3 = #j

    for i = 1, v3 do
        a3[i] = j[i]
    end

    local v4 = #a3
    v3 = #j + 1

    for j2 = v4, v3, -1 do
        a3[j2] = nil
    end

    return v2, lv, av, a3, a1.jh
end

local function between(a1, a2, a3, a4) -- Line: 89
    local v1, v2
    local v3 = a2.t - a1.t

    if v3 <= 1e-06 then
        local cf = a2.cf
        local lv = a2.lv
        local av = a2.av
        local j = a2.j
        v1 = #j

        for m = 1, v1 do
            a4[m] = j[m]
        end

        v2 = #a4
        v1 = #j + 1

        for i5 = v2, v1, -1 do
            a4[i5] = nil
        end

        return cf, lv, av, a4, a2.jh
    end

    local v4 = math.clamp((a3 - a1.t) / v3, 0, 1)
    local Position = a1.cf.Position
    local lv_2 = a1.lv
    local Position_2 = a2.cf.Position
    local lv_3 = a2.lv
    local v5 = v4 * v4
    v2 = v5 * v4
    local v6 = 2 * v2 - 3 * v5 + 1
    local v7 = v2 - 2 * v5 + v4
    local v8 = -2 * v2 + 3 * v5
    local v9 = v2 - v5
    local v10 = Position * v6 + lv_2 * (v3 * v7) + Position_2 * v8 + lv_3 * (v3 * v9)
    v3 = a1.cf.Rotation:Lerp(a2.cf.Rotation, v4)

    if a1.jh ~= a2.jh then
        local j_3 = a2.j
        local v11 = #j_3

        for i = 1, v11 do
            a4[i] = j_3[i]
        end

        v1 = #a4
        v11 = #j_3 + 1

        for j2 = v1, v11, -1 do
            a4[j2] = nil
        end
    else
        local v12 = #a2.j

        for k = 1, v12 do
            v1 = a1.j[k]
            v2 = a2.j[k]
            a4[k] = (v1:Lerp(v2, v4))
        end

        local v13 = #a4
        v12 = #a2.j + 1

        for n = v13, v12, -1 do
            a4[n] = nil
        end
    end

    return CFrame.new(v10) * v3, (a1.lv:Lerp(a2.lv, v4)), (a1.av:Lerp(a2.av, v4)), a4, a2.jh
end

local function anchorPart(a1, a2) -- Line: 110
    local u2 = {asserting = false, part = a2, serverAnchored = a2.Anchored}
    u2.asserting = true
    a2.Anchored = true
    u2.asserting = false
    u2.conn = (a2:GetPropertyChangedSignal("Anchored")):Connect(function() -- Line: 115; upvalues: u2 (val), a2 (val)
        if u2.asserting then
            return
        end

        u2.serverAnchored = a2.Anchored

        if not a2.Anchored then
            u2.asserting = true
            a2.Anchored = true
            u2.asserting = false
        end
    end)
    a1[#a1 + 1] = u2
end

local function unanchorAll(a1) -- Line: 129
    local part, v1
    local v2 = a1

    for i = #a1, 1, -1 do
        v1 = v2[i]
        v1.conn:Disconnect()

        part = v1.part

        if part.Parent then
            v1.asserting = true
            part.Anchored = v1.serverAnchored == true
            v1.asserting = false
        end

        v2[i] = nil
    end
end

local function releaseJoints(a1, a2) -- Line: 143; upvalues: unanchorAll (val)
    if not a1.chain then
        return
    end

    unanchorAll(a1.jointParts)

    a1.chain = nil
    a1.jointHash = nil
    a1.jointTotal = 0
    a1.displayedJ = {}

    if a1.debug then
        print(("[HullSync] %s joints released (%s)"):format(a1.chassis.Name, (tostring(a2))))
    end
end

local function release(a1, a2) -- Line: 157; upvalues: releaseJoints (val), unanchorAll (val), HullSyncCodec (val)
    if not a1.claimed then
        return
    end

    releaseJoints(a1, a2)

    a1.claimed = false
    unanchorAll(a1.parts)

    local hull = a1.hull

    if hull.Parent then
        hull:SetAttribute(HullSyncCodec.ATTR_VEL, nil)
        hull:SetAttribute(HullSyncCodec.ATTR_ANGVEL, nil)
    end

    a1.displayed = nil
    a1.corr = CFrame.identity
    a1.playT = nil

    if a1.debug then
        print(("[HullSync] %s released (%s)"):format(a1.chassis.Name, (tostring(a2))))
    end
end

local function resolveChain(a1, a2, a3) -- Line: 177
    local AssemblyRootPart, AssemblyRootPart_2, v1, v2, v3
    local v4 = {[a1.hull] = true}
    local v5 = {}

    for i, v in ipairs(a3) do
        v4[v.unknownRoot] = true
        v5[v.index] = true
    end

    local v6 = {}

    for i2, i3 in ipairs(a2) do
        if not v5[i2] then
            v6[i2] = i3
        end
    end

    v5 = {}
    local v7 = true
    local v8, v9 = a2, a3

    while v7 do
        v7 = false
        v3 = #v8

        for j = 1, v3 do
            v1 = v6[j]

            if v1 then
                AssemblyRootPart = v1.p0.AssemblyRootPart
                AssemblyRootPart_2 = v1.p1.AssemblyRootPart
                v2 = nil

                if AssemblyRootPart and AssemblyRootPart_2 and AssemblyRootPart ~= AssemblyRootPart_2 then
                    if not v4[AssemblyRootPart] then
                        if v4[AssemblyRootPart_2] and not v4[AssemblyRootPart] then
                            v2 = {
                                invert = true,
                                known = v1.p1,
                                knownAtt = v1.a1,
                                unknown = v1.p0,
                                unknownAtt = v1.a0,
                                knownRoot = AssemblyRootPart_2,
                                unknownRoot = AssemblyRootPart,
                            }
                        end
                    elseif not v4[AssemblyRootPart_2] then
                        v2 = {
                            invert = false,
                            known = v1.p0,
                            knownAtt = v1.a0,
                            unknown = v1.p1,
                            unknownAtt = v1.a1,
                            knownRoot = AssemblyRootPart,
                            unknownRoot = AssemblyRootPart_2,
                        }
                    elseif v4[AssemblyRootPart_2] and not v4[AssemblyRootPart] then
                        v2 = {
                            invert = true,
                            known = v1.p1,
                            knownAtt = v1.a1,
                            unknown = v1.p0,
                            unknownAtt = v1.a0,
                            knownRoot = AssemblyRootPart_2,
                            unknownRoot = AssemblyRootPart,
                        }
                    end
                end

                if v2 then
                    v2.index = j
                    v2.kind = v1.kind
                    v2.p0 = v1.p0
                    v2.p1 = v1.p1
                    v2.offKnown = v2.knownRoot.CFrame:ToObjectSpace(v2.known.CFrame)
                    v2.offUnknown = v2.unknown.CFrame:ToObjectSpace(v2.unknownRoot.CFrame)
                    v4[v2.unknownRoot] = true
                    v9[#v9 + 1] = v2
                    v5[#v5 + 1] = v2
                    v6[j] = false
                    v7 = true
                elseif AssemblyRootPart and AssemblyRootPart_2 then
                    if AssemblyRootPart == AssemblyRootPart_2
                        or v4[AssemblyRootPart] and v4[AssemblyRootPart_2] then
                        v6[j] = false
                    end
                end
            end
        end
    end

    return v5
end

local function engineRel(a1) -- Line: 229; upvalues: HullSyncCodec (val)
    if a1.kind == HullSyncCodec.KIND_FREE then
        return a1.p0.CFrame:ToObjectSpace(a1.p1.CFrame)
    end

    return (a1.p0.CFrame.Rotation:Inverse()) * a1.p1.CFrame.Rotation
end

local function claimJoints(a1, a2) -- Line: 236; upvalues: HullSyncCodec (val), resolveChain (val), anchorPart (val)
    local v1, v2 = HullSyncCodec.joints(a1.chassis)

    if v2 == a2 and #v1 ~= 0 then
        local index, v3
        local chain = a1.chain or {}
        local v4 = resolveChain(a1, v1, chain)

        if #v4 == 0 then
            return a1.chain ~= nil
        end

        local displayedJ = a1.displayedJ or {}
        local v5, v6 = a1, a2

        for i, v in ipairs(v4) do
            index = v.index
            v3 = if v.kind ~= HullSyncCodec.KIND_FREE then
                (v.p0.CFrame.Rotation:Inverse()) * v.p1.CFrame.Rotation
            else
                v.p0.CFrame:ToObjectSpace(v.p1.CFrame)
            displayedJ[index] = v3

            anchorPart(v5.jointParts, v.unknownRoot)
        end

        v5.chain = chain
        v5.jointHash = v6
        v5.jointTotal = #v1
        v5.displayedJ = displayedJ

        if v5.debug then
            print(("[HullSync] %s joints claimed (%d of %d, +%d)"):format(v5.chassis.Name, #chain, #v1, #v4))
        end

        return true
    end

    HullSyncCodec.invalidateJoints(a1.chassis)

    return false
end

local function poseJoints(a1, a2, a3) -- Line: 262; upvalues: HullSyncCodec (val)
    local v1, v2, v3, v4, v5, v6
    local v7 = {[a1.hull] = a2}

    for i, v in ipairs(a1.chain) do
        v6 = v7[v.knownRoot]
        v1 = a3[v.index]

        if v6 and v1 then
            if v.invert then
                v1 = v1:Inverse()
            end

            v2 = v6 * v.offKnown

            if v.kind ~= HullSyncCodec.KIND_FREE then
                v4 = v2:PointToWorldSpace(v.knownAtt.Position)
                v5 = v2.Rotation * v1
                v3 = CFrame.new(v4 - v5:VectorToWorldSpace(v.unknownAtt.Position)) * v5
            else
                v3 = v2 * v1
            end

            v2 = v3 * v.offUnknown
            v7[v.unknownRoot] = v2
            v.unknownRoot.CFrame = v2
        end
    end
end

local function claim(a1) -- Line: 287; upvalues: anchorPart (val)
    anchorPart(a1.parts, a1.hull)

    a1.claimed = true
    a1.displayed = nil
    a1.corr = CFrame.identity
    a1.playT = nil
    a1.claimedAt = os.clock()
    a1.jointRetryAt = 0

    if a1.debug then
        print(("[HullSync] %s claimed (server anchored=%s, %d samples)"):format(a1.chassis.Name, tostring(a1.parts[1].serverAnchored), #a1.samples))
    end
end

local function bind() -- Line: 300; upvalues: u18 (ref), RunService (val), Value (val), u22 (ref)
    if u18 then
        return
    end

    u18 = true
    RunService:BindToRenderStep(
        "HullSyncFrame",
        Value,
        function(a1) -- Line: 305; upvalues: u22 (upval)
            u22(a1)
        end
    )
end

local function unbind() -- Line: 310; upvalues: u18 (ref), RunService (val)
    if not u18 then
        return
    end

    u18 = false
    RunService:UnbindFromRenderStep("HullSyncFrame")
end

local function destroyState(a1)
    -- Line: 318
    -- upvalues: release (val), u16 (val), u17 (ref), u18 (ref), RunService (val)
    release(a1, "detach")

    if u16[a1.hull] == a1 then
        u16[a1.hull] = nil
        u17 = u17 - 1
    end

    if u17 <= 0 then
        u17 = 0

        if not u18 then
            return
        end

        u18 = false
        RunService:UnbindFromRenderStep("HullSyncFrame")
    end
end

function u13.attach(a1, a2, a3)
    -- Line: 330
    -- upvalues: u16 (val), HullSyncCodec (val), u17 (ref), u18 (ref), RunService (val), Value (val), u22 (ref)
    local v1 = u16[a1]

    if v1 then
        if a3 then
            v1.opts = a3
        end

        return v1
    end

    v1 = {
        jointRetryAt = 0,
        claimed = false,
        lastUnderrun = (-1 / 0),
        underruns = 0,
        extrapolating = false,
        lastT = (-1 / 0),
        lastArrival = (-1 / 0),
        ringN = 0,
        ringI = 0,
        clockErr = 0,
        hull = a1,
        chassis = a2,
        opts = a3 or {},
        samples = {},
        parts = {},
        jointParts = {},
        targetJ = {},
        displayedJ = {},
        delay = HullSyncCodec.delay(),
        corr = CFrame.identity,
        winStart = os.clock(),
        ring = table.create(90),
        debug = HullSyncCodec.debug(),
    }
    u16[a1] = v1
    u17 = u17 + 1

    if u18 then
        return v1
    end

    u18 = true
    RunService:BindToRenderStep(
        "HullSyncFrame",
        Value,
        function(a1) -- Line: 305; upvalues: u22 (upval)
            u22(a1)
        end
    )

    return v1
end

function u13.detach(a1) -- Line: 376; upvalues: u16 (val), release (val), u17 (ref), u18 (ref), RunService (val)
    local v1 = u16[a1]

    if v1 then
        release(v1, "detach")

        if u16[v1.hull] == v1 then
            u16[v1.hull] = nil
            u17 = u17 - 1
        end

        if u17 <= 0 then
            u17 = 0

            if not u18 then
                return
            end

            u18 = false
            RunService:UnbindFromRenderStep("HullSyncFrame")
        end
    end
end

function u13.detachAll() -- Line: 383; upvalues: u16 (val), release (val), u17 (ref), u18 (ref), RunService (val)
    for k, v in pairs(u16) do
        release(v, "detach")

        if u16[v.hull] == v then
            u16[v.hull] = nil
            u17 = u17 - 1
        end

        if u17 <= 0 then
            u17 = 0

            if u18 then
                u18 = false
                RunService:UnbindFromRenderStep("HullSyncFrame")
            end
        end
    end
end

function u13.isAttached(a1) -- Line: 389; upvalues: u16 (val)
    return u16[a1] ~= nil
end

function u13.isSynced(a1) -- Line: 393; upvalues: u16 (val)
    local v1 = u16[a1]
    local claimed = false

    if v1 ~= nil then
        claimed = v1.claimed
    end

    return claimed
end

function u13.count() -- Line: 398; upvalues: u16 (val), u17 (ref)
    local v1 = 0

    for k, v in pairs(u16) do
        if v.claimed then
            v1 = v1 + 1
        end
    end

    return u17, v1
end

function u13.push(a1, a2) -- Line: 408; upvalues: u16 (val)
    local v1, v2
    local v3 = u16[a1]

    if not v3 then
        return false
    end

    local cf = a2.cf

    if typeof(cf) ~= "CFrame" then
        v1 = false
    else
        local Position = cf.Position
        v2 = false

        if typeof(Position) == "Vector3" then
            local X = Position.X
            v2 = false

            if type(X) == "number" then
                v2 = false

                if X == X then
                    v2 = (math.abs(X)) < 1000000000
                end
            end

            if v2 then
                local Y = Position.Y
                v2 = false

                if type(Y) == "number" then
                    v2 = false

                    if Y == Y then
                        v2 = (math.abs(Y)) < 1000000000
                    end
                end

                if v2 then
                    local Z = Position.Z
                    v2 = false

                    if type(Z) == "number" then
                        v2 = false

                        if Z == Z then
                            v2 = (math.abs(Z)) < 1000000000
                        end
                    end

                    if v2 then
                        v2 = Position.Magnitude < 1000000
                    end
                end
            end
        end

        if v2 then
            local RightVector = cf.RightVector
            v1 = false

            if typeof(RightVector) == "Vector3" then
                local X_2 = RightVector.X
                v1 = false

                if type(X_2) == "number" then
                    v1 = false

                    if X_2 == X_2 then
                        v1 = (math.abs(X_2)) < 1000000000
                    end
                end

                if v1 then
                    local Y_2 = RightVector.Y
                    v1 = false

                    if type(Y_2) == "number" then
                        v1 = false

                        if Y_2 == Y_2 then
                            v1 = (math.abs(Y_2)) < 1000000000
                        end
                    end

                    if v1 then
                        local Z_2 = RightVector.Z
                        v1 = false

                        if type(Z_2) == "number" then
                            v1 = false

                            if Z_2 == Z_2 then
                                v1 = (math.abs(Z_2)) < 1000000000
                            end
                        end

                        if v1 then
                            v1 = RightVector.Magnitude < 1000000
                        end
                    end
                end
            end

            if v1 then
                v1 = (math.abs(RightVector.Magnitude - 1)) < 0.05
            end
        else
            v1 = false
        end
    end

    if v1 then
        local lv = a2.lv
        v1 = false

        if typeof(lv) == "Vector3" then
            local X_3 = lv.X
            v1 = false

            if type(X_3) == "number" then
                v1 = false

                if X_3 == X_3 then
                    v1 = (math.abs(X_3)) < 1000000000
                end
            end

            if v1 then
                local Y_3 = lv.Y
                v1 = false

                if type(Y_3) == "number" then
                    v1 = false

                    if Y_3 == Y_3 then
                        v1 = (math.abs(Y_3)) < 1000000000
                    end
                end

                if v1 then
                    local Z_3 = lv.Z
                    v1 = false

                    if type(Z_3) == "number" then
                        v1 = false

                        if Z_3 == Z_3 then
                            v1 = (math.abs(Z_3)) < 1000000000
                        end
                    end

                    if v1 then
                        v1 = lv.Magnitude < 1000000
                    end
                end
            end
        end

        if v1 then
            local av = a2.av
            v1 = false

            if typeof(av) == "Vector3" then
                local X_4 = av.X
                v1 = false

                if type(X_4) == "number" then
                    v1 = false

                    if X_4 == X_4 then
                        v1 = (math.abs(X_4)) < 1000000000
                    end
                end

                if v1 then
                    local Y_4 = av.Y
                    v1 = false

                    if type(Y_4) == "number" then
                        v1 = false

                        if Y_4 == Y_4 then
                            v1 = (math.abs(Y_4)) < 1000000000
                        end
                    end

                    if v1 then
                        local Z_4 = av.Z
                        v1 = false

                        if type(Z_4) == "number" then
                            v1 = false

                            if Z_4 == Z_4 then
                                v1 = (math.abs(Z_4)) < 1000000000
                            end
                        end

                        if v1 then
                            v1 = av.Magnitude < 1000000
                        end
                    end
                end
            end

            if v1 then
                local t = a2.t
                v1 = false

                if type(t) == "number" then
                    v1 = false

                    if t == t then
                        v1 = (math.abs(t)) < 1000000000
                    end
                end

                if v1 then
                    if a2.t <= v3.lastT then
                        return false
                    end

                    v1 = os.clock()
                    v3.lastT = a2.t
                    v3.lastArrival = v1
                    local v4 = v1 - a2.t

                    if 4 < v1 - v3.winStart then
                        v3.prevWinMin = v3.winMin
                        v3.winMin = nil
                        v3.winStart = v1
                    end

                    v2 = v3.winMin and math.min(v3.winMin, v4) or v4
                    v3.winMin = v2
                    local winMin_3 = v3.prevWinMin
                        and math.min(v3.prevWinMin, v3.winMin)
                        or v3.winMin
                    v3.offsetTarget = winMin_3

                    if v3.offset == nil or winMin_3 < v3.offset then
                        v3.offset = winMin_3
                    end

                    local samples = v3.samples
                    samples[#samples + 1] = a2

                    return true
                end
            end
        end
    end

    return false
end

local function poseAt(a1, a2) -- Line: 439; upvalues: extrapolate (val), between (val)
    local v1, v2, v3
    local samples = a1.samples
    local v4 = #samples
    local v5 = samples[v4]
    local targetJ = a1.targetJ

    if v5.t <= a2 then
        v3 = a2 - v5.t
        a1.extrapolating = v3 > 0.004

        return extrapolate(v5, math.min(v3, 0.2), targetJ)
    end

    a1.extrapolating = false
    v3 = samples[1]

    if a2 <= v3.t then
        local cf = v3.cf
        local lv = v3.lv
        local av = v3.av
        local j = v3.j
        v1 = #j

        for n = 1, v1 do
            targetJ[n] = j[n]
        end

        v2 = #targetJ
        v1 = #j + 1

        for m = v2, v1, -1 do
            targetJ[m] = nil
        end

        return cf, lv, av, targetJ, v3.jh
    end

    for i = v4 - 1, 1, -1 do
        v3 = samples[i]

        if v3.t <= a2 then
            return between(v3, samples[i + 1], a2, targetJ)
        end
    end

    local cf_2 = v5.cf
    local lv_2 = v5.lv
    local av_2 = v5.av
    local j_2 = v5.j
    v1 = #j_2

    for j2 = 1, v1 do
        targetJ[j2] = j_2[j2]
    end

    v2 = #targetJ
    v1 = #j_2 + 1

    for k = v2, v1, -1 do
        targetJ[k] = nil
    end

    return cf_2, lv_2, av_2, targetJ, v5.jh
end

local function trim(a1, a2) -- Line: 463
    local samples = a1.samples
    local v1 = a2 - 1
    local v2 = 0
    local v3 = #samples - 2

    for i = 1, v3 do
        if not (samples[i].t < v1) then
            break
        end

        v2 = i
    end

    if v2 > 0 then
        table.move(samples, v2 + 1, #samples, 1)

        local v4 = #samples
        v3 = #samples - v2 + 1

        for j = v4, v3, -1 do
            samples[j] = nil
        end
    end
end

local function ringPush(a1, a2) -- Line: 482
    a1.ringI = a1.ringI % 90 + 1
    a1.ring[a1.ringI] = a2

    if a1.ringN < 90 then
        a1.ringN = a1.ringN + 1
    end
end

local function ringCV(a1) -- Line: 490
    local v1
    local ringN = a1.ringN

    if ringN < 10 then
        return nil
    end

    local v2 = 0
    local v3 = 0

    for i = 1, ringN do
        v1 = a1.ring[i]
        v2 = v2 + v1
        v3 = v3 + v1 * v1
    end

    local v4 = v2 / ringN

    if v4 < 0.0001 then
        return 0
    end

    return math.sqrt((math.max(v3 / ringN - v4 * v4, 0))) / v4
end

local function statLine(a1) -- Line: 508; upvalues: ringCV (val)
    local v1 = a1.samples[#a1.samples]
    local v2 = ringCV(a1)
    local Name = a1.chassis.Name
    local v3 = tostring(a1.claimed)
    local v4 = #a1.samples
    local v5 = a1.delay * 1000
    local v6 = a1.offset and ("%.0fms"):format(a1.offset * 1000) or "?"
    local v7 = a1.clockErr * 1000
    local underruns = a1.underruns
    local v8 = tostring(a1.extrapolating)
    local v9 = v1 and ("%.0fms"):format(((os.clock()) - a1.lastArrival) * 1000) or "-"
    local v10 = v2 and ("%.1f%%"):format(v2 * 100) or "-"
    local v11 = a1.chain and #a1.chain or 0
    local jointTotal = a1.jointTotal or v1 and v1.jn or 0

    return ("%s claimed=%s buf=%d delay=%.0fms offset=%s clockErr=%.2fms underruns=%d extrap=%s age=%s dispCV=%s joints=%d/%d"):format(Name, v3, v4, v5, v6, v7, underruns, v8, v9, v10, v11, jointTotal)
end

function u13.stats() -- Line: 520; upvalues: u17 (ref), u20 (ref), HullSyncCodec (val), u16 (val), statLine (val)
    local v1 = {
        ("HullSync: attached=%d period=%.2fms smooth=%.0fms"):format(u17, (u20 or 0) * 1000, (HullSyncCodec.smooth()) * 1000),
    }

    for k, v in pairs(u16) do
        v1[#v1 + 1] = "  " .. statLine(v)
    end

    return table.concat(v1, "\n")
end

local function stepState(a1, a2, a3)
    -- Line: 528
    -- upvalues: release (val), u16 (val), u17 (ref), u18 (ref), RunService (val), u20 (ref), claim (val)
    -- upvalues: HullSyncCodec (val), poseAt (val), trim (val), releaseJoints (val), claimJoints (val), poseJoints (val)
    local hull = a1.hull

    if hull.Parent and hull:IsDescendantOf(workspace) then
        local CFrame_2, Magnitude, Magnitude_4, Position, RightVector, X, X_2, Y, Y_2, Z, Z_2, displayed, displayedJ,
            playT_3, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13

        if not a3 then
            release(a1, "disabled")
            return
        end

        local opts = a1.opts

        if opts.shouldSync and not opts.shouldSync() then
            release(a1, "shouldSync false")
            return
        end

        local samples = a1.samples
        local v14 = #samples

        if v14 == 0 then
            return
        end

        if a2 - a1.lastArrival > 1 then
            release(a1, "stream stale")
            return
        end

        if a1.claimed then
            v14 = u20 or 0.016666666666666666

            if a1.offsetTarget and a1.offset < a1.offsetTarget then
                a1.offset = math.min(a1.offsetTarget, a1.offset + 0.02 * v14)
            end

            v10 = HullSyncCodec.delay()

            if v10 < a1.delay then
                a1.delay = math.max(v10, a1.delay - 0.01 * v14)
            elseif a1.delay < v10 then
                a1.delay = v10
            end

            v10 = a2 - a1.offset - a1.delay

            if a1.playT == nil then
                a1.playT = v10
                a1.clockErr = 0
            elseif not (0.05 < (math.abs(v10 - a1.playT))) then
                a1.playT = a1.playT + v14
                v9 = v10 - a1.playT
                a1.clockErr = v9
                a1.playT = a1.playT + math.clamp(v9 * 0.1, -0.0005, 0.0005)
            else
                a1.playT = v10
                a1.clockErr = 0
            end

            playT_3 = a1.playT
            v11, v12, v13, v1, v2 = poseAt(a1, playT_3)

            if a1.extrapolating and 1 < v12.Magnitude then
                if 0.25 < a2 - a1.lastUnderrun then
                    a1.underruns = a1.underruns + 1
                    a1.delay = math.min(0.2, a1.delay + 0.01)
                end

                a1.lastUnderrun = a2
            end

            trim(a1, playT_3)

            displayed = a1.displayed

            if not displayed then
                CFrame_2 = hull.CFrame

                if (CFrame_2.Position - v11.Position).Magnitude < 20 then
                    a1.corr = CFrame_2 * v11:Inverse()
                end
            else
                Magnitude = (v11.Position - a1.lastTarget.Position).Magnitude

                if math.max(1, (a1.lastVel and a1.lastVel.Magnitude or 0) * v14 * 3)
                    < Magnitude then
                    if not (Magnitude > 20) then
                        a1.corr = displayed * v11:Inverse()
                    else
                        a1.corr = CFrame.identity
                    end
                end
            end

            if a1.corr ~= CFrame.identity then
                a1.corr = a1.corr:Lerp(CFrame.identity, 1 - (math.exp(-12 * v14)))

                if a1.corr.Position.Magnitude < 0.005 then
                    a1.corr = CFrame.identity
                end
            end

            v3 = a1.corr * v11
            v4 = HullSyncCodec.smooth()
            v5 = v4 > 0 and 1 - math.exp(-v14 / v4) or 1

            if displayed and v4 > 0 then
                v3 = displayed:Lerp(v3, v5)
            end

            if typeof(v3) ~= "CFrame" then
                v6 = false
            else
                Position = v3.Position
                v7 = false

                if typeof(Position) == "Vector3" then
                    X = Position.X
                    v7 = false

                    if type(X) == "number" then
                        v7 = false

                        if X == X then
                            v7 = (math.abs(X)) < 1000000000
                        end
                    end

                    if v7 then
                        Y = Position.Y
                        v7 = false

                        if type(Y) == "number" then
                            v7 = false

                            if Y == Y then
                                v7 = (math.abs(Y)) < 1000000000
                            end
                        end

                        if v7 then
                            Z = Position.Z
                            v7 = false

                            if type(Z) == "number" then
                                v7 = false

                                if Z == Z then
                                    v7 = (math.abs(Z)) < 1000000000
                                end
                            end

                            if v7 then
                                v7 = Position.Magnitude < 1000000
                            end
                        end
                    end
                end

                if v7 then
                    RightVector = v3.RightVector
                    v6 = false

                    if typeof(RightVector) == "Vector3" then
                        X_2 = RightVector.X
                        v6 = false

                        if type(X_2) == "number" then
                            v6 = false

                            if X_2 == X_2 then
                                v6 = (math.abs(X_2)) < 1000000000
                            end
                        end

                        if v6 then
                            Y_2 = RightVector.Y
                            v6 = false

                            if type(Y_2) == "number" then
                                v6 = false

                                if Y_2 == Y_2 then
                                    v6 = (math.abs(Y_2)) < 1000000000
                                end
                            end

                            if v6 then
                                Z_2 = RightVector.Z
                                v6 = false

                                if type(Z_2) == "number" then
                                    v6 = false

                                    if Z_2 == Z_2 then
                                        v6 = (math.abs(Z_2)) < 1000000000
                                    end
                                end

                                if v6 then
                                    v6 = RightVector.Magnitude < 1000000
                                end
                            end
                        end
                    end

                    if v6 then
                        v6 = (math.abs(RightVector.Magnitude - 1)) < 0.05
                    end
                else
                    v6 = false
                end
            end

            if not v6 then
                return
            end

            if displayed then
                Magnitude_4 = (v3.Position - displayed.Position).Magnitude
                a1.ringI = a1.ringI % 90 + 1
                a1.ring[a1.ringI] = Magnitude_4

                if a1.ringN < 90 then
                    a1.ringN = a1.ringN + 1
                end
            end

            hull.CFrame = v3
            a1.displayed = v3
            a1.lastTarget = v11
            a1.lastVel = v12
            a1.lastAngVel = v13

            hull:SetAttribute(HullSyncCodec.ATTR_VEL, v12)
            hull:SetAttribute(HullSyncCodec.ATTR_ANGVEL, v13)

            if a1.chain then
                if v2 == a1.jointHash and HullSyncCodec.jointsEnabled() then
                    if #a1.chain < (a1.jointTotal or 0) and a1.jointRetryAt <= a2 then
                        a1.jointRetryAt = a2 + 1
                        claimJoints(a1, v2)
                    end

                    displayedJ = a1.displayedJ
                    v6 = #v1

                    for j = 1, v6 do
                        v12 = displayedJ[j]
                        v8 = v12 and v5 < 1 and v12:Lerp(v1[j], v5) or v1[j]
                        displayedJ[j] = v8
                    end

                    poseJoints(a1, v3, displayedJ)

                    return
                end

                releaseJoints(a1, "joint set changed")

                a1.jointRetryAt = a2 + 1

                return
            end

            if HullSyncCodec.jointsEnabled() and v2 and a1.jointRetryAt <= a2 then
                if claimJoints(a1, v2) then
                    poseJoints(a1, v3, a1.displayedJ)
                    return
                end

                a1.jointRetryAt = a2 + 1
            end

            return
        end

        if not (v14 < 2) and a1.offset ~= nil and u20 ~= nil then
            if samples[v14].t - samples[1].t < a1.delay then
                return
            end

            if opts.canClaim and not opts.canClaim() then
                return
            end

            claim(a1)

            v14 = u20 or 0.016666666666666666

            if a1.offsetTarget and a1.offset < a1.offsetTarget then
                a1.offset = math.min(a1.offsetTarget, a1.offset + 0.02 * v14)
            end

            v10 = HullSyncCodec.delay()

            if v10 < a1.delay then
                a1.delay = math.max(v10, a1.delay - 0.01 * v14)
            elseif a1.delay < v10 then
                a1.delay = v10
            end

            v10 = a2 - a1.offset - a1.delay

            if a1.playT == nil then
                a1.playT = v10
                a1.clockErr = 0
            elseif not (0.05 < (math.abs(v10 - a1.playT))) then
                a1.playT = a1.playT + v14
                v9 = v10 - a1.playT
                a1.clockErr = v9
                a1.playT = a1.playT + math.clamp(v9 * 0.1, -0.0005, 0.0005)
            else
                a1.playT = v10
                a1.clockErr = 0
            end

            playT_3 = a1.playT
            v11, v12, v13, v1, v2 = poseAt(a1, playT_3)

            if a1.extrapolating and 1 < v12.Magnitude then
                if 0.25 < a2 - a1.lastUnderrun then
                    a1.underruns = a1.underruns + 1
                    a1.delay = math.min(0.2, a1.delay + 0.01)
                end

                a1.lastUnderrun = a2
            end

            trim(a1, playT_3)

            displayed = a1.displayed

            if not displayed then
                CFrame_2 = hull.CFrame

                if (CFrame_2.Position - v11.Position).Magnitude < 20 then
                    a1.corr = CFrame_2 * v11:Inverse()
                end
            else
                Magnitude = (v11.Position - a1.lastTarget.Position).Magnitude

                if math.max(1, (a1.lastVel and a1.lastVel.Magnitude or 0) * v14 * 3)
                    < Magnitude then
                    if not (Magnitude > 20) then
                        a1.corr = displayed * v11:Inverse()
                    else
                        a1.corr = CFrame.identity
                    end
                end
            end

            if a1.corr ~= CFrame.identity then
                a1.corr = a1.corr:Lerp(CFrame.identity, 1 - (math.exp(-12 * v14)))

                if a1.corr.Position.Magnitude < 0.005 then
                    a1.corr = CFrame.identity
                end
            end

            v3 = a1.corr * v11
            v4 = HullSyncCodec.smooth()
            v5 = v4 > 0 and 1 - math.exp(-v14 / v4) or 1

            if displayed and v4 > 0 then
                v3 = displayed:Lerp(v3, v5)
            end

            if typeof(v3) ~= "CFrame" then
                v6 = false
            else
                Position = v3.Position
                v7 = false

                if typeof(Position) == "Vector3" then
                    X = Position.X
                    v7 = false

                    if type(X) == "number" then
                        v7 = false

                        if X == X then
                            v7 = (math.abs(X)) < 1000000000
                        end
                    end

                    if v7 then
                        Y = Position.Y
                        v7 = false

                        if type(Y) == "number" then
                            v7 = false

                            if Y == Y then
                                v7 = (math.abs(Y)) < 1000000000
                            end
                        end

                        if v7 then
                            Z = Position.Z
                            v7 = false

                            if type(Z) == "number" then
                                v7 = false

                                if Z == Z then
                                    v7 = (math.abs(Z)) < 1000000000
                                end
                            end

                            if v7 then
                                v7 = Position.Magnitude < 1000000
                            end
                        end
                    end
                end

                if v7 then
                    RightVector = v3.RightVector
                    v6 = false

                    if typeof(RightVector) == "Vector3" then
                        X_2 = RightVector.X
                        v6 = false

                        if type(X_2) == "number" then
                            v6 = false

                            if X_2 == X_2 then
                                v6 = (math.abs(X_2)) < 1000000000
                            end
                        end

                        if v6 then
                            Y_2 = RightVector.Y
                            v6 = false

                            if type(Y_2) == "number" then
                                v6 = false

                                if Y_2 == Y_2 then
                                    v6 = (math.abs(Y_2)) < 1000000000
                                end
                            end

                            if v6 then
                                Z_2 = RightVector.Z
                                v6 = false

                                if type(Z_2) == "number" then
                                    v6 = false

                                    if Z_2 == Z_2 then
                                        v6 = (math.abs(Z_2)) < 1000000000
                                    end
                                end

                                if v6 then
                                    v6 = RightVector.Magnitude < 1000000
                                end
                            end
                        end
                    end

                    if v6 then
                        v6 = (math.abs(RightVector.Magnitude - 1)) < 0.05
                    end
                else
                    v6 = false
                end
            end

            if not v6 then
                return
            end

            if displayed then
                Magnitude_4 = (v3.Position - displayed.Position).Magnitude
                a1.ringI = a1.ringI % 90 + 1
                a1.ring[a1.ringI] = Magnitude_4

                if a1.ringN < 90 then
                    a1.ringN = a1.ringN + 1
                end
            end

            hull.CFrame = v3
            a1.displayed = v3
            a1.lastTarget = v11
            a1.lastVel = v12
            a1.lastAngVel = v13

            hull:SetAttribute(HullSyncCodec.ATTR_VEL, v12)
            hull:SetAttribute(HullSyncCodec.ATTR_ANGVEL, v13)

            if not a1.chain then
                if HullSyncCodec.jointsEnabled() and v2 and a1.jointRetryAt <= a2 then
                    if claimJoints(a1, v2) then
                        poseJoints(a1, v3, a1.displayedJ)
                        return
                    end

                    a1.jointRetryAt = a2 + 1
                end

                return
            end

            if v2 == a1.jointHash and HullSyncCodec.jointsEnabled() then
                if #a1.chain < (a1.jointTotal or 0) and a1.jointRetryAt <= a2 then
                    a1.jointRetryAt = a2 + 1
                    claimJoints(a1, v2)
                end

                displayedJ = a1.displayedJ
                v6 = #v1

                for i = 1, v6 do
                    v12 = displayedJ[i]
                    v8 = v12 and v5 < 1 and v12:Lerp(v1[i], v5) or v1[i]
                    displayedJ[i] = v8
                end

                poseJoints(a1, v3, displayedJ)

                return
            end

            releaseJoints(a1, "joint set changed")

            a1.jointRetryAt = a2 + 1

            return
        end

        return
    end

    release(a1, "detach")

    if u16[a1.hull] == a1 then
        u16[a1.hull] = nil
        u17 = u17 - 1
    end

    if u17 <= 0 then
        u17 = 0

        if not u18 then
            return
        end

        u18 = false
        RunService:UnbindFromRenderStep("HullSyncFrame")
    end
end

function u22()
    -- Line: 665
    -- upvalues: u19 (ref), u20 (ref), HullSyncCodec (val), u16 (val), stepState (val), u21 (ref), u13 (val)
    local v1
    local v2 = os.clock()

    if u19 then
        v1 = v2 - u19

        if v1 > 0.001 and v1 < 0.1 then
            u20 = u20 and u20 + (v1 - u20) * 0.1 or v1
        end
    end

    u19 = v2
    v1 = if not shared.hullSyncDisabled then HullSyncCodec.enabled() else false
    local v3 = HullSyncCodec.debug()

    for k, v in pairs(u16) do
        v.debug = v3
        stepState(v, v2, v1)
    end

    if v3 and u21 <= v2 then
        u21 = v2 + 2
        print(u13.stats())
    end
end

return u13