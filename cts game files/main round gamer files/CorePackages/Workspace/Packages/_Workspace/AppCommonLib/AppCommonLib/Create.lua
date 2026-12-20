-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.Create
-- Decompile time: 1.71 ms

return function(a1) -- Line: 21; types: a1: string
    return function(a1_2) -- Line: 22; upvalues: a1 (val); types: a1_2: table
        local v1 = Instance.new(a1)
        local v2 = nil

        for k, v in pairs(a1_2) do
            if type(k) ~= "number" then
                if type(k) == "string" then
                    if k ~= "Parent" then
                        v1[k] = v
                    else
                        v2 = v
                    end
                end
            elseif typeof(v) == "Instance" then
                v.Parent = v1
            elseif type(k) == "string" then
                if k ~= "Parent" then
                    v1[k] = v
                else
                    v2 = v
                end
            end
        end

        v1.Parent = v2

        return v1
    end
end