-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.usePropertiesBase
-- Decompile time: 2.86 ms

local Parent = script:FindFirstAncestor("ReactUtils").Parent
local React = require(Parent.React)
local Array = (require(Parent.LuauPolyfill)).Array
local useForwardRef = require(script.Parent.useForwardRef)

return function(a1, a2, a3, ...)
    -- Line: 15
    -- upvalues: Array (val), React (val), useForwardRef (val)
    -- types: a2: function, a3: boolean
    local u7 = Array.concat(
        {},
        ...
    )
    return useForwardRef(
        a1,
        (React.useCallback(
            function(a1) -- Line: 23; upvalues: a2 (val), Array (upval), u7 (val), a3 (val); types: a1: userdata
                local function onPropChange() -- Line: 24; upvalues: a2 (upval), Array (upval), u7 (upval), a1 (val)
                    local v1 = u7
                    a2(
                        table.unpack(
                            (Array.map(
                                v1,
                                function(a1_2) -- Line: 25; upvalues: a1 (upval)
                                    return a1[a1_2]
                                end
                            ))
                        )
                    )
                end

                local u2 = nil

                local function u3() -- Line: 31; upvalues: u2 (ref), a2 (upval), Array (upval), u7 (upval), a1 (val)
                    if not u2 then
                        u2 = task.defer(function()
                            -- Line: 33
                            -- upvalues: u2 (upval), a2 (upval), Array (upval), u7 (upval), a1 (upval)
                            u2 = nil
                            local v1 = u7

                            a2(
                                table.unpack(
                                    (Array.map(
                                        v1,
                                        function(a1_2) -- Line: 25; upvalues: a1 (upval)
                                            return a1[a1_2]
                                        end
                                    ))
                                )
                            )
                        end)
                    end
                end

                local v1 = u7
                local u8 = Array.map(
                    v1,
                    function(a1_2) -- Line: 39; upvalues: a1 (val), a3 (upval), u3 (val), onPropChange (val)
                        local v1 = if not a3 then onPropChange else u3
                        return (a1:GetPropertyChangedSignal(a1_2)):Connect(v1)
                    end
                )
                local v2 = u7

                a2(
                    table.unpack(
                        (Array.map(
                            v2,
                            function(a1_2) -- Line: 25; upvalues: a1 (val)
                                return a1[a1_2]
                            end
                        ))
                    )
                )

                return function() -- Line: 45; upvalues: u8 (val), u2 (ref)
                    for i, j in u8 do
                        j:Disconnect()
                    end

                    if u2 then
                        task.cancel(u2)
                    end
                end
            end,
            {a2, table.concat(u7, ",")}
        ))
    )
end