-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.joinDeep
-- Decompile time: 1.79 ms

local joinDeep
local None = require(script.Parent.Parent.None)
local copyDeep = require(script.Parent.copyDeep)

function joinDeep(...) -- Line: 5; upvalues: None (val), copyDeep (val), joinDeep (val)
    local v1
    local v2 = {}

    for i = 1, (select("#", ...)) do
        v1 = select(i, ...)

        if v1 then
            for k, v in pairs(v1) do
                if v == None then
                    v2[k] = nil
                elseif type(v) ~= "table" then
                    v2[k] = v
                elseif v2[k] == nil then
                    v2[k] = (copyDeep(v))
                elseif not type(v2[k] ~= "table") then
                    v2[k] = (joinDeep(v2[k], v))
                else
                    v2[k] = (copyDeep(v))
                end
            end
        end
    end

    return v2
end

return joinDeep