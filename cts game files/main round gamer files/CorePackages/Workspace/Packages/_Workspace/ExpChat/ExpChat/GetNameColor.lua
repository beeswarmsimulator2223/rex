-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.GetNameColor
-- Decompile time: 2.64 ms

local computeNameColor
local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("ExpChat").Parent

if not require(Parent.ExpChatShared).Flags.GetFFlagTextChatEnableUniverseChatTabs() then
    local u24 = {}
    local v1 = Color3.new(0.9921568627450981, 0.1607843137254902, 0.2627450980392157)
    local v2 = Color3.new(0.00392156862745098, 0.6352941176470588, 1)
    local v3 = Color3.new(0.00784313725490196, 0.7215686274509804, 0.3411764705882353)
    u24[1] = v1
    u24[2] = v2
    u24[3] = v3
    u24[4] = BrickColor.new("Alder").Color
    u24[5] = BrickColor.new("Bright orange").Color
    u24[6] = BrickColor.new("Bright yellow").Color
    u24[7] = BrickColor.new("Light reddish violet").Color
    u24[8] = BrickColor.new("Brick yellow").Color

    local function GetNameValue(a1) -- Line: 24; types: a1: string
        local v1, v2
        local v3 = 0
        local v4 = #a1
        local v5 = a1

        for i = 1, v4 do
            v1 = string.byte((string.sub(v5, i, i)))
            v2 = #v5 - i + 1

            if #v5 % 2 == 1 then
                v2 = v2 - 1
            end

            if 2 <= v2 % 4 then
                v1 = -v1
            end

            v3 = v3 + v1
        end

        return v3
    end

    function computeNameColor(a1) -- Line: 42; upvalues: u24 (val), GetNameValue (val); types: a1: string
        return u24[(GetNameValue(a1) + 0) % #u24 + 1]
    end
else
    computeNameColor = require(Parent.ChatUIPrimitives).Utils.computeNameColor
end

return function(a1) -- Line: 47; upvalues: Players (val), computeNameColor (ref); types: a1: number
    local PlayerByUserId = Players:GetPlayerByUserId(a1)

    if not PlayerByUserId then
        return Color3.fromRGB(255, 255, 255)
    end

    if PlayerByUserId.Team ~= nil then
        return PlayerByUserId.TeamColor.Color
    end

    return computeNameColor(PlayerByUserId.Name)
end