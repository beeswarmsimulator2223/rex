-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarContextMenu.ThemeHandler
-- Decompile time: 3.73 ms

local InsertService = game:GetService("InsertService")
local StarterGui = game:GetService("StarterGui")
local u10 = {
    BackgroundImage = "rbxasset://textures/blackBkg_round.png",
    BackgroundImageTransparency = 0,
    BackgroundTransparency = 1,
    ButtonFrameTransparency = 0,
    ButtonImage = "",
    ButtonTransparency = 1,
    ButtonHoverTransparency = 0.5,
    TextScale = 1,
    LeaveMenuImage = "rbxasset://textures/loading/cancelButton.png",
    ScrollRightImage = "rbxasset://textures/ui/AvatarContextMenu_Arrow.png",
    ScrollLeftImage = "",
    AspectRatio = 1.15,
    BackgroundImageScaleType = Enum.ScaleType.Slice,
}
u10.BackgroundImageSliceCenter = Rect.new(12, 12, 12, 12)
u10.BackgroundColor = Color3.fromRGB(31, 31, 31)
u10.NameTagColor = Color3.fromRGB(79, 79, 79)
u10.NameUnderlineColor = Color3.fromRGB(255, 255, 255)
u10.ButtonFrameColor = Color3.fromRGB(79, 79, 79)
u10.ButtonImageScaleType = Enum.ScaleType.Slice
u10.ButtonImageSliceCenter = Rect.new(8, 6, 46, 44)
u10.ButtonColor = Color3.fromRGB(79, 79, 79)
u10.ButtonHoverColor = Color3.fromRGB(163, 162, 165)
u10.ButtonUnderlineColor = Color3.fromRGB(137, 137, 137)
u10.Font = Enum.Font.SourceSansBold
u10.TextColor = Color3.fromRGB(255, 255, 255)
u10.SelectedCharacterIndicator = InsertService:LoadLocalAsset("rbxasset://models/AvatarContextMenu/AvatarContextArrow.rbxm")
u10.Size = UDim2.new(0.95, 0, 0.9, 0)
u10.MinSize = Vector2.new(200, 200)
u10.MaxSize = Vector2.new(300, 300)
u10.AnchorPoint = Vector2.new(0.5, 1)
u10.OnScreenPosition = UDim2.new(0.5, 0, 0.98, 0)
u10.OffScreenPosition = UDim2.new(0.5, 0, 1, 300)
local u100 = {}
u100.__index = u100

function u100:UpdateTheme(a2) -- Line: 56; upvalues: u10 (val)
    local _error, format, v1
    local v2 = {}

    for k, v in pairs(u10) do
        if (typeof(a2[k])) == typeof(v) then
            v2[k] = a2[k]
        elseif a2[k] ~= nil then
            _error = error
            format = string.format
            v1 = typeof(a2[k])

            _error(format("AvatarContextMenuTheme wrong type for key %s: %s. Expected type %s", k, v1, (typeof(v))), 2)
        else
            v2[k] = v
        end
    end

    self.Theme = v2
end

function u100.RegisterCoreMethods(a1) -- Line: 75; upvalues: u10 (val), StarterGui (val)
    StarterGui:RegisterSetCore(
        "AvatarContextMenuTheme",
        function(a1_2) -- Line: 76; upvalues: u10 (upval), a1 (val)
            if type(a1_2) ~= "table" then
                error("AvatarContextMenuTheme argument must be a table")
                return
            end

            for k in pairs(a1_2) do
                if u10[k] == nil then
                    error(string.format("AvatarContextMenuTheme got invalid key: %s", k))
                end
            end

            a1:UpdateTheme(a1_2)
        end
    )
end

function u100.GetTheme(a1) -- Line: 93
    return a1.Theme
end

function u100.new() -- Line: 97; upvalues: u100 (val), u10 (val)
    local v1 = setmetatable(
        {},
        u100
    )
    v1.Theme = u10

    v1:RegisterCoreMethods()

    return v1
end

return u100.new()