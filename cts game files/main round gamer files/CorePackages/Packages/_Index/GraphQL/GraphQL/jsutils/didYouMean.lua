-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.didYouMean
-- Decompile time: 1.77 ms

local Parent_2 = script.Parent.Parent.Parent
require(Parent_2.LuauPolyfill)

return {
    didYouMean = function(a1, a2) -- Line: 20
        local v1, v2
        local v3 = nil

        if not a2 then
            v2 = a1
        else
            v3 = a1
            v2 = a2
        end

        local v4 = " Did you mean "

        if v3 then
            v4 = v4 .. v3 .. " "
        end

        local v5 = {}
        local v6 = #v2

        for i = 1, v6 do
            v1 = v2[i]
            v5[i] = (("%q"):format(v1))
        end

        v6 = #v5

        if v6 == 0 then
            return ""
        end

        if v6 == 1 then
            return v4 .. v5[1] .. "?"
        end

        if v6 == 2 then
            return v4 .. v5[1] .. " or " .. v5[2] .. "?"
        end

        local v7 = {}
        table.move(v5, 1, 5, 1, v7)

        local v8 = table.remove(v7)

        return v4 .. (table.concat(v7, ", ")) .. ", or " .. (tostring(v8)) .. "?"
    end,
}