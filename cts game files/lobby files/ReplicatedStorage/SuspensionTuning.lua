-- Script path: game:GetService("ReplicatedStorage").SuspensionTuning
-- Decompile time: 6.27 ms

local RunService = game:GetService("RunService")
local u5 = {
    MIN_MUL = 0.5,
    MAX_MUL = 2,
    RIDE_HEIGHT_RANGE = 0.4,
    RIDE_SLEW_RATE = 0.8,
    ATTR_STIFFNESS = "SuspStiffnessMul",
    ATTR_DAMPING = "SuspDampingMul",
    ATTR_RIDEHEIGHT = "SuspRideHeightOff",
    DATA_KEY = "suspensiontune",
}

function u5.clampMul(a1) -- Line: 18; upvalues: u5 (val)
    if type(a1) == "number" and a1 == a1 then
        return (math.clamp(a1, u5.MIN_MUL, u5.MAX_MUL))
    end

    return 1
end

function u5.clampRideHeight(a1) -- Line: 25; upvalues: u5 (val)
    if type(a1) == "number" and a1 == a1 then
        return (math.clamp(a1, -u5.RIDE_HEIGHT_RANGE, u5.RIDE_HEIGHT_RANGE))
    end

    return 0
end

function u5.getTune(a1, a2) -- Line: 32; upvalues: u5 (val); types: a2: string?
    if type(a1) == "table" and type(a2) == "string" then
        local v1 = a1[u5.DATA_KEY]
        local v2 = false

        if type(v1) == "table" then
            v2 = v1[a2]
        end

        if type(v2) ~= "table" then
            return 1, 1, 0
        end

        return (u5.clampMul(v2.stiffness)), (u5.clampMul(v2.damping)), u5.clampRideHeight(v2.rideheight)
    end

    return 1, 1, 0
end

function u5.setTune(a1, a2, a3, a4, a5) -- Line: 46; upvalues: u5 (val); types: a2: string
    local v1 = u5.clampMul(a3)
    local v2 = u5.clampMul(a4)
    local v3 = u5.clampRideHeight(a5)

    if type(a1) == "table" then
        local v4 = a1[u5.DATA_KEY]

        if type(v4) ~= "table" then
            a1[u5.DATA_KEY] = {}
        end

        v4[a2] = {stiffness = v1, damping = v2, rideheight = v3}
    end

    return v1, v2, v3
end

function u5.stampChassis(a1, a2, a3) -- Line: 61; upvalues: u5 (val); types: a1: userdata, a3: string?
    local v1, v2, v3 = u5.getTune(a2, a3)
    a1:SetAttribute(u5.ATTR_STIFFNESS, v1)
    a1:SetAttribute(u5.ATTR_DAMPING, v2)
    a1:SetAttribute(u5.ATTR_RIDEHEIGHT, v3)
end

function u5.applyToPhysics(a1, a2, a3, a4) -- Line: 68; upvalues: u5 (val)
    local suspension = a1 and a1.suspension

    if not suspension then
        return
    end

    if suspension._tuneBaseStiffness == nil then
        suspension._tuneBaseStiffness = suspension.SPRING_STIFFNESS
        suspension._tuneBaseDamping = suspension.SPRING_DAMPING
        suspension._tuneBaseLengthOffset = suspension.SPRING_LENGTH_OFFSET
    end

    suspension.SPRING_STIFFNESS = suspension._tuneBaseStiffness * u5.clampMul(a2)
    suspension.SPRING_DAMPING = suspension._tuneBaseDamping * u5.clampMul(a3)
    suspension.SPRING_LENGTH_OFFSET = suspension._tuneBaseLengthOffset + u5.clampRideHeight(a4)

    suspension:updateSprings()
end

function u5.applyToPhysicsLive(a1, a2, a3, a4) -- Line: 86; upvalues: u5 (val), RunService (val)
    local suspension = a1

    if suspension then
        suspension = a1.suspension
    end

    if not suspension then
        return
    end

    local v1 = if suspension._tuneBaseLengthOffset == nil then
        0
    else
        suspension.SPRING_LENGTH_OFFSET - suspension._tuneBaseLengthOffset
    u5.applyToPhysics(a1, a2, a3, v1)

    suspension._tuneRideTarget = u5.clampRideHeight(a4)

    if not suspension._tuneSlewConn
        and not ((math.abs(suspension._tuneRideTarget - v1)) < 0.0001) then
        suspension._tuneSlewConn = RunService.Heartbeat:Connect(function(a1)
            -- Line: 100
            -- upvalues: suspension (val), u5 (upval)
            local body = suspension.body
            local _tuneBaseLengthOffset = suspension._tuneBaseLengthOffset
            local _tuneRideTarget = suspension._tuneRideTarget

            if body and body.Parent and _tuneBaseLengthOffset ~= nil and _tuneRideTarget ~= nil then
                local v1
                local v2 = u5.RIDE_SLEW_RATE * math.min(a1, 0.1)
                local v3 = _tuneBaseLengthOffset + _tuneRideTarget - suspension.SPRING_LENGTH_OFFSET

                if not (math.abs(v3) <= v2) then
                    local v4 = suspension
                    local SPRING_LENGTH_OFFSET = v4.SPRING_LENGTH_OFFSET
                    v4.SPRING_LENGTH_OFFSET = SPRING_LENGTH_OFFSET + (if not (v3 > 0) then -v2 else v2)
                else
                    suspension.SPRING_LENGTH_OFFSET = _tuneBaseLengthOffset + _tuneRideTarget
                end

                suspension:updateSprings()

                if v1 then
                    suspension._tuneSlewConn:Disconnect()

                    suspension._tuneSlewConn = nil
                end

                return
            end

            suspension._tuneSlewConn:Disconnect()

            suspension._tuneSlewConn = nil
        end)
    end
end

function u5.applyChassisAttributes(a1, a2) -- Line: 127; upvalues: u5 (val); types: a2: userdata
    local v1 = u5.clampMul(a2:GetAttribute(u5.ATTR_STIFFNESS))
    local v2 = u5.clampMul(a2:GetAttribute(u5.ATTR_DAMPING))
    local v3 = u5.clampRideHeight(a2:GetAttribute(u5.ATTR_RIDEHEIGHT))

    if v1 ~= 1 or v2 ~= 1 or v3 ~= 0 then
        u5.applyToPhysics(a1, v1, v2, v3)
    end
end

return u5