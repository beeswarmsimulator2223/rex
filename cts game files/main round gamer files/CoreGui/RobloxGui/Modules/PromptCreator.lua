-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PromptCreator
-- Decompile time: 38.09 ms

local v1 = {}
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local TextService = game:GetService("TextService")
local GuiService = game:GetService("GuiService")
local u31 = game:DefineFastFlag("PromptCreatorTransientDialog", false)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Modules = RobloxGui:WaitForChild("Modules")
local TenFootInterface = require(Modules:WaitForChild("TenFootInterface"))
local FFlagVRFlatPresentationCoreScripts = require(Modules.Flags.FFlagVRFlatPresentationCoreScripts)
local VRService = if not FFlagVRFlatPresentationCoreScripts then nil else game:GetService("VRService")
local VR = Modules:WaitForChild("VR")
local Dialog = require(VR:WaitForChild("Dialog"))
local u67 = nil
local u68 = nil
local u69 = nil

function getViewportSize() -- Line: 34
    while not game.Workspace.CurrentCamera do
        game.Workspace.Changed:Wait()
    end

    assert(game.Workspace.CurrentCamera, "")

    while true do
        if game.Workspace.CurrentCamera.ViewportSize == Vector2.new(0, 0) then
            game.Workspace.CurrentCamera.Changed:Wait()
            continue
        end

        if game.Workspace.CurrentCamera.ViewportSize ~= Vector2.new(1, 1) then
            break
        end

        game.Workspace.CurrentCamera.Changed:Wait()
    end

    return game.Workspace.CurrentCamera.ViewportSize
end

local u74 = TenFootInterface:IsEnabled()
local u75 = false
local v2 = false

if UserInputService.TouchEnabled == true then
    v2 = UserInputService.MouseEnabled == false
end

local u89 = v2

if u89 then
    u89 = getViewportSize().Y <= 370
end

local u93 = v2

if u93 then
    u93 = not u89
end

local u94 = false
local u95 = false
local u96 = false
local u97 = false
local u98 = false
local u99 = {
    WindowTitle = "Confirm",
    MainText = "Is this okay?",
    ConfirmationText = "Confirm",
    CancelText = "Cancel",
    CancelActive = true,
}
u99.StripeColor = Color3.new(0.01, 0.72, 0.34)
local u105 = nil
local u106 = nil
local u107 = {}
local u163 = UDim2.new(0, 438, 0, 300)
local u170 = UDim2.new(0.5, -219, 0, -300)
local u177 = UDim2.new(0.5, -219, 0.5, -150)
local u201 = 52
local u208 = 24

if u74 or u75 then
    u163 = UDim2.new(1, 0, 0, 690)
    u170 = UDim2.new(0, 0, 0, -690)
    u177 = UDim2.new(0, 0, 0.5, -345)
elseif u89 then
    u163 = UDim2.new(0.9, 0, 0.9, 0)
    u170 = UDim2.new(0.05, 0, -0.9, 0)
    u177 = UDim2.new(0.05, 0, 0.05, 0)
elseif u93 then
    u163 = UDim2.new(0, 400, 0, 305)
    u170 = UDim2.new(0.5, -200, 0, -305)
    u177 = UDim2.new(0.5, -200, 0.5, -152)
end

if u89 then
    u201 = 44
end

if u74 or u75 then
    u208 = 42
end

local function createFrame(a1, a2, a3, a4, a5) -- Line: 127
    local Frame = Instance.new("Frame")
    Frame.Name = a1
    Frame.Size = a2
    Frame.Position = a3 or UDim2.new(0, 0, 0, 0)
    Frame.BackgroundTransparency = a4
    Frame.BackgroundColor3 = a5 or Color3.new()
    Frame.BorderSizePixel = 0
    Frame.ZIndex = 8

    return Frame
end

local function createTextLabel(a1, a2, a3, a4, a5, a6) -- Line: 140
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = a1
    TextLabel.Size = a2 or UDim2.new(0, 0, 0, 0)
    TextLabel.Position = a3
    TextLabel.BackgroundTransparency = 1
    TextLabel.Font = a4
    TextLabel.TextSize = a5
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.Text = a6
    TextLabel.ZIndex = 8

    return TextLabel
end

local function createScrollingTextLabel(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 155
    -- upvalues: createTextLabel (val), TextService (val)
    local v1 = createTextLabel(a1, a2, a3, a4, a5, a6)
    v1.TextXAlignment = Enum.TextXAlignment.Left
    v1.TextYAlignment = Enum.TextYAlignment.Top
    v1.TextWrapped = true

    if not (a2.Y.Offset
        < (TextService:GetTextSize(a6, a5, a4, (Vector2.new(a2.X.Offset, 10000)))).Y) then
        return v1
    end

    local v2 = Vector2.new(a2.X.Offset - (a7 + 20), 10000)
    local TextSize_2 = TextService:GetTextSize(a6, a5, a4, v2)
    local Frame = Instance.new("Frame")
    Frame.Name = "ScrollingTextParent"
    Frame.BackgroundTransparency = 1
    Frame.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame.BorderSizePixel = 0
    Frame.Position = a3
    Frame.Size = a2 - UDim2.new(0, a7 * 2, 0, 0)
    local ScrollingFrame = Instance.new("ScrollingFrame")
    ScrollingFrame.Selectable = true
    ScrollingFrame.Name = "ScrollingFrame"
    ScrollingFrame.BackgroundTransparency = 1
    ScrollingFrame.BackgroundColor3 = Color3.new(1, 1, 1)
    ScrollingFrame.BorderSizePixel = 0
    ScrollingFrame.Position = UDim2.new(0, 0, 0, 0)
    ScrollingFrame.Size = a2
    ScrollingFrame.CanvasSize = UDim2.new(0, v2.X - a7 * 2, 0, TextSize_2.Y)
    ScrollingFrame.ScrollBarThickness = a7
    ScrollingFrame.SelectionImageObject = Instance.new("ImageLabel")
    ScrollingFrame.SelectionImageObject.Name = "EmptySelectionImage"
    ScrollingFrame.SelectionImageObject.BackgroundTransparency = 1
    ScrollingFrame.SelectionImageObject.Image = ""
    ScrollingFrame.Active = false

    ScrollingFrame.SelectionGained:connect(function() -- Line: 191; upvalues: Frame (val)
        Frame.BackgroundTransparency = 0.15
    end)

    ScrollingFrame.SelectionLost:connect(function() -- Line: 195; upvalues: Frame (val)
        Frame.BackgroundTransparency = 1
    end)

    v1.Position = UDim2.new(0, 10, 0, 0)
    v1.Size = UDim2.new(0, v2.X, 0, TextSize_2.Y)
    v1.Parent = ScrollingFrame
    ScrollingFrame.Parent = Frame

    return Frame
end

local function createImageLabel(a1, a2, a3, a4, a5) -- Line: 212
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = a1
    ImageLabel.Size = a2
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Position = a3
    ImageLabel.Image = a4

    if a5 then
        a5(ImageLabel)
    end

    return ImageLabel
end

local function createImageButtonWithText(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 227
    -- upvalues: createTextLabel (val), u208 (ref)
    local ImageButton = Instance.new("ImageButton")
    ImageButton.Name = a1
    ImageButton.Size = a2
    ImageButton.Position = a3
    ImageButton.Image = a4
    ImageButton.BackgroundTransparency = 1
    ImageButton.AutoButtonColor = false
    ImageButton.ZIndex = 8
    ImageButton.Modal = true
    ImageButton.Selectable = true
    ImageButton.SelectionImageObject = Instance.new("ImageLabel")
    ImageButton.SelectionImageObject.Name = "EmptySelectionImage"
    ImageButton.SelectionImageObject.BackgroundTransparency = 1
    ImageButton.SelectionImageObject.Image = ""
    local v1 = createTextLabel(a1 .. "Text", UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), a7, u208, a6)
    v1.ZIndex = 9
    v1.Parent = ImageButton

    ImageButton.MouseEnter:connect(function() -- Line: 247; upvalues: ImageButton (val), a5 (val)
        ImageButton.Image = a5
    end)

    ImageButton.MouseLeave:connect(function() -- Line: 250; upvalues: ImageButton (val), a4 (val)
        ImageButton.Image = a4
    end)

    ImageButton.MouseButton1Click:connect(function() -- Line: 253; upvalues: ImageButton (val), a4 (val)
        ImageButton.Image = a4
    end)

    ImageButton.SelectionGained:connect(function() -- Line: 256; upvalues: ImageButton (val), a5 (val)
        ImageButton.Image = a5
    end)

    ImageButton.SelectionLost:connect(function() -- Line: 259; upvalues: ImageButton (val), a4 (val)
        ImageButton.Image = a4
    end)

    return ImageButton
end

local function createPromptDialog()
    -- Line: 267
    -- upvalues: u68 (ref), createFrame (val), u163 (ref), u170 (ref), RobloxGui (val), u69 (ref)
    u68 = createFrame("PromptDialog", u163, u170, 1, nil)
    u68.Visible = false
    u68.Active = true
    u68.Parent = RobloxGui
    u69 = createFrame("ContainerFrame", UDim2.new(1, 0, 1, 0), nil, 0.36, Color3.new(0, 0, 0))
    u69.ZIndex = 8
    u69.Parent = u68
end

local function destroyPromptDialog() -- Line: 278; upvalues: u68 (ref), u69 (ref)
    if u68 then
        u68:Destroy()

        u68 = nil
        u69 = nil
    end
end

function AddDefaultsToPromptOptions(a1, a2) -- Line: 286
    for k, v in pairs(a2) do
        if a1[k] == nil then
            a1[k] = v
        end
    end
end

function CreatePromptVRorConsole(a1)
    -- Line: 295
    -- upvalues: u69 (ref), createTextLabel (val), createFrame (val), createScrollingTextLabel (val)
    -- upvalues: createImageButtonWithText (val)
    local v1, v2, v3
    local v4 = 90

    if a1.ImageConsoleVR then
        v2 = UDim2.new(0, 600, 0, 600)
        v3 = UDim2.new(0, 100, 0, 45)
        local ImageConsoleVR = a1.ImageConsoleVR
        local FetchImageFunctionConsoleVR = a1.FetchImageFunctionConsoleVR
        v1 = Instance.new("ImageLabel")
        v1.Name = "Image"
        v1.Size = v2
        v1.BackgroundTransparency = 1
        v1.Position = v3
        v1.Image = ImageConsoleVR

        if FetchImageFunctionConsoleVR then
            FetchImageFunctionConsoleVR(v1)
        end

        v1.ZIndex = 9
        v1.Parent = u69
        v4 = 800
    end

    v1 = createTextLabel("WindowTitle", UDim2.new(0, 800, 0, 60), UDim2.new(0, v4, 0, 60), Enum.Font.SourceSansBold, 48, a1.WindowTitle)
    v1.TextXAlignment = Enum.TextXAlignment.Left
    v1.TextYAlignment = Enum.TextYAlignment.Center
    v1.Parent = u69
    v1.ZIndex = 9
    v2 = createFrame("ColorStripe", UDim2.new(0, 832, 0, 4), UDim2.new(0, v4, 0, 120), 0, a1.StripeColor)
    v2.ZIndex = 9
    v2.Parent = u69
    v3 = createScrollingTextLabel("MainText", UDim2.new(0, 800, 0, 450), UDim2.new(0, v4, 0, 152), Enum.Font.SourceSansBold, 44, a1.MainText, 16)
    v3.Parent = u69
    local v5 = Rect.new(8, 8, 56, 56)
    local Slice = Enum.ScaleType.Slice
    local v6 = createImageButtonWithText("ConfirmButton", UDim2.new(0, 320, 0, 80), UDim2.new(0, v4, 1, -125), "rbxasset://textures/ui/VR/button.png", "rbxasset://textures/ui/VR/buttonSelected.png", a1.ConfirmationText, Enum.Font.SourceSans)
    v6.Parent = u69
    v6.ScaleType = Slice
    v6.SliceCenter = v5

    v6.MouseButton1Click:connect(function() -- Line: 332
        OnPromptEnded(true)
    end)

    if a1.CancelActive then
        local v7 = createImageButtonWithText("CancelButton", UDim2.new(0, 320, 0, 80), UDim2.new(0, v4 + 340, 1, -125), "rbxasset://textures/ui/VR/button.png", "rbxasset://textures/ui/VR/buttonSelected.png", a1.CancelText, Enum.Font.SourceSans)
        v7.Parent = u69
        v7.ScaleType = Slice
        v7.SliceCenter = v5

        v7.MouseButton1Click:connect(function() -- Line: 344
            OnPromptEnded(false)
        end)
    end
end

function CreatePromptPCorTablet(a1)
    -- Line: 350
    -- upvalues: createTextLabel (val), u201 (ref), u69 (ref), createFrame (val), u93 (val)
    -- upvalues: createScrollingTextLabel (val), createImageButtonWithText (val)
    local v1, v2
    local v3 = createTextLabel("WindowTitle", UDim2.new(1, 0, 0, u201), UDim2.new(0, 0, 0, 0), Enum.Font.SourceSansBold, 24, a1.WindowTitle)
    v3.Parent = u69
    v3.ZIndex = 9
    local v4 = createFrame("ColorStripe", UDim2.new(1, 0, 0, 2), nil, 0, a1.StripeColor)
    v4.Position = UDim2.new(0, 0, 0, u201)
    v4.ZIndex = 9
    v4.Parent = u69

    if a1.Image then
        v2 = UDim2.new(0, 150, 0, 150)
        local v5 = UDim2.new(0, 15, 0, u201 + 17)
        local Image = a1.Image
        local FetchImageFunction = a1.FetchImageFunction
        local v6 = Instance.new("ImageLabel")
        v6.Name = "Image"
        v6.Size = v2
        v6.BackgroundTransparency = 1
        v6.Position = v5
        v6.Image = Image

        if FetchImageFunction then
            FetchImageFunction(v6)
        end

        v6.ZIndex = 9
        v6.Parent = u69
        v1 = if not u93 then
            createScrollingTextLabel("MainText", UDim2.new(0, 233, 0, 150), UDim2.new(0, 185, 0, u201 + 17), Enum.Font.SourceSansBold, 22, a1.MainText, 8)
        else
            createScrollingTextLabel("MainText", UDim2.new(0, 195, 0, 150), UDim2.new(0, 185, 0, u201 + 17), Enum.Font.SourceSansBold, 22, a1.MainText, 8)
    else
        v1 = if not u93 then
            createScrollingTextLabel("MainText", UDim2.new(0, 398, 0, 150), UDim2.new(0, 20, 0, u201 + 17), Enum.Font.SourceSansBold, 22, a1.MainText, 8)
        else
            createScrollingTextLabel("MainText", UDim2.new(0, 360, 0, 150), UDim2.new(0, 20, 0, u201 + 17), Enum.Font.SourceSansBold, 22, a1.MainText, 8)
    end

    v1.Parent = u69
    v2 = Rect.new(8, 8, 56, 56)
    local Slice = Enum.ScaleType.Slice
    local v7 = if not u93 then
        if not a1.CancelActive then
            createImageButtonWithText("ConfirmButton", UDim2.new(0, 128, 0, 38), UDim2.new(0.5, -64, 1, -53), "rbxasset://textures/ui/VR/button.png", "rbxasset://textures/ui/VR/buttonSelected.png", a1.ConfirmationText, Enum.Font.SourceSans)
        else
            createImageButtonWithText("ConfirmButton", UDim2.new(0, 128, 0, 38), UDim2.new(0.5, -138, 1, -53), "rbxasset://textures/ui/VR/button.png", "rbxasset://textures/ui/VR/buttonSelected.png", a1.ConfirmationText, Enum.Font.SourceSansBold)
    else
        if not a1.CancelActive then
            createImageButtonWithText("ConfirmButton", UDim2.new(0, 128, 0, 44), UDim2.new(0.5, -64, 1, -59), "rbxasset://textures/ui/VR/button.png", "rbxasset://textures/ui/VR/buttonSelected.png", a1.ConfirmationText, Enum.Font.SourceSans)
        else
            createImageButtonWithText("ConfirmButton", UDim2.new(0, 128, 0, 44), UDim2.new(0.5, -138, 1, -59), "rbxasset://textures/ui/VR/button.png", "rbxasset://textures/ui/VR/buttonSelected.png", a1.ConfirmationText, Enum.Font.SourceSansBold)
    v7.Parent = u69
    v7.ScaleType = Slice
    v7.SliceCenter = v2

    v7.MouseButton1Click:connect(function() -- Line: 416
        OnPromptEnded(true)
    end)

    if a1.CancelActive then
        local v8 = if not u93 then
            createImageButtonWithText("CancelButton", UDim2.new(0, 128, 0, 38), UDim2.new(0.5, 10, 1, -53), "rbxasset://textures/ui/VR/button.png", "rbxasset://textures/ui/VR/buttonSelected.png", a1.CancelText, Enum.Font.SourceSans)
        else
            createImageButtonWithText("CancelButton", UDim2.new(0, 128, 0, 44), UDim2.new(0.5, 10, 1, -59), "rbxasset://textures/ui/VR/button.png", "rbxasset://textures/ui/VR/buttonSelected.png", a1.CancelText, Enum.Font.SourceSans)
        v8.Parent = u69
        v8.ScaleType = Slice
        v8.SliceCenter = v2

        v8.MouseButton1Click:connect(function() -- Line: 434
            OnPromptEnded(false)
        end)

        v8.NextSelectionLeft = v7
        v7.NextSelectionRight = v8
    end
end

function CreatePromptPhone(a1)
    -- Line: 443
    -- upvalues: createTextLabel (val), u201 (ref), u69 (ref), createFrame (val), createScrollingTextLabel (val)
    -- upvalues: createImageButtonWithText (val)
    local v1, v2
    local v3 = createTextLabel("WindowTitle", UDim2.new(1, 0, 0, u201), UDim2.new(0, 0, 0, 0), Enum.Font.SourceSansBold, 24, a1.WindowTitle)
    v3.Parent = u69
    v3.ZIndex = 9
    local v4 = createFrame("ColorStripe", UDim2.new(1, 0, 0, 2), nil, 0, a1.StripeColor)
    v4.Position = UDim2.new(0, 0, 0, u201)
    v4.ZIndex = 9
    v4.Parent = u69

    if not a1.Image then
        v1 = createScrollingTextLabel("MainText", UDim2.new(1, u69.AbsoluteSize.X - 40, 0, 120), UDim2.new(0, 20, 0, u201 + 17), Enum.Font.SourceSansBold, 20, a1.MainText, 8)
    else
        v2 = UDim2.new(0, 120, 0, 120)
        local v5 = UDim2.new(0, 15, 0, u201 + 17)
        local Image = a1.Image
        local FetchImageFunction = a1.FetchImageFunction
        local v6 = Instance.new("ImageLabel")
        v6.Name = "Image"
        v6.Size = v2
        v6.BackgroundTransparency = 1
        v6.Position = v5
        v6.Image = Image

        if FetchImageFunction then
            FetchImageFunction(v6)
        end

        v6.ZIndex = 9
        v6.Parent = u69
        v1 = createScrollingTextLabel("MainText", UDim2.new(0, u69.AbsoluteSize.X - 175, 0, 120), UDim2.new(0, 155, 0, u201 + 17), Enum.Font.SourceSansBold, 20, a1.MainText, 8)
    end

    v1.Parent = u69
    v2 = Rect.new(8, 8, 56, 56)
    local Slice = Enum.ScaleType.Slice
    local v7 = if not a1.CancelActive then
        createImageButtonWithText("ConfirmButton", UDim2.new(0, 128, 0, 44), UDim2.new(0.5, -64, 1, -59), "rbxasset://textures/ui/VR/button.png", "rbxasset://textures/ui/VR/buttonSelected.png", a1.ConfirmationText, Enum.Font.SourceSans)
    else
        createImageButtonWithText("ConfirmButton", UDim2.new(0, 128, 0, 44), UDim2.new(0.5, -138, 1, -59), "rbxasset://textures/ui/VR/button.png", "rbxasset://textures/ui/VR/buttonSelected.png", a1.ConfirmationText, Enum.Font.SourceSansBold)
    v7.Parent = u69
    v7.ScaleType = Slice
    v7.SliceCenter = v2

    v7.MouseButton1Click:connect(function() -- Line: 489
        OnPromptEnded(true)
    end)

    if a1.CancelActive then
        local v8 = createImageButtonWithText("CancelButton", UDim2.new(0, 128, 0, 44), UDim2.new(0.5, 10, 1, -59), "rbxasset://textures/ui/VR/button.png", "rbxasset://textures/ui/VR/buttonSelected.png", a1.CancelText, Enum.Font.SourceSans)
        v8.Parent = u69
        v8.ScaleType = Slice
        v8.SliceCenter = v2

        v8.MouseButton1Click:connect(function() -- Line: 500
            OnPromptEnded(false)
        end)
    end
end

function CreatePromptFromOptions(a1) -- Line: 506; upvalues: u69 (ref), u75 (ref), u74 (val), u89 (val)
    u69:ClearAllChildren()

    if not u75 and not u74 then
        if u89 then
            CreatePromptPhone(a1)
            return
        end

        CreatePromptPCorTablet(a1)

        return
    end

    CreatePromptVRorConsole(a1)
end

function SetSelectedObject() -- Line: 518; upvalues: u69 (ref), GuiService (val)
    local CancelButton = u69:FindFirstChild("CancelButton")

    if CancelButton then
        GuiService.SelectedCoreObject = CancelButton
        return
    end

    local ConfirmButton = u69:FindFirstChild("ConfirmButton")

    if ConfirmButton then
        GuiService.SelectedCoreObject = ConfirmButton
    end
end

function OnTweenInFinished() -- Line: 530; upvalues: u95 (ref), u74 (val)
    if u95 or u74 then
        SetSelectedObject()
    end
end

function ConnectActiveEvents()
    -- Line: 536
    -- upvalues: u75 (ref), u95 (ref), u107 (ref), UserInputService (val), GuiService (val), u94 (ref), u96 (ref)
    -- upvalues: u97 (ref), u98 (ref)
    local function OnInputChanged(a1) -- Line: 537; upvalues: u75 (upval), u95 (upval)
        local UserInputType = a1.UserInputType
        local UserInputType_2 = Enum.UserInputType

        if not u75
            and valueInTable(
                UserInputType,
                {
                    UserInputType_2.Gamepad1,
                    UserInputType_2.Gamepad2,
                    UserInputType_2.Gamepad3,
                    UserInputType_2.Gamepad4,
                }
            ) then
            if a1.KeyCode ~= Enum.KeyCode.Thumbstick1
                and a1.KeyCode ~= Enum.KeyCode.Thumbstick2 then
                u95 = true
                return
            end

            if not (0.1 < (math.abs(a1.Position.X)))
                and not (0.1 < (math.abs(a1.Position.Z)))
                and not (0.1 < (math.abs(a1.Position.Y))) then
                return
            end

            u95 = true

            return
        end

        u95 = false
    end

    table.insert(u107, (UserInputService.InputChanged:connect(OnInputChanged)))
    table.insert(u107, (UserInputService.InputBegan:connect(OnInputChanged)))

    table.insert(
        u107,
        (GuiService.Changed:connect(function(a1)
            -- Line: 556
            -- upvalues: u94 (upval), GuiService (upval), u96 (upval), u97 (upval), u98 (upval)
            if u94 then
                if a1 ~= "CoreGuiNavigationEnabled" then
                    if a1 ~= "GuiNavigationEnabled" then
                        if a1 == "AutoSelectGuiEnabled" and GuiService.AutoSelectGuiEnabled ~= false then
                            u98 = GuiService.AutoSelectGuiEnabled
                            GuiService.AutoSelectGuiEnabled = false
                        end
                    elseif GuiService.GuiNavigationEnabled ~= false then
                        u97 = GuiService.GuiNavigationEnabled
                        GuiService.GuiNavigationEnabled = false
                    end
                elseif GuiService.CoreGuiNavigationEnabled ~= true then
                    u96 = GuiService.CoreGuiNavigationEnabled
                    GuiService.CoreGuiNavigationEnabled = true
                end
            end
        end))
    )
end

function DisconnectActiveEvents() -- Line: 578; upvalues: u107 (ref)
    for i, v in ipairs(u107) do
        v:Disconnect()
    end

    u107 = {}
end

function ShowPrompt()
    -- Line: 585
    -- upvalues: u68 (ref), u74 (val), UserInputService (val), u75 (ref), u67 (ref), Dialog (val), u177 (ref)
    u68.Visible = true

    if u74 then
        UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide
    end

    if not u75 then
        u68:TweenPositionInternal(u177, Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.3, true, OnTweenInFinished)
        DisableControllerMovement()
        EnableControllerInput()

        return
    end

    if not u67 then
        u67 = Dialog.new()
    end

    u68.Position = u177
    u67:SetContent(u68)
    u67:Show(true)
    DisableControllerMovement()
end

function HidePrompt()
    -- Line: 605
    -- upvalues: u94 (ref), GuiService (val), u96 (ref), u97 (ref), u98 (ref), u74 (val), UserInputService (val)
    -- upvalues: u31 (val), u68 (ref), u69 (ref), u75 (ref), u170 (ref), u67 (ref)
    if not u75 then
        u68:TweenPositionInternal(
            u170,
            Enum.EasingDirection.InOut,
            Enum.EasingStyle.Quad,
            0.3,
            true,
            function()
                -- Line: 606
                -- upvalues: u94 (upval), GuiService (upval), u96 (upval), u97 (upval), u98 (upval), u74 (upval)
                -- upvalues: UserInputService (upval), u31 (upval), u68 (upval), u69 (upval)
                u94 = false
                GuiService.CoreGuiNavigationEnabled = u96
                GuiService.GuiNavigationEnabled = u97
                GuiService.AutoSelectGuiEnabled = u98
                GuiService.SelectedCoreObject = nil

                if u74 then
                    UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.None
                end

                if not u31 then
                    u68.Visible = false
                    return
                end

                DisconnectActiveEvents()

                if not u68 then
                    return
                end

                u68:Destroy()

                u68 = nil
                u69 = nil
            end
        )
        return
    end

    u68.Position = u170

    if u67 then
        u67:Close()
    end

    u94 = false
    GuiService.CoreGuiNavigationEnabled = u96
    GuiService.GuiNavigationEnabled = u97
    GuiService.AutoSelectGuiEnabled = u98
    GuiService.SelectedCoreObject = nil

    if u74 then
        UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.None
    end

    if not u31 then
        u68.Visible = false
        return
    end

    DisconnectActiveEvents()

    if not u68 then
        return
    end

    u68:Destroy()

    u68 = nil
    u69 = nil
end

function DoCreatePrompt(a1) -- Line: 633; upvalues: u105 (ref), u99 (val), u106 (ref)
    u105 = a1.PromptCompletedCallback
    AddDefaultsToPromptOptions(a1, u99)

    u106 = a1
    CreatePromptFromOptions(a1)
    ShowPrompt()
end

function OnPromptEnded(a1) -- Line: 641; upvalues: u105 (ref), u106 (ref)
    if u105 then
        if not u106.CancelActive then
            spawn(function() -- Line: 646; upvalues: u105 (upval)
                u105(true)
            end)
        else
            spawn(function() -- Line: 644; upvalues: u105 (upval), a1 (val)
                u105(a1)
            end)
        end
    end

    HidePrompt()
    EnableControllerMovement()
    DisableControllerInput()
end

function NoOpFunc() -- Line: 656
end

function EnableControllerMovement() -- Line: 658; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("doNothingThumbstick2PromptCreator")
    ContextActionService:UnbindCoreAction("doNothingAButtonPromptCreator")
end

function DisableControllerMovement() -- Line: 663; upvalues: ContextActionService (val)
    ContextActionService:BindCoreAction("doNothingThumbstick2PromptCreator", NoOpFunc, false, Enum.KeyCode.Thumbstick2)
    ContextActionService:BindCoreAction("doNothingAButtonPromptCreator", NoOpFunc, false, Enum.KeyCode.ButtonA)
end

function EnableControllerInput() -- Line: 668; upvalues: ContextActionService (val), u106 (ref), GuiService (val)
    local ButtonB = Enum.KeyCode.ButtonB
    ContextActionService:BindCoreAction(
        "CoreScriptPromptCreatorCancel",
        function(a1, a2, a3) -- Line: 671; upvalues: u106 (upval)
            if a2 ~= Enum.UserInputState.Begin then
                return
            end

            if u106.CancelActive then
                OnPromptEnded(false)
            end
        end,
        false,
        ButtonB
    )

    local ButtonSelect = Enum.KeyCode.ButtonSelect
    ContextActionService:BindCoreAction(
        "CoreScriptPromptCreatorSelect",
        function(a1, a2, a3) -- Line: 684; upvalues: GuiService (upval)
            if a2 ~= Enum.UserInputState.Begin then
                return
            end

            if GuiService.SelectedCoreObject == nil then
                SetSelectedObject()
            end
        end,
        false,
        ButtonSelect
    )
end

function DisableControllerInput() -- Line: 696; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("CoreScriptPromptCreatorCancel")
    ContextActionService:UnbindCoreAction("CoreScriptPromptCreatorSelect")
end

function valueInTable(a1, a2) -- Line: 701
    for k, v in pairs(a2) do
        if v == a1 then
            return true
        end
    end

    return false
end

function SetupGamepadSelection() -- Line: 710; upvalues: u96 (ref), GuiService (val), u97 (ref), u98 (ref)
    u96 = GuiService.CoreGuiNavigationEnabled
    u97 = GuiService.GuiNavigationEnabled
    u98 = GuiService.AutoSelectGuiEnabled
    GuiService.SelectedCoreObject = nil
    GuiService.CoreGuiNavigationEnabled = true
    GuiService.GuiNavigationEnabled = false
    GuiService.AutoSelectGuiEnabled = false
end

if not u31 then
    createPromptDialog()

    local function OnInputChanged(a1) -- Line: 725; upvalues: u75 (ref), u95 (ref)
        local UserInputType = a1.UserInputType
        local UserInputType_2 = Enum.UserInputType

        if not u75
            and valueInTable(
                UserInputType,
                {
                    UserInputType_2.Gamepad1,
                    UserInputType_2.Gamepad2,
                    UserInputType_2.Gamepad3,
                    UserInputType_2.Gamepad4,
                }
            ) then
            if a1.KeyCode ~= Enum.KeyCode.Thumbstick1
                and a1.KeyCode ~= Enum.KeyCode.Thumbstick2 then
                u95 = true
                return
            end

            if not (0.1 < (math.abs(a1.Position.X)))
                and not (0.1 < (math.abs(a1.Position.Z)))
                and not (0.1 < (math.abs(a1.Position.Y))) then
                return
            end

            u95 = true

            return
        end

        u95 = false
    end

    UserInputService.InputChanged:connect(OnInputChanged)
    UserInputService.InputBegan:connect(OnInputChanged)

    local function OnVREnabled(a1)
        -- Line: 743
        -- upvalues: u67 (ref), Dialog (val), u68 (ref), u75 (ref), FFlagVRFlatPresentationCoreScripts (val)
        -- upvalues: RobloxGui (val)
        if a1 then
            if not u67 then
                u67 = Dialog.new()
            end

            u67:SetContent(u68)

            u75 = true

            return
        end

        u75 = false

        if u67 then
            u67:SetContent(nil)

            if FFlagVRFlatPresentationCoreScripts then
                u67:Close()
            end
        end

        u68.Parent = RobloxGui
    end

    if not VRService then
        spawn(function()
            -- Line: 770
            -- upvalues: UserInputService (val), u67 (ref), Dialog (val), u68 (ref), u75 (ref)
            -- upvalues: FFlagVRFlatPresentationCoreScripts (val), RobloxGui (val)
            if UserInputService.VREnabled then
                if not u67 then
                    u67 = Dialog.new()
                end

                u67:SetContent(u68)

                u75 = true

                return
            end

            u75 = false

            if u67 then
                u67:SetContent(nil)

                if FFlagVRFlatPresentationCoreScripts then
                    u67:Close()
                end
            end

            u68.Parent = RobloxGui
        end)

        UserInputService.Changed:connect(function(a1)
            -- Line: 773
            -- upvalues: UserInputService (val), u67 (ref), Dialog (val), u68 (ref), u75 (ref)
            -- upvalues: FFlagVRFlatPresentationCoreScripts (val), RobloxGui (val)
            if a1 == "VREnabled" then
                if UserInputService.VREnabled then
                    if not u67 then
                        u67 = Dialog.new()
                    end

                    u67:SetContent(u68)

                    u75 = true

                    return
                end

                u75 = false

                if u67 then
                    u67:SetContent(nil)

                    if FFlagVRFlatPresentationCoreScripts then
                        u67:Close()
                    end
                end

                u68.Parent = RobloxGui
            end
        end)
    else
        spawn(function()
            -- Line: 763
            -- upvalues: VRService (val), u67 (ref), Dialog (val), u68 (ref), u75 (ref)
            -- upvalues: FFlagVRFlatPresentationCoreScripts (val), RobloxGui (val)
            if VRService.VREnabled then
                if not u67 then
                    u67 = Dialog.new()
                end

                u67:SetContent(u68)

                u75 = true

                return
            end

            u75 = false

            if u67 then
                u67:SetContent(nil)

                if FFlagVRFlatPresentationCoreScripts then
                    u67:Close()
                end
            end

            u68.Parent = RobloxGui
        end)

        ;(VRService:GetPropertyChangedSignal("VREnabled")):Connect(function()
            -- Line: 766
            -- upvalues: VRService (val), u67 (ref), Dialog (val), u68 (ref), u75 (ref)
            -- upvalues: FFlagVRFlatPresentationCoreScripts (val), RobloxGui (val)
            if VRService.VREnabled then
                if not u67 then
                    u67 = Dialog.new()
                end

                u67:SetContent(u68)

                u75 = true

                return
            end

            u75 = false

            if u67 then
                u67:SetContent(nil)

                if FFlagVRFlatPresentationCoreScripts then
                    u67:Close()
                end
            end

            u68.Parent = RobloxGui
        end)
    end

    GuiService.Changed:connect(function(a1)
        -- Line: 780
        -- upvalues: u94 (ref), GuiService (val), u96 (ref), u97 (ref), u98 (ref)
        if u94 then
            if a1 ~= "CoreGuiNavigationEnabled" then
                if a1 ~= "GuiNavigationEnabled" then
                    if a1 == "AutoSelectGuiEnabled" and GuiService.AutoSelectGuiEnabled ~= false then
                        u98 = GuiService.AutoSelectGuiEnabled
                        GuiService.AutoSelectGuiEnabled = false
                    end
                elseif GuiService.GuiNavigationEnabled ~= false then
                    u97 = GuiService.GuiNavigationEnabled
                    GuiService.GuiNavigationEnabled = false
                end
            elseif GuiService.CoreGuiNavigationEnabled ~= true then
                u96 = GuiService.CoreGuiNavigationEnabled
                GuiService.CoreGuiNavigationEnabled = true
            end
        end
    end)
end

function v1.CreatePrompt(a1, a2) -- Line: 803; upvalues: u94 (ref), u31 (val), createPromptDialog (val)
    if u94 then
        return false
    end

    u94 = true

    if u31 then
        createPromptDialog()
        ConnectActiveEvents()
    end

    SetupGamepadSelection()
    DoCreatePrompt(a2)

    return true
end

function v1.IsCurrentlyPrompting(a1) -- Line: 819; upvalues: u94 (ref)
    return u94
end

return v1