-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarContextMenu.ContextMenuUtil
-- Decompile time: 10.31 ms

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local CorePackages = game:GetService("CorePackages")
local isTenFootInterface = require(CorePackages.Workspace.Packages.AppCommonLib).isTenFootInterface
local AvatarContextMenu = CoreGui:WaitForChild("RobloxGui"):WaitForChild("Modules"):WaitForChild("AvatarContextMenu")

require(AvatarContextMenu.ThemeHandler)

local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players.PlayerAdded:Wait()

    LocalPlayer = Players.LocalPlayer
end

local u69 = {}
u69.__index = u69

function u69.GetHeadshotForPlayer(a1, a2) -- Line: 49
    return "rbxthumb://type=AvatarHeadShot&id=" .. a2.UserId .. "&w=150&h=150"
end

function u69.HasOrGettingHeadShot(a1, a2) -- Line: 53
    return a1.HeadShotUrlCache[a2] ~= nil
end

function u69.FindPlayerFromPart(a1, a2) -- Line: 57; upvalues: Players (val)
    if a2 and a2.Parent then
        local Parent = a2

        while Parent do
            if Parent:IsA("Model") then
                break
            end

            Parent = Parent.Parent
        end

        if Parent then
            return Players:GetPlayerFromCharacter(Parent)
        end
    end

    return nil
end

function u69.GetPlayerPosition(a1, a2) -- Line: 70
    if a2.Character then
        local HumanoidRootPart = a2.Character:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart then
            return HumanoidRootPart.Position
        end
    end

    return nil
end

local u74 = true

function u69.DisablePlayerMovement(a1) -- Line: 82; upvalues: u74 (ref), ContextActionService (val)
    if not u74 then
        return
    end

    u74 = false
    local Value = Enum.ContextActionPriority.Low.Value
    local CharacterForward = Enum.PlayerActions.CharacterForward
    local CharacterBackward = Enum.PlayerActions.CharacterBackward
    local CharacterLeft = Enum.PlayerActions.CharacterLeft
    local CharacterRight = Enum.PlayerActions.CharacterRight
    local CharacterJump = Enum.PlayerActions.CharacterJump
    local Gamepad1 = Enum.UserInputType.Gamepad1
    local Gamepad2 = Enum.UserInputType.Gamepad2
    local Gamepad3 = Enum.UserInputType.Gamepad3
    local Gamepad4 = Enum.UserInputType.Gamepad4

    ContextActionService:BindCoreActionAtPriority(
        "AvatarContextMenuStopInput",
        function(a1, a2) -- Line: 86
            if a2 == Enum.UserInputState.End then
                return Enum.ContextActionResult.Pass
            end

            return Enum.ContextActionResult.Sink
        end,
        false,
        Value,
        CharacterForward,
        CharacterBackward,
        CharacterLeft,
        CharacterRight,
        CharacterJump,
        Gamepad1,
        Gamepad2,
        Gamepad3,
        Gamepad4
    )
end

function u69.EnablePlayerMovement(a1) -- Line: 103; upvalues: u74 (ref), ContextActionService (val)
    if u74 then
        return
    end

    u74 = true
    ContextActionService:UnbindCoreAction("AvatarContextMenuStopInput")
end

function u69.GetFriendStatus(a1, a2) -- Line: 110; upvalues: LocalPlayer (ref)
    local success, err = pcall(function() -- Line: 111; upvalues: LocalPlayer (upval), a2 (val)
        return LocalPlayer:GetFriendStatus(a2)
    end)

    if success then
        return err
    end

    return Enum.FriendStatus.NotFriend
end

local u79 = {}

coroutine.wrap(function() -- Line: 123; upvalues: RobloxReplicatedStorage (val), u79 (val)
    (RobloxReplicatedStorage:WaitForChild("CanChatWith", (1 / 0))).OnClientEvent:Connect(function(...)
        -- Line: 126
        -- upvalues: u79 (upval)
        local v1 = {...}

        if #v1 == 1 then
            for k, v in pairs(v1[1]) do
                u79[k] = v
            end

            return
        end

        if #v1 == 2 then
            local v2 = v1[1]
            local v3 = v1[2]
            u79[v2] = v3
        end
    end)
end)()

function u69.GetCanChatWith(a1, a2) -- Line: 142; upvalues: BlockingUtility (val), u79 (val)
    if BlockingUtility:IsPlayerBlockedByUserId(a2.UserId) then
        return false
    end

    if u79[a2.UserId] ~= nil then
        return u79[a2.UserId]
    end

    return true
end

local ImageLabel = Instance.new("ImageLabel")
ImageLabel.Image = ""
ImageLabel.BackgroundTransparency = 1

local function MakeDefaultButton(a1, a2, a3, a4)
    -- Line: 158
    -- upvalues: ImageLabel (val), UserInputService (val), GuiService (val)
    local ImageButton = Instance.new("ImageButton")
    ImageButton.Name = a1
    ImageButton.Image = a4.ButtonImage
    ImageButton.ScaleType = a4.ButtonImageScaleType
    ImageButton.SliceCenter = a4.ButtonImageSliceCenter
    ImageButton.BackgroundColor3 = a4.ButtonColor
    ImageButton.BackgroundTransparency = a4.ButtonTransparency
    ImageButton.AutoButtonColor = false
    ImageButton.Size = a2
    ImageButton.ZIndex = 2
    ImageButton.SelectionImageObject = ImageLabel
    ImageButton.BorderSizePixel = 0
    local Frame = Instance.new("Frame")
    Frame.Name = "Underline"
    Frame.BackgroundColor3 = a4.ButtonUnderlineColor
    Frame.AnchorPoint = Vector2.new(0.5, 1)
    Frame.BorderSizePixel = 0
    Frame.Position = UDim2.new(0.5, 0, 1, 0)
    Frame.Size = UDim2.new(0.95, 0, 0, 1)
    Frame.Parent = ImageButton

    if a3 then
        ImageButton.MouseButton1Click:Connect(function() -- Line: 183; upvalues: a3 (val), UserInputService (upval)
            a3(UserInputService:GetLastInputType())
        end)
    end

    local function isPointerInput(a1) -- Line: 188
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
            v1 = a1.UserInputType == Enum.UserInputType.Touch
        end

        return v1
    end

    local function selectButton() -- Line: 192; upvalues: ImageButton (val), a4 (val)
        ImageButton.BackgroundColor3 = a4.ButtonHoverColor
        ImageButton.BackgroundTransparency = a4.ButtonHoverTransparency
    end

    local function deselectButton() -- Line: 197; upvalues: ImageButton (val), a4 (val)
        ImageButton.BackgroundColor3 = a4.ButtonColor
        ImageButton.BackgroundTransparency = a4.ButtonTransparency
    end

    ImageButton.InputBegan:Connect(function(a1) -- Line: 202; upvalues: ImageButton (val), a4 (val)
        if ImageButton.Selectable then
            local v1 = true

            if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
                v1 = a1.UserInputType == Enum.UserInputType.Touch
            end

            if v1 then
                ImageButton.BackgroundColor3 = a4.ButtonHoverColor
                ImageButton.BackgroundTransparency = a4.ButtonHoverTransparency

                ;(a1:GetPropertyChangedSignal("UserInputState")):connect(function()
                    -- Line: 205
                    -- upvalues: a1 (val), ImageButton (upval), a4 (upval)
                    if a1.UserInputState == Enum.UserInputState.End then
                        ImageButton.BackgroundColor3 = a4.ButtonColor
                        ImageButton.BackgroundTransparency = a4.ButtonTransparency
                    end
                end)
            end
        end
    end)

    ImageButton.InputEnded:Connect(function(a1)
        -- Line: 212
        -- upvalues: ImageButton (val), GuiService (upval), a4 (val)
        if ImageButton.Selectable and GuiService.SelectedCoreObject ~= ImageButton then
            local v1 = true

            if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
                v1 = a1.UserInputType == Enum.UserInputType.Touch
            end

            if v1 then
                ImageButton.BackgroundColor3 = a4.ButtonColor
                ImageButton.BackgroundTransparency = a4.ButtonTransparency
            end
        end
    end)

    ImageButton.SelectionGained:Connect(function() -- Line: 218; upvalues: ImageButton (val), a4 (val)
        ImageButton.BackgroundColor3 = a4.ButtonHoverColor
        ImageButton.BackgroundTransparency = a4.ButtonHoverTransparency
    end)

    ImageButton.SelectionLost:Connect(function() -- Line: 221; upvalues: ImageButton (val), a4 (val)
        ImageButton.BackgroundColor3 = a4.ButtonColor
        ImageButton.BackgroundTransparency = a4.ButtonTransparency
    end)

    GuiService.Changed:Connect(function(a1) -- Line: 225; upvalues: GuiService (upval), ImageButton (val), a4 (val)
        if a1 ~= "SelectedCoreObject" then
            return
        end

        if GuiService.SelectedCoreObject ~= nil and GuiService.SelectedCoreObject == ImageButton then
            if ImageButton.Selectable then
                ImageButton.BackgroundColor3 = a4.ButtonHoverColor
                ImageButton.BackgroundTransparency = a4.ButtonHoverTransparency
            end

            return
        end

        ImageButton.BackgroundColor3 = a4.ButtonColor
        ImageButton.BackgroundTransparency = a4.ButtonTransparency
    end)

    return ImageButton
end

local function getViewportSize() -- Line: 241
    while not workspace.CurrentCamera do
        workspace.Changed:Wait()
    end

    assert(workspace.CurrentCamera, "")

    while true do
        if workspace.CurrentCamera.ViewportSize == Vector2.new(0, 0) then
            workspace.CurrentCamera.Changed:Wait()
            continue
        end

        if workspace.CurrentCamera.ViewportSize ~= Vector2.new(1, 1) then
            break
        end

        workspace.CurrentCamera.Changed:Wait()
    end

    return workspace.CurrentCamera.ViewportSize
end

local function isSmallTouchScreen() -- Line: 257; upvalues: getViewportSize (val), UserInputService (val)
    local v1 = getViewportSize()
    local TouchEnabled = UserInputService.TouchEnabled

    if TouchEnabled then
        TouchEnabled = true

        if not (v1.Y < 500) then
            TouchEnabled = v1.X < 700
        end
    end

    return TouchEnabled
end

function u69.MakeStyledButton(a1, a2, a3, a4, a5, a6)
    -- Line: 262
    -- upvalues: MakeDefaultButton (val), getViewportSize (val), UserInputService (val), isTenFootInterface (val)
    local v1 = MakeDefaultButton(a2, a4, a5, a6)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = a2 .. "TextLabel"
    TextLabel.BackgroundTransparency = 1
    TextLabel.BorderSizePixel = 0
    TextLabel.Size = UDim2.new(1, 0, 1, -8)
    TextLabel.Position = UDim2.new(0, 0, 0, 0)
    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center
    TextLabel.Font = a6.Font
    TextLabel.TextSize = 24 * a6.TextScale
    local v2 = getViewportSize()
    local TouchEnabled = UserInputService.TouchEnabled

    if TouchEnabled then
        TouchEnabled = true

        if not (v2.Y < 500) then
            TouchEnabled = v2.X < 700
        end
    end

    if TouchEnabled then
        TextLabel.TextSize = 18 * a6.TextScale
    elseif isTenFootInterface() then
        TextLabel.TextSize = 36 * a6.TextScale
    end

    TextLabel.Text = a3
    TextLabel.TextScaled = true
    TextLabel.TextWrapped = true
    TextLabel.ZIndex = 2
    TextLabel.Parent = v1
    local v3 = Instance.new("UITextSizeConstraint", TextLabel)
    v3.MaxTextSize = TextLabel.TextSize

    return v1, TextLabel
end

function u69.new() -- Line: 292; upvalues: u69 (val)
    return (setmetatable(
        {},
        u69
    ))
end

return (u69.new())