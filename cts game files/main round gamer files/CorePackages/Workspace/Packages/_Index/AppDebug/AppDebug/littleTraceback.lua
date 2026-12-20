-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppDebug.AppDebug.littleTraceback
-- Decompile time: 0.89 ms

return function(a1) -- Line: 7; types: a1: number?
    local v1
    local v2 = 1 + (a1 or 5)
    local v3 = debug.traceback()
    local v4 = nil
    local v5 = 1

    for i = 1, v2 do
        _, v1 = v3:find("\n", v5, true)

        if not v1 then
            return v3:sub(v4 or 1)
        end

        v5 = v1 + 1

        if not v4 then
            v4 = v5
        end
    end

    return v3:sub(v4 or 1, v5 - 1)
end