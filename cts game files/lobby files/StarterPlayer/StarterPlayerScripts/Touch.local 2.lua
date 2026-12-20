-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["Touch.local 2"]
-- Decompile time: 13.38 ms

local UserInputService = game:GetService("UserInputService")
local LocalPlayer = game.Players.LocalPlayer

LocalPlayer:GetMouse()

local CurrentCamera = workspace.CurrentCamera
shared.fov = 48
local _shared = shared
local _shared_2 = shared
_shared.xTh = 0
_shared_2.yTh = 0
shared.viewArmour = false
shared.mouseEn = false
shared.kbEn = false

if UserInputService.MouseEnabled then
    shared.mouseEn = true
end

if UserInputService.KeyboardEnabled then
    shared.kbEn = true
end

local function refreshIsMobile() -- Line: 20; upvalues: UserInputService (val)
    local TouchEnabled
    local _shared = shared

    if not game:GetService("RunService"):IsStudio() then
        TouchEnabled = false

        if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
            TouchEnabled = not game:GetService("GuiService"):IsTenFootInterface()
                and not shared.kbEn and not shared.mouseEn
        end
    else
        TouchEnabled = UserInputService.TouchEnabled

        if not TouchEnabled then
            TouchEnabled = false

            if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
                TouchEnabled = not game:GetService("GuiService"):IsTenFootInterface()
                    and not shared.kbEn and not shared.mouseEn
            end
        end
    end

    _shared.isMobile = TouchEnabled
end

refreshIsMobile()
;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(refreshIsMobile)

if shared.isMobile then
    local _next = next
    local Descendants, Descendants_2 = game:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        if v:IsA("ScrollingFrame") then
            v.ScrollBarThickness = 0
        end
    end
end

if shared.isMobile then
    local u66 = nil
    local u74 = require(game.ReplicatedStorage.PlayerModule.ControlModule.DynamicThumbstick)

    local function suspended() -- Line: 47
        local v1 = true

        if _G.testing ~= true then
            v1 = _G.GARAGE_TUTORIAL_ACTIVE == true
        end

        return v1
    end

    local function createGarageThumbstick() -- Line: 51; upvalues: u66 (ref), LocalPlayer (val), u74 (val)
        if u66 then
            u66:Destroy()
        end

        local v1 = game.ReplicatedStorage.TouchControlFrame:Clone()
        u66 = Instance.new("ScreenGui")
        u66.IgnoreGuiInset = true
        v1.Parent = u66
        u66.Parent = LocalPlayer.PlayerGui
        shared.touchHostGui = u66

        u74.new().Enable(true, true, v1)
    end

    createGarageThumbstick()

    task.spawn(function() -- Line: 68; upvalues: createGarageThumbstick (val)
        game.ReplicatedStorage:WaitForChild("onteststop").Event:Connect(createGarageThumbstick)
    end)

    local function liveThumbstickFrame() -- Line: 72; upvalues: u74 (val), u66 (ref)
        local v1
        local thumbstickFrame = u74.thumbstickFrame

        if thumbstickFrame and thumbstickFrame.Parent then
            return thumbstickFrame
        end

        if not u66 then
            return nil
        end

        for i, v in ipairs(u66:GetChildren()) do
            if v.Name == "TouchControlFrame" then
                v1 = v:FindFirstChild("DynamicThumbstickFrame")

                if v1 then
                    return v1
                end
            end
        end

        return nil
    end

    local function isInDynamicThumbstickArea(a1)
        -- Line: 91
        -- upvalues: u66 (ref), liveThumbstickFrame (val)
        -- types: a1: vector
        local v1 = u66
        local v2 = liveThumbstickFrame()

        if not v2 then
            return false
        end

        if v1 and not v1.Enabled then
            return false
        end

        if _G.GARAGE_TUTORIAL_ACTIVE then
            return false
        end

        local AbsolutePosition = v2.AbsolutePosition
        local v3 = AbsolutePosition + v2.AbsoluteSize
        local v4 = false

        if AbsolutePosition.X <= a1.X then
            v4 = false

            if AbsolutePosition.Y <= a1.Y then
                v4 = false

                if a1.X <= v3.X then
                    v4 = a1.Y <= v3.Y
                end
            end
        end

        return v4
    end

    local u88 = 0
    local u89 = {}
    u89.Move = Vector2.new()
    u89.Pinch = 48 * u66.AbsoluteSize.Y / 100

    local function incPanInputCount() -- Line: 123; upvalues: u88 (ref)
        if _G.GARAGE_TUTORIAL_ACTIVE then
            return
        end

        u88 = math.max(0, u88 + 1)
    end

    local function decPanInputCount() -- Line: 131; upvalues: u88 (ref)
        if _G.GARAGE_TUTORIAL_ACTIVE then
            return
        end

        u88 = math.max(0, u88 - 1)
    end

    local u105 = {}
    local u106 = nil
    local u107 = nil

    local function isTouch(a1) -- Line: 146; types: a1: userdata
        return a1.UserInputType == Enum.UserInputType.Touch
    end

    local function touchBegan(a1, a2)
        -- Line: 150
        -- upvalues: u106 (ref), isInDynamicThumbstickArea (val), u88 (ref), u105 (ref)
        -- types: a1: userdata, a2: boolean
        if not (a1.UserInputType == Enum.UserInputType.Touch) then
            return
        end

        if u106 == nil and isInDynamicThumbstickArea(a1.Position) and not a2 then
            u106 = a1
            return
        end

        if not a2 and not _G.GARAGE_TUTORIAL_ACTIVE then
            u88 = math.max(0, u88 + 1)
        end

        u105[a1] = a2
    end

    local function touchEnded(a1, a2)
        -- Line: 169
        -- upvalues: u106 (ref), u105 (ref), u107 (ref), u88 (ref)
        -- types: a1: userdata, a2: boolean
        if not (a1.UserInputType == Enum.UserInputType.Touch) then
            return
        end

        if a1 == u106 then
            u106 = nil
        end

        if u105[a1] == false then
            u107 = nil

            if not _G.GARAGE_TUTORIAL_ACTIVE then
                u88 = math.max(0, u88 - 1)
            end
        end

        u105[a1] = nil
    end

    local function touchChanged(a1, a2)
        -- Line: 187
        -- upvalues: u106 (ref), u105 (ref), u89 (val), CurrentCamera (val), u107 (ref), u66 (ref)
        if not (a1.UserInputType == Enum.UserInputType.Touch) or a1 == u106 then
            return
        end

        if u105[a1] == nil then
            u105[a1] = a2
        end

        local v1 = {}

        for k, v in pairs(u105) do
            if not v then
                table.insert(v1, k)
            end
        end

        if #v1 == 1 and u105[a1] == false and shared.viewArmour == false then
            if _G.GARAGE_TUTORIAL_ACTIVE then
                return
            end

            local Delta = a1.Delta
            u89.Move = u89.Move + Vector2.new(Delta.X, Delta.Y)
            local _shared = shared
            _shared.xAngle = shared.xAngle
                - a1.Delta.X * 0.4 * (CurrentCamera.FieldOfView / 70)
            local _shared_3 = shared
            _shared_3.yAngle = math.clamp(shared.yAngle - a1.Delta.Y * 0.4 * (CurrentCamera.FieldOfView / 70), -80, 80)
        end

        if #v1 ~= 2 then
            u107 = nil
            return
        end

        if _G.GARAGE_TUTORIAL_ACTIVE then
            return
        end

        local Magnitude = (v1[1].Position - v1[2].Position).Magnitude

        if u107 then
            u89.Pinch = math.clamp(u89.Pinch - Magnitude + u107, 8 * u66.AbsoluteSize.Y / 100, 120 * u66.AbsoluteSize.Y / 100)
        end

        u107 = Magnitude
        CurrentCamera.FieldOfView = math.clamp(u89.Pinch / (u66.AbsoluteSize.Y / 100), 8, 120)
    end

    local function resetTouchState() -- Line: 236; upvalues: u105 (ref), u106 (ref), u107 (ref)
        u105 = {}
        u106 = nil
        u107 = nil
    end

    local function touchesActive() -- Line: 242; upvalues: u106 (ref), u105 (ref)
        local v1 = true

        if u106 == nil then
            v1 = next(u105) ~= nil
        end

        return v1
    end

    UserInputService.InputBegan:Connect(function(a1, a2)
        -- Line: 246
        -- upvalues: resetTouchState (ref), touchBegan (ref)
        local v1 = true

        if _G.testing ~= true then
            v1 = _G.GARAGE_TUTORIAL_ACTIVE == true
        end

        if v1 then
            resetTouchState()
            return
        end

        touchBegan(a1, a2)
    end)

    UserInputService.InputChanged:Connect(function(a1, a2)
        -- Line: 254
        -- upvalues: resetTouchState (ref), touchChanged (ref)
        local v1 = true

        if _G.testing ~= true then
            v1 = _G.GARAGE_TUTORIAL_ACTIVE == true
        end

        if v1 then
            resetTouchState()
            return
        end

        touchChanged(a1, a2)
    end)

    UserInputService.InputEnded:Connect(function(a1, a2)
        -- Line: 262
        -- upvalues: resetTouchState (ref), touchEnded (ref), touchesActive (ref)
        local v1 = true

        if _G.testing ~= true then
            v1 = _G.GARAGE_TUTORIAL_ACTIVE == true
        end

        if v1 then
            resetTouchState()
            return
        end

        touchEnded(a1, a2)

        if not touchesActive() then
            resetTouchState()
        end
    end)
end