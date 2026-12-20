-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TnSAdIdentification.TnSAdIdentification.AdIdentification
-- Decompile time: 22.98 ms

local AdService = game:GetService("AdService")
local Players = game:GetService("Players")
local TnSAdIdentification = script:FindFirstAncestor("TnSAdIdentification")
local GetFIntAdIdentificationMinimumAreaPerMyriad = require(TnSAdIdentification.Flags.GetFIntAdIdentificationMinimumAreaPerMyriad)
local GetFIntAdIdentifiedTelemetryThrottleHundredthsPercent = require(TnSAdIdentification.Flags.GetFIntAdIdentifiedTelemetryThrottleHundredthsPercent)
local Parent = TnSAdIdentification.Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local default = LoggingProtocol.default
local IdentificationUtils = require(Parent.AvatarIdentification).IdentificationUtils
local u37 = math.max(GetFIntAdIdentificationMinimumAreaPerMyriad() / 10000, 0)
local v1 = {}

function getLocalCharacterPosition(a1) -- Line: 30; types: a1: userdata
    local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return nil
    end

    return HumanoidRootPart.Position
end

function checkVisibility(a1, a2, a3, a4) -- Line: 42; types: a1: userdata, a2: userdata, a3: table, a4: table
    local v1, v2, v3, v4, v5
    local Position = a1.CFrame.Position
    local ViewportSize = a1.ViewportSize
    local v6 = RaycastParams.new()
    v6.FilterType = Enum.RaycastFilterType.Exclude
    v6.FilterDescendantsInstances = a4
    v6.IgnoreWater = true
    local v7 = 0
    local v8 = 0
    local v9 = a3[2] - a3[1]
    local v10 = a3[3] - a3[1]
    local v11, v12, v13 = a1, a2, a3

    for i = 1, 4 do
        v1 = v9 * (i - 0.5) / 4

        for j = 1, 4 do
            v2 = v13[1] + v1 + v10 * (j - 0.5) / 4
            v3 = v2 - Position
            v7 = v7 + 1
            v4 = v11:WorldToViewportPoint(v2)

            if not (v4.Z < 0)
                and not (v4.X < 0)
                and not (v4.Y < 0)
                and not (ViewportSize.X < v4.X)
                and not (ViewportSize.Y < v4.Y) then
                v5 = workspace:Raycast(Position, v3 * 1.1, v6)

                if v5 and v5.Instance == v12 then
                    v8 = v8 + 1
                end
            end
        end
    end

    return v8 / v7
end

function createSingleVisibleRegionFromWorldSpaceCorners(a1, a2, a3)
    -- Line: 90
    -- upvalues: IdentificationUtils (val)
    -- types: a1: table, a2: userdata
    local v1
    local v2 = table.create(#a1)

    for i, v in ipairs(a1) do
        v1 = IdentificationUtils.worldToFullViewportPointNormalized(v, a2, a3)
        v2[i] = (Vector2.new(v1.X, v1.Y))
    end

    return {id = 1, convexHull = {v2[1], v2[2], v2[4], v2[3]}}
end

function getAdCenterAndScreenArea(a1, a2) -- Line: 107
    local v1
    local ViewportSize = a2.ViewportSize
    local v2 = Vector3.new(0, 0, 0)
    local v3 = {}

    for i, v in ipairs(a1) do
        v2 = v2 + v
        v1 = a2:WorldToViewportPoint(v)

        table.insert(v3, (Vector2.new(v1.X, v1.Y)) / ViewportSize)
    end

    v2 = v2 / 4

    return v2,
        (0 + math.abs(((v3[2] - v3[1]):Cross(v3[3] - v3[1])))
            + math.abs(((v3[2] - v3[4]):Cross(v3[3] - v3[4]))))
            / 2
end

function v1.getAdsForPoint(a1, a2) -- Line: 175; types: a1: table, a2: userdata
    local boundingBox, convexHull, v1, v2, v3, v4
    local v5 = {}
    local v6 = a2

    for k, v in pairs(a1) do
        boundingBox = v.boundingBox

        if not (v6.X < boundingBox.min.X)
            and not (v6.Y < boundingBox.min.Y)
            and not (boundingBox.max.X < v6.X)
            and not (boundingBox.max.Y < v6.Y) then
            for i, i2 in ipairs(v.visibleRegions) do
                convexHull = i2.convexHull

                if not (#convexHull < 3) then
                    v1 = convexHull[#convexHull]
                    v2 = true
                    v3 = true

                    for i3, j in ipairs(convexHull) do
                        v4 = (j - v1):Cross(v6 - v1)
                        v3 = v3 and v4 <= 0
                        v2 = v2 and v4 >= 0
                        v1 = j
                    end

                    if not v2 and not v3 then
                        continue
                    end

                    v5[k] = v
                    break
                end
            end
        end
    end

    return v5
end

function v1.getVisibleAds()
    -- Line: 211
    -- upvalues: AdService (val), Players (val), IdentificationUtils (val), u37 (val), default (val)
    -- upvalues: LoggingProtocol (val), GetFIntAdIdentifiedTelemetryThrottleHundredthsPercent (val)
    local Magnitude, Unit, adUnitName, assetCorners, assetId, basePart, encryptedAdTrackingData, encryptionMetadata,
        v1, v2, v3, v4, v5
    local v6 = {}
    local u180 = {totalAds = 0, checkedAds = 0, duration = 0}
    local ReportAdInfo = AdService:GetReportAdInfo()
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return v6, u180
    end

    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return v6, u180
    end

    local Character = LocalPlayer.Character
    local v7 = {}
    local Position_2 = Character and getLocalCharacterPosition(Character)
        or CurrentCamera.CFrame.Position
    local v8 = IdentificationUtils.getViewportInfo()
    u180.viewportInfo = v8
    local u178 = os.clock()
    u180.totalAds = #ReportAdInfo

    local function v9() -- Line: 247; upvalues: u180 (val), u178 (val)
        u180.duration = os.clock() - u178
        return u180
    end

    local function v10() -- Line: 252; upvalues: u178 (val)
        return 0.2 < os.clock() - u178
    end

    local v11 = 1

    for i, v in ipairs(ReportAdInfo) do
        if 0.2 < os.clock() - u178 then
            u180.duration = os.clock() - u178
            return v6, u180
        end

        basePart = v.basePart
        adUnitName = v.adUnitName
        assetId = v.assetId
        encryptedAdTrackingData = v.encryptedAdTrackingData
        encryptionMetadata = v.encryptionMetadata

        if encryptedAdTrackingData ~= "" and encryptionMetadata ~= "" and assetId ~= "11307989327" then
            assetCorners = v.assetCorners

            if assetCorners and not (#assetCorners < 4) then
                v1, v2 = getAdCenterAndScreenArea(assetCorners, CurrentCamera)
                Magnitude = (v1 - Position_2).Magnitude

                if ((v1 - CurrentCamera.CFrame.Position):Dot(CurrentCamera.CFrame.LookVector))
                    < 0 then
                    u180.checkedAds = u180.checkedAds + 1
                    continue
                end

                Unit = (assetCorners[1] - assetCorners[2]):Cross(assetCorners[1] - assetCorners[3]).Unit

                if (Unit:Dot(v1 - basePart.Position)) < 0 then
                    Unit = -Unit
                end

                if ((CurrentCamera.CFrame.Position - v1):Dot(Unit)) < 0 then
                    u180.checkedAds = u180.checkedAds + 1
                    continue
                end

                v3, v4 = IdentificationUtils.getViewportCorners(assetCorners, CurrentCamera, v8)

                if v3 == IdentificationUtils.defaultMin or v2 < u37 then
                    u180.checkedAds = u180.checkedAds + 1
                    continue
                end

                v5 = checkVisibility(CurrentCamera, basePart, assetCorners, v7)

                if v5 < 0.3 then
                    u180.checkedAds = u180.checkedAds + 1
                    continue
                end

                if 0.2 < os.clock() - u178 then
                    u180.duration = os.clock() - u178
                    return v6, u180
                end

                v6[v11] = {
                    distance = Magnitude,
                    boundingBox = {min = v3, max = v4},
                    hitRate = v5,
                    visibleRegions = {
                        createSingleVisibleRegionFromWorldSpaceCorners(assetCorners, CurrentCamera, v8),
                    },
                    adUnitName = adUnitName,
                    assetId = assetId,
                    encryptedAdTrackingData = encryptedAdTrackingData,
                    encryptionMetadata = encryptionMetadata,
                }
                default:logRobloxTelemetryEvent(
                    {
                        eventName = "AdIdentifiedInAbuseReport",
                        description = "Ad Identified in Report Anything Screenshot",
                        backends = {LoggingProtocol.TelemetryBackends.Points},
                        throttlingPercentage = GetFIntAdIdentifiedTelemetryThrottleHundredthsPercent(),
                        lastUpdated = {24, 6, 25},
                    },
                    nil,
                    {
                        assetId = assetId,
                        encryptedAdTrackingData = encryptedAdTrackingData,
                        encryptionMetadata = encryptionMetadata,
                    }
                )

                u180.checkedAds = u180.checkedAds + 1
                v11 = v11 + 1
                continue
            end

            u180.checkedAds = u180.checkedAds + 1
            continue
        end

        u180.checkedAds = u180.checkedAds + 1
    end

    u180.duration = os.clock() - u178

    return v6, u180
end

return v1