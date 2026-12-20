-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.joinArrays
-- Decompile time: 0.88 ms

require(script.Parent.Types)
return function(...) -- Line: 10
    local move, v1, v2
    local v3 = {...}
    local v4 = {}

    for i, j in v3 do
        if j then
            move = table.move
            v1 = #j
            v2 = #v4 + 1

            move(j, 1, v1, v2, v4)
        end
    end

    return v4
end