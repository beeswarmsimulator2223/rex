-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.stripMeshFromGltf
-- Decompile time: 4.63 ms

local HttpService = game:GetService("HttpService")
return function(a1) -- Line: 3; upvalues: HttpService (val); types: a1: string
    local v1 = HttpService:JSONDecode(a1)
    v1.meshes = nil
    v1.materials = nil
    v1.textures = nil
    v1.images = nil
    v1.skins = nil

    if v1.nodes then
        local v2, v3, v4
        local v5 = {}
        local v6 = {}
        local v7 = {}

        for i, v in ipairs(v1.nodes) do
            if v.name and string.find(v.name, "_Geo$") then
                v7[i] = true
            end
        end

        local v8 = 0

        for i2, i3 in ipairs(v1.nodes) do
            if not v7[i2] then
                i3.mesh = nil
                i3.skin = nil

                if i3.children then
                    v2 = {}

                    for i4, j in ipairs(i3.children) do
                        if not v7[j + 1] then
                            table.insert(v2, j)
                        end
                    end

                    v3 = if not (#v2 > 0) then nil else v2
                    i3.children = v3
                end

                table.insert(v5, i3)

                v6[i2] = v8
                v8 = v8 + 1
            end
        end

        for i5, k in ipairs(v5) do
            if k.children then
                for i6, n in ipairs(k.children) do
                    v4 = n + 1

                    if v6[v4] then
                        k.children[i6] = v6[v4]
                    end
                end
            end
        end

        if v1.animations then
            for i7, m in ipairs(v1.animations) do
                if m.channels then
                    for i8, i52 in ipairs(m.channels) do
                        if i52.target and i52.target.node then
                            v4 = i52.target.node + 1

                            if v6[v4] then
                                i52.target.node = v6[v4]
                            end
                        end
                    end
                end
            end
        end

        if v1.scenes then
            local v9

            for i9, i62 in ipairs(v1.scenes) do
                if i62.nodes then
                    v2 = {}

                    for i10, i72 in ipairs(i62.nodes) do
                        v9 = i72 + 1

                        if v6[v9] then
                            table.insert(v2, v6[v9])
                        end
                    end

                    i62.nodes = v2
                end
            end
        end

        v1.nodes = v5
    end

    return HttpService:JSONEncode(v1)
end