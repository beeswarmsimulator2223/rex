-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.destroyEditableInstances
-- Decompile time: 0.96 ms

local Parent_2 = script.Parent.Parent
require(Parent_2.util.Types)

local function destroyHelper(a1) -- Line: 6; types: a1: table
    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        for k, n in j do
            if n.created and n.instance then
                n.instance:Destroy()
            end
        end
    end
end

return function(a1, a2) -- Line: 18; upvalues: destroyHelper (val)
    destroyHelper(a1)
    destroyHelper(a2)
end