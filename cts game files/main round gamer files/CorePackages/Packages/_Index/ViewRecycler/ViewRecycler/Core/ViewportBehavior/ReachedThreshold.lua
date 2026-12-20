-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.ViewportBehavior.ReachedThreshold
-- Decompile time: 2.70 ms

local FFlagViewRecyclerReact084 = (require((script:FindFirstAncestor("ViewRecycler")).Flags)).FFlagViewRecyclerReact084
local v1 = {}

local function validateNumber(a1, a2) -- Line: 10; types: a1: number, a2: string
    local v1 = false

    if a1 >= 0 then
        v1 = a1 < (1 / 0)
    end

    assert(v1, (("%* must be a finite non-negative number"):format(a2)))
end

function v1.validate(a1, a2) -- Line: 14; types: a2: string?
    local v1
    local v2 = a2 or "ReachedThreshold"

    if type(a1) == "number" then
        v1 = false

        if a1 >= 0 then
            v1 = a1 < (1 / 0)
        end

        assert(v1, (("%* must be a finite non-negative number"):format(v2)))

        return
    end

    local v3 = ("%* must be a number or viewport-fraction table"):format(v2)
    assert(type(a1) == "table", v3)

    v3 = ("%*.viewportFraction must be a number"):format(v2)
    assert(type(a1.viewportFraction) == "number", v3)

    local viewportFraction_2 = a1.viewportFraction
    v1 = ("%*.viewportFraction"):format(v2)
    local v4 = false

    if viewportFraction_2 >= 0 then
        v4 = viewportFraction_2 < (1 / 0)
    end

    assert(v4, (("%* must be a finite non-negative number"):format(v1)))
end

if FFlagViewRecyclerReact084 then
    function v1.equal(a1, a2) -- Line: 28
        if a1 == a2 then
            return true
        end

        local v1 = false

        if type(a1) == "table" then
            v1 = false

            if type(a2) == "table" then
                v1 = a1.viewportFraction == a2.viewportFraction
            end
        end

        return v1
    end
end

function v1.resolve(a1, a2, a3) -- Line: 39; types: a2: number, a3: number
    local v1 = a1 or a3

    if type(v1) == "number" then
        return v1
    end

    return v1.viewportFraction * a2
end

return table.freeze(v1)