-- Script path: game:GetService("CorePackages").Packages._Index.React.React.ReactLazy
-- Decompile time: 4.78 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = require(Parent.Shared).console
local inspect = require(Parent.LuauPolyfill).util.inspect

require(Parent.Shared)

local REACT_LAZY_TYPE = (require(Parent.Shared)).ReactSymbols.REACT_LAZY_TYPE

function lazyInitializer(a1)
    -- Line: 73
    -- upvalues: ReactGlobals (val), console (val), inspect (val)
    -- types: a1: table
    if a1._status == -1 then
        local v1 = a1._result()
        a1._status = 0
        a1._result = v1

        v1:andThen(
            function(a1_2) -- Line: 81; upvalues: a1 (val), ReactGlobals (upval), console (upval), inspect (upval)
                if a1._status == 0 then
                    local default = a1_2.default

                    if ReactGlobals.__DEV__ and default == nil then
                        console.error("lazy: Expected the result of a dynamic import() call. Instead received: `%s`\n\nYour code should look like: \n  local MyComponent = lazy(function() return reqquire(script.Parent.MyComponent) end)", inspect(a1_2))
                    end

                    a1._status = 1
                    a1._result = default
                end
            end,
            function(a1_2) -- Line: 102; upvalues: a1 (val)
                if a1._status == 0 then
                    a1._status = 2
                    a1._result = a1_2
                end
            end
        )
    end

    if a1._status == 1 then
        return a1._result
    end

    error(a1._result)
end

return {
    lazy = function(a1)
        -- Line: 128
        -- upvalues: REACT_LAZY_TYPE (val), ReactGlobals (val), console (val)
        -- types: a1: function
        local v1 = {
            ["$$typeof"] = REACT_LAZY_TYPE,
            _payload = {_status = -1, _result = a1},
            _init = lazyInitializer,
        }

        if ReactGlobals.__DEV__ then
            local u7 = nil
            local u8 = nil
            local v2 = {
                __index = function(a1, a2) -- Line: 150; upvalues: u7 (ref), u8 (ref)
                    if a2 == "defaultProps" then
                        return u7
                    end

                    if a2 == "propTypes" then
                        return u8
                    end
                end,
                __newindex = function(a1, a2, a3) -- Line: 159; upvalues: console (upval), u7 (ref), u8 (ref)
                    local v1

                    if a2 == "defaultProps" then
                        console.error("React.lazy(...): It is not supported to assign `defaultProps` to a lazy component import. Either specify them where the component is defined, or create a wrapping component around it.")

                        u7 = a3
                        v1 = {
                            __index = function() -- Line: 170
                            end,
                            __newindex = function() -- Line: 171
                            end,
                        }

                        setmetatable(a1, v1)
                    end

                    if a2 == "propTypes" then
                        console.error("React.lazy(...): It is not supported to assign `propTypes` to a lazy component import. Either specify them where the component is defined, or create a wrapping component around it.")

                        u8 = a3
                        v1 = {
                            __index = function() -- Line: 184
                            end,
                            __newindex = function() -- Line: 185
                            end,
                        }

                        setmetatable(a1, v1)
                    end
                end,
            }

            setmetatable(v1, v2)
        end

        return v1
    end,
}