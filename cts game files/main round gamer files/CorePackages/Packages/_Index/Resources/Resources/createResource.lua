-- Script path: game:GetService("CorePackages").Packages._Index.Resources.Resources.createResource
-- Decompile time: 2.59 ms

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

local function disposeChildren(a1) -- Line: 16; types: a1: table
    local err, success
    local v1 = {}

    for i = #a1, 1, -1 do
        success, err = pcall(a1[i])

        if not success then
            table.insert(v1, err)
        end
    end

    if #v1 > 0 then
        error(table.concat(v1, "\n"))
    end
end

return function(a1) -- Line: 32; upvalues: disposeChildren (val); types: a1: function
    local u1 = false
    local u2 = {}

    local function dispose() -- Line: 37; upvalues: u1 (ref), u2 (ref), disposeChildren (upval)
        if not u1 then
            u1 = true
            local v1 = u2
            u2 = {}

            disposeChildren(v1)
        end
    end

    local function capture(a1) -- Line: 46; upvalues: u1 (ref), u2 (ref)
        if not u1 then
            table.insert(u2, a1)
            return
        end

        error("attempted to track a child after the resource has been disposed")
    end

    local function handleError(a1, ...)
        -- Line: 59
        -- upvalues: u1 (ref), u2 (ref), disposeChildren (upval)
        -- types: a1: boolean
        if not a1 then
            if not u1 then
                u1 = true
                local v1 = u2
                u2 = {}

                disposeChildren(v1)
            end

            error((select(1, ...)))
        end

        return ...
    end

    local u7 = false

    return function() -- Line: 7; upvalues: u7 (ref), dispose (val)
        if not u7 then
            u7 = true
            dispose()
        end
    end,
        (handleError(
            (pcall(
                a1,
                function(a1, ...) -- Line: 54; upvalues: u1 (ref), u2 (ref)
                    if u1 then
                        error("attempted to track a child after the resource has been disposed")
                    else
                        table.insert(u2, a1)
                    end

                    return ...
                end
            ))
        ))
end