-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Definitions.PropSpec
-- Decompile time: 2.91 ms

local v1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local Dash = require(Parent.Dash)

require(RecycledInlineLayout.Types)

local u12 = {none = true, measure = true, split = true}
local u13 = {binding = true, state = true, callback = true}
local u14 = {layout = "none", delivery = "binding"}

return {
    normalize = function(a1, a2)
        -- Line: 19
        -- upvalues: u14 (val), u12 (val), u13 (val), Dash (val)
        -- types: a1: string, a2: table
        local delivery, equals, freeze, layout, v1, v2

        if a2.testId ~= nil then
            warn((("RecycledInlineLayout: %* declares testId, which every Leaf and Span has built in; the declaration is ignored"):format(a1)))
        end

        local v3 = table.clone(a2)
        v3.testId = u14
        local v4 = {}
        local v5 = nil
        local v6 = nil

        for i, j in v3, v5, v6 do
            layout = j.layout
            delivery = j.delivery
            v2 = ("%*.%*: layout is required (\"none\", \"measure\" or \"split\")"):format(v7, i)

            assert(layout ~= nil, v2)

            v2 = ("%*.%*: delivery is required (\"binding\", \"state\" or \"callback\")"):format(v7, i)
            assert(delivery ~= nil, v2)
            assert(u12[layout], (("%*.%*: unknown layout impact \"%*\""):format(v7, i, layout)))
            assert(u13[delivery], (("%*.%*: unknown delivery \"%*\""):format(v7, i, delivery)))

            v1 = true

            if delivery == "callback" then
                v1 = layout == "none"
            end

            assert(v1, (("%*.%*: a callback prop cannot affect layout"):format(v7, i)))

            freeze = table.freeze
            v1 = {layout = layout, delivery = delivery}
            equals = j.equals or Dash.shallowEqual
            v1.equals = equals
            v4[i] = (freeze(v1))
        end

        return table.freeze(v4)
    end,
}