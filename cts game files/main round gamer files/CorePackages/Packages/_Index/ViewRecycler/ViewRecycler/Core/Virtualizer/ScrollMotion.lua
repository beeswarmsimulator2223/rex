-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Virtualizer.ScrollMotion
-- Decompile time: 8.17 ms

local u2 = table.freeze({jumpDistance = (1 / 0), frequency = 2.5, approachDistance = 1, landingDistance = 1})
local u3 = {defaults = u2}

function u3.isAtRest(a1, a2, a3) -- Line: 61; types: a1: number, a2: number, a3: number
    local v1 = false

    if (math.abs(a2 - a1)) < 0.5 then
        v1 = (math.abs(a3)) < 10
    end

    return v1
end

local function isFar(a1, a2, a3) -- Line: 65; types: a1: number, a2: number, a3: number
    local v1 = math.abs(a2)
    return a1 * a3 < v1
end

local function assertPositive(a1, a2, a3, a4) -- Line: 69; types: a1: number?, a2: string, a3: string, a4: boolean?
    local v1 = true

    if a1 ~= nil then
        v1 = false

        if type(a1) == "number" then
            v1 = false

            if a1 > 0 then
                v1 = a4 or a1 < (1 / 0)
            end
        end
    end

    assert(v1, (("%*: %* must be a positive number"):format(a3, a2)))
end

local function assertNonNegative(a1, a2, a3) -- Line: 76; types: a1: number?, a2: string, a3: string
    local v1 = true

    if a1 ~= nil then
        v1 = false

        if type(a1) == "number" then
            v1 = false

            if a1 >= 0 then
                v1 = a1 < (1 / 0)
            end
        end
    end

    assert(v1, (("%*: %* must be a finite non-negative number"):format(a3, a2)))
end

function u3.validate(a1, a2) -- Line: 84; types: a1: table?, a2: string
    if a1 == nil then
        return
    end

    local jumpDistance = a1.jumpDistance
    local v1 = true

    if jumpDistance ~= nil then
        v1 = false

        if type(jumpDistance) == "number" then
            v1 = false

            if jumpDistance > 0 then
                v1 = true
            end
        end
    end

    assert(v1, (("%*: jumpDistance must be a positive number"):format(a2)))

    local frequency = a1.frequency
    v1 = true

    if frequency ~= nil then
        v1 = false

        if type(frequency) == "number" then
            v1 = false

            if frequency > 0 then
                v1 = frequency < (1 / 0)
            end
        end
    end

    assert(v1, (("%*: frequency must be a positive number"):format(a2)))

    local cruiseSpeed = a1.cruiseSpeed
    v1 = true

    if cruiseSpeed ~= nil then
        v1 = false

        if type(cruiseSpeed) == "number" then
            v1 = false

            if cruiseSpeed > 0 then
                v1 = cruiseSpeed < (1 / 0)
            end
        end
    end

    assert(v1, (("%*: cruiseSpeed must be a positive number"):format(a2)))

    local approachDistance = a1.approachDistance
    v1 = true

    if approachDistance ~= nil then
        v1 = false

        if type(approachDistance) == "number" then
            v1 = false

            if approachDistance >= 0 then
                v1 = approachDistance < (1 / 0)
            end
        end
    end

    assert(v1, (("%*: approachDistance must be a finite non-negative number"):format(a2)))

    local landingDistance = a1.landingDistance
    v1 = true

    if landingDistance ~= nil then
        v1 = false

        if type(landingDistance) == "number" then
            v1 = false

            if landingDistance >= 0 then
                v1 = landingDistance < (1 / 0)
            end
        end
    end

    assert(v1, (("%*: landingDistance must be a finite non-negative number"):format(a2)))
end

function u3.resolve(a1, a2) -- Line: 96; upvalues: u2 (val); types: a1: table?, a2: table?
    local v1 = a1 or {}
    local v2 = a2 or {}
    local frequency = v1.frequency or v2.frequency or 2.5
    local freeze = table.freeze
    local v3 = {}
    local jumpDistance = v1.jumpDistance or v2.jumpDistance or u2.jumpDistance
    v3.jumpDistance = jumpDistance
    v3.frequency = frequency
    local approachDistance = v1.approachDistance or v2.approachDistance or u2.approachDistance
    v3.approachDistance = approachDistance
    local cruiseSpeed = v1.cruiseSpeed or v2.cruiseSpeed or 6.283185307179586 * frequency
    v3.cruiseSpeed = cruiseSpeed
    local landingDistance = v1.landingDistance or v2.landingDistance or u2.landingDistance
    v3.landingDistance = landingDistance

    return (freeze(v3))
end

function u3.start(a1, a2, a3, a4, a5) -- Line: 110; types: a1: number, a2: number, a3: number, a4: number, a5: table
    local v1 = {approached = 0}
    local jumpDistance = a5.jumpDistance
    local v2 = math.abs(a2 - a1)
    v1.phase = if not (jumpDistance * a3 < v2) then "land" else "approach"
    v1.velocity = a4
    v1.profile = a5
    v1.angularFrequency = 6.283185307179586 * a5.frequency

    return v1
end

local function land(a1, a2, a3, a4) -- Line: 128; types: a1: table, a2: number, a3: number, a4: number
    local angularFrequency = a1.angularFrequency
    local v1 = a2 - a3
    local velocity = a1.velocity
    local v2 = velocity + angularFrequency * v1
    local v3 = math.exp(-angularFrequency * a4)
    a1.velocity = (velocity - angularFrequency * v2 * a4) * v3

    return a3 + (v1 + v2 * a4) * v3
end

local function approach(a1, a2, a3, a4, a5)
    -- Line: 139
    -- types: a1: table, a2: number, a3: number, a4: number, a5: number
    local angularFrequency = a1.angularFrequency
    local v1 = a3 * a1.profile.cruiseSpeed * a4
    local velocity = a1.velocity
    local v2 = math.exp(angularFrequency * -2 * a5)
    a1.velocity = v1 + (velocity - v1) * v2
    local v3 = v1 * a5 + (velocity - v1) * (1 - v2) / (angularFrequency * 2)
    a1.approached = a1.approached + math.abs(v3)

    return a2 + v3
end

function u3.step(a1, a2, a3, a4, a5)
    -- Line: 157
    -- upvalues: u3 (val)
    -- types: a1: table, a2: number, a3: number, a4: number, a5: number
    local v1, v2
    local v3 = false

    if a5 >= 0 then
        v3 = a5 < (1 / 0)
    end

    assert(v3, "ScrollMotion: dt must be a finite non-negative number")

    local v4 = a3 - a2
    local profile = a1.profile

    if a1.phase ~= "approach" then
        v1 = a2
    else
        local jumpDistance = profile.jumpDistance
        local v5 = math.abs(v4)

        if jumpDistance * a4 < v5 then
            local approached = a1.approached

            if not (profile.approachDistance * a4 <= approached) then
                v5 = math.sign(v4)
                local angularFrequency_2 = a1.angularFrequency
                local v6 = v5 * a1.profile.cruiseSpeed * a4
                local velocity_2 = a1.velocity
                v2 = math.exp(angularFrequency_2 * -2 * a5)
                a1.velocity = v6 + (velocity_2 - v6) * v2
                local v7 = v6 * a5 + (velocity_2 - v6) * (1 - v2) / (angularFrequency_2 * 2)
                a1.approached = a1.approached + math.abs(v7)

                return a2 + v7, false
            else
                v1 = a3
                    - (math.sign(v4))
                        * math.min(math.abs(v4), (math.max(profile.landingDistance * a4, (math.abs(a1.velocity)) / a1.angularFrequency)))
                a1.phase = "land"
            end
        else
            a1.phase = "land"
            v1 = a2
        end
    end

    local angularFrequency_3 = a1.angularFrequency
    local v8 = v1 - a3
    local velocity_3 = a1.velocity
    local v9 = velocity_3 + angularFrequency_3 * v8
    v2 = math.exp(-angularFrequency_3 * a5)
    a1.velocity = (velocity_3 - angularFrequency_3 * v9 * a5) * v2
    local v10 = a3 + (v8 + v9 * a5) * v2

    if not u3.isAtRest(v10, a3, a1.velocity) then
        return v10, false
    end

    a1.velocity = 0

    return a3, true
end

return table.freeze(u3)