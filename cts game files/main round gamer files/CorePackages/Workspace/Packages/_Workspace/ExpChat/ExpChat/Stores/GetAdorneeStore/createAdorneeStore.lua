-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetAdorneeStore.createAdorneeStore
-- Decompile time: 4.18 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local createSignal = require(Parent.Signals).createSignal

local function findFirstChildByNameAndClass(a1, a2, a3) -- Line: 20; types: a1: userdata, a2: string, a3: string
    if not a1 then
        return nil
    end

    for i, v in ipairs(a1:GetChildren()) do
        if v.Name == a2 and v:IsA(a3) then
            return v
        end
    end

    return nil
end

return function() -- Line: 32; upvalues: createSignal (val), findFirstChildByNameAndClass (val)
    local u0 = {}

    local function getKey(a1) -- Line: 37
        return (tostring(a1))
    end

    return {
        getAdornee = function(a1) -- Line: 41; upvalues: u0 (val), createSignal (upval)
            local v1 = tostring(a1)

            if not u0[v1] then
                local v2, v3 = createSignal(nil)
                u0[v1] = {getter = v2, setter = v3}
            end

            return u0[v1].getter
        end,
        handleAdorneeAdded = function(a1, a2, a3)
            -- Line: 50
            -- upvalues: findFirstChildByNameAndClass (upval), u0 (val), createSignal (upval)
            -- types: a2: userdata, a3: userdata
            local v1 = tostring(a1)
            local v2 = findFirstChildByNameAndClass(a2, "Head", "BasePart")
            local v3 = if a3.Health ~= 0 then a2 else v2

            if not u0[v1] then
                local v4 = tostring(a1)

                if not u0[v4] then
                    local v5, v6 = createSignal(nil)
                    u0[v4] = {getter = v5, setter = v6}
                end

                local getter = u0[v4].getter
            end

            u0[v1].setter(v3)
        end,
        handleHumanoidDied = function(a1) -- Line: 61; upvalues: u0 (val), findFirstChildByNameAndClass (upval)
            local v1 = tostring(a1)

            if u0[v1] then
                local v2 = u0[v1].getter(false)
                local v3 = if not v2 then
                    nil
                else
                    findFirstChildByNameAndClass(v2, "Head", "BasePart") or v2

                u0[v1].setter(v3)
            end
        end,
        handlePlayerRemoved = function(a1) -- Line: 77; upvalues: u0 (val)
            local v1 = tostring(a1)

            if u0[v1] then
                u0[v1].setter(nil)
            end

            u0[v1] = nil
        end,
    }
end