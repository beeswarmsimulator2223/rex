-- Script path: game:GetService("CoreGui").RobloxGui.Modules.StyleWidgets
-- Decompile time: 1.12 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

CoreGui:WaitForChild("RobloxGui")

local Create = (require(CorePackages.Workspace.Packages.AppCommonLib)).Create
local u20 = {TabSelectionHeight = 6}

function u20.MakeTabSelectionWidget(a1) -- Line: 24; upvalues: Create (val), u20 (val)
    return (Create("ImageLabel")({
        Name = "TabSelection",
        Image = "rbxasset://textures/ui/Settings/MenuBarAssets/MenuSelection.png",
        Visible = false,
        BackgroundTransparency = 1,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(3, 1, 4, 5),
        Size = UDim2.new(1, 0, 0, u20.TabSelectionHeight),
        Position = UDim2.new(0, 0, 1, -u20.TabSelectionHeight),
        Parent = a1,
    }))
end

return u20