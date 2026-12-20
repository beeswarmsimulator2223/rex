-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.onTerminal
-- Decompile time: 4.00 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local createEffect = (require(Parent.Signals)).createEffect

require(script.Parent.types)

local u15 = {}

return function(a1, a2, a3)
    -- Line: 25
    -- upvalues: u15 (val), createEffect (val)
    -- types: a2: function?, a3: function?
    local v1
    local u3 = {}
    local u4 = false
    local u5 = false

    local function cleanupEffect() -- Line: 34; upvalues: u5 (ref), u15 (upval), u3 (val)
        if u5 then
            return
        end

        u5 = true
        local v1 = u15[u3]
        u15[u3] = nil

        if v1 ~= nil then
            v1()
        end
    end

    local function settle(a1) -- Line: 46; upvalues: u4 (ref), u5 (ref), u15 (upval), u3 (val), a2 (val), a3 (val)
        if u4 then
            return
        end

        u4 = true

        if not u5 then
            u5 = true
            local v1 = u15[u3]
            u15[u3] = nil

            if v1 ~= nil then
                v1()
            end
        end

        if a1.status == "succeeded" and a2 then
            a2(a1.result)
            return
        end

        if a1.status == "failed" and a3 then
            a3(a1.error or "request failed", a1.errorCode)
        end
    end

    local v2 = a1(false)

    if v2.status == "pending" then
        v1 = createEffect(function(a1_2)
            -- Line: 67
            -- upvalues: a1 (val), u4 (ref), u5 (ref), u15 (upval), u3 (val), a2 (val), a3 (val)
            local v1 = a1(a1_2)

            if v1.status == "pending" or u4 then
                return
            end

            u4 = true

            if not u5 then
                u5 = true
                local v2 = u15[u3]
                u15[u3] = nil

                if v2 ~= nil then
                    v2()
                end
            end

            if v1.status == "succeeded" and a2 then
                a2(v1.result)
                return
            end

            if v1.status == "failed" and a3 then
                a3(v1.error or "request failed", v1.errorCode)
            end
        end)

        if not u5 then
            u15[u3] = v1
        else
            v1()
        end

        return
    end

    if not u4 then
        u4 = true

        if not u5 then
            u5 = true
            v1 = u15[u3]
            u15[u3] = nil

            if v1 ~= nil then
                v1()
            end
        end

        if v2.status ~= "succeeded" then
            if v2.status == "failed" and a3 then
                a3(v2.error or "request failed", v2.errorCode)
            end
        elseif a2 then
            a2(v2.result)
        elseif v2.status == "failed" and a3 then
            a3(v2.error or "request failed", v2.errorCode)
        end
    end
end