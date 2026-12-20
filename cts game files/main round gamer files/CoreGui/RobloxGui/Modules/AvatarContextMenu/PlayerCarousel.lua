-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarContextMenu.PlayerCarousel
-- Decompile time: 10.71 ms

local u0 = {}
u0.__index = u0
local GuiService = game:GetService("GuiService")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local u25 = Color3.fromRGB(0, 162, 255)
local u30 = Color3.fromRGB(0, 0, 0)
local AvatarContextMenu = CoreGui:WaitForChild("RobloxGui"):WaitForChild("Modules"):WaitForChild("AvatarContextMenu")
local u43 = nil
local u44 = nil
local u45 = nil
local u46 = {}
local u47 = {}

local function getSortedCarouselButtons() -- Line: 34; upvalues: u43 (ref)
    local u0 = {}
    local v1 = {}

    for i, v in ipairs(u43:GetChildren()) do
        if v:IsA("GuiObject") and v.Name ~= "_CarouselDivider" then
            table.insert(v1, v)

            u0[v] = i
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 43; upvalues: u0 (val)
            if a1.LayoutOrder == a2.LayoutOrder then
                return u0[a1] < u0[a2]
            end

            return a1.LayoutOrder < a2.LayoutOrder
        end
    )

    return v1
end

local function CreateMenuCarousel(a1)
    -- Line: 52
    -- upvalues: u43 (ref), u44 (ref), u45 (ref), getSortedCarouselButtons (val), u30 (val), GuiService (val), u25 (val)
    -- upvalues: u46 (ref), UserInputService (val)
    local v1
    local Frame = Instance.new("Frame")
    Frame.Name = "PlayerCarousel"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.BackgroundTransparency = 1
    Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    Frame.Size = UDim2.new(1, 0, 0.28, 0)
    Frame.ClipsDescendants = true
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "InnerFrame"
    Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_2.BackgroundTransparency = 1
    Frame_2.Position = UDim2.new(0.5, 0, 0.5, 0)
    Frame_2.Size = UDim2.new(0.8, 0, 1, 0)
    Frame_2.ClipsDescendants = true
    Frame_2.Active = true
    Frame_2.Parent = Frame
    u43 = Instance.new("Frame")
    u43.Name = "SelectedPlayer"
    u43.AnchorPoint = Vector2.new(0.5, 0.5)
    u43.BackgroundTransparency = 1
    u43.Position = UDim2.new(0.5, 0, 0.5, 0)
    u43.Size = UDim2.new(0, 100, 1, -10)
    u43.Parent = Frame_2
    u44 = Instance.new("UIPageLayout")
    u44.EasingDirection = Enum.EasingDirection.Out
    u44.EasingStyle = Enum.EasingStyle.Quad
    u44.Padding = UDim.new(0, 5)
    u44.TweenTime = 0.25
    u44.HorizontalAlignment = Enum.HorizontalAlignment.Center
    u44.VerticalAlignment = Enum.VerticalAlignment.Center
    u44.TouchInputEnabled = false
    u44.Circular = true
    u44.SortOrder = Enum.SortOrder.LayoutOrder
    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
    UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
    UIAspectRatioConstraint.Parent = u43
    u45 = Instance.new("BindableEvent")
    u45.Name = "PlayerChanged"
    local u107 = nil

    ;(u44:GetPropertyChangedSignal("CurrentPage")):Connect(function()
        -- Line: 98
        -- upvalues: u44 (upval), getSortedCarouselButtons (upval), u107 (ref), u30 (upval), GuiService (upval)
        -- upvalues: u25 (upval), u45 (upval), u46 (upval)
        if u44.CurrentPage then
            if u44.CurrentPage.Name ~= "_CarouselDivider" then
                u44.CurrentPage.BackgroundColor3 = u30
                u107 = u44.CurrentPage
            else
                local v1 = getSortedCarouselButtons()

                if u107 ~= v1[1] then
                    u44:Next()
                else
                    u44:Previous()
                end
            end
        end

        if GuiService.SelectedCoreObject
            and GuiService.SelectedCoreObject.Parent == u44.Parent then
            GuiService.SelectedCoreObject.BackgroundColor3 = u25
        end

        GuiService.SelectedCoreObject = u44.CurrentPage

        if u44.CurrentPage then
            u45:Fire(u46[u44.CurrentPage])
        end
    end)

    u44.Parent = u43
    local ImageButton = Instance.new("ImageButton")
    ImageButton.Name = "NextButton"
    ImageButton.Image = a1.ScrollRightImage
    ImageButton.BackgroundTransparency = 1
    ImageButton.AnchorPoint = Vector2.new(1, 0.5)
    ImageButton.Position = UDim2.new(1, -5, 0.5, 0)
    ImageButton.Size = UDim2.new(0.3, 0, 0.3, 0)
    ImageButton.Selectable = false
    ImageButton.Parent = Frame
    local UIAspectRatioConstraint_2 = Instance.new("UIAspectRatioConstraint")
    UIAspectRatioConstraint_2.DominantAxis = Enum.DominantAxis.Width
    UIAspectRatioConstraint_2.Parent = ImageButton
    local u148 = ImageButton:Clone()
    u148.Name = "PrevButton"

    if a1.ScrollLeftImage == "" then
        u148.Rotation = 180
    else
        u148.Image = a1.ScrollLeftImage
    end

    u148.AnchorPoint = Vector2.new(0, 0.5)
    u148.Position = UDim2.new(0, 5, 0.5, 0)
    u148.Selectable = false
    u148.Parent = Frame

    local function moveChangePage(a1) -- Line: 146; upvalues: u44 (upval)
        if a1 then
            u44:Next()
            return
        end

        u44:Previous()
    end

    ImageButton.MouseButton1Click:Connect(function() -- Line: 154; upvalues: u44 (upval)
        u44:Next()
    end)

    u148.MouseButton1Click:Connect(function() -- Line: 155; upvalues: u44 (upval)
        u44:Previous()
    end)

    u148.Visible = not ((UserInputService:GetLastInputType()) == Enum.UserInputType.Touch)
        and #u43:GetChildren() > 3
    ImageButton.Visible = not v1 and #u43:GetChildren() > 3

    UserInputService.LastInputTypeChanged:Connect(function()
        -- Line: 159
        -- upvalues: UserInputService (upval), u148 (val), u43 (upval), ImageButton (val)
        local v1
        u148.Visible = not ((UserInputService:GetLastInputType()) == Enum.UserInputType.Touch)
            and #u43:GetChildren() > 3
        ImageButton.Visible = not v1 and #u43:GetChildren() > 3
    end)

    return Frame
end

function u0.UpdateGuiTheme(a1, a2) -- Line: 170
    a1.rbxGui.NextButton.Image = a2.ScrollRightImage

    if a2.ScrollLeftImage ~= "" then
        a1.rbxGui.PrevButton.Image = a2.ScrollLeftImage
        return
    end

    a1.rbxGui.PrevButton.Image = a2.ScrollRightImage
    a1.rbxGui.PrevButton.Rotation = 180
end

function u0.FadeTowardsEdges(a1) -- Line: 181; upvalues: u44 (ref), getSortedCarouselButtons (val)
    local v1

    if not u44.CurrentPage then
        return
    end

    local v2 = getSortedCarouselButtons()
    local v3 = 0

    for i, v in ipairs(v2) do
        if v == u44.CurrentPage then
            v3 = i
            break
        end
    end

    for i2, i3 in ipairs(v2) do
        v1 = math.min((v3 - i2) % #v2, (i2 - v3) % #v2)

        if v1 >= 2 then
            i3.ImageTransparency = 0.7
        elseif v1 ~= 1 then
            i3.ImageTransparency = 0
        else
            i3.ImageTransparency = 0.4
        end
    end
end

function u0.AddCarouselDivider(a1) -- Line: 209; upvalues: u43 (ref)
    local _CarouselDivider = u43:FindFirstChild("_CarouselDivider")

    if _CarouselDivider then
        _CarouselDivider:Destroy()
    end

    if #u43:GetChildren() - 1 < 5 then
        return
    end

    local v1 = Instance.new("Frame")
    v1.Name = "_CarouselDivider"
    v1.Size = UDim2.new(1, 0, 1, 0)
    v1.BackgroundTransparency = 1
    v1.Parent = u43
    v1.LayoutOrder = 1000000
    local Frame = Instance.new("Frame")
    Frame.Name = "line"
    Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Frame.BorderSizePixel = 0
    Frame.Position = UDim2.new(0.25, 0, 0, -3)
    Frame.Size = UDim2.new(0, 2, 1, 6)
    Frame.Parent = v1
    local v2 = Frame:Clone()
    v2.Position = UDim2.new(0.5, 0, 0, -3)
    v2.Parent = v1
    local v3 = Frame:Clone()
    v3.Position = UDim2.new(0.75, 0, 0, -3)
    v3.Parent = v1
end

function u0.RemovePlayerEntry(a1, a2) -- Line: 244; upvalues: u47 (ref), u46 (ref), u44 (ref)
    local v1 = u47[a2]

    if v1 then
        u47[a2] = nil
        u46[v1] = nil

        v1:Destroy()

        if u44 then
            u44:ApplyLayout()
        end

        a1:FadeTowardsEdges()
    end
end

function u0.ClearPlayerEntries(a1) -- Line: 259; upvalues: u46 (ref), u47 (ref)
    for k in pairs(u46) do
        k:Destroy()
    end

    u46 = {}
    u47 = {}
end

function u0.CreatePlayerEntry(a1, a2, a3)
    -- Line: 268
    -- upvalues: u47 (ref), u30 (val), u25 (val), TweenService (val), u46 (ref), u44 (ref), u43 (ref)
    -- upvalues: AvatarContextMenu (val), GuiService (val)
    local v1 = u47[a2]

    if v1 then
        v1.LayoutOrder = a3
        return
    end

    local ImageButton = Instance.new("ImageButton")
    ImageButton.Name = a2.Name
    ImageButton.BorderSizePixel = 0
    ImageButton.LayoutOrder = a3
    ImageButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    ImageButton.BackgroundTransparency = 0
    ImageButton.Size = UDim2.new(1, 0, 1, 0)

    ImageButton.SelectionLost:connect(function() -- Line: 283; upvalues: ImageButton (val), u30 (upval)
        ImageButton.BackgroundColor3 = u30
    end)

    ImageButton.SelectionGained:connect(function() -- Line: 284; upvalues: ImageButton (val), u25 (upval)
        ImageButton.BackgroundColor3 = u25
    end)

    local u52 = TweenService:Create(
        ImageButton,
        TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true),
        {BackgroundColor3 = Color3.fromRGB(255, 255, 255)}
    )
    u52:Play()

    u46[ImageButton] = a2
    u47[a2] = ImageButton

    ImageButton.MouseButton1Click:Connect(function() -- Line: 298; upvalues: u44 (upval), ImageButton (val)
        u44:JumpTo(ImageButton)
    end)

    ImageButton.Parent = u43
    spawn(function()
        -- Line: 304
        -- upvalues: AvatarContextMenu (upval), ImageButton (val), a2 (val), u52 (ref), GuiService (upval), u25 (upval)
        -- upvalues: u30 (upval)
        ImageButton.Image = (require(AvatarContextMenu:WaitForChild("ContextMenuUtil"))):GetHeadshotForPlayer(a2)
        u52:Cancel()

        u52 = nil

        if ImageButton == GuiService.SelectedCoreObject then
            ImageButton.BackgroundColor3 = u25
            return
        end

        ImageButton.BackgroundColor3 = u30
    end)
end

function u0.SwitchToPlayerEntry(a1, a2, a3) -- Line: 317; upvalues: u47 (ref), u44 (ref)
    if not a2 then
        return
    end

    local v1 = u47[a2]

    if not v1 then
        a1:CreatePlayerEntry(a2, 0)

        v1 = u47[a2]
    end

    if a3 then
        u44.TweenTime = 0
    end

    u44:JumpTo(v1)

    spawn(function() -- Line: 330; upvalues: u44 (upval)
        u44.TweenTime = 0.25
    end)
end

function u0.OffsetPlayerEntry(a1, a2) -- Line: 335; upvalues: u44 (ref)
    if a2 == 0 then
        return
    end

    if a2 > 0 then
        u44:Next()
        return
    end

    u44:Previous()
end

function u0.GetSelectedPlayer(a1) -- Line: 345; upvalues: u46 (ref), u44 (ref)
    return u46[u44.CurrentPage]
end

function u0.new(a1) -- Line: 349; upvalues: u0 (val), CreateMenuCarousel (val), u45 (ref)
    local u4 = setmetatable(
        {},
        u0
    )
    u4.rbxGui = CreateMenuCarousel(a1)
    u4.PlayerChanged = u45.Event

    u45.Event:Connect(function() -- Line: 355; upvalues: u4 (val)
        u4:FadeTowardsEdges()
    end)

    return u4
end

return u0