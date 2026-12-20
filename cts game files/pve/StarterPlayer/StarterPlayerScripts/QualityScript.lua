-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.QualityScript
-- Decompile time: 4.67 ms

local LocalPlayer = game.Players.LocalPlayer

local function isEnemyChassis(a1) -- Line: 3; upvalues: LocalPlayer (val)
    local Attribute = a1.HullNode:GetAttribute("Owner")
    local v1 = not (type(Attribute) ~= "string") and game.Players:FindFirstChild(Attribute)
        or nil

    if v1 then
        return v1.Team ~= LocalPlayer.Team
    end

    local Attribute_2 = a1:GetAttribute("team")
    local v2 = false

    if type(Attribute_2) == "string" then
        v2 = false

        if LocalPlayer.Team ~= nil then
            v2 = Attribute_2 ~= LocalPlayer.Team.Name
        end
    end

    return v2
end

;(UserSettings()).GameSettings.Changed:connect(function()
    -- Line: 13
    -- upvalues: LocalPlayer (val), isEnemyChassis (val)
    task.defer(function() -- Line: 14; upvalues: LocalPlayer (upval), isEnemyChassis (upval)
        local BillboardGui, v1
        local _next = next
        local Children, Children_2 = workspace.Vehicles:GetChildren()

        for k, v in _next, Children, Children_2 do
            if v.Parent and v:FindFirstChild("HullNode") then
                v1 = v:FindFirstChild("TopPoint", true)

                if LocalPlayer.Name ~= v.HullNode:GetAttribute("Owner")
                    and v1
                    and v1:FindFirstChild("yom") then
                    BillboardGui = v1.yom.BillboardGui

                    if isEnemyChassis(v) then
                        if UserSettings().GameSettings.SavedQualityLevel
                            == Enum.SavedQualitySetting.QualityLevel1 then
                            BillboardGui.MaxDistance = 180
                        elseif UserSettings().GameSettings.SavedQualityLevel
                            ~= Enum.SavedQualitySetting.QualityLevel2 then
                            BillboardGui.MaxDistance = 535.5
                        else
                            BillboardGui.MaxDistance = 450
                        end
                    end
                end
            end
        end
    end)
end)