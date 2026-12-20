-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.MessageListV2.ListItems
-- Decompile time: 3.54 ms

local valuesEqual

function valuesEqual(a1, a2, a3) -- Line: 12; upvalues: valuesEqual (val); types: a3: table?
    if a1 == a2 then
        return true
    end

    if type(a1) == "table" and type(a2) == "table" then
        local v1 = a3 or {}

        if v1[a1] == a2 then
            return true
        end

        v1[a1] = a2

        for i, j in a1 do
            if not valuesEqual(j, a2[i], v1) then
                return false
            end
        end

        for k in a2 do
            if a1[k] == nil then
                return false
            end
        end

        return true
    end

    return false
end

local function itemContentsEqual(a1, a2) -- Line: 39; upvalues: valuesEqual (val)
    for i, j in a1 do
        if i ~= "position" and not valuesEqual(j, a2[i]) then
            return false
        end
    end

    for k in a2 do
        if k ~= "position" and a1[k] == nil then
            return false
        end
    end

    return true
end

return {
    build = function(a1, a2) -- Line: 61; upvalues: itemContentsEqual (val); types: a1: table, a2: table?
        local stable_key, v1, v2
        local items = if a2 == nil then {} else a2.items
        local byKey = if a2 == nil then {} else a2.byKey
        local v3 = table.create(#a1)
        local v4 = {}
        local v5 = false
        local v6, v7 = a1, a2

        for i = #a1, 1, -1 do
            v1 = v6[i]
            stable_key = v1.stable_key

            if v4[stable_key] == nil then
                v2 = byKey[stable_key]

                if v2 ~= nil then
                    if v2 == v1 or itemContentsEqual(v2, v1) then
                        v1 = v2
                    end
                end

                table.insert(v3, v1)

                v4[stable_key] = v1
                v5 = v5 or items[#v3] ~= v1
            end
        end

        if v7 ~= nil and not v5 and #v3 == #items then
            return v7
        end

        return {items = v3, byKey = v4}
    end,
    getKey = function(a1) -- Line: 8
        return a1.stable_key
    end,
}