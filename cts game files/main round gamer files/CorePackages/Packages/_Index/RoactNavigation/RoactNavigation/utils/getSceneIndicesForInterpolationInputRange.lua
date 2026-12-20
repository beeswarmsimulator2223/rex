-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.utils.getSceneIndicesForInterpolationInputRange
-- Decompile time: 1.39 ms

local Parent_3 = script.Parent.Parent.Parent
local Array = require(Parent_3.LuauPolyfill).Array

return function(a1) -- Line: 5; upvalues: Array (val)
    local scene = a1.scene
    local scenes = a1.scenes
    local index = scene.index
    local v1 = #scenes

    if scenes[v1].isActive then
        return {first = index - 1, last = index + 1}
    end

    local v2 = Array.indexOf(scenes, scene)
    local v3 = nil

    for i, j in scenes do
        if j.isActive then
            v3 = i
            break
        end
    end

    local index_2 = scenes[v3].index
    local index_3 = scenes[v1].index

    if index ~= index_2 and v2 == v1 then
        return {first = math.min(index_2, index - 1), last = index + 1}
    end

    if index == index_2 and v2 == v3 then
        return {first = index - 1, last = math.max(index_3, index + 1)}
    end

    if index ~= index_2 and not (v3 < v2) then
        return {first = index - 1, last = index + 1}
    end

    return nil
end