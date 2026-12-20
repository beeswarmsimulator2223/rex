-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.ImpressionsReporter.ImpressionsUtil
-- Decompile time: 11.81 ms

return {
    writeItemAttributes = function(a1, a2, a3) -- Line: 58; types: a1: table, a2: userdata, a3: table
        local v1

        if not a1 then
            warn("Impressions schema is nil")
            return
        end

        for i, j in a1.mapping do
            v1 = a3[i]

            if v1 then
                a2:SetAttribute(j.attribute, v1)
            end
        end
    end,
    buildSchema = function(a1, a2) -- Line: 74; types: a1: string, a2: table
        local v1
        local v2 = {}
        local groupBy = a2.groupBy
        local mapping = a2.mapping
        local v3 = nil
        local v4 = nil
        local v5, v6 = a2, a1

        for i, j in mapping, v3, v4 do
            v1 = if not groupBy then false else table.find(groupBy, j.out) ~= nil
            v2[j.prop] = {
                attribute = string.format("%s_%s", v6, j.prop),
                out = j.out,
                isGrouping = v1,
            }
        end

        if groupBy then
            local v7, v8
            v3 = nil
            v4 = nil

            for k, n in groupBy, v3, v4 do
                v1 = false
                v7 = nil
                v8 = nil

                for m, i5 in v5.mapping, v7, v8 do
                    if i5.out == n then
                        v1 = true
                    end

                    if v1 then
                        break
                    end
                end

                if not v1 then
                    error(string.format("Impression schema groupBy field '%s' not specified in output mapping", n))
                end
            end
        end

        return {
            mapping = v2,
            enumMap = v5.enumMap,
            surfaceSpecificAnalyticsMetadata = v5.surfaceSpecificAnalyticsMetadata,
        }
    end,
    packEvents = function(a1, a2) -- Line: 116; types: a1: table, a2: table
        local Attributes, out, out_2, v1, v2, v3, v4, v5, v6, v7, v8, v9

        if not a1 then
            warn("Impressions schema nil")
            return
        end

        local v10 = {}
        local v11 = {}
        local v12 = nil
        local v13 = nil
        local v14 = a1

        for i, j in a2, v12, v13 do
            Attributes = j:GetAttributes()
            v1 = ""

            for k, n in v14.mapping do
                if n.isGrouping then
                    v1 = v1 .. (Attributes[n.attribute] or "_")
                end
            end

            v2 = v10[v1] or {}
            v10[v1] = v2
            v4 = nil
            v5 = nil

            for m, i5 in v14.mapping, v4, v5 do
                v7 = Attributes[i5.attribute]
                out_2 = i5.out

                if not i5.isGrouping then
                    v8 = v2[out_2] or {}
                    v2[out_2] = v8
                    v8[i] = v7 or ""

                    if v14.enumMap and v14.enumMap[out_2] then
                        v8[i] = v14.enumMap[out_2][v7]
                    end
                else
                    v2[out_2] = v7
                end
            end
        end

        v12 = nil
        v13 = nil

        for i6, i7 in v10, v12, v13 do
            v9 = {}
            table.insert(v11, v9)

            v2 = nil
            v3 = nil

            for i8, i9 in v14.mapping, v2, v3 do
                out = i9.out
                v6 = i7[out]

                if typeof(v6) ~= "table" then
                    v9[out] = v6
                else
                    for i10, i11 in v6 do
                        if not v9[out] then
                            v9[out] = (tostring(i11))
                        else
                            v9[out] = v9[out] .. "," .. tostring(i11)
                        end
                    end
                end
            end
        end

        return v11
    end,
}