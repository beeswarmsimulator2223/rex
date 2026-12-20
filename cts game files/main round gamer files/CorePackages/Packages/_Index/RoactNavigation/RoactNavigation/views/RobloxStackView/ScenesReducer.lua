-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.RobloxStackView.ScenesReducer
-- Decompile time: 12.60 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local TableUtilities = require(Parent_2.utils.TableUtilities)
local invariant = require(Parent_2.utils.invariant)

local function compareScenes(a1, a2) -- Line: 12
    if a1.index ~= a2.index then
        return a1.index < a2.index
    end

    local v1 = #a1.key - #a2.key

    if v1 == 0 then
        return a1.key < a2.key
    end

    return v1 < 0
end

local function routesAreShallowEqual(a1, a2) -- Line: 27; upvalues: TableUtilities (val)
    if a1 and a2 then
        if a1.key ~= a2.key then
            return false
        end

        return TableUtilities.ShallowEqual(a1, a2)
    end

    return a1 == a2
end

local function scenesAreShallowEqual(a1, a2) -- Line: 39; upvalues: TableUtilities (val)
    local v1 = false

    if a1.key == a2.key then
        v1 = false

        if a1.index == a2.index then
            v1 = false

            if a1.isStale == a2.isStale then
                v1 = false

                if a1.isActive == a2.isActive then
                    if a1 and a2 then
                        if a1.key ~= a2.key then
                            return false
                        end

                        return (TableUtilities.ShallowEqual(a1, a2))
                    end

                    return a1 == a2
                end
            end
        end
    end

    return v1
end

return function(a1, a2, a3, a4)
    -- Line: 48
    -- upvalues: Array (val), invariant (val), TableUtilities (val), compareScenes (val), Object (val)
    local assign, key, route, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10

    for i, j in a1 do
        route = j.route

        if a4 and a4[route.key] then
            j.descriptor = a4[route.key]
        end
    end

    if a3 == a2 then
        return a1
    end

    local u507 = {}
    local v11 = {}
    local v12 = {}
    local v13 = nil
    local v14 = nil
    local v15 = a2

    for k, n in a1, v13, v14 do
        key = n.key

        if n.isStale then
            v12[key] = n
        end

        u507[key] = n
    end

    local v16 = {}
    local routes = v15.routes

    if v15.index < #routes then
        print("Warning: StackRouter provided invalid state. Index should always be the top route")

        routes = Array.slice(routes, 1, v15.index)
    end

    local v17 = nil
    local v18 = nil

    for m, i5 in routes, v17, v18 do
        v4 = "scene_" .. i5.key
        v5 = if not v10 then nil else v10[i5.key]

        invariant(not v16[v4], "navigation.state.routes[%d].key '%s' conflicts with another route!", m, v4)

        v16[v4] = true

        if v12[v4] then
            v12[v4] = nil
        end

        v11[v4] = {
            isActive = false,
            isStale = false,
            index = m,
            key = v4,
            route = i5,
            descriptor = v5,
        }
    end

    if v8 then
        local descriptor, v19
        local routes_2 = v8.routes

        if v8.index < #routes_2 then
            print("StackRouter provided invalid state. Index should always be the top route.")

            routes_2 = Array.slice(routes_2, 1, v8.index)
        end

        v2 = nil
        v3 = nil

        for i6, i7 in routes_2, v2, v3 do
            v19 = "scene_" .. i7.key

            if not v11[v19] then
                v6 = nil

                for i8, i9 in v1 do
                    if i9.route.key == i7.key then
                        v6 = i9
                        break
                    end
                end

                descriptor = v10[i7.key]

                if v6 then
                    descriptor = v6.descriptor
                end

                if descriptor then
                    v12[v19] = {
                        isActive = false,
                        isStale = true,
                        index = i6,
                        key = v19,
                        route = i7,
                        descriptor = descriptor,
                    }
                end
            end
        end
    end

    local u409 = {}

    local function mergeScene(a1) -- Line: 155; upvalues: u507 (val), TableUtilities (upval), u409 (val)
        local v1 = u507[a1.key] or nil

        if v1 then
            local v2 = false

            if v1.key == a1.key then
                v2 = false

                if v1.index == a1.index then
                    v2 = false

                    if v1.isStale == a1.isStale then
                        v2 = false

                        if v1.isActive == a1.isActive then
                            v2 = if not v1 then
                                v1 == a1
                            else
                                if a1 then
                                    if v1.key == a1.key then
                                        TableUtilities.ShallowEqual(v1, a1)
                                    else
                                        false
                                else
                                    v1 == a1
                        end
                    end
                end
            end

            if v2 then
                table.insert(u409, v1)
                return
            end
        end

        table.insert(u409, a1)
    end

    v2 = nil
    v3 = nil

    for i10, i11 in v12, v2, v3 do
        v6 = u507[i11.key] or nil

        if not v6 then
            table.insert(u409, i11)
        else
            v7 = false

            if v6.key == i11.key then
                v7 = false

                if v6.index == i11.index then
                    v7 = false

                    if v6.isStale == i11.isStale then
                        v7 = false

                        if v6.isActive == i11.isActive then
                            v7 = if not v6 then
                                v6 == i11
                            else
                                if i11 then
                                    if v6.key == i11.key then
                                        TableUtilities.ShallowEqual(v6, i11)
                                    else
                                        false
                                else
                                    v6 == i11
                        end
                    end
                end
            end

            if not v7 then
                table.insert(u409, i11)
            else
                table.insert(u409, v6)
            end
        end
    end

    v2 = nil
    v3 = nil

    for i12, i13 in v11, v2, v3 do
        v6 = u507[i13.key] or nil

        if not v6 then
            table.insert(u409, i13)
        else
            v7 = false

            if v6.key == i13.key then
                v7 = false

                if v6.index == i13.index then
                    v7 = false

                    if v6.isStale == i13.isStale then
                        v7 = false

                        if v6.isActive == i13.isActive then
                            v7 = if not v6 then
                                v6 == i13
                            else
                                if i13 then
                                    if v6.key == i13.key then
                                        TableUtilities.ShallowEqual(v6, i13)
                                    else
                                        false
                                else
                                    v6 == i13
                        end
                    end
                end
            end

            if not v7 then
                table.insert(u409, i13)
            else
                table.insert(u409, v6)
            end
        end
    end

    table.sort(u409, compareScenes)

    v18 = 0
    v3 = nil
    v4 = nil

    for i14, i15 in u409, v3, v4 do
        v6 = not i15.isStale and i15.index == v15.index

        if v6 ~= i15.isActive then
            assign = Object.assign
            v9 = table.clone(i15)
            u409[i14] = (assign(
                v9,
                {isActive = v6}
            ))
        end

        if v6 then
            v18 = v18 + 1
        end
    end

    invariant(v18 == 1, "There should only be one active scene, not %d", v18)

    if #u409 ~= #v1 then
        return u409
    end

    v3 = nil
    v4 = nil

    for i16, i17 in u409, v3, v4 do
        v7 = v1[i16]
        v6 = false

        if v7.key == i17.key then
            v6 = false

            if v7.index == i17.index then
                v6 = false

                if v7.isStale == i17.isStale then
                    v6 = false

                    if v7.isActive == i17.isActive then
                        v6 = if not v7 then
                            v7 == i17
                        else
                            if i17 then
                                if v7.key == i17.key then
                                    TableUtilities.ShallowEqual(v7, i17)
                                else
                                    false
                            else
                                v7 == i17
                    end
                end
            end
        end

        if not v6 then
            return u409
        end
    end

    return v1
end