-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TnSAvatarIdentification.TnSAvatarIdentification.AvatarIdentification
-- Decompile time: 45.47 ms

local TnSAvatarIdentification = script:FindFirstAncestor("TnSAvatarIdentification")
local GetFIntReportAnythingAvatarIdentificationCloseDiscardDistanceHundredths = require(TnSAvatarIdentification.Flags.GetFIntReportAnythingAvatarIdentificationCloseDiscardDistanceHundredths)
local GetFIntReportAnythingAvatarIdentificationDiscardFractionSkipThresholdPercent = require(TnSAvatarIdentification.Flags.GetFIntReportAnythingAvatarIdentificationDiscardFractionSkipThresholdPercent)
local GetFIntReportAnythingAvatarIdentificationOffScreenDiscardDistancePercent = require(TnSAvatarIdentification.Flags.GetFIntReportAnythingAvatarIdentificationOffScreenDiscardDistancePercent)
local Players = game:GetService("Players")
local Parent = TnSAvatarIdentification.Parent
local GetFFlagGetHumanoidDescriptionUpdatesV2E = (require(Parent.SharedFlags)).GetFFlagGetHumanoidDescriptionUpdatesV2E
local GetHumanoidDescription = require(Parent.GetHumanoidDescription)
local IdentificationUtils = require(script.Parent.IdentificationUtils)
local u37 = GetFIntReportAnythingAvatarIdentificationCloseDiscardDistanceHundredths() / 100
local v1 = GetFIntReportAnythingAvatarIdentificationOffScreenDiscardDistancePercent() / 100
local u43 = GetFIntReportAnythingAvatarIdentificationDiscardFractionSkipThresholdPercent() / 100
local v2 = {}

function getBBCorners(a1, a2) -- Line: 28; types: a1: Vector2, a2: vector
    local v1, v2, v3
    local v4 = table.create(8)
    local XVector = a1.XVector
    local YVector = a1.YVector
    local ZVector = a1.ZVector
    local v5 = 1
    local v6, v7 = a2, a1

    for i = -0.5, 0.5 do
        v1 = XVector * i * v6.X

        for j = -0.5, 0.5 do
            v2 = YVector * j * v6.Y

            for k = -0.5, 0.5 do
                v3 = ZVector * k * v6.Z
                v4[v5] = v7.Position + v1 + v2 + v3
                v5 = v5 + 1
            end
        end
    end

    return v4
end

local u46 = v1 + 1
local u47 = -v1

local function v3(a1) -- Line: 52; upvalues: u46 (val), u47 (val); types: a1: userdata
    local v1 = true

    if not (u46 < a1.Y) then
        v1 = true

        if not (a1.Y < u47) then
            v1 = true

            if not (u46 < a1.X) then
                v1 = a1.X < u47
            end
        end
    end

    return v1
end

local u49 = {total = 0, offScreenDiscardCount = 0, tooCloseDiscardCount = 0, wasSkipped = false}

function getCoveringPolygon(a1, a2, a3)
    -- Line: 73
    -- upvalues: u49 (val), IdentificationUtils (val), u37 (val), u46 (val), u47 (val), u43 (val)
    -- types: a1: table, a2: userdata
    local target, v1, v2, v3

    if #a1 == 0 then
        return {}, u49
    end

    local v4 = {}
    local v5, v6 = a3, a2

    for i, v in ipairs(a1) do
        target = v.target

        for i2, j in (getBBCorners(target.ExtentsCFrame, target.ExtentsSize)) do
            table.insert(v4, j)
        end
    end

    local v7 = {}
    local v8 = 0
    local v9 = 0

    assert(v5, "getCoveringPolygon requires viewportInfo")

    for i3, k in ipairs(v4) do
        v1, v2 = IdentificationUtils.worldToFullViewportPointNormalized(k, v6, v5)

        if not (v2 < u37) then
            v3 = true

            if not (u46 < v1.Y) then
                v3 = true

                if not (v1.Y < u47) then
                    v3 = true

                    if not (u46 < v1.X) then
                        v3 = v1.X < u47
                    end
                end
            end

            if not v3 then
                v7[#v7 + 1] = v1
            else
                v9 = v9 + 1
            end
        else
            v8 = v8 + 1
        end
    end

    local v10 = {wasSkipped = false, total = #v4, offScreenDiscardCount = v9, tooCloseDiscardCount = v8}

    if not (u43 < (v8 + v9) / #v4) then
        return (getConvexHull(v7)), v10
    end

    v10.wasSkipped = true

    return {}, v10
end

function getDistanceAlongCamLookVector(a1, a2) -- Line: 128; types: a1: Vector2, a2: userdata
    local CFrame = a2.CFrame
    return ((a1.Position - CFrame.Position):Dot(CFrame.LookVector))
end

function getVisibleParts(a1, a2, a3) -- Line: 141; types: a1: userdata, a2: userdata, a3: table
    local Position = a1.CFrame.Position
    local Character = a2.Character

    if Character and Character.Parent then
        local v1, v2
        local Children = Character:GetChildren()
        local v3 = RaycastParams.new()
        v3.FilterType = Enum.RaycastFilterType.Exclude
        v3.FilterDescendantsInstances = a3
        v3.IgnoreWater = true
        local v4 = 0
        local v5 = {}

        for i, v in ipairs(Children) do
            if v:IsA("BasePart") then
                v1 = v.CFrame.Position - Position
                v4 = v4 + 1
                v2 = workspace:Raycast(Position, v1, v3)

                if v2 and v2.Instance:IsDescendantOf(Character) then
                    table.insert(
                        v5,
                        {result = v2, target = v}
                    )
                end
            end
        end

        return v4, v5
    end

    return 0, {}
end

local function counterclockwise(a1, a2, a3) -- Line: 182; types: a1: userdata, a2: userdata, a3: userdata
    return (a2 - a1):Cross(a3 - a2)
end

function getConvexHull(a1) -- Line: 186; types: a1: table
    local X_4, Y_4, v1, v2, v3, v4, v5

    if #a1 <= 2 then
        return {}
    end

    local v6 = {}
    local u23 = a1[1]
    local v7 = {}
    local v8 = #a1

    for i = 2, v8 do
        v5 = a1[i]

        if v5.Y < u23.Y or v5.Y == u23.Y and v5.X < u23.X then
            u23 = v5
        end
    end

    table.insert(v6, u23)

    local function angleFromLowest(a1) -- Line: 203; upvalues: u23 (ref); types: a1: userdata
        local v1 = a1 - u23
        return (math.atan2(v1.Y, v1.X))
    end

    for i2, v in ipairs(a1) do
        if v ~= u23 then
            X_4 = v.X
            Y_4 = v.Y
            v4 = v - u23

            table.insert(v7, (Vector3.new(X_4, Y_4, (math.atan2(v4.Y, v4.X)))))
        end
    end

    table.sort(
        v7,
        function(a1, a2) -- Line: 215; upvalues: u23 (ref); types: a1: vector, a2: vector
            if a1.Z ~= a2.Z then
                return a1.Z < a2.Z
            end

            return ((Vector2.new(a1.X, a1.Y)) - u23).Magnitude
                < ((Vector2.new(a2.X, a2.Y)) - u23).Magnitude
        end
    )

    local v9 = {}
    v5 = v7[1]
    local v10 = #v7

    for j = 2, v10 do
        v1 = v7[j]

        if v5.Z ~= v1.Z then
            table.insert(v9, (Vector2.new(v5.X, v5.Y)))
        end

        v5 = v1
    end

    table.insert(v9, (Vector2.new(v5.X, v5.Y)))

    if #v9 == 1 then
        return {}
    end

    table.insert(v6, v9[1])
    table.insert(v6, v9[2])

    v10 = #v9

    for k = 3, v10 do
        v1 = v9[k]

        while #v6 > 1 do
            v2 = v6[#v6 - 1]
            v3 = v6[#v6]

            if not ((v3 - v2):Cross(v1 - v3) <= 0) then
                break
            end

            table.remove(v6)
        end

        table.insert(v6, v1)
    end

    return v6
end

function projectVertices(a1, a2, a3) -- Line: 287; types: a1: table, a2: userdata, a3: userdata
    local v1
    local v2 = (1 / 0)
    local v3 = (-1 / 0)
    local v4, v5 = a3, a2

    for i, v in ipairs(a1) do
        v1 = (v * v4):Dot(v5)

        if v1 < v2 then
            v2 = v1
        end

        if v3 < v1 then
            v3 = v1
        end
    end

    return v2, v3
end

function projectCircle(a1, a2, a3) -- Line: 307; types: a1: userdata, a2: number, a3: userdata
    local v1 = a3.Unit * a2
    local v2 = a1 + v1
    local v3 = a1 - v1
    local v4 = v2:Dot(a3)
    local v5 = v3:Dot(a3)

    if v5 < v4 then
        local v6 = v4
        v4 = v5
        v5 = v6
    end

    return v4, v5
end

function getClosestPoint(a1, a2, a3) -- Line: 326; types: a1: userdata, a2: table, a3: userdata
    local v1, v2
    local v3 = -1
    local v4 = (1 / 0)

    for i, v in ipairs(a2) do
        v2 = v * a3
        v1 = math.sqrt((math.pow(v2.X - a1.X, 2)) + (math.pow(v2.Y - a1.Y, 2)))

        if v1 < v4 then
            v4 = v1
            v3 = i
        end
    end

    return v3
end

function intersectCirclePolygon(a1, a2, a3, a4) -- Line: 340; types: a1: userdata, a2: number, a3: table, a4: userdata
    local Unit_2, v1, v2, v3, v4, v5, v6, v7

    for i, v in ipairs(a3) do
        v7 = a3[i] * a4
        v2 = a3[i % #a3 + 1] * a4 - v7
        Unit_2 = Vector2.new(v2.Y, -v2.X).Unit
        v3, v4 = projectVertices(a3, Unit_2, a4)
        v5, v6 = projectCircle(a1, a2, Unit_2)

        if not (v6 <= v3) and not (v4 <= v5) then
            continue
        end

        return false
    end

    local v8 = getClosestPoint(a1, a3, a4)

    if v8 == -1 then
        return false
    end

    local Unit = (a3[v8] - a1).Unit
    local v9, v10 = projectVertices(a3, Unit, a4)
    v7, v1 = projectCircle(a1, a2, Unit)

    if not (v1 <= v9) and not (v10 <= v7) then
        return true
    end

    return false
end

function intersectCircleBox(a1, a2, a3, a4, a5)
    -- Line: 371
    -- types: a1: userdata, a2: number, a3: userdata, a4: userdata, a5: userdata
    local X = a1.X
    local Y = a1.Y
    local v1 = X
    local v2 = Y
    local X_2 = a3.X
    local Y_2 = a3.Y
    local v3 = a4.X - a3.X
    local v4 = a4.Y - a3.Y

    if X < X_2 then
        v1 = X_2
    elseif X_2 + v3 < X then
        v1 = X_2 + v3
    end

    if Y < Y_2 then
        v2 = Y_2
    elseif Y_2 + v4 < Y then
        v2 = Y_2 + v4
    end

    local v5 = X - v1
    local v6 = Y - v2

    if math.sqrt(v5 * v5 + v6 * v6) <= a2 then
        return true
    end

    return false
end

function v2.getAvatarsForRegion(a1, a2, a3, a4, a5)
    -- Line: 410
    -- types: a1: table, a2: userdata, a3: number, a4: number, a5: number
    local v1
    local v2 = {}
    local v3 = if not (a5 < a4) then a5 / a4 else a4 / a5
    local v4 = if not v1 then Vector2.new(1, v3) else Vector2.new(v3, 1)

    for k, v in pairs(a1) do
        if intersectCircleBox(a2 * v4, a3 * v3, v.boundingBox.min * v4, v.boundingBox.max * v4, v4)
            and not (#v.convexHull < 3)
            and intersectCirclePolygon(a2 * v4, a3 * v3, v.convexHull, v4) then
            v2[v.player.UserId] = v.player
        end
    end

    return v2
end

function v2.getAvatarsForPoint(a1, a2) -- Line: 457; types: a1: table, a2: userdata
    local boundingBox, convexHull, v1, v2, v3, v4
    local v5 = {}
    local v6 = a2

    for k, v in pairs(a1) do
        boundingBox = v.boundingBox

        if not (v6.X < boundingBox.min.X)
            and not (v6.Y < boundingBox.min.Y)
            and not (boundingBox.max.X < v6.X)
            and not (boundingBox.max.Y < v6.Y) then
            convexHull = v.convexHull

            if not (#convexHull < 3) then
                v1 = convexHull[#convexHull]
                v2 = true
                v3 = true

                for i, i2 in ipairs(convexHull) do
                    v4 = (i2 - v1):Cross(v6 - v1)
                    v3 = v3 and v4 <= 0
                    v2 = v2 and v4 >= 0
                    v1 = i2
                end

                if v2 or v3 then
                    v5[v.player.UserId] = v.player
                end
            end
        end
    end

    return v5
end

function v2.getVisibleAvatars(a1, a2)
    -- Line: 494
    -- upvalues: Players (val), IdentificationUtils (val), GetFFlagGetHumanoidDescriptionUpdatesV2E (val)
    -- upvalues: GetHumanoidDescription (val)
    -- types: a1: boolean?, a2: number?
    local BoundingBox, BoundingBox_2, Magnitude, Position, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local Players_2 = Players:GetPlayers()
    local u208 = {totalPlayers = 0, checkedPlayers = 0, duration = 0}
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return {}, u208
    end

    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return {}, u208
    end

    local Character = LocalPlayer.Character
    local v12 = {}

    if not Character then
        Position = CurrentCamera.CFrame.Position
    else
        Position = IdentificationUtils.getLocalCharacterPosition(Character)
            or CurrentCamera.CFrame.Position

        if IdentificationUtils.shouldIgnoreLocalCharacter(Character) then
            v12[#v12 + 1] = Character
        end
    end

    local v13 = IdentificationUtils.getViewportInfo()
    u208.viewportInfo = v13
    local v14 = {}
    local u256 = os.clock()
    u208.totalPlayers = #Players_2 - 1

    local function v15() -- Line: 535; upvalues: u208 (val), u256 (val)
        u208.duration = os.clock() - u256
        return u208
    end

    local function v16() -- Line: 539; upvalues: a2 (val), u256 (val)
        return (if not a2 then 0.5 else a2) < os.clock() - u256
    end

    if Position then
        table.sort(
            Players_2,
            function(a1, a2) -- Line: 546; upvalues: Position (ref)
                return (a1:DistanceFromCharacter(Position)) < a2:DistanceFromCharacter(Position)
            end
        )
    end

    for i, v in ipairs(Players_2) do
        if v == LocalPlayer and not a1 then
            continue
        end

        if v.Character then
            if (a2 or 0.5) < os.clock() - u256 then
                u208.duration = os.clock() - u256
                return v14, u208
            end

            BoundingBox, BoundingBox_2 = v.Character:GetBoundingBox()
            Magnitude = (BoundingBox.Position - Position).Magnitude

            if not ((getDistanceAlongCamLookVector(BoundingBox, CurrentCamera)) < 0) then
                v1, v2 = IdentificationUtils.getViewportCorners(getBBCorners(BoundingBox, BoundingBox_2), CurrentCamera, v13)

                if v2.X ~= 0 and v2.Y ~= 0 then
                    v3, v4 = getVisibleParts(CurrentCamera, v, v12)

                    if (a2 or 0.5) < os.clock() - u256 then
                        u208.duration = os.clock() - u256
                        return v14, u208
                    end

                    v5 = #v4 / v3
                    v6, v7 = getCoveringPolygon(v4, CurrentCamera, v13)
                    v8 = nil
                    v9 = nil

                    if GetFFlagGetHumanoidDescriptionUpdatesV2E() then
                        v10, v11 = GetHumanoidDescription.getHumanoidDescription(v.UserId)
                        v8 = v10
                        v9 = v11
                    end

                    v14[v.UserId] = {
                        player = v,
                        distance = Magnitude,
                        boundingBox = {min = v1, max = v2},
                        hitRate = v5,
                        convexHull = v6,
                        pointProcessingStats = v7,
                        humanoidDescription = v8,
                        humanoidDescriptionStatus = v9,
                    }
                    u208.checkedPlayers = u208.checkedPlayers + 1
                    continue
                end
            end

            u208.checkedPlayers = u208.checkedPlayers + 1
        end
    end

    u208.duration = os.clock() - u256

    return v14, u208
end

return v2