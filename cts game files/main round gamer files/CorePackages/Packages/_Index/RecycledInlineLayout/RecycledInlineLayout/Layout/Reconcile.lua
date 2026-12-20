-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Layout.Reconcile
-- Decompile time: 5.69 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
require(RecycledInlineLayout.Types)
require(RecycledInlineLayout.Layout.flatten)

local function sameSpans(a1, a2) -- Line: 10; types: a1: table, a2: table
    local v1

    if #a1 ~= #a2 then
        return false
    end

    for i, j in a1 do
        v1 = a2[i]

        if j.key == v1.key and j.definition == v1.definition then
            continue
        end

        return false
    end

    return true
end

local function leafNeedsRelayout(a1, a2) -- Line: 23; upvalues: sameSpans (val)
    if a1.key == a2.key
        and a1.definition == a2.definition
        and sameSpans(a1.spans, a2.spans) then
        for i, j in a2.definition.props do
            if j.layout ~= "none" and not j.equals(a1.props[i], a2.props[i]) then
                return true
            end
        end

        return false
    end

    return true
end

local function needsRelayout(a1, a2) -- Line: 36; upvalues: leafNeedsRelayout (val); types: a1: table, a2: table
    local v1

    if #a1 ~= #a2 then
        return true
    end

    for i, j in a2 do
        v1 = a1[i]

        if j.type ~= v1.type then
            return true
        end

        if j.type == "Leaf" and leafNeedsRelayout(v1, j) then
            return true
        end
    end

    return false
end

local function propsMatch(a1, a2, a3) -- Line: 53
    local v1 = nil
    local v2 = nil
    local v3, v4 = a2, a3

    for i, j in a1, v1, v2 do
        if j.delivery ~= "callback" then
            if not j.equals(v3[i], v4[i]) then
                return false
            end
        elseif v3[i] == nil ~= (v4[i] == nil) then
            return false
        end
    end

    return true
end

return {
    needsRelayout = needsRelayout,
    sameContent = function(a1, a2) -- Line: 67; upvalues: needsRelayout (val), propsMatch (val); types: a1: table, a2: table
        local v1, v2

        if needsRelayout(a1, a2) then
            return false
        end

        local v3 = nil
        local v4 = nil

        for i, j in a2, v3, v4 do
            if j.type == "Leaf" then
                v2 = a1[i]

                if not propsMatch(j.definition.props, v2.props, j.props) then
                    return false
                end

                for k, n in j.spans do
                    v1 = v2.spans[k]

                    if v1.props ~= n.props
                        and not propsMatch(n.definition.props, v1.props, n.props) then
                        return false
                    end
                end
            end
        end

        return true
    end,
    rebind = function(a1, a2) -- Line: 94; types: a2: table
        local v1, v2, v3, v4
        local v5 = {}
        local v6 = {}
        local v7 = nil
        local v8 = nil
        local v9 = a1

        for i, j in a2, v7, v8 do
            if j.type == "Leaf" then
                v5[j.key] = j

                for k, n in j.spans do
                    v6[n.key] = n
                end
            end
        end

        local v10 = table.create(#v9.fragments)
        v8 = nil
        local v11 = nil

        for m, i5 in v9.fragments, v8, v11 do
            v1 = v5[i5.leafKey]
            v4 = ("Reconcile.rebind: no Leaf for Fragment %*; a merged layout can't be rebound"):format(i5.key)

            assert(v1 ~= nil, v4)

            v2 = table.clone(v1.props)

            for i6, i7 in v1.definition.props do
                if i7.layout == "split" then
                    v2[i6] = i5.props[i6]
                end
            end

            v3 = table.clone(i5)
            v3.props = v2
            v3.spans = v1.spans
            v10[m] = v3
        end

        v7 = table.create(#v9.decorations)

        for i8, i9 in v9.decorations do
            v2 = table.clone(i9)
            v2.span = v6[i9.span.key]
            v7[i8] = v2
        end

        return {
            fragments = v10,
            decorations = v7,
            height = v9.height,
            contentWidth = v9.contentWidth,
            wrapped = v9.wrapped,
            naturalWidth = v9.naturalWidth,
        }
    end,
}