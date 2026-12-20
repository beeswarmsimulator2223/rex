-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.testdriveclient
-- Decompile time: 56.78 ms

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
_G.resupcooldown = 5

;(game.ReplicatedStorage:WaitForChild("GarageRemotes")):WaitForChild("Choose")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer.PlayerGui
local Notification = require(game.ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (PlayerGui:WaitForChild("Notifications")):WaitForChild("Notifications")
local SpawnClick = game.ReplicatedStorage:WaitForChild("SpawnClick")
local defaultkeybinds = require(game.ReplicatedStorage:WaitForChild("defaultkeybinds"))
local FreecamNormal = script:WaitForChild("FreecamNormal", 10)
local u71 = nil
_G.cantest = true
shared.RTB = false
shared.mouseEn = false
shared.kbEn = false
shared.zoomed = Instance.new("BoolValue")
local GuiService = game:GetService("GuiService")
local GamepadService = game:GetService("GamepadService")
local ContextActionService = game:GetService("ContextActionService")
local CC = require((game:GetService("ReplicatedStorage")):WaitForChild("CC"))

if UserInputService.MouseEnabled or GuiService:IsTenFootInterface() then
    shared.mouseEn = true
end

if UserInputService.KeyboardEnabled then
    shared.kbEn = true
end

local function refreshIsMobile() -- Line: 48; upvalues: RunService (val), UserInputService (val), GuiService (val)
    local TouchEnabled
    local _shared = shared

    if not RunService:IsStudio() then
        TouchEnabled = false

        if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
            TouchEnabled = not GuiService:IsTenFootInterface()
                and not shared.kbEn and not shared.mouseEn
        end
    else
        TouchEnabled = UserInputService.TouchEnabled

        if not TouchEnabled then
            TouchEnabled = false

            if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
                TouchEnabled = not GuiService:IsTenFootInterface()
                    and not shared.kbEn and not shared.mouseEn
            end
        end
    end

    _shared.isMobile = TouchEnabled
end

refreshIsMobile()
;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(refreshIsMobile)

if shared.FirstPersonSens == nil then
    shared.FirstPersonSens = 1
end

if shared.ThirdPersonSens == nil then
    shared.ThirdPersonSens = 1
end

if shared.CameraSmoothing == nil then
    shared.CameraSmoothing = 1
end

if shared.CameraShake == nil then
    shared.CameraShake = 1
end

if shared.CameraShakeHeli == nil then
    shared.CameraShakeHeli = 1
end

if shared.CameraHeight == nil then
    shared.CameraHeight = 0
end

if shared.MusicVolume == nil then
    shared.MusicVolume = 0.25
end

if shared.xGyroSens == nil then
    shared.xGyroSens = 1
end

if shared.yGyroSens == nil then
    shared.yGyroSens = 1
end

if shared.aimGyroSens == nil then
    shared.aimGyroSens = 1
end

if shared.CustomKO == nil then
    shared.CustomKO = "Target Destroyed!"
end

if shared.CustomWO == nil then
    shared.CustomWO = "Wiped Out!"
end

if shared.CustomAssists == nil then
    shared.CustomAssists = "Assist!"
end

if shared.CustomCaps == nil then
    shared.CustomCaps = "Point Captured!"
end

if shared.metric == nil then
    shared.metric = true
end

local u199 = {}
local u200 = nil
local u201 = nil
local u202 = nil

local function cursorSelecting() -- Line: 83; upvalues: GamepadService (val)
    return GamepadService.GamepadCursorEnabled == true
end

local function navApply()
    -- Line: 87
    -- upvalues: u201 (ref), u199 (val), GuiService (val), u200 (ref), GamepadService (val)
    if not u201 then
        return
    end

    if next(u199) then
        GuiService.AutoSelectGuiEnabled = u200
        return
    end

    GuiService.AutoSelectGuiEnabled = false

    if not (GamepadService.GamepadCursorEnabled == true) then
        GuiService.SelectedObject = nil
    end
end

local _shared = shared

function _shared.testDriveNavClaim(a1, a2)
    -- Line: 102
    -- upvalues: u199 (val), u201 (ref), GuiService (val), u200 (ref), GamepadService (val)
    u199[a1] = a2 or nil

    if not u201 then
        return
    end

    if next(u199) then
        GuiService.AutoSelectGuiEnabled = u200
        return
    end

    GuiService.AutoSelectGuiEnabled = false

    if not (GamepadService.GamepadCursorEnabled == true) then
        GuiService.SelectedObject = nil
    end
end

local u240 = false

local function padCursorToggle(a1, a2) -- Line: 112; upvalues: GamepadService (val), u240 (ref)
    if a2 == Enum.UserInputState.Begin then
        pcall(function() -- Line: 114; upvalues: GamepadService (upval), u240 (upval)
            if GamepadService.GamepadCursorEnabled then
                GamepadService:DisableGamepadCursor()

                u240 = false

                return
            end

            GamepadService:EnableGamepadCursor(nil)

            u240 = true
        end)
    end

    return Enum.ContextActionResult.Sink
end

local function suppressGamepadNav()
    -- Line: 127
    -- upvalues: u201 (ref), ContextActionService (val), padCursorToggle (val), u200 (ref), GuiService (val), u199 (val)
    -- upvalues: GamepadService (val), u202 (ref), navApply (val)
    if u201 then
        return
    end

    ContextActionService:BindActionAtPriority("TestDrivePadCursor", padCursorToggle, false, Enum.ContextActionPriority.Low.Value, Enum.KeyCode.ButtonSelect)

    u200 = GuiService.AutoSelectGuiEnabled
    u201 = (GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(function()
        -- Line: 135
        -- upvalues: GuiService (upval), u199 (upval), GamepadService (upval)
        if GuiService.SelectedObject
            and not next(u199)
            and not (GamepadService.GamepadCursorEnabled == true) then
            GuiService.SelectedObject = nil
        end
    end)

    pcall(function() -- Line: 140; upvalues: u202 (upval), GamepadService (upval), navApply (upval)
        u202 = (GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled")):Connect(navApply)
    end)

    if not u201 then
        return
    end

    if next(u199) then
        GuiService.AutoSelectGuiEnabled = u200
        return
    end

    GuiService.AutoSelectGuiEnabled = false

    if not (GamepadService.GamepadCursorEnabled == true) then
        GuiService.SelectedObject = nil
    end
end

local function restoreGamepadNav()
    -- Line: 147
    -- upvalues: ContextActionService (val), u240 (ref), GamepadService (val), u201 (ref), u202 (ref), u200 (ref)
    -- upvalues: GuiService (val), u199 (val)
    ContextActionService:UnbindAction("TestDrivePadCursor")

    if u240 then
        u240 = false
        pcall(function() -- Line: 151; upvalues: GamepadService (upval)
            GamepadService:DisableGamepadCursor()
        end)
    end

    if u201 then
        u201:Disconnect()

        u201 = nil
    end

    if u202 then
        u202:Disconnect()

        u202 = nil
    end

    if u200 ~= nil then
        GuiService.AutoSelectGuiEnabled = u200
        u200 = nil
    end

    table.clear(u199)
end

local u262 = {}
local u263 = {
    "PlayerInfo",
    "Garage",
    "GarageTutorial",
    "Dealership",
    "TopBar",
    "TopBarApp",
    "Tutorial",
    "HelpGui",
    "dealer",
}
local u273 = "1"
local u274 = false
local u275 = 0

;(game.ReplicatedStorage:WaitForChild("onteststart")).Event:Connect(function()
    -- Line: 181
    -- upvalues: suppressGamepadNav (val), Notification (val), Notifications (val), LocalPlayer (val), u263 (val)
    -- upvalues: u262 (ref), PlayerGui (val), TweenService (val), u273 (ref)
    _G.dealertestreturn = nil
    _G.testing = true

    suppressGamepadNav()

    game.Players.LocalPlayer.PlayerGui.Other.Enabled = true
    local Position = workspace.SpawnNode.Position
    local Position_2 = (workspace.SpawnNode.CFrame * CFrame.Angles(0.2617993877991494, -2.6179938779914944, 0) * CFrame.new(0, 0, 40)).Position
    local v1, v2 = CFrame.new(Position_2, Position):ToOrientation()

    game.ReplicatedStorage.closeall:Fire()

    shared.selected.Value = "Garage"
    shared.xPos = Position_2.X
    shared.yPos = Position_2.Y - 1
    shared.zPos = Position_2.Z
    shared.xAngle = math.deg(v2)
    shared.yAngle = math.deg(v1)
    workspace.CurrentCamera.FieldOfView = 48
    _G.lastscreen = "garage"

    Notification.New(
        Notifications,
        "Preparing Test Drive...",
        false,
        {TextColor3 = Color3.fromRGB(255, 255, 255)}
    )

    for k, v in pairs(LocalPlayer.PlayerGui:GetChildren()) do
        if table.find(u263, v.Name) then
            for k2, i in pairs(v:GetChildren()) do
                if i:IsA("GuiObject") and not i:HasTag("transition") then
                    u262[i] = i.Visible
                    i.Visible = false
                end
            end
        end
    end

    PlayerGui.transition.transition.Visible = true
    TweenService:Create(
        PlayerGui.transition.transition,
        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
        {BackgroundTransparency = 0}
    ):Play()

    u273 = shared.selectedslot.Value
end)

SpawnClick.OnClientEvent:Connect(function(a1)
    -- Line: 239
    -- upvalues: suppressGamepadNav (val), LocalPlayer (val), u263 (val), u262 (ref), FreecamNormal (val), u71 (ref)
    if a1 ~= "enable" then
        return
    end

    _G.testing = true
    suppressGamepadNav()

    game.Players.LocalPlayer.PlayerGui.Other.Enabled = true

    for k, v in pairs(LocalPlayer.PlayerGui:GetChildren()) do
        if table.find(u263, v.Name) then
            for k2, i in pairs(v:GetChildren()) do
                if i:IsA("GuiObject") and not i:HasTag("transition") and u262[i] == nil then
                    u262[i] = i.Visible
                    i.Visible = false
                end
            end
        end
    end

    local v1 = workspace.Vehicles:WaitForChild((("Chassis%*"):format(LocalPlayer.Name)))

    if FreecamNormal then
        if not u71 or not u71.Parent then
            u71 = FreecamNormal:Clone()
            u71.Parent = LocalPlayer.PlayerGui
        end
    end

    if v1 and v1:GetAttribute("plane") then
        script.PlaneController.Disabled = false
        return
    end

    if v1 and v1:GetAttribute("heli") then
        script.AirController.Disabled = false
        return
    end

    script.VehicleController.Disabled = false
end)

shared.ballisticstbl = {}
shared.ballisticstbl2 = {}
shared.hittbl = {}

game.ReplicatedStorage.testready.OnClientEvent:Connect(function()
    -- Line: 287
    -- upvalues: TweenService (val), PlayerGui (val), LocalPlayer (val)
    if _G.close_decor_list then
        _G.close_decor_list()
    end

    TweenService:Create(
        game.Lighting.ColorCorrection,
        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
        {Saturation = 0}
    ):Play()

    for k, v in pairs(workspace.VehiclesGarage:GetChildren()) do
        if v:HasTag("fake") then
            v:Destroy()
        end
    end

    if workspace.ViewportF:FindFirstChild("Shrapnel") then
        for k2, i in pairs(workspace.ViewportF.Shrapnel:GetChildren()) do
            if not i:IsA("Highlight") then
                i:Destroy()
            end
        end
    end

    _G.pensim = false
    local pensimstart = _G.pensimstart
    local i1 = _G.i1
    local v1 = {}
    local c1 = _G.canstartsim and _G.c1 or _G.c2
    v1.BackgroundColor3 = c1

    TweenService:Create(pensimstart, i1, v1):Play()

    _G.pensimstart.Text = "Start"
    _G.clearpensim()
    task.wait(0.75)

    shared.lastHitChassisName = nil
    local v2 = TweenService:Create(
        PlayerGui.transition.transition,
        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
        {BackgroundTransparency = 1}
    )

    v2:Play()
    v2.Completed:Wait()

    PlayerGui.transition.transition.Visible = false
    LocalPlayer.PlayerGui.testdrive.Enabled = true
end)

task.spawn(function()
    -- Line: 334
    -- upvalues: restoreGamepadNav (val), Notification (val), Notifications (val), LocalPlayer (val), u263 (val)
    -- upvalues: u262 (ref), TweenService (val), PlayerGui (val)
    local SpawnFailed = game.ReplicatedStorage:WaitForChild("SpawnFailed", 10)

    if not SpawnFailed then
        return
    end

    SpawnFailed.OnClientEvent:Connect(function(a1)
        -- Line: 339
        -- upvalues: restoreGamepadNav (upval), Notification (upval), Notifications (upval), LocalPlayer (upval)
        -- upvalues: u263 (upval), u262 (upval), TweenService (upval), PlayerGui (upval)
        _G.dealertestreturn = nil
        _G.testing = false

        restoreGamepadNav()

        Notification.New(
            Notifications,
            "Test drive failed to load. Please try again.",
            true,
            {TextColor3 = Color3.fromRGB(255, 120, 120)}
        )

        for k, v in pairs(LocalPlayer.PlayerGui:GetChildren()) do
            if table.find(u263, v.Name) then
                for k2, i in pairs(v:GetChildren()) do
                    if i:IsA("GuiObject") and u262[i] ~= nil then
                        i.Visible = u262[i]
                    end
                end
            end
        end

        u262 = {}
        local v1 = TweenService:Create(
            PlayerGui.transition.transition,
            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
            {BackgroundTransparency = 1}
        )

        v1:Play()
        v1.Completed:Wait()

        PlayerGui.transition.transition.Visible = false
    end)
end)

local newsettings = LocalPlayer.PlayerGui:WaitForChild("testdrive"):WaitForChild("newsettings")
;(newsettings:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 378; upvalues: newsettings (val)
    shared.testDriveNavClaim("settings", newsettings.Visible)
end)

local u471 = {
    "chassisConns",
    "turretConns",
    "gunConns",
    "heliConns",
    "repairConns",
    "repairInputConns",
    "putOutFireConns",
}

local function sweepVehicleConns() -- Line: 383; upvalues: u471 (val)
    local _next_2, v1, v2
    local _next = next
    local v3 = nil

    for k, v in _next, u471, v3 do
        v1 = shared[v]

        if type(v1) == "table" then
            _next_2 = next
            v2 = nil

            for k2, i in _next_2, v1, v2 do
                if typeof(i) == "RBXScriptConnection"
                    or type(i) == "table" and type(i.Disconnect) == "function" then
                    pcall(i.Disconnect, i)
                end
            end

            table.clear(v1)
        end
    end
end

;(game.ReplicatedStorage:WaitForChild("endtestdrive")).OnClientEvent:Connect(function()
    -- Line: 398
    -- upvalues: u274 (ref), u275 (ref), PlayerGui (val), newsettings (val), TweenService (val), restoreGamepadNav (val)
    -- upvalues: u71 (ref), sweepVehicleConns (val), LocalPlayer (val), u263 (val), u262 (ref), u273 (ref)
    if u274 then
        return
    end

    if _G.stoptimetrial then
        _G.stoptimetrial(false, true)
    end

    u274 = true
    u275 = u275 + 1
    local u11 = u275

    task.delay(
        15,
        function() -- Line: 410; upvalues: u275 (upval), u11 (val), u274 (upval)
            if u275 == u11 then
                u274 = false
            end
        end
    )

    if _G.exitFreecam then
        _G.exitFreecam()
    end

    PlayerGui.transition.transition.Visible = true
    _G.settingsshowing = false
    newsettings.Visible = false

    TweenService:Create(
        PlayerGui.transition.transition,
        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
        {BackgroundTransparency = 0}
    ):Play()

    task.wait(1)

    game.Players.LocalPlayer.PlayerGui.Other.Enabled = false
    pcall(function() -- Line: 434
        game.Lighting.DepthOfField.Enabled = false
    end)

    _G.testing = false
    restoreGamepadNav()

    if _G.exitFreecam then
        _G.exitFreecam()
    end

    if u71 then
        u71:Destroy()

        u71 = nil
    end

    sweepVehicleConns()

    for k, v in pairs(LocalPlayer.PlayerGui:GetChildren()) do
        if table.find(u263, v.Name) then
            for k2, i in pairs(v:GetChildren()) do
                if i:IsA("GuiObject") and u262[i] ~= nil then
                    i.Visible = u262[i]
                end
            end
        end

        if not v:HasTag("main_ui")
            and v.Name ~= "LayoutEditor"
            and v.Name ~= "LayoutEditorChrome" then
            v:Destroy()
        end
    end

    u262 = {}
    LocalPlayer.PlayerGui.testdrive.Enabled = false
    script.AirController.Disabled = true
    script.PlaneController.Disabled = true
    script.VehicleController.Disabled = true

    _G.reenabletestdrive()

    shared.previousslot.Value = u273
    shared.selectedslot.Value = u273

    game.ReplicatedStorage.ChooseSlot:FireServer(u273, u273)
    game.ReplicatedStorage.onteststop:Fire()

    shared.lastHitChassisName = nil
    workspace.VehiclesSim:ClearAllChildren()
    shared.RemoveTankFunc()

    local SpawnNode = workspace.SpawnNode

    if u273 == "5" then
        local success_2, err = pcall(function() -- Line: 490
            return (game.ReplicatedStorage:WaitForChild("getsupportvehicletype", 5)):InvokeServer(2)
        end)

        if success_2 and typeof(err) == "Instance" then
            SpawnNode = err
        end
    end

    local Position = SpawnNode.Position
    local Position_2 = (SpawnNode.CFrame * CFrame.Angles(0.2617993877991494, -2.6179938779914944, 0) * CFrame.new(0, 0, 40)).Position
    local v1, v2 = CFrame.new(Position_2, Position):ToOrientation()

    game.ReplicatedStorage.closeall:Fire()

    if _G.close_decor_list then
        _G.close_decor_list()
    end

    local dealertestreturn = _G.dealertestreturn
    _G.dealertestreturn = nil
    local selected = shared.selected
    selected.Value = if not dealertestreturn then "Garage" else "Dealership"
    shared.xPos = Position_2.X
    shared.yPos = Position_2.Y - 1
    shared.zPos = Position_2.Z
    shared.xAngle = math.deg(v2)
    shared.yAngle = math.deg(v1)
    workspace.CurrentCamera.FieldOfView = 48
    local __G = _G
    __G.lastscreen = if not dealertestreturn then "garage" else "dealer"
    LocalPlayer.PlayerScripts.Freecam.Enabled = true

    if dealertestreturn and _G.opendealerpage then
        task.spawn(_G.opendealerpage, dealertestreturn.dealer, dealertestreturn.cat)
    end

    task.wait(1.25)

    local v3 = TweenService:Create(
        PlayerGui.transition.transition,
        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
        {BackgroundTransparency = 1}
    )
    v3:Play()
    v3.Completed:Wait()

    PlayerGui.transition.transition.Visible = false
    u274 = false
end)

local u491 = {"Wall", "Small Barricade", "Tank Trap", "67 Wall", "Platform", "Ramp", "AmmoCrate", "HealthCrate"}
local _shared_2 = shared

function _shared_2.RemoveTankFunc()
    -- Line: 554
    -- upvalues: u491 (val), RunService (val), defaultkeybinds (val), CC (val), sweepVehicleConns (val)
    -- upvalues: UserInputService (val)
    local __G

    if shared.clearGravityGunHint then
        shared.clearGravityGunHint()
    end

    _G.clearkeybindconns()

    for k, v in pairs(u491) do
        if _G[("placing%*"):format(v)] ~= nil then
            __G = _G
            __G[(("placing%*"):format(v))] = false
        end
    end

    RunService:UnbindFromRenderStep("placement")

    if _G.close_decor_list then
        _G.close_decor_list()
    end

    game.Players.LocalPlayer.PlayerGui.Other.Enabled = false

    if workspace:FindFirstChild("_temp") then
        for k2, i in pairs(workspace._temp:GetChildren()) do
            if i:GetAttribute("filter") then
                i:Destroy()
            end
        end
    end

    for k3, j in pairs(defaultkeybinds) do
        for k4, k5 in pairs(j) do
            _G[k4] = nil
        end
    end

    shared.SelectedShell = nil
    CC:TerminateDirConnections("controllers")

    task.spawn(function() -- Line: 592
        local PlaneHi = game.ReplicatedStorage:FindFirstChild("PlaneHi")

        if not PlaneHi then
            return
        end

        local success, err = pcall(require, PlaneHi)

        if success and type(err) == "table" and err.Stop then
            pcall(err.Stop, err)
        end
    end)

    task.spawn(function() -- Line: 601
        local VehicleModuleScripts = game.ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
        local HeliHi = VehicleModuleScripts and VehicleModuleScripts:FindFirstChild("HeliHi")

        if not HeliHi then
            return
        end

        local success, err = pcall(require, HeliHi)

        if success and type(err) == "table" and err.mouseController then
            pcall(function() -- Line: 607; upvalues: err (val)
                err.mouseController:Stop()
            end)

            err.mouseController = nil
        end
    end)

    script.VehicleController.Disabled = true
    script.AirController.Disabled = true
    script.PlaneController.Disabled = true
    shared.counterCrew = 9
    shared.repairing = false

    if shared.ui then
        shared.ui:Destroy()

        shared.ui = nil
    end

    if shared.ui2 then
        shared.ui2:Destroy()

        shared.ui2 = nil
    end

    if shared.ui3 then
        shared.ui3:Destroy()

        shared.ui3 = nil
    end

    if shared.rsvpcam then
        shared.rsvpcam:Disconnect()
    end

    if shared.rsfiregun1 then
        shared.rsfiregun1:Disconnect()
    end

    if shared.rsfiregun2 then
        shared.rsfiregun2:Disconnect()
    end

    if shared.turretc then
        shared.turretc:Disconnect()
    end

    if shared.chassisc then
        shared.chassisc:Disconnect()
    end

    if shared.inputb then
        shared.inputb:Disconnect()
    end

    if shared.inputc then
        shared.inputc:Disconnect()
    end

    if shared.inpute then
        shared.inpute:Disconnect()
    end

    if shared.modulesattrc then
        shared.modulesattrc:Disconnect()
    end

    if shared.crewattrc1 then
        shared.crewattrc1:Disconnect()
    end

    if shared.crewattrc2 then
        shared.crewattrc2:Disconnect()
    end

    if shared.mb1d then
        shared.mb1d:Disconnect()
    end

    if shared.mb1u then
        shared.mb1u:Disconnect()
    end

    if shared.mb2d then
        shared.mb2d:Disconnect()
    end

    if shared.mb2u then
        shared.mb2u:Disconnect()
    end

    if shared.intc then
        shared.intc:Disconnect()
    end

    if shared.mwf then
        shared.mwf:Disconnect()
    end

    if shared.mwb then
        shared.mwb:Disconnect()
    end

    if shared.zoomc then
        shared.zoomc:Disconnect()
    end

    if shared.ib then
        shared.ib:Disconnect()
    end

    if shared.ie then
        shared.ie:Disconnect()
    end

    if shared.tracklhpc then
        shared.tracklhpc:Disconnect()
    end

    if shared.trackrhpc then
        shared.trackrhpc:Disconnect()
    end

    if shared.fc then
        shared.fc:Disconnect()
    end

    if shared.rc then
        shared.rc:Disconnect()
    end

    if shared.ib2 then
        shared.ib2:Disconnect()
    end

    if shared.ie2 then
        shared.ie2:Disconnect()
    end

    if shared.th then
        shared.th:Disconnect()
    end

    if shared.ltrackr then
        shared.ltrackr:Disconnect()
    end

    if shared.rtrackr then
        shared.rtrackr:Disconnect()
    end

    if shared.ib3 then
        shared.ib3:Disconnect()
    end

    if shared.svc then
        shared.svc:Disconnect()
    end

    if shared.fovc then
        shared.fovc:Disconnect()
    end

    if shared.intc2 then
        shared.intc2:Disconnect()
    end

    if shared.zicc then
        shared.zicc:Disconnect()
    end

    if shared.enginehpc then
        shared.enginehpc:Disconnect()
    end

    if shared.er then
        shared.er:Disconnect()
    end

    if shared.tr then
        shared.tr:Disconnect()
    end

    if shared.rr then
        shared.rr:Disconnect()
    end

    if shared.hzr then
        shared.hzr:Disconnect()
    end

    if shared.vtr then
        shared.vtr:Disconnect()
    end

    if shared.cr then
        shared.cr:Disconnect()
    end

    if shared.br then
        shared.br:Disconnect()
    end

    if shared.fkeyhb then
        shared.fkeyhb = nil
    end

    if shared.fkeyhb2 then
        shared.fkeyhb2 = nil
    end

    if shared.jkeyhb then
        shared.jkeyhb = nil
    end

    if shared.rd then
        shared.rd:Disconnect()
    end

    if shared.rg then
        shared.rg:Disconnect()
    end

    if shared.acs then
        shared.acs:Disconnect()
    end

    if shared.zbtn then
        shared.zbtn:Disconnect()
    end

    if shared.me then
        shared.me:Disconnect()
    end

    if shared.ml then
        shared.ml:Disconnect()
    end

    if shared.rpd then
        shared.rpd:Disconnect()
    end

    if shared.ef then
        shared.ef:Disconnect()
    end

    if shared.rb then
        shared.rb:Disconnect()
    end

    if shared.wr then
        shared.wr:Disconnect()
    end

    if shared.runserviceXD then
        shared.runserviceXD:UnbindFromRenderStep("cam")
    end

    if shared.ballisticstbl then
        local _next = next
        local ballisticstbl = shared.ballisticstbl

        for k6, n in _next, ballisticstbl do
            n:Disconnect()
        end

        table.clear(shared.ballisticstbl)
    end

    if shared.ballisticstbl2 then
        local _next_2 = next
        local ballisticstbl2 = shared.ballisticstbl2

        for k7, m in _next_2, ballisticstbl2 do
            m:Disconnect()
        end

        table.clear(shared.ballisticstbl2)
    end

    if shared.hittbl then
        local _next_3 = next
        local hittbl = shared.hittbl

        for k8, i5 in _next_3, hittbl do
            i5:Disconnect()
        end

        table.clear(shared.hittbl)
    end

    if shared.connTblShell then
        local _next_4 = next
        local connTblShell = shared.connTblShell

        for k9, i6 in _next_4, connTblShell do
            i6:Disconnect()
        end
    end

    sweepVehicleConns()

    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    UserInputService.MouseIconEnabled = true
    UserInputService.MouseDeltaSensitivity = 1 * shared.ThirdPersonSens

    if shared.zoomed then
        shared.zoomed.Value = false
    end

    shared.FCS = false
    shared.Thermals = false
    shared.BToggle = false

    if shared.BinoChange then
        shared.BinoChange.Value = false
    end

    if shared.binocFrame then
        shared.binocFrame:Destroy()

        shared.binocFrame = nil
    end

    shared.gunBrick = nil
    shared.SelectedShell = nil

    for k10, i7 in pairs(game.Lighting:GetChildren()) do
        if i7:IsA("BlurEffect") and i7.Name ~= "GarageBlur" and i7.Name ~= "TermsBlur" then
            i7:Destroy()
        end
    end

    local _next_5 = next
    local Attributes, Attributes_2 = game.Lighting:GetAttributes()

    for k11, i8 in _next_5, Attributes, Attributes_2 do
        pcall(function() -- Line: 860; upvalues: k11 (val), i8 (val)
            game.Lighting[k11] = i8
        end)
    end

    if not shared.GlobalShadows then
        game.Lighting.GlobalShadows = true
    else
        game.Lighting.GlobalShadows = shared.GlobalShadows.Value
    end

    local ColorCorrectionEffect = game.Lighting:FindFirstChildWhichIsA("ColorCorrectionEffect")

    if ColorCorrectionEffect then
        local _next_6 = next
        local Attributes_3, Attributes_4 = ColorCorrectionEffect:GetAttributes()

        for k12, i9 in _next_6, Attributes_3, Attributes_4 do
            ColorCorrectionEffect[k12] = i9
        end
    end

    local Atmosphere = game.Lighting:FindFirstChildWhichIsA("Atmosphere")

    if Atmosphere then
        local _next_7 = next
        local Attributes_5, Attributes_6 = Atmosphere:GetAttributes()

        for k13, i10 in _next_7, Attributes_5, Attributes_6 do
            Atmosphere[k13] = i10
        end
    end
end

shared.countDown = 0

RunService.Heartbeat:Connect(function(a1) -- Line: 887
    if 0 < shared.countDown then
        shared.countDown = shared.countDown - a1
    end
end)