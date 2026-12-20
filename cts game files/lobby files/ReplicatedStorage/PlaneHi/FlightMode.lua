-- Script path: game:GetService("ReplicatedStorage").PlaneHi.FlightMode
-- Decompile time: 2.15 ms

local u0 = {
    MANUAL = 0,
    ENVELOPE = 1,
    FBW = 2,
    COUNT = 3,
    NAMES = {[0] = "MANUAL", "ENVELOPE", "FBW"},
}

function u0.name(a1) -- Line: 58; upvalues: u0 (val)
    return u0.NAMES[a1] or "?"
end

function u0.clamp(a1) -- Line: 62; upvalues: u0 (val)
    return (math.clamp(math.floor(tonumber(a1) or u0.ENVELOPE), 0, u0.COUNT - 1))
end

function u0.next(a1) -- Line: 69; upvalues: u0 (val)
    return (u0.clamp(a1) + 1) % u0.COUNT
end

function u0.stallGuard(a1) -- Line: 79; upvalues: u0 (val)
    return u0.ENVELOPE <= a1
end

function u0.gEnvelope(a1) -- Line: 83; upvalues: u0 (val)
    return u0.ENVELOPE <= a1
end

function u0.terrainGuard(a1) -- Line: 87; upvalues: u0 (val)
    return u0.ENVELOPE <= a1
end

function u0.bankProtect(a1) -- Line: 92; upvalues: u0 (val)
    return u0.ENVELOPE <= a1
end

function u0.alphaProtect(a1) -- Line: 96; upvalues: u0 (val)
    return u0.ENVELOPE <= a1
end

function u0.speedProtect(a1) -- Line: 100; upvalues: u0 (val)
    return u0.ENVELOPE <= a1
end

function u0.autoFlaps(a1) -- Line: 106; upvalues: u0 (val)
    return u0.ENVELOPE <= a1
end

function u0.levelTurn(a1) -- Line: 142; upvalues: u0 (val)
    return u0.MANUAL <= a1
end

function u0.bankCap(a1) -- Line: 149; upvalues: u0 (val)
    return u0.MANUAL <= a1
end

function u0.altHold(a1) -- Line: 152; upvalues: u0 (val)
    return u0.FBW <= a1
end

function u0.indi(a1) -- Line: 155; upvalues: u0 (val)
    return u0.MANUAL <= a1
end

function u0.stickLaw(a1) -- Line: 170; upvalues: u0 (val)
    return a1 <= u0.MANUAL
end

function u0.fullAuthority(a1) -- Line: 179; upvalues: u0 (val)
    return u0.FBW <= a1
end

return u0