-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetProximityStore.createProximityStore
-- Decompile time: 3.54 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 26; upvalues: createSignal (val)
    local u0 = {}
    local u1 = {isInsideRenderDistance = false, isInsideMaximizeDistance = false}

    local function getKey(a1) -- Line: 38
        return (tostring(a1))
    end

    return {
        getUserProximityState = function(a1) -- Line: 42; upvalues: u0 (val), createSignal (upval), u1 (val)
            local v1 = tostring(a1)

            if not u0[v1] then
                local v2, v3 = createSignal(u1)
                u0[v1] = {getter = v2, setter = v3}
            end

            return u0[v1].getter
        end,
        updateProximity = function(a1, a2, a3)
            -- Line: 51
            -- upvalues: u0 (val), createSignal (upval), u1 (val)
            -- types: a2: boolean, a3: boolean
            local v1 = tostring(a1)

            if not u0[v1] then
                local v2 = tostring(a1)

                if not u0[v2] then
                    local v3, v4 = createSignal(u1)
                    u0[v2] = {getter = v3, setter = v4}
                end

                local getter = u0[v2].getter
            end

            u0[v1].setter({isInsideRenderDistance = a2, isInsideMaximizeDistance = a3})
        end,
        removeUser = function(a1) -- Line: 67; upvalues: u0 (val), u1 (val)
            local v1 = tostring(a1)

            if u0[v1] then
                u0[v1].setter(u1)

                u0[v1] = nil
            end
        end,
    }
end