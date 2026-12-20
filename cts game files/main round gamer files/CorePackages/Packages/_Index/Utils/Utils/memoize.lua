-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.memoize
-- Decompile time: 5.60 ms

local Parent_2 = script.Parent.Parent
local LuauPolyfill = require(Parent_2.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local WeakMap = LuauPolyfill.WeakMap
local v1 = {
    memoize1 = function(a1) -- Line: 13; upvalues: WeakMap (val)
        local u3 = WeakMap.new()
        return function(a1_2) -- Line: 18; upvalues: u3 (val), a1 (val)
            local v1 = u3:get(a1_2)

            if v1 ~= nil then
                return v1
            end

            local v2 = a1(a1_2)
            u3:set(a1_2, v2)

            return v2
        end
    end,
    memoize2 = function(a1) -- Line: 37; upvalues: WeakMap (val), Boolean (val)
        local u3 = WeakMap.new()
        return function(a1_2, a2) -- Line: 42; upvalues: u3 (val), Boolean (upval), WeakMap (upval), a1 (val)
            local v1
            local v2 = u3:get(a1_2)

            if not Boolean.toJSBoolean(v2) then
                v2 = WeakMap.new()
                u3:set(a1_2, v2)

                v1 = a1(a1_2, a2)
                v2:set(a2, v1)

                return v1
            end

            v1 = v2:get(a2)

            if v1 ~= nil then
                return v1
            end

            local v3 = a1(a1_2, a2)
            v2:set(a2, v3)

            return v3
        end
    end,
    memoize3 = function(a1) -- Line: 72; upvalues: WeakMap (val), Boolean (val)
        local u3 = WeakMap.new()
        return function(a1_2, a2, a3) -- Line: 77; upvalues: u3 (val), Boolean (upval), WeakMap (upval), a1 (val)
            local v1, v2
            local v3 = u3:get(a1_2)

            if not Boolean.toJSBoolean(v3) then
                v3 = WeakMap.new()
                u3:set(a1_2, v3)

                v1 = WeakMap.new()
                v3:set(a2, v1)

                v2 = a1(a1_2, a2, a3)
                v1:set(a3, v2)

                return v2
            end

            v1 = v3:get(a2)

            if not Boolean.toJSBoolean(v1) then
                v1 = WeakMap.new()
                v3:set(a2, v1)

                v2 = a1(a1_2, a2, a3)
                v1:set(a3, v2)

                return v2
            end

            v2 = v1:get(a3)

            if v2 ~= nil then
                return v2
            end

            local v4 = a1(a1_2, a2, a3)
            v1:set(a3, v4)

            return v4
        end
    end,
    memoize4 = function(a1) -- Line: 120; upvalues: WeakMap (val), Boolean (val)
        local u3 = WeakMap.new()
        return function(a1_2, a2, a3, a4) -- Line: 125; upvalues: u3 (val), Boolean (upval), WeakMap (upval), a1 (val)
            local v1, v2, v3
            local v4 = u3:get(a1_2)

            if not Boolean.toJSBoolean(v4) then
                v4 = WeakMap.new()
                u3:set(a1_2, v4)

                v1 = WeakMap.new()
                v4:set(a2, v1)

                v2 = WeakMap.new()
                v1:set(a3, v2)

                v3 = a1(a1_2, a2, a3, a4)
                v2:set(a4, v3)

                return v3
            end

            v1 = v4:get(a2)

            if not Boolean.toJSBoolean(v1) then
                v1 = WeakMap.new()
                v4:set(a2, v1)

                v2 = WeakMap.new()
                v1:set(a3, v2)

                v3 = a1(a1_2, a2, a3, a4)
                v2:set(a4, v3)

                return v3
            end

            v2 = v1:get(a3)

            if not Boolean.toJSBoolean(v2) then
                v2 = WeakMap.new()
                v1:set(a3, v2)

                v3 = a1(a1_2, a2, a3, a4)
                v2:set(a4, v3)

                return v3
            end

            v3 = v2:get(a4)

            if v3 ~= nil then
                return v3
            end

            local v5 = a1(a1_2, a2, a3, a4)
            v2:set(a4, v5)

            return v5
        end
    end,
    memoize5 = function(a1) -- Line: 186; upvalues: WeakMap (val), Boolean (val)
        local u3 = WeakMap.new()
        return function(a1_2, a2, a3, a4, a5)
            -- Line: 191
            -- upvalues: u3 (val), Boolean (upval), WeakMap (upval), a1 (val)
            local v1, v2, v3, v4
            local v5 = u3:get(a1_2)

            if not Boolean.toJSBoolean(v5) then
                v5 = WeakMap.new()
                u3:set(a1_2, v5)

                v1 = WeakMap.new()
                v5:set(a2, v1)

                v2 = WeakMap.new()
                v1:set(a3, v2)

                v3 = WeakMap.new()
                v2:set(a4, v3)

                v4 = a1(a1_2, a2, a3, a4, a5)
                v3:set(a5, v4)

                return v4
            end

            v1 = v5:get(a2)

            if not Boolean.toJSBoolean(v1) then
                v1 = WeakMap.new()
                v5:set(a2, v1)

                v2 = WeakMap.new()
                v1:set(a3, v2)

                v3 = WeakMap.new()
                v2:set(a4, v3)

                v4 = a1(a1_2, a2, a3, a4, a5)
                v3:set(a5, v4)

                return v4
            end

            v2 = v1:get(a3)

            if not Boolean.toJSBoolean(v2) then
                v2 = WeakMap.new()
                v1:set(a3, v2)

                v3 = WeakMap.new()
                v2:set(a4, v3)

                v4 = a1(a1_2, a2, a3, a4, a5)
                v3:set(a5, v4)

                return v4
            end

            v3 = v2:get(a4)

            if not Boolean.toJSBoolean(v3) then
                v3 = WeakMap.new()
                v2:set(a4, v3)

                v4 = a1(a1_2, a2, a3, a4, a5)
                v3:set(a5, v4)

                return v4
            end

            v4 = v3:get(a5)

            if v4 ~= nil then
                return v4
            end

            local v6 = a1(a1_2, a2, a3, a4, a5)
            v3:set(a5, v6)

            return v6
        end
    end,
}
local u15 = WeakMap.new()

function v1.memoize2of4(a1) -- Line: 267; upvalues: u15 (val), Boolean (val), WeakMap (val)
    return function(a1_2, a2, a3, a4) -- Line: 271; upvalues: u15 (upval), Boolean (upval), WeakMap (upval), a1 (val)
        local v1
        local v2 = u15:get(a1_2)

        if not Boolean.toJSBoolean(v2) then
            v2 = WeakMap.new()
            u15:set(a1_2, v2)

            v1 = a1(a1_2, a2, a3, a4)
            v2:set(a2, v1)

            return v1
        end

        v1 = v2:get(a2)

        if v1 ~= nil then
            return v1
        end

        local v3 = a1(a1_2, a2, a3, a4)
        v2:set(a2, v3)

        return v3
    end
end

return v1