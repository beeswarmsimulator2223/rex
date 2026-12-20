-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.Healthbar3D
-- Decompile time: 16.26 ms

local RegisterHumanoid
local v1 = Color3.new(0.8941176470588236, 0.9254901960784314, 0.9647058823529412)
local u9 = Color3.new(1, 0.10980392156862745, 0)
local v2 = Color3.new(0.9803921568627451, 0.9215686274509803, 0)
local u19 = Color3.new(0.10588235294117647, 0.9882352941176471, 0.4196078431372549)
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local CorePackages = game:GetService("CorePackages")

CoreGui:WaitForChild("RobloxGui")

local Frame = Instance.new("Frame")
Frame.Name = "HealthbarContainer"
Frame.BackgroundTransparency = 1
Frame.Size = UDim2.new(1, 0, 1, 0)
local ImageLabel = Instance.new("ImageLabel")
ImageLabel.ImageColor3 = v1
ImageLabel.BackgroundTransparency = 1
ImageLabel.ScaleType = Enum.ScaleType.Slice
ImageLabel.SliceCenter = Rect.new(10, 10, 10, 10)
ImageLabel.Name = "HealthbarBack"
ImageLabel.Image = "rbxasset://textures/ui/VR/rectBackgroundWhite.png"
ImageLabel.Size = UDim2.new(1, 0, 0.3, 0)
ImageLabel.Position = UDim2.new(0, 0, 0.7, 0)
ImageLabel.Parent = Frame
local ImageLabel_2 = Instance.new("ImageLabel")
ImageLabel_2.ImageColor3 = u19
ImageLabel_2.BackgroundTransparency = 1
ImageLabel_2.ScaleType = Enum.ScaleType.Slice
ImageLabel_2.SliceCenter = Rect.new(10, 10, 10, 10)
ImageLabel_2.Size = UDim2.new(1, 0, 1, 0)
ImageLabel_2.Position = UDim2.new(0, 0, 0, 0)
ImageLabel_2.Name = "HealthbarFill"
ImageLabel_2.Image = "rbxasset://textures/ui/VR/rectBackgroundWhite.png"
ImageLabel_2.Parent = ImageLabel
local TextLabel = Instance.new("TextLabel")
TextLabel.Name = "PlayerName"
TextLabel.BackgroundTransparency = 1
TextLabel.TextColor3 = Color3.new(1, 1, 1)
TextLabel.Text = ""
TextLabel.Font = Enum.Font.SourceSansBold
TextLabel.FontSize = Enum.FontSize.Size24
TextLabel.TextXAlignment = Enum.TextXAlignment.Left
TextLabel.Size = UDim2.new(1, 0, 0, 14)
TextLabel.Parent = Frame

local function Color3ToVec3(a1) -- Line: 67
    return (Vector3.new(a1.r, a1.g, a1.b))
end

local function FindChildOfType(a1, a2) -- Line: 71
    for k, v in pairs(a1:GetChildren()) do
        if v:IsA(a2) then
            return v
        end
    end
end

local u132 = {}
local r = u9.r
local g = u9.g
u132[(Vector3.new(r, g, u9.b))] = 0.1
local r_2 = v2.r
local g_2 = v2.g
u132[(Vector3.new(r_2, g_2, v2.b))] = 0.5
local r_3 = u19.r
local g_3 = u19.g
u132[(Vector3.new(r_3, g_3, u19.b))] = 0.8

local function HealthbarColorTransferFunction(a1) -- Line: 87; upvalues: u9 (val), u19 (val), u132 (val)
    local v1, v2

    if a1 <= 0.1 then
        return u9
    end

    if a1 >= 0.8 then
        return u19
    end

    local v3 = Vector3.new(0, 0, 0)
    local v4 = 0

    for k, v in pairs(u132) do
        v1 = a1 - v

        if v1 == 0 then
            return Color3.new(k.x, k.y, k.z)
        end

        v2 = 1 / (v1 * v1)
        v3 = v3 + v2 * k
        v4 = v4 + v2
    end

    local v5 = v3 / v4

    return Color3.new(v5.x, v5.y, v5.z)
end

local function UpdateHealth(a1) -- Line: 113; upvalues: ImageLabel_2 (val), HealthbarColorTransferFunction (val)
    local v1 = a1.Health / a1.MaxHealth

    if v1 ~= v1 then
        v1 = 1
    end

    ImageLabel_2.ImageColor3 = HealthbarColorTransferFunction(v1)
    ImageLabel_2.Size = UDim2.new(v1, 0, 1, 0)
end

local u153 = nil
local u154 = nil

function RegisterHumanoid(a1)
    -- Line: 124
    -- upvalues: u154 (ref), u153 (ref), Players (val), RegisterHumanoid (val), ImageLabel_2 (val)
    -- upvalues: HealthbarColorTransferFunction (val)
    if u154 then
        u154:disconnect()

        u154 = nil
    end

    if u153 then
        u153:disconnect()

        u153 = nil
    end

    if a1 then
        u154 = a1.AncestryChanged:connect(function(a1_2, a2)
            -- Line: 135
            -- upvalues: Players (upval), a1 (val), RegisterHumanoid (upval)
            local LocalPlayer = Players.LocalPlayer

            if a1_2 == a1 then
                if not LocalPlayer or a2 ~= LocalPlayer.Character then
                    RegisterHumanoid(nil)
                end
            end
        end)
        u153 = a1.HealthChanged:connect(function()
            -- Line: 141
            -- upvalues: a1 (val), ImageLabel_2 (upval), HealthbarColorTransferFunction (upval)
            local v1 = a1.Health / a1.MaxHealth

            if v1 ~= v1 then
                v1 = 1
            end

            ImageLabel_2.ImageColor3 = HealthbarColorTransferFunction(v1)
            ImageLabel_2.Size = UDim2.new(v1, 0, 1, 0)
        end)
        local v1 = a1.Health / a1.MaxHealth

        if v1 ~= v1 then
            v1 = 1
        end

        ImageLabel_2.ImageColor3 = HealthbarColorTransferFunction(v1)
        ImageLabel_2.Size = UDim2.new(v1, 0, 1, 0)
    end
end

local function OnCharacterChildAdded(a1) -- Line: 146; upvalues: Players (val), RegisterHumanoid (val)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer and a1.Parent == LocalPlayer.Character and a1:IsA("Humanoid") then
        RegisterHumanoid(a1)
    end
end

local u157 = nil

local function OnCharacterAdded(a1)
    -- Line: 154
    -- upvalues: FindChildOfType (val), RegisterHumanoid (val), u157 (ref), OnCharacterChildAdded (val)
    local v1 = FindChildOfType(a1, "Humanoid")

    if v1 then
        RegisterHumanoid(v1)
    end

    if u157 then
        u157:disconnect()

        u157 = nil
    end

    u157 = a1.ChildAdded:connect(OnCharacterChildAdded)
end

local function OnPlayerAdded(a1)
    -- Line: 167
    -- upvalues: TextLabel (val), OnCharacterAdded (val), FindChildOfType (val), RegisterHumanoid (val), u157 (ref)
    -- upvalues: OnCharacterChildAdded (val)
    TextLabel.Text = a1.Name
    a1.CharacterAdded:connect(OnCharacterAdded)

    if a1.Character then
        local Character = a1.Character
        local v1 = FindChildOfType(Character, "Humanoid")

        if v1 then
            RegisterHumanoid(v1)
        end

        if u157 then
            u157:disconnect()

            u157 = nil
        end

        u157 = Character.ChildAdded:connect(OnCharacterChildAdded)
    end
end

if not Players.LocalPlayer then
    spawn(function()
        -- Line: 179
        -- upvalues: Players (val), TextLabel (val), OnCharacterAdded (val), FindChildOfType (val)
        -- upvalues: RegisterHumanoid (val), u157 (ref), OnCharacterChildAdded (val)
        while not Players.LocalPlayer do
            Players.ChildAdded:wait()
        end

        local LocalPlayer = Players.LocalPlayer
        TextLabel.Text = LocalPlayer.Name

        LocalPlayer.CharacterAdded:connect(OnCharacterAdded)

        if LocalPlayer.Character then
            local Character = LocalPlayer.Character
            local v1 = FindChildOfType(Character, "Humanoid")

            if v1 then
                RegisterHumanoid(v1)
            end

            if u157 then
                u157:disconnect()

                u157 = nil
            end

            u157 = Character.ChildAdded:connect(OnCharacterChildAdded)
        end
    end)
else
    local LocalPlayer = Players.LocalPlayer
    TextLabel.Text = LocalPlayer.Name

    LocalPlayer.CharacterAdded:connect(OnCharacterAdded)

    if LocalPlayer.Character then
        local Character = LocalPlayer.Character
        local v3 = FindChildOfType(Character, "Humanoid")

        if v3 then
            RegisterHumanoid(v3)
        end

        if u157 then
            u157:disconnect()

            u157 = nil
        end

        u157 = (Character.ChildAdded:connect(OnCharacterChildAdded))
    end
end

local u195 = {
    ModuleName = "Healthbar",
    KeepVRTopbarOpen = false,
    VRIsExclusive = false,
    VRClosesNonExclusive = false,
}
local u200 = nil
local u201 = nil
local u202 = nil

local function OnVREnabled(a1)
    -- Line: 195
    -- upvalues: UserInputService (val), CorePackages (val), ImageLabel (val), ImageLabel_2 (val), TextLabel (val)
    -- upvalues: StarterGui (val), u200 (ref), u201 (ref), u202 (ref), Frame (val), u195 (val)
    if a1 == "VREnabled" then
        if UserInputService.VREnabled then
            local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
            local Panel3D = require(CorePackages.Workspace.Packages.VrCommon).Panel3D
            local Healthbar = Panel3D.Get("Healthbar")

            Healthbar:ResizeStuds(1.5, 0.25, 128)

            Healthbar:SetType(
                Panel3D.Type.Fixed,
                {CFrame = CFrame.new(0, 0, -5)}
            )

            Healthbar:SetVisible(true)

            function Healthbar.PreUpdate(a1, a2, a3, a4, a5) -- Line: 207; upvalues: Panel3D (val), Healthbar (val)
                local Backpack = Panel3D.Get("Backpack") or Panel3D.Get("Topbar3D")
                local Topbar3D = Panel3D.Get("Topbar3D")

                if Backpack and Topbar3D then
                    local localCF = Backpack.localCF or CFrame.new()
                    a1.localCF = localCF
                        * CFrame.new(math.max(Topbar3D.width, Backpack.width) / 2 - Healthbar.width / 2 - 0.11, 0.25, 0.1)
                end
            end

            function Healthbar.CalculateTransparency(a1)
                -- Line: 217
                -- upvalues: Panel3D (val), ImageLabel (upval), ImageLabel_2 (upval), TextLabel (upval)
                local Backpack = Panel3D.Get("Backpack")
                local Topbar3D = Panel3D.Get("Topbar3D")
                local v1 = Topbar3D and Topbar3D:IsVisible() and Topbar3D:CalculateTransparency() or 1
                local v2 = math.min(Backpack and Backpack:IsVisible() and Backpack:CalculateTransparency() or 1, v1)
                ImageLabel.ImageTransparency = v2
                ImageLabel_2.ImageTransparency = v2
                TextLabel.TextTransparency = v2

                return v2
            end

            local u43 = false

            local function UpdateExclusivePanelOpen() -- Line: 232; upvalues: VRHub (val), u43 (ref)
                for k, v in pairs(VRHub:GetOpenedModules()) do
                    if v.VRIsExclusive then
                        u43 = true
                        return
                    end
                end

                u43 = false
            end

            local function CalculateVisibility() -- Line: 242; upvalues: StarterGui (upval), u43 (ref)
                return StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Health) and not u43
            end

            u200 = StarterGui.CoreGuiChangedSignal:connect(function()
                -- Line: 248
                -- upvalues: Healthbar (val), StarterGui (upval), u43 (ref)
                Healthbar:SetVisible(StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Health) and not u43)
            end)
            u201 = VRHub.ModuleOpened.Event:connect(function(a1)
                -- Line: 252
                -- upvalues: VRHub (val), u43 (ref), Healthbar (val), StarterGui (upval)
                for k, v in pairs(VRHub:GetOpenedModules()) do
                    if v.VRIsExclusive then
                        u43 = true
                        Healthbar:SetVisible(StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Health) and not u43)

                        return
                    end
                end

                u43 = false
                Healthbar:SetVisible(StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Health) and not u43)
            end)
            u202 = VRHub.ModuleClosed.Event:connect(function(a1)
                -- Line: 256
                -- upvalues: VRHub (val), u43 (ref), Healthbar (val), StarterGui (upval)
                for k, v in pairs(VRHub:GetOpenedModules()) do
                    if v.VRIsExclusive then
                        u43 = true
                        Healthbar:SetVisible(StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Health) and not u43)

                        return
                    end
                end

                u43 = false
                Healthbar:SetVisible(StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Health) and not u43)
            end)

            for k, v in pairs(VRHub:GetOpenedModules()) do
                if v.VRIsExclusive then
                    u43 = true
                    Healthbar:SetVisible(StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Health) and not u43)

                    Frame.Parent = Healthbar:GetGUI()
                    VRHub:RegisterModule(u195)

                    return
                end
            end

            u43 = false
            Healthbar:SetVisible(StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Health) and not u43)

            Frame.Parent = Healthbar:GetGUI()
            VRHub:RegisterModule(u195)

            return
        end

        if u200 then
            u200:disconnect()

            u200 = nil
        end

        if u201 then
            u201:disconnect()

            u201 = nil
        end

        if u202 then
            u202:disconnect()

            u202 = nil
        end

        Frame.Parent = nil
    end
end

UserInputService.Changed:connect(OnVREnabled)

if UserInputService.VREnabled then
    OnVREnabled("VREnabled")
end

return u195