-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shimmer
-- Decompile time: 3.25 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

CoreGui:WaitForChild("RobloxGui")

local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local TweenService = game:GetService("TweenService")
local Constants = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Constants
local u38 = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false, 0)
local u39 = {}
u39.__index = u39
local u40 = {}

function u40.PrimaryButton(a1) -- Line: 16; upvalues: Create (val), Constants (val)
    local ImageLabel = Create("ImageLabel")
    local v1 = {
        Name = "ShimmerFrame",
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.7,
        ClipsDescendants = true,
        Size = UDim2.new(1, 0, 1, 0),
        BorderSizePixel = 0,
        Visible = false,
        Parent = a1,
        ZIndex = 8,
    }
    local v2 = Create("ImageLabel")({
        Name = "Shimmer",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 2, 0),
        Position = UDim2.new(-1, 0, 0, 0),
        Image = Constants.SHIMMER_TEXTURE,
    })
    local ImageLabel_3 = Create("ImageLabel")
    local v3 = {
        Name = "ShimmerOverlay",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 9,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(8, 8, 9, 9),
        ImageColor3 = Constants.COLORS.FLINT,
        Image = Constants.OVERLAY_TEXTURE,
        Size = UDim2.new(1, 0, 1, 0),
    }
    v1[1] = v2
    v1[2] = ImageLabel_3(v3)

    return ImageLabel(v1)
end

function u39.new(a1, a2) -- Line: 51; upvalues: u40 (val), u39 (val), TweenService (val), u38 (val)
    if a2 and u40[a2] then
        local v1 = setmetatable(
            {},
            u39
        )
        v1._shimmer = u40[a2](a1)
        v1._shimmerAnimation = TweenService:Create(
            v1._shimmer.Shimmer,
            u38,
            {Position = UDim2.new(1, 0, 0, 0)}
        )

        return v1
    end
end

function u39.play(a1) -- Line: 61
    a1._shimmer.Visible = true
    a1._shimmerAnimation:Play()
end

function u39.stop(a1) -- Line: 66
    a1._shimmerAnimation:Cancel()

    a1._shimmer.Visible = false
end

return u39