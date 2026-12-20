-- Script path: game:GetService("CorePackages").Packages._Index.Thumbnailing.Thumbnailing.LightUtility
-- Decompile time: 8.13 ms

local u0 = {}
local Lighting = game:GetService("Lighting")
local ColorUtility = require(script.Parent.ColorUtility)
local VectorUtility = require(script.Parent.VectorUtility)

function u0.AddLight(a1, a2) -- Line: 80; types: a1: table, a2: number
    local Part = Instance.new("Part")
    Part.Anchored = true
    Part.Transparency = 1
    Part.Shape = Enum.PartType.Ball
    Part.Color = a1.color
    Part.Name = "ThumbnailLightAnchor_" .. tostring(a2)
    Part.Parent = workspace
    local PointLight = Instance.new("PointLight")
    PointLight.Color = a1.color
    PointLight.Brightness = 3
    PointLight.Range = 10
    PointLight.Shadows = true
    PointLight.Name = "PointLight_" .. tostring(a2)
    PointLight.Parent = Part
    Part.Position = a1.worldPos
end

function u0.AddLightsFromExtraParams(a1, a2)
    -- Line: 100
    -- upvalues: ColorUtility (val), VectorUtility (val), u0 (val), Lighting (val)
    -- types: a1: table?, a2: userdata
    local v1 = false
    local pointLights = a1 and a1.pointLights

    if pointLights then
        for i, v in ipairs(pointLights) do
            u0.AddLight(
                {
                    color = ColorUtility.Color3FromString(v.color),
                    worldPos = a2 * VectorUtility.Vector3FromJson(v.pos),
                },
                i
            )

            v1 = true
        end
    end

    local clockTime = a1 and a1.clockTime

    if clockTime then
        Lighting.ClockTime = clockTime
        v1 = true
    end

    local brightness = a1 and a1.brightness

    if brightness then
        Lighting.Brightness = brightness
        v1 = true
    end

    return v1
end

function u0.AddDefaultPointLightRelativeTo(a1) -- Line: 134; upvalues: u0 (val); types: a1: userdata
    local v1 = a1 * Vector3.new(-5, 7, -5)
    u0.AddLight(
        {color = Color3.new(1, 1, 1), worldPos = v1},
        0
    )
end

function u0.SetupSunlightWithJsonConfig(a1) -- Line: 143; upvalues: Lighting (val); types: a1: table
    local v1 = a1
        or {
            brightness = "1",
            ambient = "124,124,124",
            colorShiftBottom = "108,94,66",
            colorShiftTop = "94,100,172",
            environmentDiffuseScale = "0",
            environmentSpecularScale = "1",
            globalShadows = "true",
            shadowSoftness = "0",
            outdoorAmbient = "0,0,0",
            clockTime = "9.5",
            geographicLatitude = "330",
            exposureCompensation = "0",
            timeOfDay = "09:30:00",
        }
    local v2 = v1.brightness and tonumber(v1.brightness) or 1
    Lighting.Brightness = v2
    local v3 = v1.ambient and v1.ambient:split(",") or {"124", "124", "124"}
    Lighting.Ambient = Color3.fromRGB(tonumber(v3[1]), tonumber(v3[2]), (tonumber(v3[3])))
    v2 = v1.colorShiftBottom and v1.colorShiftBottom:split(",") or {"108", "94", "66"}
    local v4 = v1.colorShiftTop and v1.colorShiftTop:split(",") or {"94", "100", "172"}
    Lighting.ColorShift_Bottom = Color3.fromRGB(tonumber(v2[1]), tonumber(v2[2]), (tonumber(v2[3])))
    Lighting.ColorShift_Top = Color3.fromRGB(tonumber(v4[1]), tonumber(v4[2]), (tonumber(v4[3])))
    local v5 = v1.environmentDiffuseScale and tonumber(v1.environmentDiffuseScale) or 0
    Lighting.EnvironmentDiffuseScale = v5
    v5 = v1.environmentSpecularScale and tonumber(v1.environmentSpecularScale) or 1
    Lighting.EnvironmentSpecularScale = v5

    if not v1.globalShadows then
        v5 = false
    else
        v5 = true

        if v1.globalShadows ~= "true" then
            v5 = false
        end
    end

    Lighting.GlobalShadows = v5
    v5 = v1.shadowSoftness and tonumber(v1.shadowSoftness) or 0
    Lighting.ShadowSoftness = v5
    local v6 = v1.outdoorAmbient and v1.outdoorAmbient:split(",") or {"0", "0", "0"}
    Lighting.OutdoorAmbient = Color3.fromRGB(tonumber(v6[1]), tonumber(v6[2]), (tonumber(v6[3])))
    local v7 = v1.clockTime and tonumber(v1.clockTime) or 9.5
    Lighting.ClockTime = v7
    v7 = v1.geographicLatitude and tonumber(v1.geographicLatitude) or 330
    Lighting.GeographicLatitude = v7
    v7 = v1.exposureCompensation and tonumber(v1.exposureCompensation) or 0
    Lighting.ExposureCompensation = v7
    Lighting.TimeOfDay = v1.timeOfDay or "09:30:00"
end

function u0.SetupSceneLight(a1, a2) -- Line: 190; types: a1: table, a2: string?
    local v1 = a1 or {}
    local v2 = v1.lightType or "SpotLight"
    local v3 = a2 or v2
    local Part = Instance.new("Part")
    Part.Anchored = true
    Part.Transparency = 1
    Part.Size = v1.partSize or Vector3.new(4, 1, 2)
    local partType = v1.partType or Enum.PartType.Block
    Part.Shape = partType
    Part.Name = "ThumbnailLightAnchor_" .. tostring(v3)
    Part.Parent = workspace
    local v4 = Instance.new(v2)
    v4.Enabled = if v1.enabled == nil then true else v1.enabled
    local color = v1.color or Color3.fromRGB(255, 255, 255)
    v4.Color = color
    v4.Brightness = v1.brightness or 10
    v4.Range = v1.range or 12
    v4.Angle = v1.angle or 30
    v4.Shadows = if v1.shadows == nil then true else v1.shadows
    v4.Name = tostring(v3)
    v4.Parent = Part
    Part.CFrame = v1.partCFrame
end

function u0.SetupSpotLight(a1, a2) -- Line: 215; upvalues: u0 (val); types: a1: table, a2: string?
    local v1 = a1 or {}
    v1.lightType = "SpotLight"

    u0.SetupSceneLight(v1, a2)
end

function u0.SetupSpotLightsIn3PointLighting(a1) -- Line: 225; upvalues: u0 (val); types: a1: table
    local v1 = a1

    if not v1 then
        v1 = {
            keyLight = {
                brightness = 11.2,
                range = 12,
                angle = 54,
                partCFrame = (CFrame.new(2.219, 103.178, 4.675)) * CFrame.Angles(30, 60, -90),
                color = Color3.fromRGB(218, 196, 144),
            },
        }
        v1.fillLight = {
            brightness = 1.6,
            range = 12,
            angle = 36,
            partCFrame = (CFrame.new(3.554, 107.01, -1.036)) * CFrame.Angles(-15, 90, -90),
            color = Color3.fromRGB(255, 255, 255),
        }
    end

    local v2 = v1

    if v2.keyLight then
        u0.SetupSpotLight(v2.keyLight, "KeyLight")
    end

    if v2.fillLight then
        u0.SetupSpotLight(v2.fillLight, "FillLight")
    end
end

function u0.SetupSpotLightsIn3PointLightingWithJsonConfig(a1) -- Line: 251; upvalues: u0 (val); types: a1: table
    local v1 = a1
        or {
            rotation = "105",
            keyCFrame = "2.219,103.178,4.675,30,60,-90",
            keyBrightness = "11.2",
            keyRange = "12",
            keyAngle = "54",
            keyColor = "218,196,144",
            fillCFrame = "3.554,107.01,-1.036,-15,90,-90",
            fillBrightness = "1.6",
            fillRange = "12",
            fillAngle = "36",
            fillColor = "255,255,255",
        }
    local v2 = CFrame.Angles(0, math.rad(v1.rotation and tonumber(v1.rotation) or 105), 0)
    local v3 = v1.keyCFrame and v1.keyCFrame:split(",")
        or {"2.219", "103.178", "4.675", "30", "60", "-90"}
    local new = CFrame.new
    local v4 = tonumber(v3[2]) or 0
    local v5 = v3[3]
    local v6 = v2:ToWorldSpace((new(tonumber(v3[1]) or 0, v4, tonumber(v5) or 0)) * (CFrame.Angles(math.rad((tonumber(v3[4])) or 0), math.rad((tonumber(v3[5])) or 0), (math.rad((tonumber(v3[6])) or 0)))))
    local v7 = v1.fillCFrame and v1.fillCFrame:split(",")
        or {"3.554", "107.01", "-1.036", "-15", "90", "-90"}
    local new_2 = CFrame.new
    local v8 = tonumber(v7[2]) or 0
    local v9 = v7[3]
    local v10 = v2:ToWorldSpace((new_2(tonumber(v7[1]) or 0, v8, tonumber(v9) or 0)) * (CFrame.Angles(math.rad((tonumber(v7[4])) or 0), math.rad((tonumber(v7[5])) or 0), (math.rad((tonumber(v7[6])) or 0)))))
    local v11 = v1.keyBrightness and tonumber(v1.keyBrightness) or 11.2
    local v12 = v1.keyRange and tonumber(v1.keyRange) or 12
    v4 = v1.keyAngle and tonumber(v1.keyAngle) or 54
    local v13 = v1.keyColor and v1.keyColor:split(",") or {"218", "196", "144"}
    v8 = v1.fillBrightness and tonumber(v1.fillBrightness) or 1.6
    v5 = v1.fillRange and tonumber(v1.fillRange) or 12
    local v14 = v1.fillAngle and tonumber(v1.fillAngle) or 36
    v9 = v1.fillColor and v1.fillColor:split(",") or {"255", "255", "255"}

    u0.SetupSpotLightsIn3PointLighting({
        keyLight = {
            partCFrame = v6,
            color = Color3.fromRGB(tonumber(v13[1]), tonumber(v13[2]), (tonumber(v13[3]))),
            brightness = v11,
            range = v12,
            angle = v4,
        },
        fillLight = {
            partCFrame = v10,
            color = Color3.fromRGB(tonumber(v9[1]), tonumber(v9[2]), (tonumber(v9[3]))),
            brightness = v8,
            range = v5,
            angle = v14,
        },
    })
end

return u0