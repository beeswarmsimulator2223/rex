-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameHydrationReact.GameHydrationReact.subscribeGameIcons
-- Decompile time: 2.85 ms

local Parent = script:FindFirstAncestor("GameHydrationReact").Parent
local Signals = require(Parent.Signals)
local DataHydration = require(Parent.DataHydration)

local function toIds(a1) -- Line: 28; types: a1: table?
    local v1
    local v2 = {}

    if a1 == nil then
        return v2
    end

    local v3 = {}

    for i, j in a1 do
        v1 = tostring(j)

        if not v3[v1] then
            v3[v1] = true
            table.insert(v2, v1)
        end
    end

    return v2
end

local function sameIds(a1, a2) -- Line: 45; types: a1: table, a2: table
    if #a1 ~= #a2 then
        return false
    end

    local v1 = {}

    for i, j in a1 do
        v1[j] = true
    end

    for k, n in a2 do
        if not v1[n] then
            return false
        end
    end

    return true
end

return function(a1)
    -- Line: 69
    -- upvalues: DataHydration (val), Signals (val), toIds (val), sameIds (val)
    -- types: a1: table
    local u5 = DataHydration.Game.getGameIconStore(false)
    local u12, u13 = Signals.createSignal(toIds(a1.universeIds), sameIds)
    local u14 = {}
    local u15 = true
    local v1 = Signals.createEffect(function(a1_2)
        -- Line: 76
        -- upvalues: u12 (val), u5 (val), a1 (val), u14 (ref), u15 (ref)
        local v1 = u12(a1_2)
        local v2 = {}

        if #v1 > 0 then
            local v3

            for i, j in (u5.getGameIcons(v1, a1.size)) do
                v3 = j.data(a1_2)

                if v3 ~= nil then
                    v2[i] = v3
                end
            end
        end

        u14 = v2

        if u15 then
            u15 = false
            return
        end

        a1.onChange(v2)
    end)

    return {
        getCurrent = function() -- Line: 98; upvalues: u14 (ref)
            return u14
        end,
        update = function(a1) -- Line: 101; upvalues: u13 (val), toIds (upval)
            u13((toIds(a1)))
        end,
        dispose = v1,
    }
end