-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.GfxReset
-- Decompile time: 4.43 ms

local GameSettings = (UserSettings()).GameSettings
local u8 = game:DefineFastFlag("IGMResetGfxQuality", false)
local u14 = game:DefineFastFlag("IGMRevertGfxQuality", false)
local u20 = game:DefineFastFlag("IGMRevertGfxLv5Only", false)
local u26 = game:DefineFastFlag("IGMResetGfxLv5Only", false)
local u32 = game:DefineFastFlag("IGMAlwaysResetGfxLv5", false)
local u38 = game:DefineFastInt("IGMTempOverrideGfxLv5", 0)

local function SavedQualitySettingEnumFromValue(a1) -- Line: 16
    for i, j in (Enum.SavedQualitySetting:GetEnumItems()) do
        if j.Value == a1 then
            return j
        end
    end

    return Enum.SavedQualitySetting.Automatic
end

function applicationId() -- Line: 67
    local AppStorageService = game:GetService("AppStorageService")

    if not AppStorageService then
        return nil
    end

    local Item = AppStorageService:GetItem("AppInstallationId")
    local v1 = typeof(Item)

    if v1 == "number" then
        return tonumber(Item) or nil
    end

    if v1 ~= "string" or (string.len(Item)) <= 0 then
        return nil
    end

    return (tonumber((string.sub(Item, -(string.len((tostring(1000))))))))
end

return {
    RunGfxReset = function() -- Line: 26; upvalues: u32 (val), GameSettings (val), u14 (val), u20 (val), u8 (val), u26 (val)
        local v1 = GameSettings.SavedQualityLevel == Enum.SavedQualitySetting.QualityLevel5

        if u32 and v1 then
            GameSettings.SavedQualityLevel = Enum.SavedQualitySetting.Automatic
        end

        if game:GetEngineFeature("QualityLevelReset") then
            if not u14 then
                if u8 then
                    local v2 = u26
                    local QualityResetLevel_2 = GameSettings.QualityResetLevel

                    if QualityResetLevel_2 < 0 or QualityResetLevel_2 == nil then
                        local Value = GameSettings.SavedQualityLevel.Value

                        if not v1 then
                            if v2 == false then
                                GameSettings.SavedQualityLevel = Enum.SavedQualitySetting.Automatic
                            end
                        elseif v2 or v2 == false then
                            GameSettings.SavedQualityLevel = Enum.SavedQualitySetting.Automatic
                        end

                        GameSettings.QualityResetLevel = Value
                    end
                end
            elseif 0 <= GameSettings.QualityResetLevel then
                local Automatic

                for i, j in (Enum.SavedQualitySetting:GetEnumItems()) do
                    if j.Value == GameSettings.QualityResetLevel then
                        Automatic = j

                        if u20 and Automatic == Enum.SavedQualitySetting.QualityLevel5 then
                            GameSettings.SavedQualityLevel = Automatic
                            GameSettings.QualityResetLevel = -1

                            return
                        end

                        if u20 ~= false then
                            return
                        end

                        GameSettings.SavedQualityLevel = Automatic
                        GameSettings.QualityResetLevel = -1

                        return
                    end
                end

                Automatic = Enum.SavedQualitySetting.Automatic

                if u20 and Automatic == Enum.SavedQualitySetting.QualityLevel5 then
                    GameSettings.SavedQualityLevel = Automatic
                    GameSettings.QualityResetLevel = -1

                    return
                end

                if u20 == false then
                    GameSettings.SavedQualityLevel = Automatic
                    GameSettings.QualityResetLevel = -1
                end
            end
        end
    end,
    TemporaryOverride = function(a1) -- Line: 93; upvalues: u38 (val)
        if not (((applicationId() or 0) + 329) % 1000 < u38) then
            return false, Enum.SavedQualitySetting.Automatic.Value
        end

        if a1 ~= Enum.SavedQualitySetting.QualityLevel5
            and a1 ~= Enum.SavedQualitySetting.QualityLevel5.Value then
            return false, Enum.SavedQualitySetting.Automatic.Value
        end

        return true, Enum.SavedQualitySetting.Automatic.Value
    end,
}