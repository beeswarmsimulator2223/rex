-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.ReportAnything.Utility.GetHumanoidDescription
-- Decompile time: 8.40 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local GetFFlagGetHumanoidDescriptionUpdates = require(AbuseReportMenu.Flags.GetFFlagGetHumanoidDescriptionUpdates)
local u14 = game:DefineFastFlag("GetHumanoidDescriptionUpdatesV2A", false)
local CorePackages = game:GetService("CorePackages")
local GetFFlagGetHumanoidDescriptionUpdatesV2E = (require(CorePackages.Workspace.Packages.SharedFlags)).GetFFlagGetHumanoidDescriptionUpdatesV2E
local Players = game:GetService("Players")

local function u32(a1) -- Line: 67
    local v1 = {}

    for i, v in ipairs(a1) do
        table.insert(
            v1,
            {
                AccessoryType = v.AccessoryType.Value,
                AssetId = v.AssetId,
                IsLayered = v.IsLayered,
                Order = v.Order,
                Puffiness = v.Puffiness,
            }
        )
    end

    return v1
end

local function u33(a1, a2) -- Line: 81
    local v1
    local v2 = {}

    for i, v in ipairs(a2) do
        v1 = a1[v.Name]

        if v1 then
            for i2 = 1, (math.min(8, #v1)) do
                table.insert(v2, v1[i2])
            end
        end
    end

    return v2
end

local function u34(a1) -- Line: 95
    local v1
    local v2 = {}
    local v3 = a1:GetPlayingAnimationTracks()
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        v1 = string.match(j.Animation.AnimationId, "(%d+)$")

        if v1 then
            table.insert(v2, v1)
        end

        if #v2 >= 8 then
            break
        end
    end

    return v2
end

return {
    getHumanoidDescription = function(a1)
        -- Line: 110
        -- upvalues: Players (val), GetFFlagGetHumanoidDescriptionUpdates (val), u32 (val), u14 (val), u33 (val)
        -- upvalues: GetFFlagGetHumanoidDescriptionUpdatesV2E (val), u34 (val)
        -- types: a1: number
        local err_2, err_3, err_4, err_5, err_6, err_7, err_8, success_2, success_3, success_4, success_5, success_6,
            success_7, success_8, u88, v1, v2, v3, v4
        local PlayerByUserId = Players:GetPlayerByUserId(a1)
        local u185 = {
            BackAccessory = "",
            BodyTypeScale = 0,
            ClimbAnimation = 0,
            DepthScale = 0,
            Face = 0,
            FaceAccessory = "",
            FallAnimation = 0,
            FrontAccessory = "",
            GraphicTShirt = 0,
            HairAccessory = "",
            HatAccessory = "",
            Head = 0,
            HeadColor = {0, 0, 0},
            HeadScale = 0,
            HeightScale = 0,
            IdleAnimation = 0,
            JumpAnimation = 0,
            LeftArm = 0,
            LeftArmColor = {0, 0, 0},
            LeftLeg = 0,
            LeftLegColor = {0, 0, 0},
            MoodAnimation = 0,
            NeckAccessory = "",
            Pants = 0,
            ProportionScale = 0,
            RightArm = 0,
            RightArmColor = {0, 0, 0},
            RightLeg = 0,
            RightLegColor = {0, 0, 0},
            RunAnimation = 0,
            Shirt = 0,
            ShouldersAccessory = "",
            SwimAnimation = 0,
            Torso = 0,
            TorsoColor = {0, 0, 0},
            WaistAccessory = "",
            WalkAnimation = 0,
            WidthScale = 0,
        }

        if not PlayerByUserId then
            return u185, "ERR_RA_HUMPLAYER"
        end

        local Character = PlayerByUserId.Character

        if not Character then
            return u185, "ERR_RA_CHARACTER"
        end

        local Humanoid = Character:WaitForChild("Humanoid", 1)

        if not Humanoid then
            return u185, "ERR_RA_HUMOBJ"
        end

        if not GetFFlagGetHumanoidDescriptionUpdates() then
            u88 = Humanoid:GetAppliedDescription()

            if not u88 then
                return u185, "ERR_RA_HUMDESC"
            end

            v4 = 0

            if not GetFFlagGetHumanoidDescriptionUpdates() then
                pcall(function() -- Line: 255; upvalues: u185 (val), u88 (ref)
                    local v1

                    for k, v in pairs(u185) do
                        v1 = u88[k]

                        if typeof(v1) ~= "Color3" then
                            u185[k] = u88[k]
                        else
                            v1 = {u88[k].R, u88[k].G, u88[k].B}
                            u185[k] = v1
                        end
                    end
                end)
            else
                for k, v in pairs(u185) do
                    if not pcall(
                        function(a1) -- Line: 188; upvalues: u88 (ref), u185 (val)
                            if typeof(u88[a1]) ~= "Color3" then
                                u185[a1] = u88[a1]
                            else
                                u185[a1] = {u88[a1].R, u88[a1].G, u88[a1].B}
                            end
                        end,
                        k
                    ) then
                        v4 = v4 + 1
                    end
                end

                v1 = u88
                success_2, err_2 = pcall(u88.GetAccessories, v1, false)

                if not success_2 then
                    v4 = v4 + 1
                else
                    success_3, err_3 = pcall(u32, err_2)

                    if not success_3 then
                        v4 = v4 + 1
                    else
                        u185.AccessoryBlob = err_3
                    end
                end

                if u14 then
                    v2 = u88
                    success_4, err_4 = pcall(u88.GetEmotes, v2)

                    if not success_4 then
                        v4 = v4 + 1
                    else
                        u185.Emotes = err_4
                    end
                end

                v2 = u88
                success_5, err_5 = pcall(u88.GetEquippedEmotes, v2)
                v3 = u88
                success_6, err_6 = pcall(u88.GetEmotes, v3)

                if not success_5 or not success_6 then
                    v4 = v4 + 1
                else
                    success_7, err_7 = pcall(u33, err_6, err_5)

                    if success_7 then
                        u185.Emotes = err_7

                        if GetFFlagGetHumanoidDescriptionUpdatesV2E() then
                            success_8, err_8 = pcall(u34, Humanoid)

                            if not success_8 then
                                v4 = v4 + 1
                            else
                                u185.CurrentlyPlayingAnimationIds = err_8
                            end
                        end
                    end
                end

                u185.FieldErrorCount = v4
            end

            return u185, "OK"
        end

        local success, err = pcall(function() -- Line: 171; upvalues: Humanoid (val)
            return (Humanoid:GetAppliedDescription())
        end)

        if not success then
            return u185, "ERR_RA_HUMOBJ"
        end

        if not err then
            return u185, "ERR_RA_HUMDESC"
        end

        v4 = 0

        if not GetFFlagGetHumanoidDescriptionUpdates() then
            pcall(function() -- Line: 255; upvalues: u185 (val), u88 (ref)
                local v1

                for k, v in pairs(u185) do
                    v1 = u88[k]

                    if typeof(v1) ~= "Color3" then
                        u185[k] = u88[k]
                    else
                        v1 = {u88[k].R, u88[k].G, u88[k].B}
                        u185[k] = v1
                    end
                end
            end)
        else
            for k2, i in pairs(u185) do
                if not pcall(
                    function(a1) -- Line: 188; upvalues: u88 (ref), u185 (val)
                        if typeof(u88[a1]) ~= "Color3" then
                            u185[a1] = u88[a1]
                        else
                            u185[a1] = {u88[a1].R, u88[a1].G, u88[a1].B}
                        end
                    end,
                    k2
                ) then
                    v4 = v4 + 1
                end
            end

            v1 = u88
            success_2, err_2 = pcall(u88.GetAccessories, v1, false)

            if not success_2 then
                v4 = v4 + 1
            else
                success_3, err_3 = pcall(u32, err_2)

                if not success_3 then
                    v4 = v4 + 1
                else
                    u185.AccessoryBlob = err_3
                end
            end

            if u14 then
                v2 = u88
                success_4, err_4 = pcall(u88.GetEmotes, v2)

                if not success_4 then
                    v4 = v4 + 1
                else
                    u185.Emotes = err_4
                end
            end

            v2 = u88
            success_5, err_5 = pcall(u88.GetEquippedEmotes, v2)
            v3 = u88
            success_6, err_6 = pcall(u88.GetEmotes, v3)

            if not success_5 or not success_6 then
                v4 = v4 + 1
            else
                success_7, err_7 = pcall(u33, err_6, err_5)

                if success_7 then
                    u185.Emotes = err_7

                    if GetFFlagGetHumanoidDescriptionUpdatesV2E() then
                        success_8, err_8 = pcall(u34, Humanoid)

                        if not success_8 then
                            v4 = v4 + 1
                        else
                            u185.CurrentlyPlayingAnimationIds = err_8
                        end
                    end
                end
            end

            u185.FieldErrorCount = v4
        end

        return u185, "OK"
    end,
}