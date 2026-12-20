-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getUserMetadata
-- Decompile time: 4.54 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local GuiService = game:GetService("GuiService")
local AvatarIdentification = require(Parent.AvatarIdentification).AvatarIdentification
local Dash = require(Parent.Dash)
local getAvatarAssets = require(Parent_2.Utils.getAvatarAssets)
local u25 = game:DefineFastInt("CaptureMetadataGetAvatarsTimeoutMs", 150)
local u31 = game:DefineFastInt("CaptureMetadataMaxAvatars", 5)
local u37 = game:DefineFastInt("CaptureMetadataMinAvatarBoundingBoxPixels", 200)
local u43 = game:DefineFastInt("CaptureMetadataMinHitRatePercentage", 50)

local function getViewportSize() -- Line: 17
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    return CurrentCamera.ViewportSize
end

local round = math.round

local function vec2ToTable(a1) -- Line: 28; upvalues: round (val)
    return {x = round(a1.X), y = round(a1.Y)}
end

return function()
    -- Line: 32
    -- upvalues: u25 (val), AvatarIdentification (val), Dash (val), GuiService (val), u31 (val), u43 (val), u37 (val)
    -- upvalues: getAvatarAssets (val), round (val)
    local UserId, max, min, player, v1, v2, v3, v4
    local CurrentCamera = workspace.CurrentCamera

    if not (if CurrentCamera then CurrentCamera.ViewportSize else nil) then
        return {}
    end

    local v5 = Dash.values((AvatarIdentification.getVisibleAvatars(true, u25 / 1000)))
    local RawScreenScale = GuiService:GetRawScreenScale()

    for i, j in v5 do
        j.boundingBox.min = j.boundingBox.min * v1 * RawScreenScale
        j.boundingBox.max = j.boundingBox.max * v1 * RawScreenScale
    end

    table.sort(
        v5,
        function(a1, a2) -- Line: 50
            local Magnitude = (a1.boundingBox.max - a1.boundingBox.min).Magnitude
            return (a2.boundingBox.max - a2.boundingBox.min).Magnitude < Magnitude
        end
    )

    local v6 = 0
    local v7 = {}

    for k, n in v5 do
        if u31 <= v6 then
            break
        end

        v6 = v6 + 1

        if not (n.hitRate < u43 / 100) then
            if (n.boundingBox.max - n.boundingBox.min).Magnitude < u37 then
                break
            end

            player = n.player
            v2 = getAvatarAssets(player.Character)
            UserId = player.UserId
            v3 = {avatarItems = v2}
            v4 = {}
            min = n.boundingBox.min
            v4.min = {x = round(min.X), y = round(min.Y)}
            max = n.boundingBox.max
            v4.max = {x = round(max.X), y = round(max.Y)}
            v3.boundingBox = v4
            v7[UserId] = v3
        end
    end

    return v7
end