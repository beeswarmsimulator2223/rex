-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarContextMenu.ContextMenuGui
-- Decompile time: 8.06 ms

local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Modules = RobloxGui:WaitForChild("Modules")
local Settings = Modules:WaitForChild("Settings")
local AvatarContextMenu = Modules:WaitForChild("AvatarContextMenu")
local u26 = nil
local BindableEvent = Instance.new("BindableEvent")

require(AvatarContextMenu:WaitForChild("ContextMenuUtil"))
require(Settings:WaitForChild("Utility"))

local u42 = {}
u42.__index = u42

function u42.CreateContextMenuHolder(a1, a2) -- Line: 33; upvalues: RobloxGui (val)
    local Frame = Instance.new("Frame")
    Frame.Name = "AvatarContextMenu"
    Frame.Position = UDim2.new(0, 0, 0, 0)
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.BackgroundTransparency = 1
    Frame.Parent = RobloxGui
    Frame.AutoLocalize = false

    return Frame
end

function u42.CreateLeaveMenuButton(a1, a2, a3) -- Line: 44
    local ImageButton = Instance.new("ImageButton")
    ImageButton.Name = "CloseMenuButton"
    ImageButton.BackgroundTransparency = 1
    ImageButton.AnchorPoint = Vector2.new(1, 0)
    ImageButton.Position = UDim2.new(1, -10, 0, 10)
    ImageButton.Size = UDim2.new(0.05, 0, 0.1, 0)
    ImageButton.Image = a3.LeaveMenuImage
    ImageButton.Selectable = false

    ImageButton.Activated:Connect(function() -- Line: 45; upvalues: a1 (val)
        a1.CloseMenuFunc()
    end)

    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
    UIAspectRatioConstraint.AspectType = Enum.AspectType.FitWithinMaxSize
    UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
    UIAspectRatioConstraint.AspectRatio = 1
    UIAspectRatioConstraint.Parent = ImageButton
    ImageButton.Parent = a2

    return ImageButton
end

local function listenToViewportChange(a1) -- Line: 71
    if a1 == nil then
        return
    end

    local u1 = nil
    ;(workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function() -- Line: 76; upvalues: u1 (ref), a1 (val)
        local CurrentCamera = workspace.CurrentCamera

        if u1 then
            u1:Disconnect()
        end

        u1 = (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(a1)
        a1()
    end)

    local CurrentCamera = workspace.CurrentCamera

    if u1 then
        u1:Disconnect()
    end

    u1 = ((CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(a1))
    a1()
end

function u42.CreateMenuFrame(a1, a2) -- Line: 89; upvalues: GuiService (val)
    local v1 = a1:CreateContextMenuHolder()
    local ImageButton = Instance.new("ImageButton")
    ImageButton.Name = "Menu"
    ImageButton.AnchorPoint = a2.AnchorPoint
    ImageButton.Size = a2.Size
    ImageButton.Position = a2.OnScreenPosition
    ImageButton.BackgroundTransparency = a2.BackgroundTransparency
    ImageButton.BackgroundColor3 = a2.BackgroundColor
    ImageButton.Image = a2.BackgroundImage
    ImageButton.ScaleType = a2.BackgroundImageScaleType
    ImageButton.SliceCenter = a2.BackgroundImageSliceCenter
    ImageButton.AutoButtonColor = false
    ImageButton.BorderSizePixel = 0
    ImageButton.Selectable = false
    ImageButton.Visible = false
    ImageButton.Active = true
    ImageButton.ClipsDescendants = true
    ImageButton.Modal = true

    GuiService:AddSelectionParent("AvatarContextMenuGroup", ImageButton)

    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
    UIAspectRatioConstraint.AspectType = Enum.AspectType.ScaleWithParentSize
    UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
    UIAspectRatioConstraint.Name = "MenuAspectRatio"
    UIAspectRatioConstraint.AspectRatio = a2.AspectRatio
    UIAspectRatioConstraint.Parent = ImageButton

    local function updateAspectRatioForViewport() -- Line: 120; upvalues: UIAspectRatioConstraint (val)
        local ViewportSize = workspace.CurrentCamera.ViewportSize

        if ViewportSize.x < ViewportSize.y then
            UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Width
            return
        end

        UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
    end

    if updateAspectRatioForViewport ~= nil then
        local u38 = nil
        ;(workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
            -- Line: 76
            -- upvalues: u38 (ref), updateAspectRatioForViewport (val)
            local CurrentCamera = workspace.CurrentCamera

            if u38 then
                u38:Disconnect()
            end

            u38 = (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(updateAspectRatioForViewport)
            updateAspectRatioForViewport()
        end)

        local CurrentCamera = workspace.CurrentCamera

        if u38 then
            u38:Disconnect()
        end

        u38 = ((CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(updateAspectRatioForViewport))
        local ViewportSize = workspace.CurrentCamera.ViewportSize

        if not (ViewportSize.x < ViewportSize.y) then
            UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
        else
            UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Width
        end
    end

    local UISizeConstraint = Instance.new("UISizeConstraint")
    UISizeConstraint.Name = "MenuSizeConstraint"
    UISizeConstraint.MaxSize = a2.MaxSize
    UISizeConstraint.MinSize = a2.MinSize
    UISizeConstraint.Parent = ImageButton
    local Frame = Instance.new("Frame")
    Frame.Name = "Content"
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.BackgroundTransparency = 1
    Frame.Parent = ImageButton
    local UIListLayout_2 = Instance.new("UIListLayout")
    UIListLayout_2.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout_2.VerticalAlignment = Enum.VerticalAlignment.Top
    UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout_2.Parent = Frame
    local ScrollingFrame = Instance.new("ScrollingFrame")
    ScrollingFrame.Name = "ContextActionList"
    ScrollingFrame.AnchorPoint = Vector2.new(0.5, 1)
    ScrollingFrame.BackgroundColor3 = a2.ButtonFrameColor
    ScrollingFrame.BackgroundTransparency = a2.ButtonFrameTransparency
    ScrollingFrame.BorderSizePixel = 0
    ScrollingFrame.LayoutOrder = 2
    ScrollingFrame.Size = UDim2.new(1, -12, 0.54, 0)
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 208)
    ScrollingFrame.ScrollBarThickness = 4
    ScrollingFrame.Selectable = false
    ScrollingFrame.Parent = Frame
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top

    ;(UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
        -- Line: 166
        -- upvalues: ScrollingFrame (val), UIListLayout (val)
        ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y)
    end)

    UIListLayout.Parent = ScrollingFrame
    local TextButton = Instance.new("TextButton")
    TextButton.Name = "NameTag"
    TextButton.AnchorPoint = Vector2.new(0.5, 1)
    TextButton.BackgroundColor3 = a2.NameTagColor
    TextButton.AutoButtonColor = false
    TextButton.BorderSizePixel = 0
    TextButton.LayoutOrder = 1
    TextButton.Size = UDim2.new(1, -12, 0.16, 0)
    TextButton.Font = a2.Font
    TextButton.TextColor3 = a2.TextColor
    TextButton.TextSize = 24 * a2.TextScale
    TextButton.Text = ""
    TextButton.TextXAlignment = Enum.TextXAlignment.Center
    TextButton.TextYAlignment = Enum.TextYAlignment.Center
    TextButton.Selectable = false
    TextButton.Parent = Frame
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "Underline"
    Frame_2.BackgroundColor3 = a2.NameUnderlineColor
    Frame_2.AnchorPoint = Vector2.new(0, 1)
    Frame_2.BorderSizePixel = 0
    Frame_2.Position = UDim2.new(0, 0, 1, 0)
    Frame_2.Size = UDim2.new(1, 0, 0, 2)
    Frame_2.Parent = TextButton

    a1:CreateLeaveMenuButton(ImageButton, a2)

    ImageButton.Parent = v1
    a1.ContextMenuFrame = ImageButton

    return ImageButton
end

function u42:UpdateGuiTheme(a2) -- Line: 206; upvalues: u26 (ref)
    self.ContextMenuFrame.Size = a2.Size
    self.ContextMenuFrame.AnchorPoint = a2.AnchorPoint
    self.ContextMenuFrame.BackgroundTransparency = a2.BackgroundTransparency
    self.ContextMenuFrame.BackgroundColor3 = a2.BackgroundColor
    self.ContextMenuFrame.Image = a2.BackgroundImage
    self.ContextMenuFrame.ScaleType = a2.BackgroundImageScaleType
    self.ContextMenuFrame.SliceCenter = a2.BackgroundImageSliceCenter
    self.ContextMenuFrame.CloseMenuButton.Image = a2.LeaveMenuImage
    self.ContextMenuFrame.MenuSizeConstraint.MaxSize = a2.MaxSize
    self.ContextMenuFrame.MenuSizeConstraint.MinSize = a2.MinSize
    self.ContextMenuFrame.MenuAspectRatio.AspectRatio = a2.AspectRatio
    local Content = self.ContextMenuFrame.Content
    Content.ContextActionList.BackgroundColor3 = a2.ButtonFrameColor
    Content.ContextActionList.BackgroundTransparency = a2.ButtonFrameTransparency
    Content.NameTag.BackgroundColor3 = a2.NameTagColor
    Content.NameTag.Font = a2.Font
    Content.NameTag.TextColor3 = a2.TextColor
    Content.NameTag.TextSize = 24 * a2.TextScale
    Content.NameTag.Underline.BackgroundColor3 = a2.NameUnderlineColor

    if u26 then
        u26:UpdateGuiTheme(a2)
    end
end

function u42.BuildPlayerCarousel(a1, a2, a3)
    -- Line: 239
    -- upvalues: u26 (ref), AvatarContextMenu (val), BindableEvent (val)
    if not u26 then
        u26 = require(AvatarContextMenu.PlayerCarousel).new(a3)
        u26.rbxGui.Parent = a1.ContextMenuFrame.Content
    end

    u26:ClearPlayerEntries()

    if a1.PlayerChangedConnection then
        a1.PlayerChangedConnection:Disconnect()
    end

    a1.PlayerChangedConnection = u26.PlayerChanged:Connect(function(a1_2)
        -- Line: 251
        -- upvalues: a1 (val), BindableEvent (upval)
        if not a1_2 then
            a1.ContextMenuFrame.Content.NameTag.Text = ""
        else
            a1.ContextMenuFrame.Content.NameTag.Text = a1_2.Name
        end

        BindableEvent:Fire(a1_2)
    end)
    local v1 = #a2

    for i = 1, v1 do
        u26:CreatePlayerEntry(a2[i][1], a2[i][2])
    end

    u26:FadeTowardsEdges()
    u26:AddCarouselDivider()
end

function u42.RemovePlayerEntry(a1, a2) -- Line: 267; upvalues: u26 (ref)
    if not u26 then
        return
    end

    u26:RemovePlayerEntry(a2)
end

function u42.GetBottomScreenPaddingConstant(a1) -- Line: 273
    return 0.02
end

function u42.SetCloseMenuFunc(a1, a2) -- Line: 277
    a1.CloseMenuFunc = a2
end

function u42.SwitchToPlayerEntry(a1, a2, a3) -- Line: 281; upvalues: u26 (ref)
    if not u26 then
        return
    end

    u26:SwitchToPlayerEntry(a2, a3)
end

function u42.OffsetPlayerEntry(a1, a2) -- Line: 286; upvalues: u26 (ref)
    if not u26 then
        return
    end

    u26:OffsetPlayerEntry(a2)
end

function u42.GetSelectedPlayer(a1) -- Line: 291; upvalues: u26 (ref)
    if not u26 then
        return nil
    end

    return u26:GetSelectedPlayer()
end

function u42.new() -- Line: 296; upvalues: u42 (val), BindableEvent (val)
    local v1 = setmetatable(
        {},
        u42
    )
    v1.CloseMenuFunc = nil
    v1.ContextMenuFrame = nil
    v1.LastSetPlayerIcon = nil
    v1.PlayerChangedConnection = nil
    v1.SelectedPlayerChanged = BindableEvent.Event

    return v1
end

return (u42.new())