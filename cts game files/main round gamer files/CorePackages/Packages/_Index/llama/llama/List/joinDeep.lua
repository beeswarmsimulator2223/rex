-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.joinDeep
-- Decompile time: 1.81 ms

local joinDeep
local None = require(script.Parent.Parent.None)
local copyDeep = require(script.Parent.copyDeep)

function joinDeep(...) -- Line: 5; upvalues: copyDeep (val), joinDeep (val), None (val)
    local v1, v2
    local v3 = {}
    local v4 = 1

    for i = 1, (select("#", ...)) do
        v1 = select(i, ...)

        if v1 then
            v2 = #v1

            for j = 1, v2 do
                if type(v1[j]) ~= "table" then
                    if v1[j] ~= None then
                        v3[v4] = v1[j]
                    end
                elseif v3[v4] == nil then
                    v3[v4] = (copyDeep(v1[j]))
                elseif not type(v3[v4] ~= "table") then
                    v3[v4] = (joinDeep(v3[v4], v1[j]))
                else
                    v3[v4] = (copyDeep(v1[j]))
                end

                v4 = v4 + 1
            end
        end
    end

    return v3
end

return joinDeep