-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Utility
-- Decompile time: 152.95 ms

local Theme = require(script.Parent.Theme)
local u12 = Theme.color("SELECTED_COLOR", Color3.fromRGB(0, 162, 255))
local u20 = Theme.color("NON_SELECTED_COLOR", Color3.fromRGB(78, 84, 96))
local u28 = Theme.color("ARROW_COLOR", Color3.fromRGB(204, 204, 204))
local u36 = Theme.color("ARROW_COLOR_HOVER", Color3.fromRGB(255, 255, 255))
local u44 = Theme.color("ARROW_COLOR_INACTIVE", Color3.fromRGB(150, 150, 150))
local u48 = UDim.new(0, 14)
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:FindFirstChild("RobloxGui")
local ContextActionService = game:GetService("ContextActionService")
local VRService = game:GetService("VRService")
local Workspace = game:GetService("Workspace")
local CorePackages_2 = game:GetService("CorePackages")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local u109 = game:DefineFastFlag("RepositionDropDownScrim", false)
local FFlagEnablePioneerIGMAccountSection = require(RobloxGui.Modules.Settings.Flags.FFlagEnablePioneerIGMAccountSection)
local FFlagAddFromUserToIndexChanged = require(RobloxGui.Modules.Settings.Flags.FFlagAddFromUserToIndexChanged)
local FFlagUIScaleEngineOptions = require(CorePackages_2.Workspace.Packages.SharedFlags).FFlagUIScaleEngineOptions
local FFlagUIScaleSliderImprovements = require(RobloxGui.Modules.Settings.Flags.FFlagUIScaleSliderImprovements)
local Chrome = RobloxGui.Modules.Chrome
local Service = if not require(CorePackages_2.Workspace.Packages.Chrome).Enabled() then
    nil
else
    require(Chrome.Service)
local Signals = require(CorePackages_2.Packages.Signals)
local Responsive = require(CorePackages_2.Workspace.Packages.Responsive)
local FFlagHideShortcutsWhileIemDropdownActive = require(Chrome.Flags).FFlagHideShortcutsWhileIemDropdownActive
local EngineFeature = game:GetEngineFeature("EnablePreferredTextSizeAccessGuiService")
local isInExperienceUIVREnabled = require(CorePackages_2.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local u178 = game:DefineFastFlag("IncreaseLegacyPeopleRowButtonSize", false)
local shouldSelectorArrowStep = require(RobloxGui.Modules.Settings.shouldSelectorArrowStep)
local RobloxTranslator = require(CorePackages_2.Workspace.Packages.RobloxTranslator)
local CorePackages = game:GetService("CorePackages")
local AppCommonLib = require(CorePackages.Workspace.Packages.AppCommonLib)
local Signal = AppCommonLib.Signal
local Create = AppCommonLib.Create
local BuilderIcons = require(CorePackages.Packages.BuilderIcons)
local Migration = BuilderIcons.Migration
local FFlagResponsiveUnitsDeprecateTenFoot = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagResponsiveUnitsDeprecateTenFoot
local u223 = require(RobloxGui.Modules:WaitForChild("TenFootInterface")):IsEnabled()

if u223 then
    u223 = not FFlagResponsiveUnitsDeprecateTenFoot
end

local u228 = Signals.createComputed(function(a1) -- Line: 91; upvalues: Responsive (val)
    return Responsive.GetInputModeStore(a1).getLastInputType(a1)
        == Responsive.Input.Touch
end)
local u231 = Signals.createComputed(function(a1) -- Line: 96; upvalues: Responsive (val)
    return Responsive.GetInputModeStore(a1).getLastInputType(a1)
        == Responsive.Input.Pointer
end)
local u232 = {}

setmetatable(
    u232,
    {__mode = "k"}
)

local u242 = Create("ImageLabel")({Image = "", BackgroundTransparency = 1})

function clamp(a1, a2, a3) -- Line: 113
    return (math.max(a1, (math.min(a2, a3))))
end

local function Linear(a1, a2, a3, a4) -- Line: 118
    if a4 <= a1 then
        return a2 + a3
    end

    return a3 * a1 / a4 + a2
end

local function EaseOutQuad(a1, a2, a3, a4) -- Line: 126
    if a4 <= a1 then
        return a2 + a3
    end

    local v1 = a1 / a4

    return a2 - a3 * v1 * (v1 - 2)
end

local function EaseInOutQuad(a1, a2, a3, a4) -- Line: 135
    if a4 <= a1 then
        return a2 + a3
    end

    local v1 = a1 / a4

    if v1 < 0.5 then
        return 2 * a3 * v1 * v1 + a2
    end

    return a2 + a3 * (2 * (2 - v1) * v1 - 1)
end

function PropertyTweener(a1, a2, a3, a4, a5, a6, a7) -- Line: 147; upvalues: RunService (val)
    local u7 = {}
    u7.StartTime = tick()
    u7.EndTime = u7.StartTime + a5
    u7.Cancelled = false
    local u13 = false
    local u14 = 0

    local function finalize()
        -- Line: 156
        -- upvalues: a1 (val), a2 (val), a6 (val), a3 (val), a4 (val), u13 (ref), u14 (ref), a7 (val)
        if a1 then
            a1[a2] = (a6(1, a3, a4 - a3, 1))
        end

        u13 = true
        u14 = 1

        if a7 then
            a7()
        end
    end

    a1[a2] = (a6(0, a3, a4 - a3, a5))

    coroutine.wrap(function()
        -- Line: 169
        -- upvalues: u7 (val), a1 (val), a2 (val), a6 (val), a3 (val), a4 (val), a5 (val), u14 (ref), RunService (upval)
        -- upvalues: u13 (ref), a7 (val)
        local v1 = tick()

        while v1 < u7.EndTime do
            if not a1 then
                break
            end

            if u7.Cancelled then
                return
            end

            a1[a2] = (a6(v1 - u7.StartTime, a3, a4 - a3, a5))
            u14 = clamp(0, 1, (v1 - u7.StartTime) / a5)

            RunService.RenderStepped:Wait()

            v1 = tick()
        end

        if u7.Cancelled == false and a1 then
            if a1 then
                a1[a2] = (a6(1, a3, a4 - a3, 1))
            end

            u13 = true
            u14 = 1

            if a7 then
                a7()
            end
        end
    end)()

    function u7.GetFinal(a1) -- Line: 185; upvalues: a4 (val)
        return a4
    end

    function u7.GetPercentComplete(a1) -- Line: 189; upvalues: u14 (ref)
        return u14
    end

    function u7.IsFinished(a1) -- Line: 193; upvalues: u13 (ref)
        return u13
    end

    function u7.Finish(a1_2)
        -- Line: 197
        -- upvalues: u13 (ref), a1 (val), a2 (val), a6 (val), a3 (val), a4 (val), u14 (ref), a7 (val)
        if not u13 then
            a1_2:Cancel()

            if a1 then
                a1[a2] = (a6(1, a3, a4 - a3, 1))
            end

            u13 = true
            u14 = 1

            if a7 then
                a7()
            end
        end
    end

    function u7.Cancel(a1) -- Line: 204; upvalues: u7 (val)
        u7.Cancelled = true
    end

    return u7
end

local function isTouchInput() -- Line: 211; upvalues: UserInputService (val)
    return UserInputService.PreferredInput == Enum.PreferredInput.Touch
end

local function CreateSignal() -- Line: 217
    local v1 = {}
    local BindableEvent = Instance.new("BindableEvent")
    local u4 = nil
    local u5 = nil

    function v1.fire(a1, ...) -- Line: 225; upvalues: u4 (ref), u5 (ref), BindableEvent (val)
        u4 = {...}
        u5 = select("#", ...)

        BindableEvent:Fire()
    end

    function v1.connect(a1, a2) -- Line: 231; upvalues: BindableEvent (val), u4 (ref), u5 (ref)
        if not a2 then
            error("connect(nil)", 2)
        end

        return BindableEvent.Event:Connect(function() -- Line: 235; upvalues: a2 (val), u4 (upval), u5 (upval)
            local v1 = u5
            a2(unpack(u4, 1, v1))
        end)
    end

    function v1.wait(a1) -- Line: 240; upvalues: BindableEvent (val), u4 (ref), u5 (ref)
        BindableEvent.Event:wait()

        if not u4 then
            error("Missing arg data, likely due to :TweenSize/Position corrupting threadrefs.")
        end

        return unpack(u4, 1, u5)
    end

    return v1
end

local function getViewportSize() -- Line: 251; upvalues: GuiService (val)
    if _G.__TESTEZ_RUNNING_TEST__ then
        return Vector2.new(1024, 1024)
    end

    return GuiService:GetHardwareSafeViewport()
end

local function isSmallTouchScreen() -- Line: 260; upvalues: GuiService (val), UserInputService (val)
    local HardwareSafeViewport = if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)
    local TouchEnabled = UserInputService.TouchEnabled

    if TouchEnabled then
        TouchEnabled = true

        if not (HardwareSafeViewport.Y < 500) then
            TouchEnabled = HardwareSafeViewport.X < 700
        end
    end

    return TouchEnabled
end

local function isPortrait() -- Line: 265; upvalues: GuiService (val)
    local HardwareSafeViewport = if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)
    return HardwareSafeViewport.X < HardwareSafeViewport.Y
end

local function isTenFootInterface() -- Line: 270; upvalues: u223 (val)
    return u223
end

local function usesSelectedObject() -- Line: 274; upvalues: VRService (val), UserInputService (val)
    if VRService.VREnabled then
        return false
    end

    if UserInputService.PreferredInput == Enum.PreferredInput.Touch
        and not UserInputService.GamepadEnabled then
        return false
    end

    return true
end

local function addHoverState(a1, a2, a3, a4) -- Line: 287
    local function onNormalButtonStateCallback() -- Line: 288; upvalues: a1 (val), a3 (val), a2 (val)
        if a1.Active then
            a3(a2)
        end
    end

    local function onHoverButtonStateCallback() -- Line: 293; upvalues: a1 (val), a4 (val), a2 (val)
        if a1.Active then
            a4(a2)
        end
    end

    a1.MouseEnter:Connect(onHoverButtonStateCallback)
    a1.SelectionGained:Connect(onHoverButtonStateCallback)
    a1.MouseLeave:Connect(onNormalButtonStateCallback)
    a1.SelectionLost:Connect(onNormalButtonStateCallback)
    a3(a2)
end

local function addOnResizedCallback(a1, a2) -- Line: 307; upvalues: u232 (val), GuiService (val)
    u232[a1] = a2
    local HardwareSafeViewport = if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)
    local HardwareSafeViewport_2 = if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)

    a2(HardwareSafeViewport, HardwareSafeViewport_2.X < HardwareSafeViewport_2.Y)
end

local u266 = {
    [Enum.UserInputType.Gamepad1] = true,
    [Enum.UserInputType.Gamepad2] = true,
    [Enum.UserInputType.Gamepad3] = true,
    [Enum.UserInputType.Gamepad4] = true,
    [Enum.UserInputType.Gamepad5] = true,
    [Enum.UserInputType.Gamepad6] = true,
    [Enum.UserInputType.Gamepad7] = true,
    [Enum.UserInputType.Gamepad8] = true,
}

local function MakeDefaultButton(a1, a2, a3, a4, a5, a6)
    -- Line: 323
    -- upvalues: Create (val), Theme (val), u266 (val), UserInputService (val), GuiService (val), VRService (val)
    local v1 = Create("ImageLabel")({Image = "", BackgroundTransparency = 1})
    local v2 = "DefaultButtonStroke"
    local u16 = "DefaultButton"

    if a1 == "DropDownFrame" then
        v2 = "ControlInputStroke"
        u16 = "ControlInputBackground"
    end

    if a6 == "ImageButton" then
        u16 = "ImageButton"
    end

    local u43 = Create("ImageButton")({
        AutoButtonColor = false,
        ZIndex = 2,
        Name = a1 .. "Button",
        BackgroundColor3 = Theme.color(u16),
        BackgroundTransparency = Theme.transparency(u16),
        Size = a2,
        SelectionImageObject = v1,
    })
    Create("UICorner")({CornerRadius = Theme.DefaultCornerRadius, Parent = u43})

    local v3 = Create("UIStroke")({
        Name = "Border",
        Color = Theme.color(v2),
        Transparency = Theme.transparency(v2),
        Thickness = Theme.DefaultStokeThickness,
        Parent = u43,
    })
    Create("BoolValue")({Name = "Enabled", Value = true, Parent = u43})

    if not a3 then
        if v3 then
            v3.Enabled = false
        end

        u43.Selectable = false
    else
        u43.MouseButton1Click:Connect(function()
            -- Line: 370
            -- upvalues: a3 (val), u266 (upval), UserInputService (upval)
            a3(u266[UserInputService:GetLastInputType()] or false)
        end)
    end

    local function isPointerInput(a1) -- Line: 380
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
            v1 = a1.UserInputType == Enum.UserInputType.Touch
        end

        return v1
    end

    local u85 = nil

    local function selectButton() -- Line: 390; upvalues: a5 (val), a4 (val), u43 (ref), Theme (upval), u85 (ref)
        local v1
        local HubRef = a5

        if HubRef == nil and a4 then
            HubRef = a4.HubRef
        end

        if not HubRef then
            if HubRef == nil then
                u43.BackgroundColor3 = Theme.color("DefaultButtonHover")
                u43.BackgroundTransparency = Theme.transparency("DefaultButtonHover")
                v1 = u43

                if u85 then
                    v1 = u85
                end

                if HubRef then
                    HubRef:ScrollToFrame(v1)
                end
            end
        elseif HubRef.Active or HubRef == nil then
            u43.BackgroundColor3 = Theme.color("DefaultButtonHover")
            u43.BackgroundTransparency = Theme.transparency("DefaultButtonHover")
            v1 = u43

            if u85 then
                v1 = u85
            end

            if HubRef then
                HubRef:ScrollToFrame(v1)
            end
        end
    end

    local function deselectButton() -- Line: 412; upvalues: u43 (ref), Theme (upval), u16 (ref)
        u43.BackgroundColor3 = Theme.color(u16)
        u43.BackgroundTransparency = Theme.transparency(u16)
    end

    u43.InputBegan:Connect(function(a1) -- Line: 417; upvalues: u43 (ref), selectButton (val)
        if u43.Selectable then
            local v1 = true

            if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
                v1 = a1.UserInputType == Enum.UserInputType.Touch
            end

            if v1 then
                selectButton()
            end
        end
    end)

    u43.InputEnded:Connect(function(a1)
        -- Line: 422
        -- upvalues: u43 (ref), GuiService (upval), Theme (upval), u16 (ref)
        if u43.Selectable and GuiService.SelectedCoreObject ~= u43 then
            local v1 = true

            if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
                v1 = a1.UserInputType == Enum.UserInputType.Touch
            end

            if v1 then
                u43.BackgroundColor3 = Theme.color(u16)
                u43.BackgroundTransparency = Theme.transparency(u16)
            end
        end
    end)

    u43.SelectionGained:Connect(function() -- Line: 428; upvalues: selectButton (val)
        selectButton()
    end)

    u43.SelectionLost:Connect(function() -- Line: 431; upvalues: u43 (ref), Theme (upval), u16 (ref)
        u43.BackgroundColor3 = Theme.color(u16)
        u43.BackgroundTransparency = Theme.transparency(u16)
    end)

    GuiService.Changed:Connect(function(a1)
        -- Line: 435
        -- upvalues: VRService (upval), UserInputService (upval), GuiService (upval), u43 (ref), Theme (upval)
        -- upvalues: u16 (ref), selectButton (val)
        if a1 ~= "SelectedCoreObject" then
            return
        end

        if not (if not VRService.VREnabled then
            if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                true
            else
                if UserInputService.GamepadEnabled then true else false
        else
            false) then
            return
        end

        if GuiService.SelectedCoreObject ~= nil and GuiService.SelectedCoreObject == u43 then
            if u43.Selectable then
                selectButton()
            end

            return
        end

        u43.BackgroundColor3 = Theme.color(u16)
        u43.BackgroundTransparency = Theme.transparency(u16)
    end)

    local v4 = u43

    return v4,
        function(a1) -- Line: 386; upvalues: u85 (ref)
            u85 = a1
        end
end

local function MakeButton(a1, a2, a3, a4, a5, a6)
    -- Line: 456
    -- upvalues: MakeDefaultButton (val), Create (val), Theme (val), GuiService (val), UserInputService (val)
    -- upvalues: u223 (val), EngineFeature (val)
    local v1, v2 = MakeDefaultButton(a1, a3, a4, a5, a6)
    local v3 = Create("TextLabel")({
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextScaled = false,
        TextWrapped = true,
        ZIndex = 2,
        Name = a1 .. "TextLabel",
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        TextColor3 = Theme.color("WhiteButtonText", Color3.fromRGB(255, 255, 255)),
        TextTransparency = Theme.transparency("WhiteButtonText", 0),
        TextYAlignment = Enum.TextYAlignment.Center,
        Font = Theme.font(Enum.Font.SourceSansBold, "Button"),
        TextSize = Theme.textSize(24, "Button"),
        Text = a2,
        Parent = v1,
    })
    local u62 = Instance.new("UITextSizeConstraint", v3)
    local HardwareSafeViewport = if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)
    local TouchEnabled = UserInputService.TouchEnabled

    if TouchEnabled then
        TouchEnabled = true

        if not (HardwareSafeViewport.Y < 500) then
            TouchEnabled = HardwareSafeViewport.X < 700
        end
    end

    if TouchEnabled then
        v3.TextSize = Theme.textSize(18)
    elseif u223 then
        local v4 = true

        if a1 ~= "FriendStatus" then
            v4 = a1 == "BlockButton"
        end

        if not v4 then
            v3.TextSize = Theme.textSize(36)
        end
    end

    if EngineFeature then
        local u113 = (GuiService.PreferredTextSize.Value - 1) * 3
        u62.MaxTextSize = v3.TextSize + u113
        local TextSize = v3.TextSize

        ;(GuiService:GetPropertyChangedSignal("PreferredTextSize")):Connect(function()
            -- Line: 492
            -- upvalues: u113 (ref), GuiService (upval), u62 (val), TextSize (val)
            u113 = (GuiService.PreferredTextSize.Value - 1) * 3
            u62.MaxTextSize = TextSize + u113
        end)
    else
        u62.MaxTextSize = v3.TextSize
    end

    return v1, v3, v2
end

local function MakeImageButton(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 501
    -- upvalues: MakeDefaultButton (val), Migration (val), Theme (val), Create (val), u178 (val), BuilderIcons (val)
    local v1

    if not a8 then
        a8 = "ImageButton"
    end

    local v2, v3 = MakeDefaultButton(a1, a3, a5, a6, a7, a8)
    local ImageRectOffset = nil
    local ImageRectSize = nil
    local v4 = Migration.uiblox[a2] or Migration.luaApps[a2]
    local Image = if not string.match(a2, "^rbxasset://") then Theme.Images[a2] else a2

    if typeof(Image) == "table" then
        ImageRectOffset = Image.ImageRectOffset
        ImageRectSize = Image.ImageRectSize
        Image = Image.Image
    end

    if not v4 then
        v1 = Create("ImageLabel")({
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 2,
            Name = a1 .. "ImageLabel",
            Size = a4,
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = Image,
            ImageRectOffset = ImageRectOffset,
            ImageRectSize = ImageRectSize,
            Parent = v2,
        })
    else
        local TextLabel = Create("TextLabel")
        local v5 = {BackgroundTransparency = 1, ZIndex = 2, Name = a1 .. "TextLabel", Size = a4}
        local v6 = if not u178 then
            a4.Y.Offset * 0.6666666666666666
        else
            a4.Y.Offset * 0.8571428571428571
        v5.TextSize = v6
        v5.Position = UDim2.new(0.5, 0, 0.5, 0)
        v5.AnchorPoint = Vector2.new(0.5, 0.5)
        v5.TextColor3 = Color3.new(1, 1, 1)
        v5.Text = v4.name
        v5.FontFace = BuilderIcons.Font[v4.variant]
        v5.Parent = v2
        v1 = TextLabel(v5)
    end

    if a8 == "ImageButton" then
        v2.Border.Thickness = 0
        v2.Border.Transparency = 1
    end

    return v2, v1, v3
end

local function AddButtonRow(a1, a2, a3, a4, a5, a6) -- Line: 558; upvalues: MakeButton (val), Create (val)
    local v1, v2, v3 = MakeButton(a2, a3, a4, a5, a1, a6)
    local v4 = Create("Frame")({
        BackgroundTransparency = 1,
        Name = a2 .. "Row",
        Size = UDim2.new(1, 0, a4.Y.Scale, a4.Y.Offset),
        Parent = a1.Page,
    })
    v1.Parent = v4
    v1.AnchorPoint = Vector2.new(1, 0)
    v1.Position = UDim2.new(1, -20, 0, 0)

    return v4, v1, v2, v3
end

local function MakeRoundedRectFocusState(a1, a2)
    -- Line: 574
    -- upvalues: Create (val), u48 (val), Theme (val), RunService (val), UserGameSettings (val)
    local v1 = Create("Frame")({
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 12, 1, 12),
        Position = UDim2.fromOffset(-6, -6),
    })
    Create("UICorner")({CornerRadius = u48, Parent = v1})

    local v2 = Create("UIStroke")({
        Transparency = 0,
        Thickness = 3,
        Color = Theme.selectionCursor.AnimatedColor,
        Parent = v1,
    })
    local u41 = Create("UIGradient")({
        Rotation = 0,
        Color = Theme.selectionCursor.GradientColorSequence,
        Transparency = Theme.selectionCursor.GradientTransparencySequence,
        Parent = v2,
    })

    RunService:UnbindFromRenderStep(a2)

    RunService:BindToRenderStep(
        a2,
        Enum.RenderPriority.Last.Value,
        function() -- Line: 601; upvalues: u41 (val), Theme (upval), UserGameSettings (upval)
            local v1 = u41.Rotation + 2
            local GradientColorSequence = Theme.selectionCursor.GradientColorSequence
            local GradientTransparencySequence = Theme.selectionCursor.GradientTransparencySequence

            if UserGameSettings.ReducedMotion then
                local v2 = (math.sin((math.rad(v1))) + 1) / 2
                local Value = GradientColorSequence.Keypoints[1].Value
                local Value_2 = GradientColorSequence.Keypoints[#GradientColorSequence.Keypoints].Value
                GradientColorSequence = ColorSequence.new(Value:lerp(Value_2, v2))
                local Value_3 = GradientTransparencySequence.Keypoints[1].Value
                local Value_4 = GradientTransparencySequence.Keypoints[#GradientTransparencySequence.Keypoints].Value
                GradientTransparencySequence = NumberSequence.new(Value_3 + (Value_4 - Value_3) * v2)
            end

            u41.Rotation = v1
            u41.Color = GradientColorSequence
            u41.Transparency = GradientTransparencySequence
        end
    )

    a1.AncestryChanged:Connect(function(a1, a2_2) -- Line: 625; upvalues: RunService (upval), a2 (val)
        if not a2_2 then
            RunService:UnbindFromRenderStep(a2)
        end
    end)

    a1.SelectionImageObject = v1
end

local function CreateDropDown(a1, a2, a3)
    -- Line: 634
    -- upvalues: Theme (val), HttpService (val), GuiService (val), Create (val), u109 (val), CoreGui (val)
    -- upvalues: VRService (val), isInExperienceUIVREnabled (val), CorePackages (val), UserInputService (val)
    -- upvalues: ContextActionService (val), FFlagHideShortcutsWhileIemDropdownActive (val), Service (val)
    -- upvalues: RobloxTranslator (val), MakeButton (val)
    local u11 = Theme.color("SELECTION_TEXT_COLOR_NORMAL", Color3.fromRGB(178, 178, 178))
    local u16 = Color3.fromRGB(229, 229, 229)
    local u25 = Theme.color("SELECTION_TEXT_COLOR_HIGHLIGHTED", Color3.fromRGB(255, 255, 255))
    local u26 = nil
    local u27 = {CurrentIndex = nil, UpdateDropDownList = nil, DropDownFrame = nil, Selections = nil}
    local BindableEvent_2 = Instance.new("BindableEvent")
    BindableEvent_2.Name = "IndexChanged"

    if type(a1) ~= "table" then
        error("CreateDropDown dropDownStringTable (first arg) is not a table", 2)
        return u27
    end

    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = "IndexChanged"
    local u47 = true
    local u52 = HttpService:GenerateGUID(false)
    local Enabled = nil
    local u54 = a1
    local GuiInset = GuiService:GetGuiInset()
    local u99 = Create("ImageButton")({
        Name = "DropDownFullscreenFrame",
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        ZIndex = 10,
        Active = true,
        Visible = false,
        Selectable = false,
        AutoButtonColor = false,
        Size = UDim2.new(1, 0, 1, if not u109 then 0 else GuiInset.Y),
        Position = if not u109 then nil else UDim2.new(0, 0, 0, -GuiInset.Y),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        Parent = CoreGui.RobloxGui,
    })

    local function onVREnabled(a1)
        -- Line: 686
        -- upvalues: VRService (upval), isInExperienceUIVREnabled (upval), CorePackages (upval), u99 (val)
        -- upvalues: CoreGui (upval), u27 (val), u54 (ref)
        if a1 ~= "VREnabled" then
            return
        end

        if not VRService.VREnabled then
            u99.Parent = CoreGui.RobloxGui
            u99.BackgroundTransparency = 0.2
        elseif not isInExperienceUIVREnabled then
            u99.Parent = require(CorePackages.Workspace.Packages.VrCommon).Panel3D.Get("SettingsMenu"):GetGUI()
            u99.BackgroundTransparency = 1
        else
            local VrSpatialUi = require(CorePackages.Workspace.Packages.VrSpatialUi)
            u99.Parent = ((VrSpatialUi.UIManager.getInstance()):getPanelObject(VrSpatialUi.Constants.PanelType.MoreMenu))
            u99.BackgroundTransparency = 0.2
        end

        if u27.UpdateDropDownList then
            u27:UpdateDropDownList(u54)
        end
    end

    VRService.Changed:Connect(onVREnabled)
    onVREnabled("VREnabled")

    local u150 = Create("ImageLabel")({
        Name = "DropDownSelectionFrame",
        Image = "",
        ZIndex = 10,
        ScaleType = Enum.ScaleType.Stretch,
        SliceCenter = Rect.new(8, 6, 46, 44),
        BackgroundTransparency = Theme.transparency("DropdownListBg", 1),
        BackgroundColor3 = Theme.color("DropdownListBg"),
        Size = UDim2.new(0.6, 0, 0.9, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Parent = u99,
    })
    Create("UICorner")({CornerRadius = Theme.DefaultCornerRadius, Parent = u150})

    local u177 = Create("ScrollingFrame")({
        Name = "DropDownScrollingFrame",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 10,
        Size = UDim2.new(1, -20, 1, -25),
        Position = UDim2.new(0, 10, 0, 10),
        ScrollBarThickness = Theme.DefaultScrollBarThickness,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Parent = u150,
    })
    local u178 = nil
    local u179 = false

    local function u180(a1, a2)
        -- Line: 750
        -- upvalues: u27 (val), u47 (ref), a3 (val), u99 (val), VRService (upval), UserInputService (upval)
        -- upvalues: GuiService (upval), u26 (ref), u178 (ref), ContextActionService (upval), u52 (val), Enabled (ref)
        -- upvalues: u179 (ref), isInExperienceUIVREnabled (upval), CorePackages (upval)
        if a1 ~= nil and a2 ~= Enum.UserInputState.Begin then
            return
        end

        u27.DropDownFrame.Selectable = u47
        a3:SetActive(true)

        if u99.Visible then
            if if not VRService.VREnabled then
                if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    true
                else
                    if UserInputService.GamepadEnabled then true else false
            else
                false then
                GuiService.SelectedCoreObject = u26
            end
        end

        u99.Visible = false

        if u178 then
            u178:Disconnect()
        end

        ContextActionService:UnbindCoreAction(u52 .. "Action")
        ContextActionService:UnbindCoreAction(u52 .. "FreezeAction")

        Enabled.Value = u47
        u179 = false

        if VRService.VREnabled and not isInExperienceUIVREnabled then
            require(CorePackages.Workspace.Packages.VrCommon).Panel3D.Get("SettingsMenu"):SetSubpanelDepth(u99, 0)
        end
    end

    local function u191() -- Line: 780
    end

    local u203 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.ChooseOne")
    u27.DropDownFrame = MakeButton(
        "DropDownFrame",
        u203,
        UDim2.new(0.6, 0, 0, 40),
        function()
            -- Line: 782
            -- upvalues: u47 (ref), u27 (val), u179 (ref), u99 (val), VRService (upval)
            -- upvalues: isInExperienceUIVREnabled (upval), CorePackages (upval), u26 (ref), GuiService (upval)
            -- upvalues: u178 (ref), u25 (val), u16 (val), u11 (val), u180 (val)
            -- upvalues: FFlagHideShortcutsWhileIemDropdownActive (upval), Service (upval), ContextActionService (upval)
            -- upvalues: u52 (val), u191 (val), a3 (val), Enabled (ref)
            if not u47 then
                return
            end

            u27.DropDownFrame.Selectable = false
            u179 = true
            u99.Visible = true

            if VRService.VREnabled and not isInExperienceUIVREnabled then
                require(CorePackages.Workspace.Packages.VrCommon).Panel3D.Get("SettingsMenu"):SetSubpanelDepth(u99, 0.5)
            end

            u26 = u27.DropDownFrame

            if not u27.CurrentIndex then
                if #u27.Selections > 0 then
                    GuiService.SelectedCoreObject = u27.Selections[1]
                end
            elseif 0 < u27.CurrentIndex then
                GuiService.SelectedCoreObject = u27.Selections[u27.CurrentIndex]
            elseif #u27.Selections > 0 then
                GuiService.SelectedCoreObject = u27.Selections[1]
            end

            u178 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
                -- Line: 805
                -- upvalues: u27 (upval), GuiService (upval), u25 (upval), VRService (upval), u16 (upval), u11 (upval)
                local v1
                local v2 = #u27.Selections

                for i = 1, v2 do
                    if GuiService.SelectedCoreObject ~= u27.Selections[i] then
                        v1 = u27.Selections[i]
                        v1.TextColor3 = VRService.VREnabled and u16 or u11
                    else
                        v1 = u27.Selections[i]
                        v1.TextColor3 = u25
                    end
                end
            end)
            local v1 = u180

            if FFlagHideShortcutsWhileIemDropdownActive then
                Service:setHideShortcutBar("InExperienceMenuDropdown", true)

                function v1(a1, a2) -- Line: 819; upvalues: u180 (upval), Service (upval)
                    u180(a1, a2)
                    Service:setHideShortcutBar("InExperienceMenuDropdown", false)
                end
            end

            ContextActionService:BindCoreAction(u52 .. "FreezeAction", u191, false, Enum.UserInputType.Keyboard, Enum.UserInputType.Gamepad1)
            ContextActionService:BindCoreAction(u52 .. "Action", v1, false, Enum.KeyCode.ButtonB, Enum.KeyCode.Escape)
            a3:SetActive(false)

            Enabled.Value = false
        end,
        nil,
        a3
    )
    u27.DropDownFrame.Position = UDim2.new(1, 0, 0.5, 0)
    u27.DropDownFrame.AnchorPoint = Vector2.new(1, 0.5)
    Enabled = u27.DropDownFrame.Enabled
    local DropDownFrameTextLabel = u27.DropDownFrame.DropDownFrameTextLabel
    DropDownFrameTextLabel.Position = UDim2.new(0, 15, 0, 0)
    DropDownFrameTextLabel.Size = UDim2.new(1, -50, 1, 0)
    DropDownFrameTextLabel.ClipsDescendants = true
    DropDownFrameTextLabel.TextXAlignment = Enum.TextXAlignment.Left
    local u269 = Create("ImageLabel")({
        Name = "DropDownImage",
        Image = "rbxasset://textures/ui/Settings/DropDown/DropDown.png",
        BackgroundTransparency = 1,
        ZIndex = 2,
        AnchorPoint = Vector2.new(1, 0.5),
        Size = UDim2.new(0, 15, 0, 10),
        Position = UDim2.new(1, -12, 0.5, 0),
        Parent = u27.DropDownFrame,
    })
    u27.DropDownImage = u269

    local function setSelection(a1)
        -- Line: 872
        -- upvalues: u27 (val), DropDownFrameTextLabel (val), BindableEvent (val)
        local v1 = false

        for k, v in pairs(u27.Selections) do
            if k == a1 then
                DropDownFrameTextLabel.Text = v.Text
                u27.CurrentIndex = k
                v1 = true
            end
        end

        if v1 then
            BindableEvent:Fire(a1)
        end
    end

    local function setSelectionByValue(a1)
        -- Line: 888
        -- upvalues: u27 (val), DropDownFrameTextLabel (val), BindableEvent (val)
        local v1 = false

        for k, v in pairs(u27.Selections) do
            if v.Text == a1 then
                DropDownFrameTextLabel.Text = v.Text
                u27.CurrentIndex = k
                v1 = true
            end
        end

        if v1 then
            BindableEvent:Fire(u27.CurrentIndex)
        end

        return v1
    end

    local function setIsFaded(a1) -- Line: 905; upvalues: u27 (val)
        if a1 then
            u27.DropDownFrame.DropDownFrameTextLabel.TextTransparency = 0.5
            u27.DropDownFrame.ImageTransparency = 0.5
            u27.DropDownImage.ImageTransparency = 0.5

            return
        end

        u27.DropDownFrame.DropDownFrameTextLabel.TextTransparency = 0
        u27.DropDownFrame.ImageTransparency = 0
        u27.DropDownImage.ImageTransparency = 0
    end

    u27.IndexChanged = BindableEvent.Event

    function u27.SetSelectionIndex(a1, a2) -- Line: 920; upvalues: setSelection (val)
        setSelection(a2)
    end

    function u27.SetSelectionByValue(a1, a2) -- Line: 924; upvalues: setSelectionByValue (val)
        return (setSelectionByValue(a2))
    end

    function u27.ResetSelectionIndex(a1)
        -- Line: 928
        -- upvalues: u27 (val), DropDownFrameTextLabel (val), u203 (val), u180 (val)
        u27.CurrentIndex = nil
        DropDownFrameTextLabel.Text = u203

        u180()
    end

    function u27.GetSelectedIndex(a1) -- Line: 934; upvalues: u27 (val)
        return u27.CurrentIndex
    end

    function u27.SetZIndex(a1, a2) -- Line: 938; upvalues: u27 (val), u269 (val), DropDownFrameTextLabel (val)
        u27.DropDownFrame.ZIndex = a2
        u269.ZIndex = a2
        DropDownFrameTextLabel.ZIndex = a2
    end

    function u27.SetInteractable(a1, a2)
        -- Line: 944
        -- upvalues: u47 (ref), u27 (val), u180 (val), VRService (upval), Enabled (ref), u179 (ref)
        u47 = a2
        u27.DropDownFrame.Selectable = u47

        if u47 then
            u27.DropDownFrame.DropDownFrameTextLabel.TextTransparency = 0
            u27.DropDownFrame.ImageTransparency = 0
            u27.DropDownImage.ImageTransparency = 0

            if not VRService.VREnabled then
                u27:SetZIndex(2)
            end
        else
            u180()

            if not VRService.VREnabled then
                u27.DropDownFrame.DropDownFrameTextLabel.TextTransparency = 0
                u27.DropDownFrame.ImageTransparency = 0
                u27.DropDownImage.ImageTransparency = 0
            else
                u27.DropDownFrame.DropDownFrameTextLabel.TextTransparency = 0.5
                u27.DropDownFrame.ImageTransparency = 0.5
                u27.DropDownImage.ImageTransparency = 0.5
            end

            if not VRService.VREnabled then
                u27:SetZIndex(1)
            end
        end

        Enabled.Value = a2 and not u179
        u27.DropDownImage.Visible = a2

        if a2 then
            u27.DropDownFrame.ImageTransparency = 0
            return
        end

        u27.DropDownFrame.ImageTransparency = 0.5
    end

    function u27.SetAutoLocalize(a1, a2) -- Line: 971; upvalues: u99 (val)
        u99.AutoLocalize = a2
    end

    function u27.UpdateDropDownList(a1, a2_2)
        -- Line: 975
        -- upvalues: u54 (ref), u27 (val), VRService (upval), Theme (upval), Create (upval), u16 (val), u11 (val)
        -- upvalues: u177 (val), a2 (val), DropDownFrameTextLabel (val), u25 (val), u180 (val), BindableEvent (val)
        -- upvalues: UserInputService (upval), GuiService (upval), u52 (val), u99 (val), u150 (val)
        local TextButton, TextButton_2, TextLabel, subtitle, title, v1, v2, v3, v4, v5
        u54 = a2_2

        if u27.Selections then
            local v6 = #u27.Selections

            for i = 1, v6 do
                u27.Selections[i]:Destroy()
            end
        end

        u27.Selections = {}
        u27.SelectionInfo = {}
        local VREnabled = VRService.VREnabled
        local v7 = VREnabled and Theme.font(Enum.Font.SourceSansBold, "Bold")
            or Theme.font(Enum.Font.SourceSans, "UtilityText")
        local v8 = VREnabled and Theme.textSize(36) or Theme.textSize(24, "UtilityText")
        local v9 = (if not VREnabled then 50 else 70) + 1
        local u383 = if not VREnabled then 400 else 600
        local v10 = 0

        for k, v in pairs(a2_2) do
            v1 = Create("Frame")({BackgroundTransparency = 0.7, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0)})
            Create("UICorner")({CornerRadius = Theme.DefaultCornerRadius, Parent = v1})

            title = v
            subtitle = ""

            if typeof(v) == "table" then
                title = v.title
                subtitle = v.subtitle
                v10 = v10 + 10
            end

            if not v2 then
                TextButton_2 = Create("TextButton")
                v4 = {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    ZIndex = 10,
                    Name = "Selection" .. tostring(k),
                    Size = UDim2.new(1, -28, 0, v5),
                    Position = UDim2.new(0, 14, 0, (k - 1) * v9),
                }
                v4.TextColor3 = VRService.VREnabled and u16 or u11
                v4.Font = v7
                v4.TextSize = v8
                v4.Text = v
                v4.SelectionImageObject = v1
                v4.Parent = u177
                u299 = TextButton_2(v4)
            else
                TextButton = Create("TextButton")
                v4 = {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    ZIndex = 10,
                    Name = "Selection" .. tostring(k),
                    TextYAlignment = Enum.TextYAlignment.Top,
                    Size = UDim2.new(1, -28, 0, v5 + 10),
                    Position = UDim2.new(0, 14, 0, (k - 1) * (v9 + 10)),
                }
                v4.TextColor3 = VRService.VREnabled and u16 or u11
                v4.Font = v7
                v4.TextSize = v8
                v4.Text = title
                v4.SelectionImageObject = v1
                v4.Parent = u177
                local u299 = TextButton(v4)
                TextLabel = Create("TextLabel")
                v4 = {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 10,
                    Name = "Subtitle" .. tostring(k),
                    Size = UDim2.new(1, -28, 0, v5 * 0.8),
                    Position = UDim2.new(0, 14, 0, 15),
                }
                v4.TextColor3 = VRService.VREnabled and u16 or u11
                v4.Font = v7
                v4.TextSize = v8 * 0.8
                v4.Text = subtitle
                v4.Parent = u299

                TextLabel(v4)
            end

            if k == a2 then
                u27.CurrentIndex = k
                DropDownFrameTextLabel.Text = title
                u299.TextColor3 = u25
            elseif not a2 and k == 1 then
                u299.TextColor3 = u25
            end

            function v3()
                -- Line: 1079
                -- upvalues: DropDownFrameTextLabel (upval), u299 (ref), u180 (upval), u27 (upval), k (val)
                -- upvalues: BindableEvent (upval)
                DropDownFrameTextLabel.Text = u299.Text
                u180()

                u27.CurrentIndex = k
                BindableEvent:Fire(k)
            end

            u299.MouseButton1Click:Connect(v3)

            u299.MouseEnter:Connect(function()
                -- Line: 1088
                -- upvalues: VRService (upval), UserInputService (upval), GuiService (upval), u299 (ref)
                if if not VRService.VREnabled then
                    if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                        true
                    else
                        if UserInputService.GamepadEnabled then true else false
                else
                    false then
                    GuiService.SelectedCoreObject = u299
                end
            end)

            u27.Selections[k] = u299
            u27.SelectionInfo[u299] = {Clicked = v3}
        end

        GuiService:RemoveSelectionGroup(u52)

        local v11 = GuiService
        local Selections = u27.Selections

        v11:AddSelectionTuple(u52, (unpack(Selections)))

        u177.CanvasSize = UDim2.new(1, -20, 0, #a2_2 * v9 + v10)

        local function updateDropDownSize()
            -- Line: 1104
            -- upvalues: u177 (upval), u99 (upval), u150 (upval), u383 (val)
            if u177.CanvasSize.Y.Offset < u99.AbsoluteSize.Y - 10 then
                u150.Size = UDim2.new(0, u383, 0, u177.CanvasSize.Y.Offset + 25)
                return
            end

            u150.Size = UDim2.new(0, u383, 0.9, 0)
        end

        u99.Changed:Connect(function(a1) -- Line: 1117; upvalues: updateDropDownSize (val)
            if a1 ~= "AbsoluteSize" then
                return
            end

            updateDropDownSize()
        end)

        updateDropDownSize()
    end

    u27:UpdateDropDownList(a1)
    u99.MouseButton1Click:Connect(u180)

    a3.PoppedMenu:Connect(function(a1) -- Line: 1132; upvalues: u99 (val), u180 (val)
        if a1 == u99 then
            u180()
        end
    end)

    return u27
end

local function CreateSelector(a1, a2)
    -- Line: 1141
    -- upvalues: Create (val), u242 (val), Theme (val), u28 (val), UserInputService (val), u36 (val)
    -- upvalues: addHoverState (val), FFlagAddFromUserToIndexChanged (val), VRService (val), GuiService (val)
    -- upvalues: EaseOutQuad (val), u44 (val), u223 (val), shouldSelectorArrowStep (val), u228 (val), u231 (val)
    -- upvalues: u232 (val)
    local u2 = 0
    local u3 = {HubRef = nil, SetSelectionIndex = nil}

    if type(a1) ~= "table" then
        error("CreateSelector selectionStringTable (first arg) is not a table", 2)
        return u3
    end

    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = "IndexChanged"
    local u17 = true
    u3.CurrentIndex = 0
    u3.SelectorFrame = Create("ImageButton")({
        Name = "Selector",
        Image = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        ZIndex = 2,
        NextSelectionLeft = u3.SelectorFrame,
        NextSelectionRight = u3.SelectorFrame,
        Size = UDim2.new(0.6, 0, 0, 50),
        Position = UDim2.new(1, 0, 0.5, 0),
        AnchorPoint = Vector2.new(1, 0.5),
        SelectionImageObject = u242,
    })
    local u66 = Create("ImageButton")({
        Name = "LeftButton",
        BackgroundTransparency = 1,
        Image = "",
        ZIndex = 3,
        Selectable = false,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(0, Theme.SelectorArrowButtonWidth, 0, 50),
        SelectionImageObject = u242,
        Parent = u3.SelectorFrame,
    })
    local u90 = Create("ImageButton")({
        Name = "RightButton",
        BackgroundTransparency = 1,
        Image = "",
        ZIndex = 3,
        Selectable = false,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0, Theme.SelectorArrowButtonWidth, 0, 50),
        SelectionImageObject = u242,
        Parent = u3.SelectorFrame,
    })
    local u112 = Create("ImageLabel")({
        Name = "LeftButton",
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/Settings/Slider/Left.png",
        ZIndex = 4,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 18, 0, 30),
        ImageColor3 = u28,
        Parent = u66,
    })
    local u134 = Create("ImageLabel")({
        Name = "RightButton",
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/Settings/Slider/Right.png",
        ZIndex = 4,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 18, 0, 30),
        ImageColor3 = u28,
        Parent = u90,
    })
    local v1 = UserInputService.PreferredInput == Enum.PreferredInput.Touch

    if not v1 then
        function v1(a1) -- Line: 1227; upvalues: u28 (upval)
            a1.ImageColor3 = u28
        end

        local function v2(a1) -- Line: 1229; upvalues: u36 (upval)
            a1.ImageColor3 = u36
        end

        addHoverState(u66, u112, v1, v2)
        addHoverState(u90, u134, v1, v2)
    end

    u3.Selections = {}
    local u162 = {}
    local u163 = {}
    local setSelection = nil
    local u189 = Create("ImageButton")({
        Name = "AutoSelectButton",
        BackgroundTransparency = 1,
        Image = "",
        ZIndex = 2,
        Position = UDim2.new(0, u66.Size.X.Offset, 0, 0),
        Size = UDim2.new(1, u66.Size.X.Offset * -2, 1, 0),
        Parent = u3.SelectorFrame,
        SelectionImageObject = u242,
    })

    u189.MouseButton1Click:Connect(function()
        -- Line: 1253
        -- upvalues: u17 (ref), u3 (val), FFlagAddFromUserToIndexChanged (upval), setSelection (ref), VRService (upval)
        -- upvalues: UserInputService (upval), GuiService (upval)
        if not u17 then
            return
        end

        if #u3.Selections <= 1 then
            return
        end

        local v1 = u3.CurrentIndex + 1

        if #u3.Selections < v1 then
            v1 = 1
        end

        if not FFlagAddFromUserToIndexChanged then
            u3:SetSelectionIndex(v1)
        else
            setSelection(v1, 1, true)
        end

        if if not VRService.VREnabled then
            if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                true
            else
                if UserInputService.GamepadEnabled then true else false
        else
            false then
            GuiService.SelectedCoreObject = u3.SelectorFrame
        end
    end)

    u163[u189] = true

    function setSelection(a1, a2, a3)
        -- Line: 1276
        -- upvalues: u3 (val), u66 (val), u162 (ref), EaseOutQuad (upval), FFlagAddFromUserToIndexChanged (upval)
        -- upvalues: BindableEvent (val)
        -- types: a1: number, a2: number, a3: boolean?
        local In, Out, Quad, Quad_2, v1, v2, v3
        local v4 = a1

        for k, v in pairs(u3.Selections) do
            v2 = k == v4
            v3 = UDim2.new(0, u66.Size.X.Offset, 0, 0)
            v1 = UDim2.new(0, u66.Size.X.Offset * v5 * 3, 0, 0)

            if u162[v] then
                v1 = UDim2.new(0, u66.Size.X.Offset * -v5 * 3, 0, 0)
            end

            if v1.X.Offset < 0 then
                v1 = UDim2.new(0, v1.X.Offset + v.AbsoluteSize.X / 4, 0, 0)
            end

            if v2 then
                u162[v] = true
                v.Position = v1
                v.Visible = true

                PropertyTweener(v, "TextTransparency", 1, 0, 0.165, EaseOutQuad)

                if not v:IsDescendantOf(game) then
                    v.Position = v3
                else
                    In = Enum.EasingDirection.In
                    Quad = Enum.EasingStyle.Quad

                    v:TweenPositionInternal(v3, In, Quad, 0.15, true)
                end

                u3.CurrentIndex = k

                if not FFlagAddFromUserToIndexChanged then
                    BindableEvent:Fire(v4)
                else
                    BindableEvent:Fire(v4, v6 == true)
                end
            elseif u162[v] then
                u162[v] = false
                PropertyTweener(v, "TextTransparency", 0, 1, 0.165, EaseOutQuad)

                if not v:IsDescendantOf(game) then
                    v.Position = v1
                else
                    Out = Enum.EasingDirection.Out
                    Quad_2 = Enum.EasingStyle.Quad

                    v:TweenPositionInternal(v1, Out, Quad_2, 0.135, true)
                end
            end
        end
    end

    local function stepFunc(a1, a2)
        -- Line: 1332
        -- upvalues: u17 (ref), VRService (upval), UserInputService (upval), GuiService (upval), u3 (val)
        -- upvalues: FFlagAddFromUserToIndexChanged (upval), setSelection (ref)
        if not u17 then
            return
        end

        if a1 ~= nil
            and a1.UserInputType ~= Enum.UserInputType.MouseButton1
            and a1.UserInputType ~= Enum.UserInputType.Gamepad1
            and a1.UserInputType ~= Enum.UserInputType.Gamepad2
            and a1.UserInputType ~= Enum.UserInputType.Gamepad3
            and a1.UserInputType ~= Enum.UserInputType.Gamepad4
            and a1.UserInputType ~= Enum.UserInputType.Keyboard then
            return
        end

        if if not VRService.VREnabled then
            if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                true
            else
                if UserInputService.GamepadEnabled then true else false
        else
            false then
            GuiService.SelectedCoreObject = u3.SelectorFrame
        end

        local v1 = a2 + u3.CurrentIndex
        local v2 = if not (u3.CurrentIndex < v1) then -1 else 1

        if #u3.Selections < v1 then
            v1 = 1
        elseif v1 < 1 then
            v1 = #u3.Selections
        end

        if FFlagAddFromUserToIndexChanged then
            setSelection(v1, v2, true)
            return
        end

        setSelection(v1, v2)
    end

    local u202 = nil

    local function connectToGuiService()
        -- Line: 1376
        -- upvalues: u202 (ref), GuiService (upval), u3 (val), u163 (val), VRService (upval)
        u202 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
            -- Line: 1377
            -- upvalues: u3 (upval), GuiService (upval), u163 (upval), VRService (upval)
            if #u3.Selections <= 0 then
                return
            end

            if GuiService.SelectedCoreObject ~= nil
                and u163[GuiService.SelectedCoreObject]
                and not VRService.VREnabled then
                GuiService.SelectedCoreObject = u3.SelectorFrame
            end
        end)
    end

    u3.IndexChanged = BindableEvent.Event

    function u3.SetSelectionIndex(a1, a2) -- Line: 1394; upvalues: setSelection (ref)
        setSelection(a2, 1)
    end

    function u3.GetSelectedIndex(a1) -- Line: 1398; upvalues: u3 (val)
        return u3.CurrentIndex
    end

    function u3.SetZIndex(a1, a2) -- Line: 1402; upvalues: u66 (val), u90 (val), u112 (val), u134 (val), u3 (val)
        u66.ZIndex = a2
        u90.ZIndex = a2
        u112.ZIndex = a2
        u134.ZIndex = a2
        local v1 = #u3.Selections

        for i = 1, v1 do
            u3.Selections[i].ZIndex = a2
        end
    end

    function u3.SetInteractable(a1, a2)
        -- Line: 1413
        -- upvalues: u17 (ref), u3 (val), u66 (val), u90 (val), Theme (upval), u112 (val), u44 (upval), u134 (val)
        -- upvalues: u28 (upval)
        u17 = a2
        u3.SelectorFrame.Selectable = u17
        u66.Active = u17
        u90.Active = u17
        u66.Visible = u17
        u90.Visible = u17

        if not u17 then
            for k2, i in pairs(u3.Selections) do
                i.TextColor3 = Theme.color("NotInteractableSelection", Color3.fromRGB(255, 255, 255))
            end

            u112.ImageColor3 = u44
            u134.ImageColor3 = u44

            return
        end

        for k, v in pairs(u3.Selections) do
            v.TextColor3 = Color3.fromRGB(255, 255, 255)
        end

        u112.ImageColor3 = u28
        u134.ImageColor3 = u28
    end

    function u3.UpdateOptions(a1, a2_2)
        -- Line: 1438
        -- upvalues: u3 (val), u162 (ref), Create (upval), u66 (val), Theme (upval), u223 (upval), a2 (val), u90 (val)
        local v1, v2

        for k, v in pairs(u3.Selections) do
            v:Destroy()
        end

        u162 = {}
        u3.Selections = {}

        for k2, i in pairs(a2_2) do
            v2 = Create("TextLabel")({
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextWrapped = true,
                ZIndex = 2,
                Visible = false,
                Name = "Selection" .. tostring(k2),
                Size = UDim2.new(1, u66.Size.X.Offset * -2, 1, 0),
                Position = UDim2.new(1, 0, 0, 0),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextYAlignment = Enum.TextYAlignment.Center,
                Font = Theme.font(Enum.Font.SourceSans, "UtilityText"),
                TextSize = Theme.textSize(24, "UtilityText"),
                Text = i,
                Parent = u3.SelectorFrame,
            })

            if u223 then
                v2.TextSize = Theme.textSize(36)
            end

            if k2 ~= a2 then
                u162[v2] = false
            else
                u3.CurrentIndex = k2
                v2.Position = UDim2.new(0, u66.Size.X.Offset, 0, 0)
                v2.Visible = true
                u162[v2] = true
            end

            u3.Selections[k2] = v2
        end

        u66.Visible = #u3.Selections > 1
        u90.Visible = v1
    end

    VRService.Changed:Connect(function(a1)
        -- Line: 1486
        -- upvalues: VRService (upval), u66 (val), u90 (val), u189 (val)
        if a1 ~= "VREnabled" then
            return
        end

        local VREnabled = VRService.VREnabled
        u66.Selectable = VREnabled
        u90.Selectable = VREnabled
        u189.Selectable = VREnabled
    end)

    local VREnabled = VRService.VREnabled
    u66.Selectable = VREnabled
    u90.Selectable = VREnabled
    u189.Selectable = VREnabled

    u66.InputBegan:Connect(function(a1)
        -- Line: 1498
        -- upvalues: shouldSelectorArrowStep (upval), u228 (upval), u231 (upval), u17 (ref), VRService (upval)
        -- upvalues: UserInputService (upval), GuiService (upval), u3 (val), FFlagAddFromUserToIndexChanged (upval)
        -- upvalues: setSelection (ref)
        local v1 = shouldSelectorArrowStep
        local UserInputType = a1.UserInputType
        local v2 = u228(false)

        if v1(UserInputType, v2, u231(false)) then
            if not u17 then
                return
            end

            if if not VRService.VREnabled then
                if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    true
                else
                    if UserInputService.GamepadEnabled then true else false
            else
                false then
                GuiService.SelectedCoreObject = u3.SelectorFrame
            end

            local v3 = -1 + u3.CurrentIndex
            v2 = if not (u3.CurrentIndex < v3) then -1 else 1

            if #u3.Selections < v3 then
                v3 = 1
            elseif v3 < 1 then
                v3 = #u3.Selections
            end

            if FFlagAddFromUserToIndexChanged then
                setSelection(v3, v2, true)
                return
            end

            setSelection(v3, v2)
        end
    end)

    u90.InputBegan:Connect(function(a1)
        -- Line: 1505
        -- upvalues: shouldSelectorArrowStep (upval), u228 (upval), u231 (upval), u17 (ref), VRService (upval)
        -- upvalues: UserInputService (upval), GuiService (upval), u3 (val), FFlagAddFromUserToIndexChanged (upval)
        -- upvalues: setSelection (ref)
        local v1 = shouldSelectorArrowStep
        local UserInputType = a1.UserInputType
        local v2 = u228(false)

        if v1(UserInputType, v2, u231(false)) then
            if not u17 then
                return
            end

            if if not VRService.VREnabled then
                if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    true
                else
                    if UserInputService.GamepadEnabled then true else false
            else
                false then
                GuiService.SelectedCoreObject = u3.SelectorFrame
            end

            local v3 = 1 + u3.CurrentIndex
            v2 = if not (u3.CurrentIndex < v3) then -1 else 1

            if #u3.Selections < v3 then
                v3 = 1
            elseif v3 < 1 then
                v3 = #u3.Selections
            end

            if FFlagAddFromUserToIndexChanged then
                setSelection(v3, v2, true)
                return
            end

            setSelection(v3, v2)
        end
    end)

    local u234 = true
    u3:UpdateOptions(a1)

    UserInputService.InputBegan:Connect(function(a1)
        -- Line: 1516
        -- upvalues: u17 (ref), u234 (ref), GuiService (upval), u3 (val), VRService (upval), UserInputService (upval)
        -- upvalues: FFlagAddFromUserToIndexChanged (upval), setSelection (ref)
        local v1, v2

        if not u17 or not u234 then
            return
        end

        if a1.UserInputType ~= Enum.UserInputType.Gamepad1
            and a1.UserInputType ~= Enum.UserInputType.Keyboard then
            return
        end

        if GuiService.SelectedCoreObject ~= u3.SelectorFrame then
            return
        end

        if a1.KeyCode ~= Enum.KeyCode.DPadLeft
            and a1.KeyCode ~= Enum.KeyCode.Left
            and a1.KeyCode ~= Enum.KeyCode.A then
            if a1.KeyCode ~= Enum.KeyCode.DPadRight
                and a1.KeyCode ~= Enum.KeyCode.Right
                and a1.KeyCode ~= Enum.KeyCode.D then
                return
            end

            if not u17 then
                return
            end

            if a1 ~= nil
                and a1.UserInputType ~= Enum.UserInputType.MouseButton1
                and a1.UserInputType ~= Enum.UserInputType.Gamepad1
                and a1.UserInputType ~= Enum.UserInputType.Gamepad2
                and a1.UserInputType ~= Enum.UserInputType.Gamepad3
                and a1.UserInputType ~= Enum.UserInputType.Gamepad4
                and a1.UserInputType ~= Enum.UserInputType.Keyboard then
                return
            end

            if if not VRService.VREnabled then
                if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    true
                else
                    if UserInputService.GamepadEnabled then true else false
            else
                false then
                GuiService.SelectedCoreObject = u3.SelectorFrame
            end

            v1 = 1 + u3.CurrentIndex
            v2 = if not (u3.CurrentIndex < v1) then -1 else 1

            if #u3.Selections < v1 then
                v1 = 1
            elseif v1 < 1 then
                v1 = #u3.Selections
            end

            if FFlagAddFromUserToIndexChanged then
                setSelection(v1, v2, true)
                return
            end

            setSelection(v1, v2)

            return
        end

        if not u17 then
            return
        end

        if a1 ~= nil
            and a1.UserInputType ~= Enum.UserInputType.MouseButton1
            and a1.UserInputType ~= Enum.UserInputType.Gamepad1
            and a1.UserInputType ~= Enum.UserInputType.Gamepad2
            and a1.UserInputType ~= Enum.UserInputType.Gamepad3
            and a1.UserInputType ~= Enum.UserInputType.Gamepad4
            and a1.UserInputType ~= Enum.UserInputType.Keyboard then
            return
        end

        if if not VRService.VREnabled then
            if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                true
            else
                if UserInputService.GamepadEnabled then true else false
        else
            false then
            GuiService.SelectedCoreObject = u3.SelectorFrame
        end

        v1 = -1 + u3.CurrentIndex
        v2 = if not (u3.CurrentIndex < v1) then -1 else 1

        if #u3.Selections < v1 then
            v1 = 1
        elseif v1 < 1 then
            v1 = #u3.Selections
        end

        if FFlagAddFromUserToIndexChanged then
            setSelection(v1, v2, true)
            return
        end

        setSelection(v1, v2)
    end)

    UserInputService.InputChanged:Connect(function(a1)
        -- Line: 1549
        -- upvalues: u17 (ref), u234 (ref), u2 (ref), GuiService (upval), u3 (val), stepFunc (val)
        if not u17 then
            return
        end

        if not u234 then
            u2 = 0
            return
        end

        if a1.UserInputType ~= Enum.UserInputType.Gamepad1 then
            return
        end

        local SelectedCoreObject = GuiService.SelectedCoreObject

        if SelectedCoreObject and SelectedCoreObject:IsDescendantOf(u3.SelectorFrame.Parent) then
            if a1.KeyCode ~= Enum.KeyCode.Thumbstick1 then
                return
            end

            if 0.8 < a1.Position.X and 0 < a1.Delta.X and u2 ~= 1 then
                u2 = 1
                stepFunc(a1, u2)

                return
            end

            if a1.Position.X < -0.8 and a1.Delta.X < 0 and u2 ~= -1 then
                u2 = -1
                stepFunc(a1, u2)

                return
            end

            if (math.abs(a1.Position.X)) < 0.8 then
                u2 = 0
            end
        end
    end)

    u3.SelectorFrame.AncestryChanged:Connect(function(a1, a2)
        -- Line: 1590
        -- upvalues: u234 (ref), u202 (ref), GuiService (upval), u3 (val), u163 (val), VRService (upval)
        if a2 then
            u202 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
                -- Line: 1377
                -- upvalues: u3 (upval), GuiService (upval), u163 (upval), VRService (upval)
                if #u3.Selections <= 0 then
                    return
                end

                if GuiService.SelectedCoreObject ~= nil
                    and u163[GuiService.SelectedCoreObject]
                    and not VRService.VREnabled then
                    GuiService.SelectedCoreObject = u3.SelectorFrame
                end
            end)
            return
        end

        if not u202 then
            return
        end

        u202:Disconnect()
    end)

    local function onResized(a1, a2) -- Line: 1601; upvalues: Theme (upval), u223 (upval), u3 (val)
        local v1 = if not a2 then
            u223 and Theme.textSize(36) or Theme.textSize(24, "UtilityText")
        else
            Theme.textSize(16)

        for k, v in pairs(u3.Selections) do
            v.TextSize = v1
        end
    end

    u232[u3.SelectorFrame] = onResized
    local HardwareSafeViewport = if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)
    local HardwareSafeViewport_2 = if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)

    onResized(HardwareSafeViewport, HardwareSafeViewport_2.X < HardwareSafeViewport_2.Y)

    u202 = ((GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
        -- Line: 1377
        -- upvalues: u3 (val), GuiService (upval), u163 (val), VRService (upval)
        if #u3.Selections <= 0 then
            return
        end

        if GuiService.SelectedCoreObject ~= nil
            and u163[GuiService.SelectedCoreObject]
            and not VRService.VREnabled then
            GuiService.SelectedCoreObject = u3.SelectorFrame
        end
    end))

    return u3
end

local function ShowAlert(a1, a2, a3, a4, a5)
    -- Line: 1620
    -- upvalues: CoreGui (val), VRService (val), isInExperienceUIVREnabled (val), CorePackages (val), Create (val)
    -- upvalues: Theme (val), HttpService (val), ContextActionService (val), GuiService (val), MakeButton (val)
    -- upvalues: UserInputService (val)
    local RobloxGui = CoreGui.RobloxGui

    if RobloxGui:FindFirstChild("AlertViewFullScreen") then
        return
    end

    local u11 = nil

    local function onVREnabled(a1)
        -- Line: 1631
        -- upvalues: VRService (upval), isInExperienceUIVREnabled (upval), CorePackages (upval), RobloxGui (ref)
        -- upvalues: CoreGui (upval), u11 (ref)
        if a1 ~= "VREnabled" then
            return
        end

        if not VRService.VREnabled then
            RobloxGui = CoreGui.RobloxGui
        elseif not isInExperienceUIVREnabled then
            RobloxGui = (require(CorePackages.Workspace.Packages.VrCommon).Panel3D.Get("SettingsMenu")):GetGUI()
        else
            local VrSpatialUi = require(CorePackages.Workspace.Packages.VrSpatialUi)
            local PanelType = VrSpatialUi.Constants.PanelType
            RobloxGui = (VrSpatialUi.UIManager.getInstance()):getPanelObject(PanelType.MoreMenu)
        end

        if u11 and u11.Parent ~= nil then
            u11.Parent = RobloxGui

            if VRService.VREnabled and not isInExperienceUIVREnabled then
                (nil):SetSubpanelDepth(u11, 0.5)
            end
        end
    end

    local u18 = VRService.Changed:Connect(onVREnabled)
    u11 = Create("ImageLabel")({
        Name = "AlertViewBacking",
        Image = "rbxasset://textures/ui/Settings/MenuBarAssets/MenuButton.png",
        BackgroundTransparency = 1,
        ImageTransparency = 1,
        ZIndex = 9,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(8, 6, 46, 44),
        Size = UDim2.new(0, 400, 0, 350),
        Position = UDim2.new(0.5, -200, 0.5, -175),
        Parent = RobloxGui,
    })

    onVREnabled("VREnabled")

    if a5 then
        u11.ImageTransparency = 0
    elseif not (if not isInExperienceUIVREnabled then VRService.VREnabled else false) then
        u11.Size = UDim2.new(0.8, 0, 0, 350)
        u11.Position = UDim2.new(0.1, 0, 0.1, 0)
    else
        u11.ImageTransparency = 0
    end

    if CoreGui.RobloxGui.AbsoluteSize.Y <= u11.Size.Y.Offset then
        u11.Size = UDim2.new(u11.Size.X.Scale, u11.Size.X.Offset, u11.Size.Y.Scale, CoreGui.RobloxGui.AbsoluteSize.Y)
        local new = UDim2.new
        local Scale = u11.Position.X.Scale
        local v1 = -u11.Size.X.Offset / 2
        u11.Position = new(Scale, v1, 0.5, -u11.Size.Y.Offset / 2)
    end

    if not a5 then
        Create("UICorner")({CornerRadius = Theme.DefaultCornerRadius, Parent = u11})

        u11.BackgroundColor3 = Theme.color("MenuContainer")
        u11.BackgroundTransparency = Theme.transparency("MenuContainer")
    end

    Create("TextLabel")({
        Name = "AlertViewText",
        BackgroundTransparency = 1,
        TextWrapped = true,
        ZIndex = 10,
        Size = UDim2.new(0.95, 0, 0.6, 0),
        Position = UDim2.new(0.025, 0, 0.05, 0),
        Font = Theme.font(Enum.Font.SourceSansBold, "Bold"),
        TextSize = Theme.textSize(36),
        Text = a1,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        Parent = u11,
    })

    Create("ImageLabel")({Image = "", BackgroundTransparency = 1})

    local u174 = HttpService:GenerateGUID(false)

    local function v2(a1, a2)
        -- Line: 1730
        -- upvalues: VRService (upval), u11 (ref), isInExperienceUIVREnabled (upval), CorePackages (upval), a4 (val)
        -- upvalues: ContextActionService (upval), u174 (val), GuiService (upval), a3 (val), u18 (val)
        if not VRService.VREnabled then
            if not u11 then
                return
            end

            if VRService.VREnabled and not isInExperienceUIVREnabled then
                ((require(CorePackages.Workspace.Packages.VrCommon)).Panel3D.Get("SettingsMenu")):SetSubpanelDepth(u11, 0)
            end

            u11:Destroy()

            u11 = nil

            if a4 then
                a4()
            end

            ContextActionService:UnbindCoreAction(u174)

            GuiService.SelectedCoreObject = nil

            if a3 then
                a3:ShowBar()
            end

            if u18 then
                u18:Disconnect()
            end

            return
        end

        if a2 ~= Enum.UserInputState.Begin and a2 ~= Enum.UserInputState.Cancel then
            if not u11 then
                return
            end

            if VRService.VREnabled and not isInExperienceUIVREnabled then
                ((require(CorePackages.Workspace.Packages.VrCommon)).Panel3D.Get("SettingsMenu")):SetSubpanelDepth(u11, 0)
            end

            u11:Destroy()

            u11 = nil

            if a4 then
                a4()
            end

            ContextActionService:UnbindCoreAction(u174)

            GuiService.SelectedCoreObject = nil

            if a3 then
                a3:ShowBar()
            end

            if u18 then
                u18:Disconnect()
            end
        end
    end

    local v3 = UDim2.new(1, -20, 0, 60)
    local v4 = UDim2.new(0, 10, 0.65, 0)

    if not a5 then
        v3 = UDim2.new(0, 200, 0, 50)
        v4 = UDim2.new(0.5, -100, 0.65, 0)
    end

    local v5, v6 = MakeButton("AlertViewButton", a2, v3, v2)
    v5.Position = v4
    v5.NextSelectionLeft = v5
    v5.NextSelectionRight = v5
    v5.NextSelectionUp = v5
    v5.NextSelectionDown = v5
    v5.ZIndex = 9
    v6.ZIndex = v5.ZIndex
    v5.Parent = u11

    if if not VRService.VREnabled then
        if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
            true
        else
            if UserInputService.GamepadEnabled then true else false
    else
        false then
        GuiService.SelectedCoreObject = v5
    end

    GuiService.SelectedCoreObject = v5
    ContextActionService:BindCoreAction(u174, v2, false, Enum.KeyCode.Escape, Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonA)

    if a3 and (if not isInExperienceUIVREnabled then not VRService.VREnabled else true) then
        a3:HideBar()
        a3.Pages.CurrentPage:Hide(1, 1)
    end
end

local function CreateNewSlider(a1, a2, a3, a4, a5)
    -- Line: 1800
    -- upvalues: HttpService (val), Signal (val), Create (val), u242 (val), RobloxGui (val), Theme (val)
    -- upvalues: UserInputService (val), u36 (val), u28 (val), u36 (val), addHoverState (val), u12 (val), u20 (val)
    -- upvalues: FFlagUIScaleEngineOptions (val), FFlagUIScaleSliderImprovements (val), VRService (val)
    -- upvalues: GuiService (val), RunService (val)
    local Frame_4, v1, v2, v3
    local u528 = {}
    local u551 = tonumber(a1)
    local u932 = a2
    local u830 = 0
    local u689 = nil
    local u635 = true
    local u602 = nil
    local u712 = false
    local u735 = false
    local u805 = nil
    local u1029 = HttpService:GenerateGUID(false)

    if u551 <= 0 then
        error("CreateNewSlider failed because numOfSteps (first arg) is 0 or negative, please supply a positive integer", 2)
        return
    end

    local v4 = a4 or a5
    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = "ValueChanged"
    local u758 = Signal.new()
    local ImageButton = Create("ImageButton")
    local v5 = {
        Name = "Slider",
        Image = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        ZIndex = 2,
        NextSelectionLeft = u528.SliderFrame,
        NextSelectionRight = u528.SliderFrame,
        Size = UDim2.new(0.6, 0, 0, 50),
        AutomaticSize = if not v4 then nil else Enum.AutomaticSize.Y,
        Position = UDim2.new(1, 0, 0.5, 0),
        AnchorPoint = Vector2.new(1, 0.5),
        SelectionImageObject = u242,
    }
    u528.SliderFrame = ImageButton(v5)
    local v6 = nil

    if v4 then
        v6 = Create("Frame")({
            Name = "StepsAndButtonsContainer",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 50),
            Parent = u528.SliderFrame,
        })
        Create("UIListLayout")({
            Name = "UIListLayout",
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = u528.SliderFrame,
        })

        v5 = Create("Frame")({
            Name = "SliderLabels",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = u528.SliderFrame,
        })
        Create("UIPadding")({
            Name = "UIPadding",
            PaddingRight = UDim.new(0, 50),
            PaddingLeft = UDim.new(0, 50),
            Parent = v5,
        })

        local function isWideEnough() -- Line: 1890; upvalues: RobloxGui (upval)
            return 460 < RobloxGui.AbsoluteSize.X
        end

        if a4 then
            u528.LeftLabel = Create("TextLabel")({
                Name = "LeftLabel",
                TextTransparency = 0.25,
                TextWrapped = true,
                BackgroundTransparency = 1,
                Text = a4,
                Font = Theme.font(Enum.Font.SourceSans, "UtilityRow"),
                TextSize = Theme.textSize(18, "UtilityRow"),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextXAlignment = Enum.TextXAlignment.Left,
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Parent = v5,
                Visible = 460 < RobloxGui.AbsoluteSize.X,
            })
        end

        if a5 then
            u528.RightLabel = Create("TextLabel")({
                Name = "RightLabel",
                TextTransparency = 0.25,
                TextWrapped = true,
                BackgroundTransparency = 1,
                Text = a5,
                Font = Theme.font(Enum.Font.SourceSans, "UtilityRow"),
                TextSize = Theme.textSize(18, "UtilityRow"),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextXAlignment = Enum.TextXAlignment.Right,
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Parent = v5,
                Visible = 460 < RobloxGui.AbsoluteSize.X,
            })
        end

        ;(RobloxGui:GetPropertyChangedSignal("AbsoluteSize")):connect(function()
            -- Line: 1929
            -- upvalues: u528 (val), RobloxGui (upval)
            if u528.LeftLabel then
                u528.LeftLabel.Visible = 460 < RobloxGui.AbsoluteSize.X
            end

            if u528.RightLabel then
                u528.RightLabel.Visible = 460 < RobloxGui.AbsoluteSize.X
            end
        end)
    end

    u528.StepsContainer = Create("Frame")({
        Name = "StepsContainer",
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, -100, 1, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Parent = if not v4 then u528.SliderFrame else v6,
    })
    local u612 = Create("ImageButton")({
        Name = "LeftButton",
        BackgroundTransparency = 1,
        Image = "",
        ZIndex = 3,
        Selectable = false,
        Active = true,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(0, Theme.SelectorArrowButtonWidth, 0, 50),
        SelectionImageObject = u242,
        Parent = if not v4 then u528.SliderFrame else v6,
    })
    local u642 = Create("ImageButton")({
        Name = "RightButton",
        BackgroundTransparency = 1,
        Image = "",
        ZIndex = 3,
        Selectable = false,
        Active = true,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0, Theme.SelectorArrowButtonWidth, 0, 50),
        SelectionImageObject = u242,
        Parent = if not v4 then u528.SliderFrame else v6,
    })
    local ImageLabel = Create("ImageLabel")
    local v7 = {
        Name = "LeftButton",
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/Settings/Slider/Less.png",
        ZIndex = 4,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 30, 0, 30),
        Parent = u612,
    }
    v7.ImageColor3 = UserInputService.PreferredInput == Enum.PreferredInput.Touch and u36
        or u28
    local u856 = ImageLabel(v7)
    local ImageLabel_2 = Create("ImageLabel")
    local v8 = {
        Name = "RightButton",
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/Settings/Slider/More.png",
        ZIndex = 4,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 30, 0, 30),
        Parent = u642,
    }
    local v9 = UserInputService.PreferredInput == Enum.PreferredInput.Touch and u36 or u28
    v8.ImageColor3 = v9
    local u864 = ImageLabel_2(v8)
    v8 = UserInputService.PreferredInput == Enum.PreferredInput.Touch

    if not v8 then
        function v8(a1) -- Line: 2000; upvalues: u28 (upval)
            a1.ImageColor3 = u28
        end

        function v9(a1) -- Line: 2002; upvalues: u36 (upval)
            a1.ImageColor3 = u36
        end

        addHoverState(u612, u856, v8, v9)
        addHoverState(u642, u864, v8, v9)
    end

    u528.Steps = {}
    v8 = 1 / u551

    for i = 1, u551 do
        v1 = Create("ImageButton")({
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Active = false,
            Image = "",
            ZIndex = 3,
            Selectable = false,
            ImageTransparency = 0.36,
            Name = "Step" .. tostring(i),
            BackgroundColor3 = u12,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new((i - 1) * v8, 2, 0.5, 0),
            Size = UDim2.new(v8, -4, 0, 24),
            Parent = u528.StepsContainer,
            SelectionImageObject = u242,
        })

        if u932 < i then
            v1.BackgroundColor3 = u20
        end

        if i == 1 or i == u551 then
            Create("UICorner")({CornerRadius = Theme.DefaultCornerRadius, Parent = v1})

            Frame_4 = Create("Frame")
            v2 = {
                Name = "Filler",
                BorderSizePixel = 0,
                BackgroundColor3 = v1.BackgroundColor3,
                Parent = v1,
                Size = UDim2.new(0.25, 0, 1, 0),
            }
            v3 = if i ~= 1 then UDim2.new(0, 0, 0, 0) else UDim2.new(0.75, 0, 0, 0)
            v2.Position = v3

            Frame_4(v2)
        end

        u528.Steps[#u528.Steps + 1] = v1
    end

    local function hideSelection()
        -- Line: 2056
        -- upvalues: u551 (val), u528 (val), u20 (upval), FFlagUIScaleEngineOptions (upval), u602 (ref)
        local v1

        for i = 1, u551 do
            v1 = u528.Steps[i]
            v1.BackgroundColor3 = u20

            if not FFlagUIScaleEngineOptions then
                if i == 1 or i == u551 then
                    u528.Steps[i].Filler.BackgroundColor3 = u20
                end
            elseif u602 then
                v1 = u528.Steps[i]
                v1.BackgroundTransparency = if not u602[i] then 0.8 else 0
            elseif i == 1 or i == u551 then
                u528.Steps[i].Filler.BackgroundColor3 = u20
            end
        end
    end

    local function showSelection()
        -- Line: 2066
        -- upvalues: u551 (val), u932 (ref), FFlagUIScaleEngineOptions (upval), u602 (ref)
        -- upvalues: FFlagUIScaleSliderImprovements (upval), u528 (val), u12 (upval)
        local v1

        for i = 1, u551 do
            if u932 < i then
                break
            end

            if not FFlagUIScaleEngineOptions or not u602 then
                v1 = u528.Steps[i]
                v1.BackgroundColor3 = u12

                if i == 1 or i == u551 then
                    u528.Steps[i].Filler.BackgroundColor3 = u12
                end
            elseif u602[i] or i == u932 and not FFlagUIScaleSliderImprovements then
                v1 = u528.Steps[i]
                v1.BackgroundTransparency = 0
                v1 = u528.Steps[i]
                v1.BackgroundColor3 = u12
            end
        end
    end

    local function updateEnabledArrows()
        -- Line: 2086
        -- upvalues: u602 (ref), u932 (ref), u612 (val), u635 (ref), u642 (val)
        local v1 = false
        local v2 = false
        local v3 = nil
        local v4 = nil

        for i, j in u602, v3, v4 do
            if j then
                v1 = v1 or i < u932
                v2 = v2 or u932 < i
            end
        end

        u612.Visible = u635 and v1
        u642.Visible = u635 and v2
    end

    local function setCurrentStep(a1, a2)
        -- Line: 2098
        -- upvalues: FFlagUIScaleEngineOptions (upval), u602 (ref), u932 (ref), u551 (val), a3 (ref), u612 (val)
        -- upvalues: u642 (val), u635 (ref), hideSelection (val), showSelection (val), u689 (ref)
        -- upvalues: FFlagUIScaleSliderImprovements (upval), u712 (ref), u735 (ref), u758 (val), BindableEvent (val)
        local v1, v2, v3, v4

        if FFlagUIScaleEngineOptions and u602 and not a2 and a1 ~= u932 then
            a1 = math.clamp(a1, 1, u551)
            v1 = if not (a1 < u932) then 1 else -1

            while not u602[a1] do
                a1 = a1 + v1

                if not (a1 < 1) and not (u551 < a1) then
                    continue
                end

                return
            end
        end

        if not a3 then
            a3 = 0
        end

        u612.Visible = true
        u642.Visible = true

        if a1 <= a3 then
            a1 = a3
            u612.Visible = false
        end

        if u551 <= a1 then
            a1 = u551
            u642.Visible = false
        end

        if u932 == a1 then
            if FFlagUIScaleEngineOptions and u602 then
                v1 = false
                v2 = false
                v3 = nil
                v4 = nil

                for k, n in u602, v3, v4 do
                    if n then
                        v1 = v1 or k < u932
                        v2 = v2 or u932 < k
                    end
                end

                u612.Visible = u635 and v1
                u642.Visible = u635 and v2
            end

            return
        end

        u932 = a1

        if FFlagUIScaleEngineOptions and u602 then
            v1 = false
            v2 = false
            v3 = nil
            v4 = nil

            for i, j in u602, v3, v4 do
                if j then
                    v1 = v1 or i < u932
                    v2 = v2 or u932 < i
                end
            end

            u612.Visible = u635 and v1
            u642.Visible = u635 and v2
        end

        hideSelection()
        showSelection()

        u689 = tick()

        if FFlagUIScaleSliderImprovements and u712 then
            u735 = true
            return
        end

        if u758 then
            u758:fire(u932)
            return
        end

        BindableEvent:Fire(u932)
    end

    local function endDeferredValueChanged()
        -- Line: 2153
        -- upvalues: u712 (ref), u805 (ref), u735 (ref), u758 (val), u932 (ref), BindableEvent (val)
        u712 = false
        u805 = nil

        if not u735 then
            return
        end

        u735 = false

        if u758 then
            u758:fire(u932)
            return
        end

        BindableEvent:Fire(u932)
    end

    local function isActivateEvent(a1) -- Line: 2167
        if not a1 then
            return false
        end

        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = true

            if a1.UserInputType ~= Enum.UserInputType.Touch then
                v1 = false

                if a1.UserInputType == Enum.UserInputType.Gamepad1 then
                    v1 = a1.KeyCode == Enum.KeyCode.ButtonA
                end
            end
        end

        return v1
    end

    local function mouseDownFunc(a1, a2, a3)
        -- Line: 2178
        -- upvalues: u635 (ref), FFlagUIScaleEngineOptions (upval), u602 (ref), VRService (upval)
        -- upvalues: UserInputService (upval), GuiService (upval), u528 (val), FFlagUIScaleSliderImprovements (upval)
        -- upvalues: u805 (ref), u712 (ref), u735 (ref), u758 (val), u932 (ref), BindableEvent (val), u830 (ref)
        -- upvalues: u551 (val), setCurrentStep (val)
        local v1

        if not u635 then
            return
        end

        if FFlagUIScaleEngineOptions and u602 and not a3 and not u602[a2] then
            return
        end

        if a1 == nil then
            return
        end

        if a1 then
            v1 = true

            if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                v1 = true

                if a1.UserInputType ~= Enum.UserInputType.Touch then
                    v1 = false

                    if a1.UserInputType == Enum.UserInputType.Gamepad1 then
                        v1 = a1.KeyCode == Enum.KeyCode.ButtonA
                    end
                end
            end
        else
            v1 = false
        end

        if not v1 then
            return
        end

        if (if not VRService.VREnabled then
                if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    true
                else
                    if UserInputService.GamepadEnabled then true else false
            else
                false)
            and not VRService.VREnabled then
            GuiService.SelectedCoreObject = u528.SliderFrame
        end

        if FFlagUIScaleSliderImprovements and a1 ~= u805 then
            u712 = false
            u805 = nil

            if u735 then
                u735 = false

                if not u758 then
                    BindableEvent:Fire(u932)
                else
                    u758:fire(u932)
                end
            end

            v1 = FFlagUIScaleEngineOptions

            if v1 then
                v1 = false

                if u602 ~= nil then
                    v1 = not a3 and not VRService.VREnabled
                end
            end

            v1 = if not v1 then nil else a1
            u805 = v1
        end

        if VRService.VREnabled then
            u830 = 0
        elseif not a3 then
            u830 = 0
            local u105 = nil
            local u112 = UserInputService.InputChanged:Connect(function(a1)
                -- Line: 2217
                -- upvalues: u551 (upval), u528 (upval), setCurrentStep (upval)
                local X_2, X_3

                if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
                    return
                end

                local X = a1.Position.X
                local v1 = u551

                for i = 1, v1 do
                    X_2 = u528.Steps[i].AbsolutePosition.X
                    X_3 = u528.Steps[i].AbsoluteSize.X

                    if X_2 <= X and X <= X_2 + X_3 then
                        setCurrentStep(i)
                        return
                    end

                    if i == 1 and X < X_2 then
                        setCurrentStep(0)
                        return
                    end

                    if i == u551 and X_2 <= X then
                        setCurrentStep(i)
                        return
                    end
                end
            end)
            u105 = (UserInputService.InputEnded:Connect(function(a1)
                -- Line: 2238
                -- upvalues: u830 (upval), u105 (ref), u112 (ref), FFlagUIScaleSliderImprovements (upval), u712 (upval)
                -- upvalues: u805 (upval), u735 (upval), u758 (upval), u932 (upval), BindableEvent (upval)
                local v1

                if a1 then
                    v1 = true

                    if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                        v1 = true

                        if a1.UserInputType ~= Enum.UserInputType.Touch then
                            v1 = false

                            if a1.UserInputType == Enum.UserInputType.Gamepad1 then
                                v1 = a1.KeyCode == Enum.KeyCode.ButtonA
                            end
                        end
                    end
                else
                    v1 = false
                end

                if not v1 then
                    return
                end

                u830 = 0
                u105:Disconnect()
                u112:Disconnect()

                if FFlagUIScaleSliderImprovements and u712 then
                    u712 = false
                    u805 = nil

                    if not u735 then
                        return
                    end

                    u735 = false

                    if u758 then
                        u758:fire(u932)
                        return
                    end

                    BindableEvent:Fire(u932)
                end
            end))
        else
            u830 = a2 - u932
        end

        setCurrentStep(a2)
    end

    local function mouseUpFunc(a1) -- Line: 2258; upvalues: u635 (ref), u830 (ref)
        local v1

        if not u635 then
            return
        end

        if a1 then
            v1 = true

            if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                v1 = true

                if a1.UserInputType ~= Enum.UserInputType.Touch then
                    v1 = false

                    if a1.UserInputType == Enum.UserInputType.Gamepad1 then
                        v1 = a1.KeyCode == Enum.KeyCode.ButtonA
                    end
                end
            end
        else
            v1 = false
        end

        if not v1 then
            return
        end

        u830 = 0
    end

    u528.ValueChanged = BindableEvent.Event

    if u758 then
        u528.ValueChanged = u758
    end

    function u528.SetValue(a1, a2)
        -- Line: 2275
        -- upvalues: FFlagUIScaleEngineOptions (upval), setCurrentStep (val), u602 (ref)
        if FFlagUIScaleEngineOptions then
            setCurrentStep(a2, u602 ~= nil)
            return
        end

        setCurrentStep(a2)
    end

    function u528.GetValue(a1) -- Line: 2283; upvalues: u932 (ref)
        return u932
    end

    function u528.SetEnabledSteps(a1, a2)
        -- Line: 2287
        -- upvalues: FFlagUIScaleEngineOptions (upval), u602 (ref), u528 (val), Theme (upval), u551 (val), u635 (ref)
        -- upvalues: u932 (ref), VRService (upval), hideSelection (val), showSelection (val), u612 (val), u642 (val)
        local DefaultCornerRadius, DefaultCornerRadius_2, Filler, UICorner, v1, v2

        if not FFlagUIScaleEngineOptions then
            return
        end

        local v3 = nil
        local v4 = nil
        local v5 = a2

        for i, j in u528.Steps, v3, v4 do
            Filler = j:FindFirstChild("Filler")

            if Filler then
                UICorner = j:FindFirstChildOfClass("UICorner")
                DefaultCornerRadius = if i ~= 1 then UDim.new(0, 0) else Theme.DefaultCornerRadius
                UICorner.TopLeftRadius = DefaultCornerRadius
                UICorner.BottomLeftRadius = UICorner.TopLeftRadius
                DefaultCornerRadius_2 = if i ~= u551 then
                    UDim.new(0, 0)
                else
                    Theme.DefaultCornerRadius
                UICorner.TopRightRadius = DefaultCornerRadius_2
                UICorner.BottomRightRadius = UICorner.TopRightRadius

                Filler:Destroy()
            end

            v1 = u635 and v5[i]
            v2 = if v5[i] then 0 else if i ~= u932 then 0.8 else 0
            j.BackgroundTransparency = v2
            j.Active = VRService.VREnabled and v1
            j.Selectable = VRService.VREnabled and v1
        end

        hideSelection()
        showSelection()

        local v6 = false
        v3 = false
        local v7 = nil
        local v8 = nil

        for k, n in a2, v7, v8 do
            if n then
                v6 = v6 or k < u932
                v3 = v3 or u932 < k
            end
        end

        u612.Visible = u635 and v6
        u642.Visible = u635 and v3
    end

    function u528.SetInteractable(a1, a2)
        -- Line: 2314
        -- upvalues: u830 (ref), u635 (ref), u528 (val), hideSelection (val), showSelection (val)
        u830 = 0
        u528.SliderFrame.Selectable = a2

        if not a2 then
            hideSelection()
            return
        end

        showSelection()
    end

    function u528.SetZIndex(a1, a2)
        -- Line: 2325
        -- upvalues: u612 (val), u642 (val), u856 (val), u864 (val), u528 (val)
        u612.ZIndex = a2
        u642.ZIndex = a2
        u856.ZIndex = a2
        u864.ZIndex = a2
        local v1 = #u528.Steps

        for i = 1, v1 do
            u528.Steps[i].ZIndex = a2
        end
    end

    function u528.SetMinStep(a1, a2) -- Line: 2336; upvalues: u551 (val), a3 (ref), u932 (ref), u612 (val), u642 (val)
        if a2 >= 0 and a2 <= u551 then
            a3 = a2
        end

        if u932 <= a3 then
            u932 = a3
            u612.Visible = false
        end

        if u551 <= u932 then
            u932 = u551
            u642.Visible = false
        end
    end

    u612.InputBegan:Connect(function(a1) -- Line: 2353; upvalues: mouseDownFunc (val), u932 (ref)
        mouseDownFunc(a1, u932 - 1, true)
    end)

    u612.InputEnded:Connect(function(a1) -- Line: 2356; upvalues: u635 (ref), u830 (ref)
        local v1

        if not u635 then
            return
        end

        if a1 then
            v1 = true

            if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                v1 = true

                if a1.UserInputType ~= Enum.UserInputType.Touch then
                    v1 = false

                    if a1.UserInputType == Enum.UserInputType.Gamepad1 then
                        v1 = a1.KeyCode == Enum.KeyCode.ButtonA
                    end
                end
            end
        else
            v1 = false
        end

        if not v1 then
            return
        end

        u830 = 0
    end)

    u642.InputBegan:Connect(function(a1) -- Line: 2359; upvalues: mouseDownFunc (val), u932 (ref)
        mouseDownFunc(a1, u932 + 1, true)
    end)

    u642.InputEnded:Connect(function(a1) -- Line: 2362; upvalues: u635 (ref), u830 (ref)
        local v1

        if not u635 then
            return
        end

        if a1 then
            v1 = true

            if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                v1 = true

                if a1.UserInputType ~= Enum.UserInputType.Touch then
                    v1 = false

                    if a1.UserInputType == Enum.UserInputType.Gamepad1 then
                        v1 = a1.KeyCode == Enum.KeyCode.ButtonA
                    end
                end
            end
        else
            v1 = false
        end

        if not v1 then
            return
        end

        u830 = 0
    end)

    local function onVREnabled(a1)
        -- Line: 2366
        -- upvalues: VRService (upval), u612 (val), u635 (ref), u642 (val), u528 (val), u551 (val)
        -- upvalues: FFlagUIScaleEngineOptions (upval), u602 (ref)
        local v1

        if a1 ~= "VREnabled" then
            return
        end

        if not VRService.VREnabled then
            u612.Selectable = false
            u642.Selectable = false
            u528.SliderFrame.Selectable = u635

            for i = 1, u551 do
                v1 = u528.Steps[i]
                v1.Selectable = false
                v1 = u528.Steps[i]
                v1.Active = false
            end

            return
        end

        u612.Selectable = u635
        u642.Selectable = u635
        u528.SliderFrame.Selectable = u635

        for j = 1, u551 do
            if not FFlagUIScaleEngineOptions or not u602 then
                v1 = u528.Steps[j]
                v1.Selectable = u635
                v1 = u528.Steps[j]
                v1.Active = u635
            else
                v1 = u635 and u602[j]
                u528.Steps[j].Selectable = v1
                u528.Steps[j].Active = v1
            end
        end
    end

    VRService.Changed:Connect(onVREnabled)
    onVREnabled("VREnabled")

    for j = 1, u551 do
        u528.Steps[j].InputBegan:Connect(function(a1) -- Line: 2399; upvalues: mouseDownFunc (val), j (val)
            mouseDownFunc(a1, j)
        end)

        u528.Steps[j].InputEnded:Connect(function(a1) -- Line: 2402; upvalues: u635 (ref), u830 (ref)
            local v1

            if not u635 then
                return
            end

            if a1 then
                v1 = true

                if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    v1 = true

                    if a1.UserInputType ~= Enum.UserInputType.Touch then
                        v1 = false

                        if a1.UserInputType == Enum.UserInputType.Gamepad1 then
                            v1 = a1.KeyCode == Enum.KeyCode.ButtonA
                        end
                    end
                end
            else
                v1 = false
            end

            if not v1 then
                return
            end

            u830 = 0
        end)
    end

    u528.SliderFrame.InputBegan:Connect(function(a1)
        -- Line: 2407
        -- upvalues: VRService (upval), GuiService (upval), u528 (val), mouseDownFunc (val), u932 (ref)
        if not VRService.VREnabled then
            mouseDownFunc(a1, u932)
            return
        end

        local SelectedCoreObject = GuiService.SelectedCoreObject

        if SelectedCoreObject and SelectedCoreObject:IsDescendantOf(u528.SliderFrame.Parent) then
            mouseDownFunc(a1, u932)
        end
    end)

    u528.SliderFrame.InputEnded:Connect(function(a1)
        -- Line: 2416
        -- upvalues: VRService (upval), GuiService (upval), u528 (val), u635 (ref), u830 (ref)
        local v1

        if not VRService.VREnabled then
            if not u635 then
                return
            end

            if a1 then
                v1 = true

                if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    v1 = true

                    if a1.UserInputType ~= Enum.UserInputType.Touch then
                        v1 = false

                        if a1.UserInputType == Enum.UserInputType.Gamepad1 then
                            v1 = a1.KeyCode == Enum.KeyCode.ButtonA
                        end
                    end
                end
            else
                v1 = false
            end

            if not v1 then
                return
            end

            u830 = 0

            return
        end

        local SelectedCoreObject = GuiService.SelectedCoreObject

        if SelectedCoreObject and SelectedCoreObject:IsDescendantOf(u528.SliderFrame.Parent) then
            if not u635 then
                return
            end

            if a1 then
                v1 = true

                if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    v1 = true

                    if a1.UserInputType ~= Enum.UserInputType.Touch then
                        v1 = false

                        if a1.UserInputType == Enum.UserInputType.Gamepad1 then
                            v1 = a1.KeyCode == Enum.KeyCode.ButtonA
                        end
                    end
                end
            else
                v1 = false
            end

            if not v1 then
                return
            end

            u830 = 0
        end
    end)

    local function u944() -- Line: 2426; upvalues: u689 (ref), setCurrentStep (val), u932 (ref), u830 (ref)
        if u689 == nil then
            return
        end

        if 0.2 <= tick() - u689 then
            setCurrentStep(u932 + u830)
        end
    end

    local u950 = true
    local u951 = {
        [Enum.KeyCode.Thumbstick1] = true,
        [Enum.KeyCode.DPadLeft] = -1,
        [Enum.KeyCode.DPadRight] = 1,
        [Enum.KeyCode.Left] = -1,
        [Enum.KeyCode.Right] = 1,
        [Enum.KeyCode.A] = -1,
        [Enum.KeyCode.D] = 1,
        [Enum.KeyCode.ButtonA] = true,
    }

    UserInputService.InputBegan:Connect(function(a1)
        -- Line: 2452
        -- upvalues: u635 (ref), u950 (ref), GuiService (upval), u528 (val), FFlagUIScaleSliderImprovements (upval)
        -- upvalues: u712 (ref), u951 (val), u805 (ref), u735 (ref), u758 (val), u932 (ref), BindableEvent (val)
        -- upvalues: u830 (ref), setCurrentStep (val)
        if not u635 or not u950 then
            return
        end

        if a1.UserInputType ~= Enum.UserInputType.Gamepad1
            and a1.UserInputType ~= Enum.UserInputType.Keyboard then
            return
        end

        local SelectedCoreObject = GuiService.SelectedCoreObject

        if SelectedCoreObject and SelectedCoreObject:IsDescendantOf(u528.SliderFrame.Parent) then
            if FFlagUIScaleSliderImprovements and u712 and u951[a1.KeyCode] then
                u712 = false
                u805 = nil

                if u735 then
                    u735 = false

                    if not u758 then
                        BindableEvent:Fire(u932)
                    else
                        u758:fire(u932)
                    end
                end
            end

            if u951[a1.KeyCode] == -1 then
                u830 = -1
                setCurrentStep(u932 - 1)

                return
            end

            if u951[a1.KeyCode] == 1 then
                u830 = 1
                setCurrentStep(u932 + 1)
            end
        end
    end)

    UserInputService.InputEnded:Connect(function(a1)
        -- Line: 2484
        -- upvalues: u635 (ref), GuiService (upval), u528 (val), u951 (val), u830 (ref)
        if not u635 then
            return
        end

        if a1.UserInputType ~= Enum.UserInputType.Gamepad1
            and a1.UserInputType ~= Enum.UserInputType.Keyboard then
            return
        end

        local SelectedCoreObject = GuiService.SelectedCoreObject

        if SelectedCoreObject and SelectedCoreObject:IsDescendantOf(u528.SliderFrame.Parent) then
            if u951[a1.KeyCode] then
                u830 = 0
            end
        end
    end)

    UserInputService.InputChanged:Connect(function(a1)
        -- Line: 2505
        -- upvalues: u635 (ref), u830 (ref), u950 (ref), GuiService (upval), u528 (val), setCurrentStep (val)
        -- upvalues: u932 (ref)
        if not u635 or not u950 then
            u830 = 0
            return
        end

        if a1.UserInputType ~= Enum.UserInputType.Gamepad1 then
            return
        end

        local SelectedCoreObject = GuiService.SelectedCoreObject

        if SelectedCoreObject and SelectedCoreObject:IsDescendantOf(u528.SliderFrame.Parent) then
            if a1.KeyCode ~= Enum.KeyCode.Thumbstick1 then
                return
            end

            if 0.8 < a1.Position.X and 0 < a1.Delta.X and u830 ~= 1 then
                u830 = 1
                setCurrentStep(u932 + 1)

                return
            end

            if a1.Position.X < -0.8 and a1.Delta.X < 0 and u830 ~= -1 then
                u830 = -1
                setCurrentStep(u932 - 1)

                return
            end

            if (math.abs(a1.Position.X)) < 0.8 then
                u830 = 0
            end
        end
    end)

    local u1001 = false
    GuiService.Changed:Connect(function(a1)
        -- Line: 2546
        -- upvalues: GuiService (upval), u528 (val), u1001 (ref), u689 (ref), RunService (upval), u1029 (val)
        -- upvalues: u944 (val)
        if a1 ~= "SelectedCoreObject" then
            return
        end

        local SelectedCoreObject = GuiService.SelectedCoreObject

        if not (SelectedCoreObject and SelectedCoreObject:IsDescendantOf(u528.SliderFrame.Parent)) then
            if u1001 then
                u1001 = false
                RunService:UnbindFromRenderStep(u1029)
            end

            return
        end

        if u1001 then
            return
        end

        u1001 = true
        u689 = tick()

        RunService:BindToRenderStep(u1029, Enum.RenderPriority.Input.Value + 1, u944)
    end)

    u528.SliderFrame.AncestryChanged:Connect(function(a1, a2) -- Line: 2567; upvalues: u950 (ref)
        u950 = a2
    end)

    setCurrentStep(u932)

    return u528
end

local u336 = 50

if u223 then
    u336 = 90
end

local u337 = {}

local function AddNewRow(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 2582
    -- upvalues: u337 (val), Create (val), u336 (ref), u242 (val), Theme (val), u223 (val), GuiService (val), u232 (val)
    -- upvalues: CreateNewSlider (val), CreateSelector (val), CreateDropDown (val), VRService (val)
    -- upvalues: UserInputService (val), CoreGui (val)
    local u259, v1
    local v2 = 0
    local v3 = a3 ~= "TextBox"

    if u337[a1] then
        v2 = u337[a1]
    end

    local ImageButton = Create("ImageButton")
    local v4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Image = "rbxasset://textures/ui/VR/rectBackgroundWhite.png",
        ImageTransparency = 1,
        Active = false,
        AutoButtonColor = false,
        ZIndex = 2,
        Selectable = false,
        Name = a2 .. "Frame",
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(2, 2, 18, 18),
        Size = UDim2.new(1, 0, 0, u336),
    }
    v4.AutomaticSize = if a7 then
        Enum.AutomaticSize.Y
    else
        if a8 then
            Enum.AutomaticSize.Y
        else
            if not a9 then nil else Enum.AutomaticSize.Y
    v4.Position = UDim2.new(0, 0, 0, v2)
    v4.SelectionImageObject = u242
    v4.Parent = a1.Page
    local u70 = ImageButton(v4)
    u70.BackgroundColor3 = Theme.color("RowFrameBackground")
    u70.ImageColor3 = u70.BackgroundColor3

    Create("UICorner")({CornerRadius = Theme.DefaultCornerRadius, Parent = u70})

    if u70 and a6 then
        u70.Position = UDim2.new(u70.Position.X.Scale, u70.Position.X.Offset, u70.Position.Y.Scale, u70.Position.Y.Offset + a6)
    end

    if not a7 then
        u259 = Create("TextLabel")({
            TextWrapped = true,
            BackgroundTransparency = 1,
            ZIndex = 2,
            Name = a2 .. "Label",
            Text = a2,
            Font = Theme.font(Enum.Font.SourceSansBold, "UtilityRow"),
            TextSize = Theme.textSize(16, "UtilityRow"),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(0.4, -20, 1, 0),
            Position = UDim2.new(0, 10, 0, 0),
            Parent = u70,
        })
        Create("UIPadding")({
            Name = a2 .. "UIPadding",
            PaddingBottom = UDim.new(0, 10),
            PaddingTop = UDim.new(0, 10),
            Parent = u259,
        })
    else
        local v5 = Create("Frame")({
            BackgroundTransparency = 1,
            Name = a2 .. "RowLabelAndDescriptionFrame",
            Position = UDim2.new(0, 10, 0, 0),
            Size = UDim2.new(0.4, -20, 0, 50),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = u70,
        })
        u259 = Create("TextLabel")({
            BackgroundTransparency = 1,
            TextWrapped = true,
            ZIndex = 2,
            LayoutOrder = 1,
            Name = a2 .. "Label",
            Text = a2,
            Font = Theme.font(Enum.Font.SourceSansBold, "UtilityRow"),
            TextSize = Theme.textSize(16, "UtilityRow"),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = v5,
        })

        Create("TextLabel")({
            TextTransparency = 0.25,
            TextWrapped = true,
            BackgroundTransparency = 1,
            ZIndex = 2,
            LayoutOrder = 2,
            Name = a2 .. "Description",
            Text = a7,
            Font = Theme.font(Enum.Font.SourceSans, "UtilityRow"),
            TextSize = Theme.textSize(18, "UtilityRow"),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = v5,
        })

        Create("UIListLayout")({
            Name = a2 .. "UIListLayout",
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8),
            Parent = v5,
        })

        Create("UIPadding")({
            Name = a2 .. "UIListLayout",
            PaddingBottom = UDim.new(0, 10),
            PaddingTop = UDim.new(0, 10),
            Parent = v5,
        })
    end

    if not v3 then
        u259.Text = ""
    end

    local function onResized(a1, a2) -- Line: 2729; upvalues: u259 (ref), Theme (upval), u223 (upval)
        if a2 then
            u259.TextSize = Theme.textSize(16, "UtilityRow")
            return
        end

        local v1 = u259
        local v2 = u223 and Theme.textSize(36) or Theme.textSize(24, "UtilityText")
        v1.TextSize = v2
    end

    if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)
    end

    local HardwareSafeViewport_2 = if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)

    if not (HardwareSafeViewport_2.X < HardwareSafeViewport_2.Y) then
        v1 = u223 and Theme.textSize(36) or Theme.textSize(24, "UtilityText")
        u259.TextSize = v1
    else
        u259.TextSize = Theme.textSize(16, "UtilityRow")
    end

    u232[u70] = onResized

    if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)
    end

    local HardwareSafeViewport_4 = if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)

    if not (HardwareSafeViewport_4.X < HardwareSafeViewport_4.Y) then
        local v6 = u223 and Theme.textSize(36) or Theme.textSize(24, "UtilityText")
        u259.TextSize = v6
    else
        u259.TextSize = Theme.textSize(16, "UtilityRow")
    end

    local SliderFrame = nil
    local u687 = nil

    if a3 == "Slider" then
        u687 = CreateNewSlider(a4, a5, nil, a8, a9)
        u687.SliderFrame.Parent = u70
        SliderFrame = u687.SliderFrame
    elseif a3 == "Selector" then
        u687 = CreateSelector(a4, a5)
        u687.SelectorFrame.Parent = u70
        SliderFrame = u687.SelectorFrame
    elseif a3 == "DropDown" then
        u687 = CreateDropDown(a4, a5, a1.HubRef)
        u687.DropDownFrame.Parent = u70
        SliderFrame = u687.DropDownFrame
    elseif a3 == "TextBox" then
        v1 = Create("ImageLabel")({Image = "", BackgroundTransparency = 1})
        u687 = {HubRef = nil}
        local u618 = Create("TextBox")({
            BorderSizePixel = 0,
            TextWrapped = true,
            ZIndex = 2,
            ClearTextOnFocus = false,
            AnchorPoint = Vector2.new(1, 0.5),
            Size = UDim2.new(0.6, 0, 1, 0),
            Position = UDim2.new(1, 0, 0.5, 0),
            Text = a2,
            TextColor3 = Color3.fromRGB(49, 49, 49),
            BackgroundTransparency = Theme.transparency("ControlInputBackground", 0.5),
            TextYAlignment = Enum.TextYAlignment.Top,
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = Theme.font(Enum.Font.SourceSans, "UtilityText"),
            TextSize = Theme.textSize(24, "UtilityText"),
            SelectionImageObject = v1,
            Interactable = a10,
            Parent = u70,
        })
        SliderFrame = u618

        u618.Focused:Connect(function()
            -- Line: 2784
            -- upvalues: VRService (upval), UserInputService (upval), GuiService (upval), u618 (val), a2 (val)
            if if not VRService.VREnabled then
                if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    true
                else
                    if UserInputService.GamepadEnabled then true else false
            else
                false then
                GuiService.SelectedCoreObject = u618
            end

            if u618.Text == a2 then
                u618.Text = ""
            end
        end)

        if a6 then
            u618.Position = UDim2.new(u618.Position.X.Scale, u618.Position.X.Offset, u618.Position.Y.Scale, u618.Position.Y.Offset + a6)
        end

        SliderFrame.SelectionGained:Connect(function()
            -- Line: 2802
            -- upvalues: VRService (upval), UserInputService (upval), u618 (val), Theme (upval), u687 (ref)
            -- upvalues: SliderFrame (ref)
            if if not VRService.VREnabled then
                if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    true
                else
                    if UserInputService.GamepadEnabled then true else false
            else
                false then
                u618.BackgroundTransparency = Theme.transparency("ControlInputBackground", 0.1)

                if u687.HubRef then
                    local v1 = SliderFrame
                    u687.HubRef:ScrollToFrame(v1)
                end
            end
        end)

        SliderFrame.SelectionLost:Connect(function()
            -- Line: 2811
            -- upvalues: VRService (upval), UserInputService (upval), u618 (val), Theme (upval)
            if if not VRService.VREnabled then
                if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    true
                else
                    if UserInputService.GamepadEnabled then true else false
            else
                false then
                u618.BackgroundTransparency = Theme.transparency("ControlInputBackground", 0.5)
            end
        end)

        u618.MouseEnter:Connect(function()
            -- Line: 2817
            -- upvalues: CoreGui (upval), SliderFrame (ref), VRService (upval), UserInputService (upval), a1 (val)
            -- upvalues: GuiService (upval)
            local DropDownFullscreenFrame = CoreGui.RobloxGui:FindFirstChild("DropDownFullscreenFrame")

            if DropDownFullscreenFrame and DropDownFullscreenFrame.Visible then
                return
            end

            local v1 = SliderFrame

            if v1 and v1.Visible and 1 < v1.ZIndex then
                if (if not VRService.VREnabled then
                        if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                            true
                        else
                            if UserInputService.GamepadEnabled then true else false
                    else
                        false)
                    and a1.Active then
                    GuiService.SelectedCoreObject = v1
                end
            end
        end)

        UserInputService.InputBegan:Connect(function(a1)
            -- Line: 2835
            -- upvalues: GuiService (upval), SliderFrame (ref), u618 (val)
            if a1.UserInputState == Enum.UserInputState.Begin
                and a1.KeyCode == Enum.KeyCode.Return
                and GuiService.SelectedCoreObject == SliderFrame then
                u618:CaptureFocus()
            end
        end)
    elseif a3 == "TextEntry" then
        v1 = Create("ImageLabel")({Image = "", BackgroundTransparency = 1})
        u687 = {HubRef = nil}
        local u726 = Create("TextBox")({
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextWrapped = false,
            ZIndex = 2,
            ClearTextOnFocus = false,
            AnchorPoint = Vector2.new(1, 0.5),
            Size = UDim2.new(0.4, -10, 0, 40),
            Position = UDim2.new(1, 0, 0.5, 0),
            Text = a2,
            TextColor3 = Color3.fromRGB(178, 178, 178),
            TextYAlignment = Enum.TextYAlignment.Center,
            TextXAlignment = Enum.TextXAlignment.Center,
            Font = Theme.font(Enum.Font.SourceSans, "UtilityText"),
            TextSize = Theme.textSize(24, "UtilityText"),
            SelectionImageObject = v1,
            Parent = u70,
        })
        SliderFrame = u726

        u726.Focused:Connect(function()
            -- Line: 2876
            -- upvalues: VRService (upval), UserInputService (upval), GuiService (upval), u726 (val), a2 (val)
            if if not VRService.VREnabled then
                if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    true
                else
                    if UserInputService.GamepadEnabled then true else false
            else
                false then
                GuiService.SelectedCoreObject = u726
            end

            if u726.Text == a2 then
                u726.Text = ""
            end
        end)

        if a6 then
            u726.Position = UDim2.new(u726.Position.X.Scale, u726.Position.X.Offset, u726.Position.Y.Scale, u726.Position.Y.Offset + a6)
        end

        SliderFrame.SelectionGained:Connect(function()
            -- Line: 2894
            -- upvalues: VRService (upval), UserInputService (upval), u726 (val), u687 (ref), SliderFrame (ref)
            if if not VRService.VREnabled then
                if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    true
                else
                    if UserInputService.GamepadEnabled then true else false
            else
                false then
                u726.BackgroundTransparency = 0.8

                if u687.HubRef then
                    local v1 = SliderFrame
                    u687.HubRef:ScrollToFrame(v1)
                end
            end
        end)

        SliderFrame.SelectionLost:Connect(function()
            -- Line: 2903
            -- upvalues: VRService (upval), UserInputService (upval), u726 (val)
            if if not VRService.VREnabled then
                if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    true
                else
                    if UserInputService.GamepadEnabled then true else false
            else
                false then
                u726.BackgroundTransparency = 1
            end
        end)

        u70.MouseEnter:Connect(function()
            -- Line: 2909
            -- upvalues: CoreGui (upval), SliderFrame (ref), VRService (upval), UserInputService (upval), a1 (val)
            -- upvalues: GuiService (upval)
            local DropDownFullscreenFrame = CoreGui.RobloxGui:FindFirstChild("DropDownFullscreenFrame")

            if DropDownFullscreenFrame and DropDownFullscreenFrame.Visible then
                return
            end

            local v1 = SliderFrame

            if v1 and v1.Visible and 1 < v1.ZIndex then
                if (if not VRService.VREnabled then
                        if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                            true
                        else
                            if UserInputService.GamepadEnabled then true else false
                    else
                        false)
                    and a1.Active then
                    GuiService.SelectedCoreObject = v1
                end
            end
        end)

        function u687.SetZIndex(a1, a2) -- Line: 2938; upvalues: u726 (val)
            u726.ZIndex = a2
        end

        function u687.SetInteractable(a1, a2) -- Line: 2942; upvalues: u726 (val)
            u726.Selectable = a2

            if not a2 then
                u726.TextColor3 = Color3.fromRGB(49, 49, 49)
                u726.ZIndex = 1

                return
            end

            u726.TextColor3 = Color3.fromRGB(178, 178, 178)
            u726.ZIndex = 2
        end

        function u687.SetValue(a1, a2) -- Line: 2953; upvalues: u726 (val)
            u726.Text = a2
        end

        local BindableEvent = Instance.new("BindableEvent")
        BindableEvent.Name = "ValueChanged"

        u726.FocusLost:Connect(function() -- Line: 2960; upvalues: BindableEvent (val), u726 (val)
            BindableEvent:Fire(u726.Text)
        end)

        u687.ValueChanged = BindableEvent.Event
        UserInputService.InputBegan:Connect(function(a1)
            -- Line: 2927
            -- upvalues: GuiService (upval), SliderFrame (ref), u726 (val)
            if a1.UserInputState == Enum.UserInputState.Begin
                and a1.KeyCode == Enum.KeyCode.Return
                and GuiService.SelectedCoreObject == SliderFrame then
                u726:CaptureFocus()
            end
        end)
    end

    u687.Name = a2 .. "ValueChanger"
    local SetAutoLocalize = u687.SetAutoLocalize

    function u687.SetAutoLocalize(a1, a2) -- Line: 2972; upvalues: u70 (ref), SetAutoLocalize (val)
        u70.AutoLocalize = a2

        if SetAutoLocalize then
            SetAutoLocalize(a1, a2)
        end
    end

    v2 = v2 + u336

    if a6 then
        v2 = v2 + a6
    end

    u337[a1] = v2

    if v3 then
        u70.MouseEnter:Connect(function()
            -- Line: 2987
            -- upvalues: CoreGui (upval), u687 (ref), VRService (upval), UserInputService (upval), a1 (val)
            -- upvalues: GuiService (upval)
            local DropDownFullscreenFrame = CoreGui.RobloxGui:FindFirstChild("DropDownFullscreenFrame")

            if DropDownFullscreenFrame and DropDownFullscreenFrame.Visible then
                return
            end

            local SliderFrame = u687.SliderFrame or u687.SliderFrame or u687.DropDownFrame
                or u687.SelectorFrame

            if SliderFrame and SliderFrame.Visible and 1 < SliderFrame.ZIndex then
                if (if not VRService.VREnabled then
                        if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                            true
                        else
                            if UserInputService.GamepadEnabled then true else false
                    else
                        false)
                    and a1.Active then
                    GuiService.SelectedCoreObject = SliderFrame
                end
            end
        end)

        VRService.Changed:Connect(function(a1)
            -- Line: 3017
            -- upvalues: VRService (upval), u70 (ref), SliderFrame (ref), GuiService (upval), Theme (upval)
            if a1 == "VREnabled" then
                if VRService.VREnabled then
                    u70.Selectable = true
                    u70.Active = true
                    SliderFrame.Active = true

                    GuiService.Changed:Connect(function(a1)
                        -- Line: 3023
                        -- upvalues: GuiService (upval), u70 (upval), Theme (upval)
                        if a1 == "SelectedCoreObject" then
                            local SelectedCoreObject = GuiService.SelectedCoreObject

                            if SelectedCoreObject then
                                if SelectedCoreObject ~= u70 and not SelectedCoreObject:IsDescendantOf(u70) then
                                    u70.ImageTransparency = 1
                                    u70.BackgroundTransparency = 1

                                    return
                                end

                                u70.ImageTransparency = Theme.transparency("RowFrameBackground", 0.5)
                                u70.BackgroundTransparency = 1

                                return
                            end

                            u70.ImageTransparency = 1
                            u70.BackgroundTransparency = 1
                        end
                    end)

                    return
                end

                u70.Selectable = false
                u70.Active = false
            end
        end)

        if not VRService.VREnabled then
            u70.Selectable = false
            u70.Active = false
        else
            u70.Selectable = true
            u70.Active = true
            SliderFrame.Active = true

            GuiService.Changed:Connect(function(a1)
                -- Line: 3023
                -- upvalues: GuiService (upval), u70 (ref), Theme (upval)
                if a1 == "SelectedCoreObject" then
                    local SelectedCoreObject = GuiService.SelectedCoreObject

                    if SelectedCoreObject then
                        if SelectedCoreObject ~= u70 and not SelectedCoreObject:IsDescendantOf(u70) then
                            u70.ImageTransparency = 1
                            u70.BackgroundTransparency = 1

                            return
                        end

                        u70.ImageTransparency = Theme.transparency("RowFrameBackground", 0.5)
                        u70.BackgroundTransparency = 1

                        return
                    end

                    u70.ImageTransparency = 1
                    u70.BackgroundTransparency = 1
                end
            end)
        end

        SliderFrame.SelectionGained:Connect(function()
            -- Line: 3044
            -- upvalues: VRService (upval), UserInputService (upval), u70 (ref), Theme (upval), u687 (ref)
            if if not VRService.VREnabled then
                if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    true
                else
                    if UserInputService.GamepadEnabled then true else false
            else
                false then
                if not VRService.VREnabled then
                    u70.ImageTransparency = 1
                    u70.BackgroundTransparency = Theme.transparency("RowFrameBackground", 0.5)
                else
                    u70.ImageTransparency = 0.5
                    u70.BackgroundTransparency = 1
                end

                if u687.HubRef then
                    local v1 = u70
                    u687.HubRef:ScrollToFrame(v1)
                end
            end
        end)

        SliderFrame.SelectionLost:Connect(function()
            -- Line: 3059
            -- upvalues: VRService (upval), UserInputService (upval), u70 (ref)
            if if not VRService.VREnabled then
                if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    true
                else
                    if UserInputService.GamepadEnabled then true else false
            else
                false then
                u70.ImageTransparency = 1
                u70.BackgroundTransparency = 1
            end
        end)
    end

    a1:AddRow(u70, u259, u687, a6, false)

    u687.Selection = SliderFrame
    local v7 = u687

    return u70, u259, v7
end

local function AddNewRowObject(a1, a2, a3, a4, a5, a6)
    -- Line: 3074
    -- upvalues: u337 (val), Create (val), u336 (ref), u242 (val), Theme (val)
    -- upvalues: FFlagEnablePioneerIGMAccountSection (val), u223 (val), u232 (val), GuiService (val), VRService (val)
    local u218
    local v1 = 0

    if u337[a1] then
        v1 = u337[a1]
    end

    local u43 = Create("ImageButton")({
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Image = "rbxasset://textures/ui/VR/rectBackgroundWhite.png",
        ImageTransparency = 1,
        Active = false,
        AutoButtonColor = false,
        ZIndex = 2,
        Selectable = false,
        Name = a2 .. "Frame",
        AutomaticSize = Enum.AutomaticSize.Y,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(10, 10, 10, 10),
        Size = UDim2.new(1, 0, 0, u336),
        Position = UDim2.new(0, 0, 0, v1),
        SelectionImageObject = u242,
        Parent = a1.Page,
    })
    u43.BackgroundColor3 = Theme.color("RowFrameBackground")
    u43.ImageColor3 = u43.BackgroundColor3

    u43.SelectionGained:Connect(function() -- Line: 3109; upvalues: u43 (val), Theme (upval)
        u43.BackgroundTransparency = Theme.transparency("RowFrameBackground", 0.5)
    end)

    u43.SelectionLost:Connect(function() -- Line: 3112; upvalues: u43 (val)
        u43.BackgroundTransparency = 1
    end)

    local UICorner = Create("UICorner")
    local v2 = {CornerRadius = Theme.DefaultCornerRadius, Parent = u43}

    UICorner(v2)

    if not FFlagEnablePioneerIGMAccountSection or not a6 then
        u218 = Create("TextLabel")({
            TextWrapped = true,
            BackgroundTransparency = 1,
            ZIndex = 2,
            Name = a2 .. "Label",
            Text = a2,
            Font = Theme.font(Enum.Font.SourceSansBold, "UtilityRow"),
            TextSize = Theme.textSize(16, "UtilityRow"),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(0.4, -20, 1, 0),
            Position = UDim2.new(0, 10, 0, 0),
            Parent = u43,
        })
        Create("UIPadding")({
            Name = a2 .. "UIPadding",
            PaddingBottom = UDim.new(0, 10),
            PaddingTop = UDim.new(0, 10),
            Parent = u218,
        })
    else
        v2 = Create("Frame")({
            BackgroundTransparency = 1,
            Name = a2 .. "RowLabelAndDescriptionFrame",
            Position = UDim2.new(0, 10, 0, 0),
            Size = UDim2.new(0.4, -20, 0, 50),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = u43,
        })
        u218 = Create("TextLabel")({
            BackgroundTransparency = 1,
            TextWrapped = true,
            ZIndex = 2,
            LayoutOrder = 1,
            Name = a2 .. "Label",
            Text = a2,
            Font = Theme.font(Enum.Font.SourceSansBold, "UtilityRow"),
            TextSize = Theme.textSize(16, "UtilityRow"),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = v2,
        })

        Create("TextLabel")({
            TextTransparency = 0.25,
            TextWrapped = true,
            BackgroundTransparency = 1,
            ZIndex = 2,
            LayoutOrder = 2,
            Name = a2 .. "Description",
            Text = a6,
            Font = Theme.font(Enum.Font.SourceSans, "UtilityRow"),
            TextSize = Theme.textSize(18, "UtilityRow"),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = v2,
        })

        Create("UIListLayout")({
            Name = a2 .. "UIListLayout",
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8),
            Parent = v2,
        })

        Create("UIPadding")({
            Name = a2 .. "UIPadding",
            PaddingBottom = UDim.new(0, 10),
            PaddingTop = UDim.new(0, 10),
            Parent = v2,
        })
    end

    local function onResized(a1, a2) -- Line: 3204; upvalues: a5 (val), u218 (ref), Theme (upval), u223 (upval)
        if a5 then
            UDim2.new(0, 200, 1, 0)
        end

        if a2 then
            u218.TextSize = Theme.textSize(16, "UtilityRow")
            return
        end

        local v1 = u218
        local v2 = u223 and Theme.textSize(36) or Theme.textSize(24, "UtilityText")
        v1.TextSize = v2
    end

    u232[u43] = onResized
    local HardwareSafeViewport = if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)
    local HardwareSafeViewport_2 = if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)

    onResized(HardwareSafeViewport, HardwareSafeViewport_2.X < HardwareSafeViewport_2.Y)

    if a4 then
        u43.Position = UDim2.new(u43.Position.X.Scale, u43.Position.X.Offset, u43.Position.Y.Scale, u43.Position.Y.Offset + a4)
    end

    v1 = v1 + u336

    if a4 then
        v1 = v1 + a4
    end

    u337[a1] = v1
    u43.MouseEnter:Connect(function() -- Line: 3232; upvalues: u43 (val), GuiService (upval)
        if u43.Visible then
            GuiService.SelectedCoreObject = u43
        end
    end)

    a3.SelectionImageObject = u242
    a3.SelectionGained:Connect(function() -- Line: 3241; upvalues: VRService (upval), u43 (val), Theme (upval)
        if VRService.VREnabled then
            u43.ImageTransparency = Theme.transparency("RowFrameBackground", 0.5)
            u43.BackgroundTransparency = 1

            return
        end

        u43.ImageTransparency = 1
        u43.BackgroundTransparency = Theme.transparency("RowFrameBackground", 0.5)
    end)

    a3.SelectionLost:Connect(function() -- Line: 3250; upvalues: u43 (val)
        u43.ImageTransparency = 1
        u43.BackgroundTransparency = 1
    end)

    a3.Parent = u43
    a1:AddRow(u43, u218, a3, a4, true)

    return u43
end

local u356 = {}

function u356.GetEaseLinear(a1) -- Line: 3264; upvalues: Linear (val)
    return Linear
end

function u356.GetEaseOutQuad(a1) -- Line: 3267; upvalues: EaseOutQuad (val)
    return EaseOutQuad
end

function u356.GetEaseInOutQuad(a1) -- Line: 3270; upvalues: EaseInOutQuad (val)
    return EaseInOutQuad
end

function u356.CreateNewSlider(a1, a2, a3, a4, a5, a6) -- Line: 3274; upvalues: CreateNewSlider (val)
    return CreateNewSlider(a2, a3, a4, a5, a6)
end

function u356.CreateNewSelector(a1, a2, a3) -- Line: 3278; upvalues: CreateSelector (val)
    return (CreateSelector(a2, a3))
end

function u356.CreateNewDropDown(a1, a2, a3) -- Line: 3282; upvalues: CreateDropDown (val)
    return (CreateDropDown(a2, a3, nil))
end

function u356.AddNewRow(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11) -- Line: 3286; upvalues: AddNewRow (val)
    return AddNewRow(a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
end

function u356.AddNewRowObject(a1, a2, a3, a4, a5, a6, a7) -- Line: 3312; upvalues: AddNewRowObject (val)
    return (AddNewRowObject(a2, a3, a4, a5, a6, a7))
end

function u356.ShowAlert(a1, a2, a3, a4, a5, a6) -- Line: 3323; upvalues: ShowAlert (val)
    ShowAlert(a2, a3, a4, a5, a6)
end

function u356.IsSmallTouchScreen(a1) -- Line: 3327; upvalues: GuiService (val), UserInputService (val)
    local HardwareSafeViewport = if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)
    local TouchEnabled = UserInputService.TouchEnabled

    if TouchEnabled then
        TouchEnabled = true

        if not (HardwareSafeViewport.Y < 500) then
            TouchEnabled = HardwareSafeViewport.X < 700
        end
    end

    return TouchEnabled
end

function u356.IsPortrait(a1) -- Line: 3331; upvalues: GuiService (val)
    local HardwareSafeViewport = if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)
    return HardwareSafeViewport.X < HardwareSafeViewport.Y
end

local function isUsingGamepad() -- Line: 3335; upvalues: u266 (val), UserInputService (val)
    return u266[UserInputService:GetLastInputType()] or false
end

function u356.IsUsingGamepad(a1) -- Line: 3339; upvalues: u266 (val), UserInputService (val)
    return u266[UserInputService:GetLastInputType()] or false
end

function u356.MakeStyledButton(a1, a2, a3, a4, a5, a6, a7) -- Line: 3343; upvalues: MakeButton (val)
    return MakeButton(a2, a3, a4, a5, a6, a7)
end

function u356.MakeStyledImageButton(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 3347; upvalues: MakeImageButton (val)
    return MakeImageButton(a2, a3, a4, a5, a6, a7, a8, a9)
end

function u356.AddButtonRow(a1, a2, a3, a4, a5, a6, a7) -- Line: 3351; upvalues: AddButtonRow (val)
    return AddButtonRow(a2, a3, a4, a5, a6, a7)
end

function u356.MakeFocusState(a1, a2, a3) -- Line: 3355; upvalues: MakeRoundedRectFocusState (val)
    return MakeRoundedRectFocusState(a2, a3)
end

function u356.CreateSignal(a1) -- Line: 3359; upvalues: CreateSignal (val)
    return (CreateSignal())
end

function u356.UsesSelectedObject(a1) -- Line: 3363; upvalues: VRService (val), UserInputService (val)
    if VRService.VREnabled then
        return false
    end

    if UserInputService.PreferredInput == Enum.PreferredInput.Touch
        and not UserInputService.GamepadEnabled then
        return false
    end

    return true
end

function u356.TweenProperty(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 3367
    return PropertyTweener(a2, a3, a4, a5, a6, a7, a8)
end

function u356.OnResized(a1, a2, a3) -- Line: 3371; upvalues: addOnResizedCallback (val)
    return addOnResizedCallback(a2, a3)
end

function u356.FireOnResized(a1) -- Line: 3375; upvalues: GuiService (val), u356 (val), u232 (val)
    local HardwareSafeViewport = if not _G.__TESTEZ_RUNNING_TEST__ then
        GuiService:GetHardwareSafeViewport()
    else
        Vector2.new(1024, 1024)
    local v1 = u356:IsPortrait()

    for k, v in pairs(u232) do
        v(HardwareSafeViewport, v1)
    end
end

function u356.Lerp(a1, a2, a3, a4) -- Line: 3386
    return (1 - a2) * a3 + a2 * a4
end

function u356.Round(a1, a2) -- Line: 3391
    return 0.5 <= a2 % 1 and math.ceil(a2) or math.floor(a2)
end

function u356.IsExperienceOlderThanOneWeek(a1, a2) -- Line: 3395; upvalues: Workspace (val)
    if a2 ~= nil and a2.Created ~= nil then
        local UnixTimestampMillis = (DateTime.fromIsoDate(a2.Created)).UnixTimestampMillis

        if 604800000 < Workspace:GetServerTimeNow() * 1000 - UnixTimestampMillis then
            return true
        end
    end

    return false
end

return u356