-- Script path: game:GetService("ReplicatedStorage").SuspensionTuning
-- Decompile time: 6.98 ms

local u0 = {
    MIN_MUL = 0.5,
    MAX_MUL = 2,
    RIDE_HEIGHT_RANGE = 0.4,
    ATTR_STIFFNESS = "SuspStiffnessMul",
    ATTR_DAMPING = "SuspDampingMul",
    ATTR_RIDEHEIGHT = "SuspRideHeightOff",
    DATA_KEY = "suspensiontune",
}

function u0.clampMul(a1) -- Line: 14; upvalues: u0 (val)
    if type(a1) == "number" and a1 == a1 then
        return (math.clamp(a1, u0.MIN_MUL, u0.MAX_MUL))
    end

    return 1
end

function u0.clampRideHeight(a1) -- Line: 21; upvalues: u0 (val)
    if type(a1) == "number" and a1 == a1 then
        return (math.clamp(a1, -u0.RIDE_HEIGHT_RANGE, u0.RIDE_HEIGHT_RANGE))
    end

    return 0
end

function u0.getTune(a1, a2) -- Line: 28; upvalues: u0 (val); types: a2: string?
    if type(a1) == "table" and type(a2) == "string" then
        local v1 = a1[u0.DATA_KEY]
        local v2 = false

        if type(v1) == "table" then
            v2 = v1[a2]
        end

        if type(v2) ~= "table" then
            return 1, 1, 0
        end

        return (u0.clampMul(v2.stiffness)), (u0.clampMul(v2.damping)), u0.clampRideHeight(v2.rideheight)
    end

    return 1, 1, 0
end

function u0.setTune(a1, a2, a3, a4, a5) -- Line: 42; upvalues: u0 (val); types: a2: string
    local v1 = u0.clampMul(a3)
    local v2 = u0.clampMul(a4)
    local v3 = u0.clampRideHeight(a5)

    if type(a1) == "table" then
        local v4 = a1[u0.DATA_KEY]

        if type(v4) ~= "table" then
            a1[u0.DATA_KEY] = {}
        end

        v4[a2] = {stiffness = v1, damping = v2, rideheight = v3}
    end

    return v1, v2, v3
end

function u0.stampChassis(a1, a2, a3) -- Line: 57; upvalues: u0 (val); types: a1: userdata, a3: string?
    local v1, v2, v3 = u0.getTune(a2, a3)
    a1:SetAttribute(u0.ATTR_STIFFNESS, v1)
    a1:SetAttribute(u0.ATTR_DAMPING, v2)
    a1:SetAttribute(u0.ATTR_RIDEHEIGHT, v3)
end

function u0.applyToPhysics(a1, a2, a3, a4) -- Line: 64; upvalues: u0 (val)
    local suspension = a1 and a1.suspension

    if not suspension then
        return
    end

    if suspension._tuneBaseStiffness == nil then
        suspension._tuneBaseStiffness = suspension.SPRING_STIFFNESS
        suspension._tuneBaseDamping = suspension.SPRING_DAMPING
        suspension._tuneBaseLengthOffset = suspension.SPRING_LENGTH_OFFSET
    end

    suspension.SPRING_STIFFNESS = suspension._tuneBaseStiffness * u0.clampMul(a2)
    suspension.SPRING_DAMPING = suspension._tuneBaseDamping * u0.clampMul(a3)
    suspension.SPRING_LENGTH_OFFSET = suspension._tuneBaseLengthOffset + u0.clampRideHeight(a4)

    suspension:updateSprings()
end

function u0.applyChassisAttributes(a1, a2) -- Line: 82; upvalues: u0 (val); types: a2: userdata
    local v1 = u0.clampMul(a2:GetAttribute(u0.ATTR_STIFFNESS))
    local v2 = u0.clampMul(a2:GetAttribute(u0.ATTR_DAMPING))
    local v3 = u0.clampRideHeight(a2:GetAttribute(u0.ATTR_RIDEHEIGHT))

    if v1 ~= 1 or v2 ~= 1 or v3 ~= 0 then
        u0.applyToPhysics(a1, v1, v2, v3)
    end
end

return u0