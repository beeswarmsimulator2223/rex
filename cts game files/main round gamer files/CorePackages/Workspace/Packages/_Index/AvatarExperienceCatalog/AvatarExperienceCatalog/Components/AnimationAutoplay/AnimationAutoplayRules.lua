-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.AnimationAutoplay.AnimationAutoplayRules
-- Decompile time: 4.79 ms

require(script.Parent.Types)
return {
    groupIntoRows = function(a1) -- Line: 35; types: a1: table
        local v1, v2, v3, v4, v5, v6, y_2, y_3
        local v7 = {}
        local v8 = {}
        local v9 = nil
        local v10 = nil

        for i, j in a1, v9, v10 do
            v5 = v7[j.groupId]

            if v5 == nil then
                v7[j.groupId] = {}
                table.insert(v8, j.groupId)
            end

            table.insert(v5, j)
        end

        local v11 = {}
        v10 = nil
        local v12 = nil

        for k, n in v8, v10, v12 do
            v6 = v7[n]
            table.sort(
                v6,
                function(a1, a2) -- Line: 51
                    if a1.y == a2.y then
                        return a1.x < a2.x
                    end

                    return a1.y < a2.y
                end
            )

            v1 = {}
            y_3 = (-1 / 0)
            v2 = nil
            v3 = nil

            for m, i5 in v6, v2, v3 do
                if not i5.isCarousel or not (#v1 > 0) then
                    y_2 = i5.y

                    if not (y_3 + i5.height / 2 < y_2) then
                        table.insert(v1[#v1], i5)
                    else
                        y_3 = i5.y
                        table.insert(
                            v1,
                            {i5}
                        )
                    end
                else
                    table.insert(v1[#v1], i5)
                end
            end

            v2 = nil
            v3 = nil

            for i6, i7 in v1, v2, v3 do
                table.sort(
                    i7,
                    function(a1, a2) -- Line: 70
                        return a1.x < a2.x
                    end
                )

                v4 = {top = (1 / 0), isFullyVisible = true, visibleHeight = 0, keys = {}}

                for i8, i9 in i7 do
                    table.insert(v4.keys, i9.key)

                    v4.top = math.min(v4.top, i9.y)
                    v4.visibleHeight = math.max(v4.visibleHeight, i9.visibleHeight)

                    if i9.visibleHeight < i9.height - 1 then
                        v4.isFullyVisible = false
                    end
                end

                table.insert(v11, v4)
            end
        end

        table.sort(
            v11,
            function(a1, a2) -- Line: 91
                return a1.top < a2.top
            end
        )

        return v11
    end,
    pickRow = function(a1) -- Line: 98; types: a1: table
        local v1 = nil
        local v2 = nil
        local v3 = nil

        for i, j in a1, v2, v3 do
            if j.isFullyVisible then
                return j
            end

            if v1 == nil or v1.visibleHeight < j.visibleHeight then
                v1 = j
            end
        end

        return v1
    end,
    nextInRow = function(a1, a2) -- Line: 111; types: a1: table, a2: string?
        local v1

        if #a1 == 0 then
            return nil
        end

        if (if not a2 then nil else table.find(a1, a2)) == nil then
            return a1[1]
        end

        return a1[v1 % #a1 + 1]
    end,
    chooseActiveKey = function(a1) -- Line: 123; types: a1: table
        if a1.inputMode ~= "Touch" then
            return nil, nil
        end

        if a1.selectedKey then
            return a1.selectedKey, "Selected"
        end

        local row = a1.row

        if row ~= nil and #row ~= 0 then
            if a1.rowCurrentKey and table.find(row, a1.rowCurrentKey) then
                return a1.rowCurrentKey, "Row"
            end

            return row[1], "Row"
        end

        return nil, nil
    end,
}