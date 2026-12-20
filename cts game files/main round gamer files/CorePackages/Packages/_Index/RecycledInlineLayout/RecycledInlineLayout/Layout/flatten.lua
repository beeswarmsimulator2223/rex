-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Layout.flatten
-- Decompile time: 4.34 ms

local v1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

require(RecycledInlineLayout.Types)

local isElement = require(RecycledInlineLayout.Definitions.isElement)
local warnOnce = require(RecycledInlineLayout.Utils.warnOnce)

local function inheritProps(a1, a2) -- Line: 19; types: a2: table
    local v1
    local v2 = table.clone(a1.props)

    for i = #a2, 1, -1 do
        v1 = a2[i]

        for j, k in v1.definition.inherit do
            if v2[k] == nil and v3.definition.props[k] ~= nil then
                v2[k] = v1.props[k]
            end
        end
    end

    return v2
end

local function resolveLayoutProps(a1, a2, a3) -- Line: 32
    for i, j in a1.props do
        if j.layout ~= "none" and a2[i] ~= nil then
            a2[i] = (a3(a2[i]))
        end
    end
end

return function(a1, a2)
    -- Line: 40
    -- upvalues: isElement (val), warnOnce (val), inheritProps (val), resolveLayoutProps (val)
    -- types: a1: table
    local visit
    local u2 = {}

    function visit(a1, a2_2, a3)
        -- Line: 43
        -- upvalues: isElement (upval), warnOnce (upval), u2 (val), visit (val), inheritProps (upval)
        -- upvalues: resolveLayoutProps (upval), a2 (val)
        -- types: a1: table, a2_2: string?, a3: table
        local key, v1, v2, v3
        local v4 = nil
        local v5 = nil
        local v6, v7 = a2_2, a3

        for i, j in a1, v4, v5 do
            if not isElement(j) then
                v2 = if not v6 then tostring(i) else ("%*.%*"):format(v6, i)
                warnOnce((("RecycledInlineLayout: element %* isn't a RecycledInlineLayout Element, so it's skipped. Build Elements with its Leaf and Span constructors, such as Text and Link: the old InlineLayout's elements can't be mixed in."):format(v2)))
            elseif j.type ~= "HardBreak" then
                key = j.key or tostring(i)
                v3 = if not v6 then key else ("%*.%*"):format(v6, key)

                if j.type ~= "Span" then
                    v1 = inheritProps(j, v7)
                    resolveLayoutProps(j.definition, v1, a2)

                    table.insert(
                        u2,
                        {
                            type = "Leaf",
                            key = v3,
                            definition = j.definition,
                            props = v1,
                            spans = v7,
                        }
                    )
                else
                    v1 = table.clone(v7)
                    table.insert(
                        v1,
                        (table.freeze({key = v3, definition = j.definition, props = j.props}))
                    )

                    visit(j.children, v3, v1)
                end
            else
                table.insert(u2, j)
            end
        end
    end

    visit(
        a1,
        nil,
        {}
    )

    return u2
end