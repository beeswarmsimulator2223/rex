-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.Analysis.SceneAnalysis
-- Decompile time: 35.29 ms

local Players = game:GetService("Players")
local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")

require(InGameAssetReporting.Analysis.Types)

local GetFIntIGARRaycastTargetCount = require(InGameAssetReporting.Flags.GetFIntIGARRaycastTargetCount)
local GetFIntIGARSubtreeDivergenceThresholdPerMille = require(InGameAssetReporting.Flags.GetFIntIGARSubtreeDivergenceThresholdPerMille)
local extractAssetIdsFromInstance = require(InGameAssetReporting.Analysis.extractAssetIdsFromInstance)
local u27 = Random.new()

function getRandomSampleUniformDisk(a1, a2, a3)
    -- Line: 70
    -- upvalues: u27 (ref)
    -- types: a1: userdata, a2: number, a3: userdata
    local v1, v2, v3, v4, v5, v6
    local v7 = 0
    local v8, v9, v10 = a2, a1, a3

    while true do
        v3 = u27:NextNumber() * 2 * 3.141592653589793
        v4 = math.sqrt((u27:NextNumber())) * v8
        v5 = math.cos(v3) * v4
        v6 = math.sin(v3) * v4
        v1 = v9.X + v5
        v2 = v9.Y + v6
        v7 = v7 + 1

        if v7 > 6 then
            break
        end

        if v1 >= 0 and v1 <= v10.X and v2 >= 0 and v2 <= v10.Y then
            return Vector2.new(v1, v2)
        end
    end

    return v9
end

function interpretAnnotation(a1, a2, a3)
    -- Line: 89
    -- upvalues: GetFIntIGARRaycastTargetCount (val), Players (val)
    -- types: a1: userdata, a2: number, a3: function
    local u3 = false
    local u4 = {hitCountMap = {}}
    u4.stats = {
        completedCount = 0,
        hitCount = 0,
        resumptionCount = 0,
        wallTime = 0,
        computeTime = 0,
        targetCount = GetFIntIGARRaycastTargetCount(),
    }
    u4.highlights = {}
    u4.topLevelObjects = {}

    function u4.cancel() -- Line: 110; upvalues: u3 (ref)
        u3 = true
    end

    u4.raycastComputation = coroutine.create(function() -- Line: 116; upvalues: a3 (val), u4 (val)
        a3(u4)
    end)
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera == nil then
        u4.errorReason = "No camera"
        return u4
    end

    local ViewportSize = CurrentCamera.ViewportSize

    if not (a1.X < 0)
        and not (ViewportSize.X < a1.X)
        and not (a1.Y < 0)
        and not (ViewportSize.Y < a1.Y) then
        if not (a2 <= 0) and not (math.max(ViewportSize.X, ViewportSize.Y) < a2) then
            local LocalPlayer = Players.LocalPlayer

            if LocalPlayer == nil then
                u4.errorReason = "No local player"
                return u4
            end

            local u35 = {LocalPlayer.Character}
            u4.raycastComputation = coroutine.create(function()
                -- Line: 147
                -- upvalues: u35 (val), u4 (val), u3 (ref), a1 (val), a2 (val), ViewportSize (val), CurrentCamera (val)
                -- upvalues: a3 (val)
                local Instance, Instance_2, stats, stats_2, stats_3, stats_4, v1, v2, v3, v4, v5
                local v6 = RaycastParams.new()
                v6.FilterType = Enum.RaycastFilterType.Exclude
                v6.FilterDescendantsInstances = u35
                v6.IgnoreWater = true
                local v7 = os.clock()
                local v8 = os.clock()
                local targetCount = u4.stats.targetCount

                for i = 1, targetCount do
                    if u3 then
                        break
                    end

                    if v8 + 0.011111111111111112 < os.clock() then
                        stats = u4.stats
                        stats.computeTime = stats.computeTime + (os.clock() - v8)

                        task.wait()

                        v8 = os.clock()
                        stats_2 = u4.stats
                        stats_2.resumptionCount = stats_2.resumptionCount + 1

                        if u3 then
                            break
                        end
                    end

                    v3 = getRandomSampleUniformDisk(a1, a2, ViewportSize)
                    v4 = CurrentCamera:ViewportPointToRay(v3.X, v3.Y)
                    v5 = nil

                    for j = 1, 5 do
                        v5 = workspace:Raycast(v4.Origin, v4.Direction * 5000, v6)

                        if v5 == nil then
                            break
                        end

                        Instance = v5.Instance

                        if 0.05 < (1 - Instance.Transparency) * (1 - Instance.LocalTransparencyModifier) then
                            break
                        end

                        table.insert(u35, Instance)

                        v6.FilterDescendantsInstances = u35
                        v5 = nil
                    end

                    if v5 then
                        Instance_2 = v5.Instance

                        if Instance_2 ~= nil then
                            stats_3 = u4.stats
                            stats_3.hitCount = stats_3.hitCount + 1
                        end

                        v1 = nil

                        while Instance_2 ~= nil do
                            if not Instance_2:IsA("PVInstance") and not Instance_2:IsA("Accessory") then
                                break
                            end

                            if Instance_2 == workspace then
                                break
                            end

                            if not u4.hitCountMap[Instance_2] then
                                u4.hitCountMap[Instance_2] = {raycastHits = 0, children = {}}
                            end

                            v2 = u4.hitCountMap[Instance_2]
                            v2.raycastHits = v2.raycastHits + 1

                            if v1 then
                                u4.hitCountMap[Instance_2].children[v1] = true
                            end

                            v1 = Instance_2
                            Instance_2 = Instance_2.Parent
                        end

                        if v1 then
                            u4.topLevelObjects[v1] = (u4.topLevelObjects[v1] or 0) + 1
                        end
                    end

                    stats_4 = u4.stats
                    stats_4.completedCount = stats_4.completedCount + 1
                end

                u4.stats.wallTime = os.clock() - v7
                local stats_5 = u4.stats
                stats_5.computeTime = stats_5.computeTime + (os.clock() - v8)

                a3(u4)
            end)

            return u4
        end

        u4.errorReason = "Invalid radius"

        return u4
    end

    u4.errorReason = "Coordinates out of bounds"

    return u4
end

function createPlayerCharacterReferenceToPlayerMap(a1) -- Line: 238; types: a1: table
    local Character
    local v1 = {}

    for i, v in ipairs(a1) do
        Character = v.Character

        if Character then
            v1[Character] = v
        end
    end

    return v1
end

function descendingOrderBySecondElement(a1, a2) -- Line: 249; types: a1: table, a2: table
    local v1 = a1[2]
    return a2[2] < v1
end

function createTraversalTaskList(a1, a2)
    -- Line: 256
    -- upvalues: Players (val), GetFIntIGARSubtreeDivergenceThresholdPerMille (val)
    -- types: a1: table, a2: table
    local children, raycastHits, raycastHits_2, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = {}
    local v10 = {}
    local v11 = createPlayerCharacterReferenceToPlayerMap(Players:GetPlayers())
    local v12 = {}

    for k, v in pairs(a2) do
        table.insert(
            v12,
            {k, v}
        )
    end

    table.sort(v12, descendingOrderBySecondElement)

    local v13 = GetFIntIGARSubtreeDivergenceThresholdPerMille() / 1000
    local v14 = a1

    for i, i2 in ipairs(v12) do
        v1 = i2[1]
        v2 = i2[2]

        if v11[v1] == nil then
            v3 = 0
            v4 = v1

            while v14[v4] do
                v5 = v14[v4]
                raycastHits = v5.raycastHits
                children = v5.children
                v6 = 0

                for k2, j in pairs(children) do
                    if v14[k2] then
                        v6 = v6 + 1
                    end
                end

                if v6 == 0 then
                    break
                end

                v7 = 0

                for k3, k4 in pairs(children) do
                    if v14[k3] then
                        v7 = math.max(v7, v14[k3].raycastHits)
                    end
                end

                if v7 / raycastHits < v13 then
                    break
                end

                v8 = nil
                raycastHits_2 = 0

                for k5, n in pairs(children) do
                    if v14[k5] and raycastHits_2 < v14[k5].raycastHits then
                        v8 = k5
                        raycastHits_2 = v14[k5].raycastHits
                    end
                end

                v4 = v8
                v3 = v3 + 1
            end

            table.insert(
                v9,
                {instance = v4, count = v2}
            )

            if v4 ~= v1 then
                table.insert(
                    v9,
                    {instance = v1, count = v2}
                )
            end
        else
            table.insert(
                v10,
                {player = v11[v1], count = v2}
            )
        end
    end

    return v9, v10
end

function mutateMergeExtractedAssets(a1, a2, a3) -- Line: 344; types: a1: table
    for i, v in ipairs(a3.Image) do
        if not a1[v] then
            a1[v] = true
            table.insert(a2.Image, v)
        end
    end

    for i2, i3 in ipairs(a3.Mesh) do
        if not a1[i3] then
            a1[i3] = true
            table.insert(a2.Mesh, i3)
        end
    end

    for i4, j in ipairs(a3.Video) do
        if not a1[j] then
            a1[j] = true
            table.insert(a2.Video, j)
        end
    end

    for i5, k in ipairs(a3.Model) do
        if not a1[k] then
            a1[k] = true
            table.insert(a2.Model, k)
        end
    end

    for i6, n in ipairs(a3.Package) do
        if not a1[n.id] then
            a1[n.id] = true
            table.insert(a2.Package, n)
        end
    end

    if game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
        for i7, m in ipairs(a3.Text) do
            if not a1[m] then
                a1[m] = true
                table.insert(a2.Text, m)
            end
        end
    end
end

function interpretInstanceListForGUIObjects(a1) -- Line: 396; types: a1: table
    local v1, v2
    local v3 = {
        hitCountMap = {},
        stats = {
            targetCount = 0,
            completedCount = 0,
            hitCount = 0,
            resumptionCount = 0,
            wallTime = 0,
            computeTime = 0,
        },
        highlights = {},
        topLevelObjects = {},
        cancel = function() -- Line: 410
        end,
    }

    for i, v in ipairs(a1) do
        v1 = nil

        while v ~= nil do
            if not v:IsA("GuiObject") then
                break
            end

            if not v3.hitCountMap[v] then
                v3.hitCountMap[v] = {raycastHits = 0, children = {}}
            end

            v2 = v3.hitCountMap[v]
            v2.raycastHits = v2.raycastHits + 1

            if v1 then
                v3.hitCountMap[v].children[v1] = true
            end

            v1 = v
            v = v.Parent
        end

        if v1 then
            v3.topLevelObjects[v1] = (v3.topLevelObjects[v1] or 0) + 1
        end
    end

    return v3
end

function interpretAndExtractItemsFromInstanceForPreciseSelection(a1)
    -- Line: 439
    -- upvalues: extractAssetIdsFromInstance (val), Players (val)
    -- types: a1: userdata?
    local stats, stats_2, v1, v2
    local u63 = {
        extractedAssets = {
            Package = {},
            Model = {},
            Image = {},
            Mesh = {},
            Text = {},
            Video = {},
        },
        extractedPlayers = {},
    }

    function u63.cancel() -- Line: 450
    end

    u63.stats = {
        hitCountMapSize = 0,
        topLevelObjectsSize = 0,
        instancesTraversed = 0,
        traversalTaskListSize = 0,
        traversalTasksCompleted = 0,
        playersCount = 0,
        resumptionCount = 0,
        wallTime = 0,
        computeTime = 0,
        raycastTargetCount = 0,
        raycastCompletedCount = 0,
        raycastResumptionCount = 0,
        raycastComputeTime = 0,
    }
    u63.computation = coroutine.create(function() -- Line: 469
    end)

    if not a1 then
        return u63
    end

    local u69 = {}

    local function v3(a1)
        -- Line: 476
        -- upvalues: extractAssetIdsFromInstance (upval), u69 (val), u63 (val)
        -- types: a1: userdata
        local v1 = extractAssetIdsFromInstance(a1)

        if v1 then
            mutateMergeExtractedAssets(u69, u63.extractedAssets, v1)
        end

        local stats = u63.stats
        stats.instancesTraversed = stats.instancesTraversed + 1
    end

    local v4 = createPlayerCharacterReferenceToPlayerMap(Players:GetPlayers())
    local Parent = a1

    while Parent ~= nil do
        if not Parent:IsA("PVInstance")
            and not Parent:IsA("Accessory")
            and not Parent:IsA("GuiObject")
            and not Parent:IsA("FaceInstance") then
            break
        end

        if Parent == workspace then
            break
        end

        if v4[Parent] ~= nil then
            table.insert(
                u63.extractedPlayers,
                {count = 1, player = v4[Parent]}
            )
            return u63
        end

        v2 = extractAssetIdsFromInstance(Parent)

        if v2 then
            mutateMergeExtractedAssets(u69, u63.extractedAssets, v2)
        end

        stats = u63.stats
        stats.instancesTraversed = stats.instancesTraversed + 1
        Parent = Parent.Parent
    end

    for i, v in ipairs((a1:GetChildren())) do
        v1 = extractAssetIdsFromInstance(v)

        if v1 then
            mutateMergeExtractedAssets(u69, u63.extractedAssets, v1)
        end

        stats_2 = u63.stats
        stats_2.instancesTraversed = stats_2.instancesTraversed + 1
    end

    return u63
end

function extractItemsFromInterpretations(a1, a2)
    -- Line: 516
    -- upvalues: extractAssetIdsFromInstance (val)
    -- types: a1: table, a2: function
    local stats_2, stats_3, stats_4, stats_5, stats_6, stats_7, v1
    local u178 = false
    local u179 = {
        extractedAssets = {
            Package = {},
            Model = {},
            Image = {},
            Mesh = {},
            Text = {},
            Video = {},
        },
        extractedPlayers = {},
    }

    function u179.cancel() -- Line: 532; upvalues: u178 (ref)
        u178 = true
    end

    u179.stats = {
        hitCountMapSize = 0,
        topLevelObjectsSize = 0,
        instancesTraversed = 0,
        traversalTaskListSize = 0,
        traversalTasksCompleted = 0,
        playersCount = 0,
        resumptionCount = 0,
        wallTime = 0,
        computeTime = 0,
        raycastTargetCount = 0,
        raycastCompletedCount = 0,
        raycastResumptionCount = 0,
        raycastComputeTime = 0,
    }
    u179.computation = coroutine.create(function() -- Line: 551; upvalues: a2 (val), u179 (val)
        a2(u179)
    end)

    for i, v in ipairs(a1) do
        v.cancel()

        stats_4 = u179.stats
        stats_4.raycastTargetCount = stats_4.raycastTargetCount + v.stats.targetCount
        stats_5 = u179.stats
        stats_5.raycastCompletedCount = stats_5.raycastCompletedCount + v.stats.completedCount
        stats_6 = u179.stats
        stats_6.raycastResumptionCount = stats_6.raycastResumptionCount + v.stats.resumptionCount
        stats_7 = u179.stats
        stats_7.raycastComputeTime = stats_7.raycastComputeTime + v.stats.computeTime
    end

    local v2 = os.clock()
    local u164 = {}
    local v3 = {}

    for i2, i3 in ipairs(a1) do
        for k, j in pairs(i3.hitCountMap) do
            if not u164[k] then
                u164[k] = {raycastHits = 0, children = {}}
                stats_3 = u179.stats
                stats_3.hitCountMapSize = stats_3.hitCountMapSize + 1
            end

            v1 = u164[k]
            v1.raycastHits = v1.raycastHits + j.raycastHits

            for k2, k3 in pairs(j.children) do
                u164[k].children[k2] = true
            end
        end

        for k4, n in pairs(i3.topLevelObjects) do
            v1 = v3[k4]

            if not v1 then
                stats_2 = u179.stats
                stats_2.topLevelObjectsSize = stats_2.topLevelObjectsSize + 1
            end

            v3[k4] = (v1 or 0) + n
        end
    end

    local u51, v4 = createTraversalTaskList(u164, v3)
    u179.extractedPlayers = v4
    u179.stats.playersCount = #v4
    u179.stats.wallTime = os.clock() - v2
    u179.stats.traversalTaskListSize = #u51
    u179.computation = coroutine.create(function()
        -- Line: 599
        -- upvalues: u179 (val), u51 (val), u178 (ref), a2 (val), u164 (val), extractAssetIdsFromInstance (upval)
        local raycastHits, stats_10, stats_3, stats_4, stats_5, stats_6, stats_7, stats_8, stats_9, v1, v2, v3, v4,
            v5, v6
        local v7 = os.clock()
        local u206 = os.clock()

        local function v8() -- Line: 602; upvalues: u206 (ref)
            return u206 + 0.011111111111111112 < os.clock()
        end

        local function v9() -- Line: 605; upvalues: u179 (upval), u206 (ref)
            local stats = u179.stats
            stats.computeTime = stats.computeTime + (os.clock() - u206)

            task.wait()

            u206 = os.clock()
            local stats_2 = u179.stats
            stats_2.resumptionCount = stats_2.resumptionCount + 1
        end

        local v10 = {}
        local v11 = {}

        for i, v in ipairs(u51) do
            v1 = {}
            v2 = {}

            table.insert(v1, v.instance)

            while #v1 > 0 do
                if u206 + 0.011111111111111112 < os.clock() then
                    stats_3 = u179.stats
                    stats_3.computeTime = stats_3.computeTime + (os.clock() - u206)

                    task.wait()

                    u206 = os.clock()
                    stats_4 = u179.stats
                    stats_4.resumptionCount = stats_4.resumptionCount + 1

                    if u178 then
                        stats_5 = u179.stats
                        stats_5.wallTime = stats_5.wallTime + (os.clock() - v7)

                        a2(u179)

                        return
                    end
                end

                v3 = table.remove(v1)

                if not v11[v3] then
                    table.insert(v2, v3)

                    v5 = {}

                    for k, i2 in pairs((v3:GetChildren())) do
                        v6 = {}
                        raycastHits = if not u164[i2] then 0 else u164[i2].raycastHits
                        v6[1] = i2
                        v6[2] = raycastHits

                        table.insert(v5, v6)
                    end

                    table.sort(v5, descendingOrderBySecondElement)

                    for i3, j in ipairs(v5) do
                        table.insert(v1, j[1])
                    end

                    v11[v3] = true
                end
            end

            while #v2 > 0 do
                if u206 + 0.011111111111111112 < os.clock() then
                    stats_6 = u179.stats
                    stats_6.computeTime = stats_6.computeTime + (os.clock() - u206)

                    task.wait()

                    u206 = os.clock()
                    stats_7 = u179.stats
                    stats_7.resumptionCount = stats_7.resumptionCount + 1

                    if u178 then
                        stats_8 = u179.stats
                        stats_8.wallTime = stats_8.wallTime + (os.clock() - v7)

                        a2(u179)

                        return
                    end
                end

                v3 = table.remove(v2)
                v4 = extractAssetIdsFromInstance(v3)

                if v4 then
                    mutateMergeExtractedAssets(v10, u179.extractedAssets, v4)
                end

                stats_9 = u179.stats
                stats_9.instancesTraversed = stats_9.instancesTraversed + 1
            end

            stats_10 = u179.stats
            stats_10.traversalTasksCompleted = stats_10.traversalTasksCompleted + 1
        end

        local stats = u179.stats
        stats.wallTime = stats.wallTime + (os.clock() - v7)
        local stats_2 = u179.stats
        stats_2.computeTime = stats_2.computeTime + (os.clock() - u206)

        a2(u179)
    end)

    return u179
end

return {
    interpretAnnotation = interpretAnnotation,
    extractItemsFromInterpretations = extractItemsFromInterpretations,
    interpretInstanceListForGUIObjects = interpretInstanceListForGUIObjects,
    interpretAndExtractItemsFromInstanceForPreciseSelection = interpretAndExtractItemsFromInstanceForPreciseSelection,
    __setRandomGenerator = function(a1) -- Line: 698; upvalues: u27 (ref); types: a1: userdata
        u27 = a1
    end,
}