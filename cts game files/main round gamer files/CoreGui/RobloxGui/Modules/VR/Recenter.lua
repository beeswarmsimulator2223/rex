-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.Recenter
-- Decompile time: 5.13 ms

local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

CoreGui:WaitForChild("RobloxGui")

local Panel3D = require(CorePackages.Workspace.Packages.VrCommon).Panel3D
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local u42 = false
local u43 = {ModuleName = "Recenter", KeepVRTopbarOpen = true, VRIsExclusive = true, VRClosesNonExclusive = false}

VRHub:RegisterModule(u43)

local RecenterCountdown = Panel3D.Get("RecenterCountdown")
RecenterCountdown:SetType(Panel3D.Type.HorizontalFollow)
RecenterCountdown:ResizeStuds(5, 3, 128)
RecenterCountdown:SetCanFade(false)

local u100 = Create("TextLabel")({
    BackgroundTransparency = 0.9,
    Text = "",
    TextScaled = true,
    Visible = true,
    Parent = RecenterCountdown:GetGUI(),
    Position = UDim2.new(0.5, -64, 0.5, -64),
    Size = UDim2.new(0, 128, 0, 128),
    BackgroundColor3 = Color3.new(0.2, 0.2, 0.2),
    TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.SourceSansBold,
})
Create("ImageLabel")({
    BackgroundTransparency = 1,
    Image = "rbxasset://textures/ui/VR/recenterFrame.png",
    Parent = RecenterCountdown:GetGUI(),
    Position = UDim2.new(0, 0, 0, 0),
    Size = UDim2.new(1, 0, 1, 0),
})

RecenterCountdown:SetVisible(false)

local u125 = false

local function cancelCountdown() -- Line: 55; upvalues: u125 (ref), RecenterCountdown (val)
    u125 = false
    RecenterCountdown:SetVisible(false)
end

VRHub.ModuleOpened.Event:connect(function(a1)
    -- Line: 60
    -- upvalues: u43 (val), VRHub (val), u125 (ref), RecenterCountdown (val)
    if a1 ~= u43.ModuleName and VRHub:GetModule(a1).VRIsExclusive then
        u125 = false
        RecenterCountdown:SetVisible(false)
    end
end)

function u43.SetVisible(a1, a2)
    -- Line: 69
    -- upvalues: u42 (ref), u125 (ref), RecenterCountdown (val), VRHub (val), u43 (val), ContextActionService (val)
    -- upvalues: u100 (val), UserInputService (val)
    if not a2 then
        u125 = false
        RecenterCountdown:SetVisible(false)
        VRHub:FireModuleClosed(u43.ModuleName)

        return
    end

    if not u125 then
        VRHub:FireModuleOpened(u43.ModuleName)

        spawn(function()
            -- Line: 81
            -- upvalues: u125 (upval), RecenterCountdown (upval), ContextActionService (upval), u100 (upval)
            -- upvalues: UserInputService (upval), VRHub (upval), u43 (upval)
            u125 = true
            RecenterCountdown:SetVisible(true)

            local v1 = ContextActionService
            local ButtonB = Enum.KeyCode.ButtonB

            v1:BindCoreAction(
                "CancelRecenterShortcut",
                function(a1, a2, a3) -- Line: 85; upvalues: u125 (upval), RecenterCountdown (upval)
                    if a2 == Enum.UserInputState.Begin then
                        u125 = false
                        RecenterCountdown:SetVisible(false)
                    end
                end,
                false,
                ButtonB
            )

            if u125 then
                u100.Text = tostring(3)
                wait(1)
            end

            if u125 then
                u100.Text = tostring(2)
                wait(1)
            end

            if u125 then
                u100.Text = tostring(1)
                wait(1)
            end

            if u125 then
                UserInputService:RecenterUserHeadCFrame()
            end

            RecenterCountdown:SetVisible(false)

            u125 = false
            ContextActionService:UnbindCoreAction("CancelRecenterShortcut")
            VRHub:FireModuleClosed(u43.ModuleName)
        end)

        return
    end

    u125 = false
    RecenterCountdown:SetVisible(false)
    VRHub:FireModuleClosed(u43.ModuleName)
end

function u43.IsVisible(a1) -- Line: 115; upvalues: u42 (ref)
    return u42
end

return u43