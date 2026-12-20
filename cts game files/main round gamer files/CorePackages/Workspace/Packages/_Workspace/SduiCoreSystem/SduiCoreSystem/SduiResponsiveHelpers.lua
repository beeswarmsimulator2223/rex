-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.SduiResponsiveHelpers
-- Decompile time: 22.74 ms

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local ArgCheck = require(Parent.ArgCheck)
local GetDisplayStore = (require(Parent.Display)).GetDisplayStore

require(SduiCoreSystem.SduiBuilderTypes)

local SduiConditionKey = (require(SduiCoreSystem.ConditionalProps.SduiConditionalPropTypes)).SduiConditionKey
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local u39 = game:DefineFastString("SduiForcePerfLevel", "")
local u45 = game:DefineFastString("SduiForceImageQualityLevel", "")
local u46 = {
    low = 1,
    Low = 1,
    medium = 2,
    Medium = 2,
    high = 3,
    High = 3,
}
local u47 = {
    [Enum.DeviceLevel.Low] = 1,
    [Enum.DeviceLevel.Medium] = 2,
    [Enum.DeviceLevel.High] = 3,
}
local u54 = nil
local u55 = nil

local function getDevicePerformanceValue()
    -- Line: 48
    -- upvalues: u54 (ref), u39 (val), u46 (val), UserInputService (val), u47 (val)
    if u54 == nil then
        u54 = if u39 == "" then u47[UserInputService:GetDeviceLevel()] or 3 else u46[u39] or 3
    end

    return u54
end

local function getImageQualityValue()
    -- Line: 60
    -- upvalues: u45 (val), u46 (val), u54 (ref), u39 (val), UserInputService (val), u47 (val), u55 (ref)
    -- upvalues: GuiService (val), ArgCheck (val)
    if u45 ~= "" then
        return u46[u45] or 3
    end

    if u54 == nil then
        u54 = if u39 == "" then
            u47[UserInputService:GetDeviceLevel()] or u46.High
        else
            u46[u39] or u46.High
    end

    local v1 = u54

    if v1 == 1 then
        return 1
    end

    if v1 == 2 then
        return 2
    end

    if v1 ~= 3 then
        ArgCheck.assert(true, (("Unexpected performanceLevel %*"):format(v1)))
        return 3
    end

    if u55 == nil then
        u55 = GuiService:GetResolutionScale()
    end

    if u55 >= 2 then
        return 3
    end

    return 2
end

return {
    PERF_KEY = "performanceLevel",
    IMAGE_QUALITY_KEY = "imageQualityLevel",
    shouldIncludeKey = function(a1) -- Line: 117; types: a1: string
        if a1 ~= "imageQualityLevel" and a1 ~= "performanceLevel" then
            return true
        end

        return false
    end,
    shouldFailConditionEarly = function(a1, a2, a3)
        -- Line: 87
        -- upvalues: u54 (ref), u39 (val), u46 (val), UserInputService (val), u47 (val), SduiErrors (val)
        -- upvalues: getImageQualityValue (val)
        -- types: a1: string
        local v1, v2

        if a1 ~= "performanceLevel" then
            if a1 == "imageQualityLevel" then
                v1 = getImageQualityValue()
                v2 = u46[a2]

                if v2 then
                    return v1 ~= v2
                end

                a3.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.InvalidResponsiveCondition,
                    {name = a1, value = a2},
                    a3.appPage
                )

                return false
            end

            return false
        end

        if u54 == nil then
            u54 = if u39 == "" then
                u47[UserInputService:GetDeviceLevel()] or u46.High
            else
                u46[u39] or u46.High
        end

        v1 = u54
        v2 = u46[a2]

        if v2 then
            return v1 ~= v2
        end

        a3.dependencies.logger.reportError(
            SduiErrors.SduiErrorType.InvalidResponsiveCondition,
            {name = a1, value = a2},
            a3.appPage
        )

        return false
    end,
    setDeviceLevelValueForTests = function(a1) -- Line: 286; upvalues: u54 (ref); types: a1: number?
        u54 = a1
    end,
    setResolutionScaleForTests = function(a1) -- Line: 291; upvalues: u55 (ref); types: a1: number?
        u55 = a1
    end,
    adaptThumbnailDimensions = function(a1, a2, a3, a4, a5)
        -- Line: 125
        -- upvalues: getImageQualityValue (val), ArgCheck (val)
        -- types: a1: number, a2: number, a3: number, a4: number, a5: string
        local v1 = getImageQualityValue()

        if v1 == 3 then
            return a1, a2
        end

        if v1 == 1 then
            return a3, a4
        end

        if v1 ~= 2 then
            ArgCheck.assert(true, (("Unexpected imageQualityLevel %*"):format(v1)))
            return a1, a2
        end

        if a1 == 1320 and a2 == 440 then
            if a3 <= 660 and a4 <= 220 then
                return 660, 220
            end

            return a1, a2
        end

        if a1 == 384 and a2 == 216 then
            if a5 ~= "GameThumbnail" and a5 ~= "Asset" then
                return a1, a2
            end

            if a3 <= 256 and a4 <= 144 then
                return 256, 144
            end

            return a1, a2
        end

        if a1 == 768 and a2 == 432 then
            if a5 ~= "GameThumbnail" and a5 ~= "Asset" then
                return a1, a2
            end

            if a3 <= 384 and a4 <= 216 then
                return 384, 216
            end

            return a1, a2
        end

        if a1 == 576 and a2 == 324 then
            if a5 ~= "GameThumbnail" and a5 ~= "Asset" then
                return a1, a2
            end

            if a3 <= 384 and a4 <= 216 then
                return 384, 216
            end

            return a1, a2
        end

        if a1 == 512 and a2 == 512 then
            if a5 == "GameIcon" and a3 <= 256 and a4 <= 256 then
                return 256, 256
            end

            return a1, a2
        end

        if a1 == 700 and a2 == 700 and a5 == "Asset" and a3 <= 420 and a4 <= 420 then
            return 420, 420
        end

        return a1, a2
    end,
    checkResponsiveConditions = function(a1, a2, a3, a4, a5, a6)
        -- Line: 174
        -- upvalues: SduiConditionKey (val), getImageQualityValue (val), u46 (val), SduiErrors (val), u54 (ref)
        -- upvalues: u39 (val), UserInputService (val), u47 (val)
        -- types: a1: table?, a2: userdata, a3: string, a4: string, a5: boolean
        local v1, v2, v3, v4, v5
        local v6 = {}

        if not a1 then
            return v6
        end

        assert(a1, "allConditionalProps must exist")

        local v7 = nil
        local v8 = nil
        local v9, v10, v11, v12, v13 = a2, a3, a4, a5, a6

        for i, j in a1, v7, v8 do
            v1 = nil

            if j.conditions then
                v2 = nil
                v3 = nil

                for k, n in j.conditions, v2, v3 do
                    if k ~= SduiConditionKey.minScreenWidth then
                        if k ~= SduiConditionKey.maxScreenWidth then
                            if k == SduiConditionKey.isPortrait then
                                if n and v9.Y < v9.X then
                                    v1 = true
                                    break
                                end

                                if not n and v9.X < v9.Y then
                                    v1 = true
                                    break
                                end
                            elseif k ~= SduiConditionKey.lastInput then
                                if k ~= SduiConditionKey.preferredInput then
                                    if k == SduiConditionKey.isSpatial then
                                        if not v12 and n then
                                            v1 = true
                                            break
                                        end

                                        if v12 and not n then
                                            v1 = true
                                            break
                                        end
                                    elseif k == SduiConditionKey.imageQualityLevel then
                                        v4 = getImageQualityValue()
                                        v5 = u46[n]

                                        if not v5 then
                                            v13.dependencies.logger.reportError(
                                                SduiErrors.SduiErrorType.InvalidResponsiveCondition,
                                                {name = k, value = n},
                                                v13.appPage
                                            )

                                            v1 = true
                                            break
                                        end

                                        if v4 ~= v5 then
                                            v1 = true
                                            break
                                        end
                                    elseif k == SduiConditionKey.performanceLevel then
                                        if u54 == nil then
                                            u54 = if u39 == "" then
                                                u47[UserInputService:GetDeviceLevel()] or u46.High
                                            else
                                                u46[u39] or u46.High
                                        end

                                        v5 = u46[n]

                                        if not v5 then
                                            v13.dependencies.logger.reportError(
                                                SduiErrors.SduiErrorType.InvalidResponsiveCondition,
                                                {name = k, value = n},
                                                v13.appPage
                                            )

                                            v1 = true
                                            break
                                        end

                                        if u54 ~= v5 then
                                            v1 = true
                                            break
                                        end
                                    end
                                elseif n ~= v11 then
                                    v1 = true
                                    break
                                end
                            elseif n ~= v10 then
                                v1 = true
                                break
                            end
                        elseif n < v9.X then
                            v1 = true
                            break
                        end
                    elseif v9.X < n then
                        v1 = true
                        break
                    end
                end
            end

            v6[i] = v1
        end

        return v6
    end,
    isPortraitOrientation = function() -- Line: 273; upvalues: GetDisplayStore (val)
        local v1 = GetDisplayStore(false).getViewportSize(false)
        return v1.X < v1.Y
    end,
}