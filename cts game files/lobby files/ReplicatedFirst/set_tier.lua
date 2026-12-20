-- Script path: game:GetService("ReplicatedFirst").set_tier
-- Decompile time: 4.40 ms

shared.maxTier = 1
shared.tim = tick()

game:GetService("RunService").Heartbeat:Connect(function(a1) -- Line: 6
    local _shared = shared
    _shared.tim = _shared.tim + a1
end)

local function isSupportModule(a1) -- Line: 10
    if not a1 then
        return false
    end

    if not a1.support
        and not a1.heli
        and not a1.supporttype
        and a1.Dealer ~= "Support" then
        return false
    end

    return true
end

;(game:GetService("ReplicatedStorage")):WaitForChild("Loaded").OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
    -- Line: 14
    local _shared, _shared_3, _shared_5, v1, v2
    local _next = next
    local v3 = nil
    local v4, v5 = a4, a5

    for k, v in _next, a3, v3 do
        v1 = v[2]
        v2 = v[1]
        v2 = v[3]
        v2 = v[4]
        v2 = v[5]
        v2 = v[6]
        v2 = v[7]
        v2 = v[8]

        if not (if not v1 then
                false
            else
                if v1.support then
                    true
                else
                    if v1.heli then
                        true
                    else
                        if v1.supporttype then true else not (v1.Dealer ~= "Support"))
            and v1.Tier then
            if not tonumber(v1.Tier) then
                print(v)
            else
                _shared_5 = shared
                _shared_5.maxTier = math.max(shared.maxTier, (tonumber(v1.Tier)))
            end
        end
    end

    local _next_2 = next
    v3 = nil

    for k2, i in _next_2, v4, v3 do
        v1 = i[2]
        v2 = i[1]
        v2 = i[3]
        v2 = i[4]
        v2 = i[5]
        v2 = i[6]

        if not (if not v1 then
                false
            else
                if v1.support then
                    true
                else
                    if v1.heli then
                        true
                    else
                        if v1.supporttype then true else not (v1.Dealer ~= "Support"))
            and v1.Tier then
            if not tonumber(v1.Tier) then
                print(i)
            else
                _shared_3 = shared
                _shared_3.maxTier = math.max(shared.maxTier, (tonumber(v1.Tier)))
            end
        end
    end

    local _next_3 = next
    v3 = nil

    for k3, j in _next_3, v5, v3 do
        v1 = j[2]
        v2 = j[1]
        v2 = j[3]
        v2 = j[4]
        v2 = j[5]

        if not (if not v1 then
                false
            else
                if v1.support then
                    true
                else
                    if v1.heli then
                        true
                    else
                        if v1.supporttype then true else not (v1.Dealer ~= "Support"))
            and v1.Tier then
            if not tonumber(v1.Tier) then
                print(j)
            else
                _shared = shared
                _shared.maxTier = math.max(shared.maxTier, (tonumber(v1.Tier)))
            end
        end
    end

    print("player tier: ", shared.maxTier)
end)