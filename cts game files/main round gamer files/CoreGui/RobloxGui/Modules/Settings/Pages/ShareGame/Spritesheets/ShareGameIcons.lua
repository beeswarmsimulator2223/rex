-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Spritesheets.ShareGameIcons
-- Decompile time: 2.12 ms

local function createFrameModel(a1, a2) -- Line: 3
    return {offset = a1, size = a2}
end

local u1 = {}
u1.frames = {
    back = {offset = Vector2.new(2, 19), size = Vector2.new(24, 24)},
    clear = {offset = Vector2.new(6, 51), size = Vector2.new(16, 16)},
    invite = {offset = Vector2.new(2, 75), size = Vector2.new(24, 24)},
    search_border = {offset = Vector2.new(11, 1), size = Vector2.new(7, 7)},
    search_large = {offset = Vector2.new(3, 132), size = Vector2.new(22, 22)},
    search_small = {offset = Vector2.new(6, 106), size = Vector2.new(16, 16)},
    friends = {offset = Vector2.new(0, 159), size = Vector2.new(72, 72)},
    cross = {offset = Vector2.new(4, 231), size = Vector2.new(24, 24)},
    modal_border = {offset = Vector2.new(0, 255), size = Vector2.new(7, 7)},
}

return {
    GetFrame = function(a1, a2) -- Line: 26; upvalues: u1 (val)
        return u1.frames[a2]
    end,
    GetImagePath = function(a1) -- Line: 30
        return "rbxasset://textures/ui/Settings/ShareGame/icons.png"
    end,
    ApplyImage = function(a1, a2, a3) -- Line: 34
        local Frame = a1:GetFrame(a3)
        a2.Image = "rbxasset://textures/ui/Settings/ShareGame/icons.png"
        a2.ImageRectOffset = Frame.offset
        a2.ImageRectSize = Frame.size
    end,
}