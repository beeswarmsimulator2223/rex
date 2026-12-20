-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.inputBindingsEqual
-- Decompile time: 2.10 ms

return function(a1, a2) -- Line: 1
    local meta, meta_2, v1

    if a1 == a2 then
        return true
    end

    local v2, v3 = a2, a1

    for k, v in pairs(a1) do
        v1 = v2[k]

        if v1 == nil then
            return false
        end

        if v.kind == v1.kind
            and v.keyCode == v1.keyCode
            and v.action == v1.action then
            meta = v.meta
            meta_2 = v1.meta

            if meta == meta_2 then
                continue
            end

            if typeof(meta) == "table" and typeof(meta_2) == "table" then
                for k2, i in pairs(meta) do
                    if i ~= meta_2[k2] then
                        return false
                    end
                end

                for k3 in pairs(meta_2) do
                    if meta[k3] == nil then
                        return false
                    end
                end

                continue
            end

            return false
        end

        return false
    end

    for k4 in pairs(v2) do
        if v3[k4] == nil then
            return false
        end
    end

    return true
end