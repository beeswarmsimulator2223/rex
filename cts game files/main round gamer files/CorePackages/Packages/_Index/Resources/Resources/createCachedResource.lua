-- Script path: game:GetService("CorePackages").Packages._Index.Resources.Resources.createCachedResource
-- Decompile time: 1.41 ms

require(script.Parent.types)

local function once(a1) -- Line: 5
    local u1 = false
    return function() -- Line: 7; upvalues: u1 (ref), a1 (val)
        if not u1 then
            u1 = true
            a1()
        end
    end
end

return function(a1) -- Line: 16
    local u1 = nil
    local u2 = nil
    local u3 = 0

    local function disposeResource() -- Line: 21; upvalues: u3 (ref), u1 (ref), u2 (ref)
        u3 = u3 - 1

        if u3 == 0 then
            u1 = nil

            if u2 ~= nil then
                local v1 = u2
                u2 = nil

                v1()
            end
        end
    end

    local function constructResource() -- Line: 33; upvalues: u2 (ref), u1 (ref), a1 (val)
        local v1, v2 = a1()
        u2 = v1
        u1 = v2
    end

    local function handleError(a1, ...) -- Line: 37; upvalues: u3 (ref), u1 (ref), u2 (ref); types: a1: boolean
        if not a1 then
            u3 = u3 - 1

            if u3 == 0 then
                u1 = nil

                if u2 ~= nil then
                    local v1 = u2
                    u2 = nil

                    v1()
                end
            end

            error(...)
        end
    end

    return function()
        -- Line: 44
        -- upvalues: u3 (ref), handleError (val), constructResource (val), disposeResource (val), u1 (ref)
        u3 = u3 + 1

        if u3 == 1 then
            handleError(pcall(constructResource))
        end

        local u8 = disposeResource
        local u9 = false

        return function() -- Line: 7; upvalues: u9 (ref), u8 (val)
            if not u9 then
                u9 = true
                u8()
            end
        end, u1
    end
end