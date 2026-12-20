-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.GetAssetsDifference
-- Decompile time: 2.30 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)

require(CorePackages.Packages.Promise)

local GetCurrentHumanoidDescription = require(script.Parent.GetCurrentHumanoidDescription)
local GetAssetIdsFromDescription = require(script.Parent.GetAssetIdsFromDescription)
local GetAssetNamesForIds = require(script.Parent.GetAssetNamesForIds)

return function(a1)
    -- Line: 10
    -- upvalues: Cryo (val), GetCurrentHumanoidDescription (val), GetAssetIdsFromDescription (val)
    -- upvalues: GetAssetNamesForIds (val)
    local function getAddedAndRemovedIds(a1, a2) -- Line: 11; upvalues: Cryo (upval)
        local u6 = Cryo.List.toSet(a1)
        local u11 = Cryo.List.toSet(a2)

        return (Cryo.List.filter(
            a2,
            function(a1) -- Line: 15; upvalues: u6 (val)
                return u6[a1] == nil
            end
        )),
            (Cryo.List.filter(
                a1,
                function(a1) -- Line: 19; upvalues: u11 (val)
                    return u11[a1] == nil
                end
            ))
    end

    return (GetCurrentHumanoidDescription()):andThen(function(a1_2)
        -- Line: 26
        -- upvalues: GetAssetIdsFromDescription (upval), a1 (val), getAddedAndRemovedIds (val), Cryo (upval)
        -- upvalues: GetAssetNamesForIds (upval)
        local u10, u11 = getAddedAndRemovedIds(GetAssetIdsFromDescription(a1_2), (GetAssetIdsFromDescription(a1)))
        local v1 = Cryo.List.join(u10, u11)

        return (GetAssetNamesForIds(v1)):andThen(function(a1) -- Line: 33; upvalues: u10 (val), u11 (val)
            local v1 = {}

            for i, v in ipairs(u10) do
                table.insert(v1, a1[v])
            end

            local v2 = {}

            for i2, i3 in ipairs(u11) do
                table.insert(v2, a1[i3])
            end

            return {addedNames = v1, removedNames = v2, addedAssetIds = u10, removedAssetIds = u11}
        end)
    end)
end