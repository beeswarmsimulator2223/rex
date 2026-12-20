-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.FreeCamera.FreeCameraIAS
-- Decompile time: 103.20 ms

local clamp = math.clamp
local exp = math.exp
local rad = math.rad
local sqrt = math.sqrt
local tan = math.tan
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local StarterPlayer = game:GetService("StarterPlayer")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local success, err = pcall(function() -- Line: 48
    return UserSettings():IsUserFeatureEnabled("UserFreecamIASRefactor1")
end)
local v1 = success and err
local u46 = {
    AttributeName = "FreecamEnabled",
    Thumbstick = {Curvature = 2},
    DoubleTap = {Threshold = 0.25, Debounce = 0.1},
    PlayerLock = {
        DefaultZoom = 20,
        MinZoom = 5,
        MaxZoom = 50,
        DefaultHeight = 0,
        HeightRange = 10,
    },
}
u46.Movement = {
    Gain = Vector3.new(64, 64, 64),
    AdjSpeed = 0.75,
    MinSpeed = 0.01,
    MaxSpeed = 4,
    ShiftMul = 0.25,
    Stiffness = 1.5,
    AdjStiffness = 0.75,
    MinStiffness = 0.01,
    MaxStiffness = 10,
}
u46.Pan = {
    AdjSpeed = 0.75,
    MinSpeed = 0.01,
    MaxSpeed = 4,
    Stiffness = 1,
    AdjStiffness = 0.75,
    MinStiffness = 0.01,
    MaxStiffness = 10,
    Gain = Vector2.new(0.75, 1) * 8,
    MouseScale = Vector2.new(0.0008181230868723419, -0.0008181230868723419),
    TrackpadScale = Vector2.new(0.011453723216212788, -0.011453723216212788),
    GamepadScale = Vector2.new(0.39269908169872414, 0.39269908169872414),
}
u46.Fov = {
    Gain = 300,
    WheelScale = -0.01667,
    PinchScale = -0.008,
    GamepadScale = 0.25,
    AdjSpeed = 0.75,
    MinSpeed = 0.01,
    MaxSpeed = 4,
    Stiffness = 4,
    AdjStiffness = 0.75,
    MinStiffness = 0.01,
    MaxStiffness = 10,
}
u46.Roll = {
    Gain = -1.5707963267948966,
    AdjSpeed = 0.75,
    MinSpeed = 0.01,
    MaxSpeed = 4,
    Stiffness = 1,
    AdjStiffness = 0.75,
    MinStiffness = 0.01,
    MaxStiffness = 10,
}
u46.DoF = {
    FarIntensity = {Adj = 0.1, Min = 0, Max = 1},
    NearIntensity = {Adj = 0.1, Min = 0, Max = 1},
    FocusDistance = {Adj = 20, Min = 0, Max = 200},
    FocusRadius = {Adj = 5, Min = 0, Max = 50},
}
u46.Bloom = {
    Intensity = {Adj = 0.05, Min = 0, Max = 1},
    Size = {Adj = 2, Min = 0, Max = 56},
    Threshold = {Adj = 0.05, Min = if not v1 then 0 else 0.8, Max = if not v1 then 1 else 4},
}
u46.Blur = {Size = {Adj = 2, Min = 0, Max = 56}}
u46.ColorCorrection = {
    Brightness = {Adj = 0.05, Min = -1, Max = 1},
    Contrast = {Adj = 0.05, Min = -1, Max = 1},
    Saturation = {Adj = 0.05, Min = -1, Max = 1},
}
u46.SunRays = {Intensity = {Adj = 0.05, Min = 0, Max = 1}, Spread = {Adj = 0.05, Min = 0, Max = 1}}
u46.Keys = {
    Toggle = {Keyboard = Enum.KeyCode.P, Modifier = Enum.KeyCode.LeftShift},
    Pan = {
        Mouse = Enum.KeyCode.MouseDelta,
        Trackpad = Enum.KeyCode.TrackpadPan,
        Gamepad = Enum.KeyCode.Thumbstick2,
    },
    MovementMove = {
        Keyboard = {
            Up = Enum.KeyCode.W,
            Down = Enum.KeyCode.S,
            Left = Enum.KeyCode.A,
            Right = Enum.KeyCode.D,
        },
        Gamepad = Enum.KeyCode.Thumbstick1,
    },
    MovementElevate = {
        Keyboard = {Up = Enum.KeyCode.E, Down = Enum.KeyCode.Q},
        Gamepad = {Up = Enum.KeyCode.ButtonR2, Down = Enum.KeyCode.ButtonL2},
    },
    ModeSelect = {
        Toggle = {Keyboard = Enum.KeyCode.Up, Gamepad = Enum.KeyCode.DPadUp},
        Next = {Keyboard = Enum.KeyCode.Down, Gamepad = Enum.KeyCode.DPadDown},
        Axis = {
            Up = {Keyboard = Enum.KeyCode.Right, Gamepad = Enum.KeyCode.DPadRight},
            Down = {Keyboard = Enum.KeyCode.Left, Gamepad = Enum.KeyCode.DPadLeft},
        },
    },
    Fov = {
        Mouse = Enum.KeyCode.MouseWheel,
        TrackpadPinch = Enum.KeyCode.TrackpadPinch,
        Gamepad = {Up = Enum.KeyCode.ButtonX, Down = Enum.KeyCode.ButtonY},
    },
    Tilt = {
        Keyboard = {Up = Enum.KeyCode.C, Down = Enum.KeyCode.Z},
        Gamepad = {Up = Enum.KeyCode.ButtonR1, Down = Enum.KeyCode.ButtonL1},
    },
    Shift = {
        KeyboardPrimary = Enum.KeyCode.LeftShift,
        KeyboardSecondary = Enum.KeyCode.RightShift,
    },
}
u46.Actions = {
    Toggle = {
        name = "FreecamToggleAction",
        type = Enum.InputActionType.Bool,
        bindings = {
            {
                keyCode = u46.Keys.Toggle.Keyboard,
                primaryModifier = u46.Keys.Toggle.Modifier,
            },
        },
    },
    Pan = {
        name = "PanAction",
        type = Enum.InputActionType.Direction2D,
        bindings = {
            {
                keyCode = u46.Keys.Pan.Mouse,
                vector2Scale = u46.Pan.MouseScale,
            },
            {
                keyCode = u46.Keys.Pan.Trackpad,
                vector2Scale = u46.Pan.TrackpadScale,
            },
            {
                keyCode = u46.Keys.Pan.Gamepad,
                responseCurve = u46.Thumbstick.Curvature,
                vector2Scale = u46.Pan.GamepadScale,
            },
        },
    },
    MovementMove = {
        name = "MovementMoveAction",
        type = Enum.InputActionType.Direction2D,
        bindings = {
            {
                up = u46.Keys.MovementMove.Keyboard.Up,
                down = u46.Keys.MovementMove.Keyboard.Down,
                left = u46.Keys.MovementMove.Keyboard.Left,
                right = u46.Keys.MovementMove.Keyboard.Right,
            },
            {
                keyCode = u46.Keys.MovementMove.Gamepad,
                responseCurve = u46.Thumbstick.Curvature,
            },
        },
    },
    MovementElevate = {
        name = "MovementElevateAction",
        type = Enum.InputActionType.Direction1D,
        bindings = {
            {
                up = u46.Keys.MovementElevate.Keyboard.Up,
                down = u46.Keys.MovementElevate.Keyboard.Down,
            },
            {
                up = u46.Keys.MovementElevate.Gamepad.Up,
                down = u46.Keys.MovementElevate.Gamepad.Down,
            },
        },
    },
    Fov = {
        name = "FovAction",
        type = Enum.InputActionType.Direction1D,
        bindings = {
            {keyCode = u46.Keys.Fov.Mouse, scale = u46.Fov.WheelScale},
            {
                keyCode = u46.Keys.Fov.TrackpadPinch,
                scale = u46.Fov.PinchScale,
            },
            {
                up = u46.Keys.Fov.Gamepad.Up,
                down = u46.Keys.Fov.Gamepad.Down,
                scale = u46.Fov.GamepadScale,
            },
        },
    },
    Tilt = {
        name = "TiltAction",
        type = Enum.InputActionType.Direction1D,
        bindings = {
            {
                up = u46.Keys.Tilt.Keyboard.Up,
                down = u46.Keys.Tilt.Keyboard.Down,
            },
            {
                up = u46.Keys.Tilt.Gamepad.Up,
                down = u46.Keys.Tilt.Gamepad.Down,
            },
        },
    },
    Shift = {
        name = "ShiftAction",
        type = Enum.InputActionType.Bool,
        bindings = {
            {keyCode = u46.Keys.Shift.KeyboardPrimary},
            {keyCode = u46.Keys.Shift.KeyboardSecondary},
        },
    },
    ModeToggle = {
        name = "ModeToggleAction",
        type = Enum.InputActionType.Bool,
        bindings = {
            {keyCode = u46.Keys.ModeSelect.Toggle.Keyboard},
            {keyCode = u46.Keys.ModeSelect.Toggle.Gamepad},
        },
    },
    ModeNext = {
        name = "ModeNextAction",
        type = Enum.InputActionType.Bool,
        bindings = {
            {keyCode = u46.Keys.ModeSelect.Next.Keyboard},
            {keyCode = u46.Keys.ModeSelect.Next.Gamepad},
        },
    },
    ModeAxis = {
        name = "ModeAxisAction",
        type = Enum.InputActionType.Direction1D,
        bindings = {
            {
                up = u46.Keys.ModeSelect.Axis.Up.Keyboard,
                down = u46.Keys.ModeSelect.Axis.Down.Keyboard,
            },
            {
                up = u46.Keys.ModeSelect.Axis.Up.Gamepad,
                down = u46.Keys.ModeSelect.Axis.Down.Gamepad,
            },
        },
    },
}
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

local u355 = nil
local CurrentCamera = Workspace.CurrentCamera

;(Workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
    -- Line: 276
    -- upvalues: Workspace (val), CurrentCamera (ref)
    local CurrentCamera_2 = Workspace.CurrentCamera

    if CurrentCamera_2 then
        CurrentCamera = CurrentCamera_2
    end
end)

local u368 = nil
local u369 = nil
local u370 = nil
local u371 = nil
local u372 = nil
local u373 = nil
local u374 = {
    DepthOfField = {
        Enabled = false,
        FarIntensity = 0.75,
        NearIntensity = 0.75,
        FocusDistance = 0.05,
        InFocusRadius = 10,
    },
    Bloom = {Enabled = false, Intensity = 0.4, Size = 24, Threshold = 0.95},
    Blur = {Enabled = false, Size = 24},
}
u374.ColorCorrection = {
    Enabled = false,
    Brightness = 0,
    Contrast = 0,
    Saturation = 0,
    TintColor = Color3.new(1, 1, 1),
}
u374.SunRays = {Enabled = false, Intensity = 0.25, Spread = 1}
u374.ColorGrading = {Enabled = false, TonemapperPreset = Enum.TonemapperPreset.Default}
local u387 = nil
local u388 = nil
local u389 = nil
local success_2, err_2 = pcall(function() -- Line: 305
    return UserSettings():IsUserFeatureEnabled("UserShowGuiHideToggles")
end)
local u395 = success_2 and err_2
local success_3, err_3 = pcall(function() -- Line: 313
    return UserSettings():IsUserFeatureEnabled("UserPlayerScriptsRefactor4")
end)
local u401 = success_3 and err_3
local success_4, err_4 = pcall(function() -- Line: 321
    return UserSettings():IsUserFeatureEnabled("UserPlayerScriptsRefactor5")
end)
local u407 = success_4 and err_4
local success_5, err_5 = pcall(function() -- Line: 329
    return UserSettings():IsUserFeatureEnabled("UserFreecamIASRefactor2")
end)
local u413 = success_5 and err_5
local success_6, err_6 = pcall(function() -- Line: 337
    return UserSettings():IsUserFeatureEnabled("UserFreecamIASRefactor3")
end)
local u419 = success_6 and err_6
local success_7, err_7 = pcall(function() -- Line: 345
    return UserSettings():IsUserFeatureEnabled("UserFreecamIASRefactor4")
end)
local u425 = success_7 and err_7

local function makeEffectOverride(a1, a2) -- Line: 354; upvalues: CurrentCamera (ref), Lighting (val)
    local u2 = {}
    local u3 = nil
    local u4 = nil

    local function trySuppress(a1_2) -- Line: 367; upvalues: a1 (val), a2 (val), u2 (ref)
        if a1_2:IsA(a1) and a1_2.Enabled then
            if not a2 or not a2(a1_2) then
                u2[#u2 + 1] = a1_2
                a1_2.Enabled = false
            end
        end
    end

    return function()
        -- Line: 374
        -- upvalues: u2 (ref), CurrentCamera (upval), a1 (val), a2 (val), Lighting (upval), u3 (ref), u4 (ref)
        u2 = {}

        for i, v in ipairs(CurrentCamera:GetChildren()) do
            if v:IsA(a1) and v.Enabled then
                if not a2 or not a2(v) then
                    u2[#u2 + 1] = v
                    v.Enabled = false
                end
            end
        end

        for i2, i3 in ipairs(Lighting:GetChildren()) do
            if i3:IsA(a1) and i3.Enabled then
                if not a2 or not a2(i3) then
                    u2[#u2 + 1] = i3
                    i3.Enabled = false
                end
            end
        end

        u3 = CurrentCamera.ChildAdded:Connect(function(a1_2)
            -- Line: 378
            -- upvalues: a1 (upval), a2 (upval), u2 (upval)
            if a1_2:IsA(a1) and a1_2.Enabled then
                if not a2 or not a2(a1_2) then
                    u2[#u2 + 1] = a1_2
                    a1_2.Enabled = false
                end
            end
        end)
        u4 = Lighting.ChildAdded:Connect(function(a1_2) -- Line: 379; upvalues: a1 (upval), a2 (upval), u2 (upval)
            if a1_2:IsA(a1) and a1_2.Enabled then
                if not a2 or not a2(a1_2) then
                    u2[#u2 + 1] = a1_2
                    a1_2.Enabled = false
                end
            end
        end)
    end,
        function() -- Line: 358; upvalues: u2 (ref), u3 (ref), u4 (ref)
            for i, v in ipairs(u2) do
                if v.Parent then
                    v.Enabled = true
                end
            end

            if u3 then
                u3:Disconnect()

                u3 = nil
            end

            if u4 then
                u4:Disconnect()

                u4 = nil
            end

            u2 = {}
        end
end

local u430 = false
local u434, u435 = makeEffectOverride(
    "PostEffect",
    function(a1) -- Line: 387
        return a1.Name:sub(1, 7) == "Freecam"
    end
)
local u436 = nil

local function doToggleMasterEffects() -- Line: 393; upvalues: u430 (ref), u434 (val), u435 (val), u436 (ref)
    local v1
    u430 = not u430

    if u430 then
        u434()
        return
    end

    u435()

    for i, v in ipairs(u436) do
        v1 = v.get()

        if v1 then
            v1.Enabled = false
        end
    end
end

local function doToggleDoF() -- Line: 406; upvalues: u401 (ref), u430 (ref), u368 (ref)
    if u401 and not u430 then
        return
    end

    local v1 = u368

    if v1 then
        v1.Enabled = not v1.Enabled
    end
end

local function doToggleBloom() -- Line: 407; upvalues: u401 (ref), u430 (ref), u369 (ref)
    if u401 and not u430 then
        return
    end

    local v1 = u369

    if v1 then
        v1.Enabled = not v1.Enabled
    end
end

local function doToggleBlur() -- Line: 408; upvalues: u401 (ref), u430 (ref), u370 (ref)
    if u401 and not u430 then
        return
    end

    local v1 = u370

    if v1 then
        v1.Enabled = not v1.Enabled
    end
end

local function doToggleColorCorrection() -- Line: 409; upvalues: u401 (ref), u430 (ref), u371 (ref)
    if u401 and not u430 then
        return
    end

    local v1 = u371

    if v1 then
        v1.Enabled = not v1.Enabled
    end
end

local function doToggleSunRays() -- Line: 410; upvalues: u401 (ref), u430 (ref), u372 (ref)
    if u401 and not u430 then
        return
    end

    local v1 = u372

    if v1 then
        v1.Enabled = not v1.Enabled
    end
end

local function doToggleColorGrading() -- Line: 411; upvalues: u401 (ref), u430 (ref), u373 (ref)
    if u401 and not u430 then
        return
    end

    local v1 = u373

    if v1 then
        v1.Enabled = not v1.Enabled
    end
end

local v2 = {}
local v3 = {
    key = "DepthOfField",
    class = "DepthOfFieldEffect",
    get = function() -- Line: 415; upvalues: u368 (ref)
        return u368
    end,
    set = function(a1) -- Line: 416; upvalues: u368 (ref)
        u368 = a1
    end,
}
v3.props = {"FarIntensity", "NearIntensity", "FocusDistance", "InFocusRadius"}
local v4 = {
    key = "Bloom",
    class = "BloomEffect",
    get = function() -- Line: 419; upvalues: u369 (ref)
        return u369
    end,
    set = function(a1) -- Line: 420; upvalues: u369 (ref)
        u369 = a1
    end,
}
v4.props = {"Intensity", "Size", "Threshold"}
local v5 = {
    key = "Blur",
    class = "BlurEffect",
    get = function() -- Line: 423; upvalues: u370 (ref)
        return u370
    end,
    set = function(a1) -- Line: 424; upvalues: u370 (ref)
        u370 = a1
    end,
}
v5.props = {"Size"}
local v6 = {
    key = "ColorCorrection",
    class = "ColorCorrectionEffect",
    get = function() -- Line: 427; upvalues: u371 (ref)
        return u371
    end,
    set = function(a1) -- Line: 428; upvalues: u371 (ref)
        u371 = a1
    end,
}
v6.props = {"Brightness", "Contrast", "Saturation", "TintColor"}
local v7 = {
    key = "SunRays",
    class = "SunRaysEffect",
    get = function() -- Line: 431; upvalues: u372 (ref)
        return u372
    end,
    set = function(a1) -- Line: 432; upvalues: u372 (ref)
        u372 = a1
    end,
}
v7.props = {"Intensity", "Spread"}
local v8 = {
    key = "ColorGrading",
    class = "ColorGradingEffect",
    parent = u407 and Lighting or nil,
    get = function() -- Line: 435; upvalues: u373 (ref)
        return u373
    end,
    set = function(a1) -- Line: 436; upvalues: u373 (ref)
        u373 = a1
    end,
}
v8.props = {"TonemapperPreset"}
v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = v7
v2[6] = v8
u436 = v2
local u504 = nil
local u505 = nil
local u506 = nil
local u507 = false
local DefaultZoom = u46.PlayerLock.DefaultZoom
local DefaultHeight = u46.PlayerLock.DefaultHeight
local u515 = {}
local u516 = 1
local u517 = nil
local u518 = false
local u519 = false
local u520 = (-1 / 0)
local u521 = (-1 / 0)
local u522 = {
    movement = u46.Movement.Stiffness,
    pan = u46.Pan.Stiffness,
    fov = u46.Fov.Stiffness,
    roll = u46.Roll.Stiffness,
}
local u531 = nil
local u532 = {}
u532.__index = u532

function u532.new(a1, a2) -- Line: 472; upvalues: u532 (val)
    local v1 = setmetatable(
        {},
        u532
    )
    v1.f = a1
    v1.p = a2
    v1.v = a2 * 0

    return v1
end

function u532:Update(a2, a3) -- Line: 480; upvalues: exp (val)
    local v1 = self.f * 2 * 3.141592653589793
    local p = self.p
    local v = self.v
    local v2 = a3 - p
    local v3 = exp(-v1 * a2)
    local v4 = a3 + (v * a2 - v2 * (v1 * a2 + 1)) * v3
    local v5 = (v1 * a2 * (v2 * v1 - v) + v) * v3
    self.p = v4
    self.v = v5

    return v4
end

function u532:SetFreq(a2) -- Line: 493
    self.f = a2
end

function u532:Reset(a2) -- Line: 495
    self.p = a2
    self.v = a2 * 0
end

local u543 = Vector3.new()
local u545 = Vector3.new()
local u546 = 0
local u551 = u532.new(u522.movement, (Vector3.new()))
local u556 = u532.new(u522.pan, Vector2.new())
local u560 = u532.new(u522.fov, 0)
local u564 = u532.new(u522.roll, 0)
local u565 = {}
local u566 = {}
local u567 = {movement = 1, pan = 1, fov = 1, roll = 1}
local u568 = false
local u569 = nil
local u570 = false
local u571 = 1
local u572 = {}
local u573 = false
local u574 = false

local function findPlayerLockRootPart(a1) -- Line: 534; upvalues: u515 (ref), u516 (ref), u507 (ref)
    if u515 then
        local v1 = #u515

        if not (v1 < 1) then
            local Character, Humanoid, v2
            v1 = #u515
            local v3 = a1

            for i = 1, v1 do
                u516 = (u516 - 1 + v3) % #u515 + 1
                v2 = u515[u516]
                Character = v2 and v2.Character

                if Character then
                    Humanoid = Character:FindFirstChildOfClass("Humanoid")

                    if Humanoid and Humanoid.RootPart then
                        return Humanoid.RootPart
                    end
                end

                if v3 == 0 then
                    v3 = 1
                end
            end

            u507 = false

            return nil
        end
    end

    return nil
end

local u576 = {}
local v9 = {name = "White", color = Color3.new(1, 1, 1)}
local v10 = {name = "Warm", color = Color3.fromRGB(255, 230, 200)}
local v11 = {name = "Cool", color = Color3.fromRGB(200, 220, 255)}
local v12 = {name = "Red", color = Color3.new(1, 0, 0)}
local v13 = {name = "Green", color = Color3.new(0, 1, 0)}
local v14 = {name = "Blue", color = Color3.new(0, 0, 1)}
local v15 = {name = "Yellow", color = Color3.new(1, 1, 0)}
local v16 = {name = "Cyan", color = Color3.new(0, 1, 1)}
local v17 = {name = "Magenta", color = Color3.new(1, 0, 1)}
local v18 = {name = "Orange", color = Color3.fromRGB(255, 140, 0)}
local v19 = {name = "Purple", color = Color3.fromRGB(128, 0, 255)}
u576[1] = {name = "Custom"}
u576[2] = v9
u576[3] = v10
u576[4] = v11
u576[5] = v12
u576[6] = v13
u576[7] = v14
u576[8] = v15
u576[9] = v16
u576[10] = v17
u576[11] = v18
u576[12] = v19
local u644 = 1
local u649 = Color3.new(1, 1, 1)

local function makeEffectGroup(a1, a2, a3, a4, a5) -- Line: 600
    local v1 = {
        {
            type = "toggle",
            name = "Enable",
            toggle = a2,
            isEnabled = function() -- Line: 604; upvalues: a3 (val)
                local v1 = a3()
                return v1 and v1.Enabled
            end,
        },
    }
    local _ipairs = ipairs

    for i, v in _ipairs(
        a4 or {}
    ) do
        v1[#v1 + 1] = {
            type = "axis",
            name = v.name,
            adj = v.adjCfg.Adj,
            min = v.adjCfg.Min,
            max = v.adjCfg.Max,
            get = function() -- Line: 610; upvalues: a3 (val), v (val)
                local v1 = a3()
                return v1 and v1[v.prop] or 0
            end,
            set = function(a1) -- Line: 611; upvalues: a3 (val), v (val)
                local v1 = a3()

                if v1 then
                    v1[v.prop] = a1
                end
            end,
        }
    end

    local _ipairs_2 = ipairs

    for i2, i3 in _ipairs_2(
        a5 or {}
    ) do
        v1[#v1 + 1] = i3
    end

    return {type = "group", name = a1, modes = v1}
end

local function makeTintChannel(a1) -- Line: 620; upvalues: u413 (ref), u371 (ref), u649 (ref), u644 (ref)
    if u413 then
        return {
            type = "axis",
            adj = 64,
            min = 0,
            max = 255,
            format = "%.0f",
            name = "Tint " .. a1,
            get = function() -- Line: 623; upvalues: u371 (upval), u649 (upval), a1 (val)
                return (u371 and u371.TintColor or u649)[a1] * 255
            end,
            set = function(a1_2) -- Line: 627; upvalues: u371 (upval), u649 (upval), a1 (val), u644 (upval)
                local TintColor = u371 and u371.TintColor or u649
                local R = TintColor.R
                local G = TintColor.G
                local B = TintColor.B

                if a1 == "R" then
                    R = a1_2 / 255
                elseif a1 ~= "G" then
                    B = a1_2 / 255
                else
                    G = a1_2 / 255
                end

                u649 = Color3.new(R, G, B)
                u644 = 1

                if u371 then
                    u371.TintColor = u649
                end
            end,
        }
    end

    return {
        type = "axis",
        adj = 0.02,
        min = 0,
        max = 1,
        name = "Tint " .. a1,
        get = function() -- Line: 637; upvalues: u649 (upval), a1 (val)
            return u649[a1]
        end,
        set = function(a1_2) -- Line: 638; upvalues: u649 (upval), a1 (val), u644 (upval), u371 (upval)
            local R = u649.R
            local G = u649.G
            local B = u649.B

            if a1 == "R" then
                R = a1_2
            elseif a1 ~= "G" then
                B = a1_2
            else
                G = a1_2
            end

            u649 = Color3.new(R, G, B)
            u644 = 1

            if u371 then
                u371.TintColor = u649
            end
        end,
    }
end

local function buildCustomEffectsGroup()
    -- Line: 648
    -- upvalues: doToggleMasterEffects (val), u430 (ref), makeEffectGroup (val), doToggleDoF (val), u368 (ref)
    -- upvalues: u46 (val), doToggleBloom (val), u369 (ref), doToggleBlur (val), u370 (ref)
    -- upvalues: doToggleColorCorrection (val), u371 (ref), u576 (val), u644 (ref), u649 (ref), u413 (ref)
    -- upvalues: makeTintChannel (val), doToggleSunRays (val), u372 (ref), doToggleColorGrading (val), u373 (ref)
    -- upvalues: u401 (ref)
    local v1 = {type = "group", name = "Custom Post Processing"}
    local v2 = {}
    local v3 = {
        type = "toggle",
        name = "Enable",
        toggle = doToggleMasterEffects,
        isEnabled = function() -- Line: 654; upvalues: u430 (upval)
            return u430
        end,
    }
    local v4 = {
        {name = "Far", prop = "FarIntensity", adjCfg = u46.DoF.FarIntensity},
        {name = "Near", prop = "NearIntensity", adjCfg = u46.DoF.NearIntensity},
        {name = "Focus Distance", prop = "FocusDistance", adjCfg = u46.DoF.FocusDistance},
        {name = "Focus Radius", prop = "InFocusRadius", adjCfg = u46.DoF.FocusRadius},
    }
    local v5 = makeEffectGroup(
        "Depth of Field",
        doToggleDoF,
        function() -- Line: 655; upvalues: u368 (upval)
            return u368
        end,
        v4
    )
    local v6 = {
        {name = "Intensity", prop = "Intensity", adjCfg = u46.Bloom.Intensity},
        {name = "Size", prop = "Size", adjCfg = u46.Bloom.Size},
        {name = "Threshold", prop = "Threshold", adjCfg = u46.Bloom.Threshold},
    }
    local v7 = makeEffectGroup(
        "Bloom",
        doToggleBloom,
        function() -- Line: 661; upvalues: u369 (upval)
            return u369
        end,
        v6
    )
    local v8 = {{name = "Size", prop = "Size", adjCfg = u46.Blur.Size}}
    local v9 = makeEffectGroup(
        "Blur",
        doToggleBlur,
        function() -- Line: 666; upvalues: u370 (upval)
            return u370
        end,
        v8
    )
    local v10 = {
        {name = "Brightness", prop = "Brightness", adjCfg = u46.ColorCorrection.Brightness},
        {name = "Contrast", prop = "Contrast", adjCfg = u46.ColorCorrection.Contrast},
        {name = "Saturation", prop = "Saturation", adjCfg = u46.ColorCorrection.Saturation},
    }
    local v11 = {
        {
            type = "cycle",
            name = "Tint",
            items = function() -- Line: 677; upvalues: u576 (upval)
                return u576
            end,
            getIndex = function() -- Line: 678; upvalues: u644 (upval)
                return u644
            end,
            setIndex = function(a1) -- Line: 679; upvalues: u644 (upval), u371 (upval), u649 (upval), u576 (upval), u413 (upval)
                u644 = a1

                if u371 then
                    if a1 == 1 then
                        u371.TintColor = u649
                        return
                    end

                    local color = u576[a1].color
                    u371.TintColor = color

                    if not u413 then
                        u649 = color
                    end
                end
            end,
            displayItem = function(a1) -- Line: 693
                return a1.name
            end,
        },
        makeTintChannel("R"),
        makeTintChannel("G"),
        (makeTintChannel("B")),
    }
    local v12 = makeEffectGroup(
        "Color Correction",
        doToggleColorCorrection,
        function() -- Line: 669; upvalues: u371 (upval)
            return u371
        end,
        v10,
        v11
    )
    v11 = {
        {name = "Intensity", prop = "Intensity", adjCfg = u46.SunRays.Intensity},
        {name = "Spread", prop = "Spread", adjCfg = u46.SunRays.Spread},
    }
    v4 = makeEffectGroup(
        "Sun Rays",
        doToggleSunRays,
        function() -- Line: 699; upvalues: u372 (upval)
            return u372
        end,
        v11
    )
    local v13 = {
        {
            type = "cycle",
            name = "Tonemap",
            items = function() -- Line: 707
                return {Enum.TonemapperPreset.Default, Enum.TonemapperPreset.Retro}
            end,
            getIndex = function() -- Line: 708; upvalues: u373 (upval)
                if u373 and u373.TonemapperPreset == Enum.TonemapperPreset.Retro then
                    return 2
                end

                return 1
            end,
            setIndex = function(a1) -- Line: 714; upvalues: u373 (upval)
                if u373 then
                    local v1 = {Enum.TonemapperPreset.Default, Enum.TonemapperPreset.Retro}
                    u373.TonemapperPreset = v1[a1]
                end
            end,
            displayItem = function(a1) -- Line: 720
                return a1.Name
            end,
        },
    }
    v2[1] = v3
    v2[2] = v5
    v2[3] = v7
    v2[4] = v9
    v2[5] = v12
    v2[6] = v4
    v2[7] = (makeEffectGroup(
        "Color Grading",
        doToggleColorGrading,
        function() -- Line: 703; upvalues: u373 (upval)
            return u373
        end,
        nil,
        v13
    ))
    v1.modes = v2

    if u401 then
        v2 = #v1.modes

        for i = 2, v2 do
            v7 = v1.modes[i]

            function v7.disabled() -- Line: 727; upvalues: u430 (upval)
                return not u430
            end
        end
    end

    return v1
end

local function makeSpeedStiffnessGroup(a1, a2, a3, a4, a5) -- Line: 733; upvalues: u567 (val), u522 (val)
    return {
        type = "group",
        name = a1,
        modes = {
            {
                type = "axis",
                name = "Speed",
                adj = a2.AdjSpeed,
                min = a2.MinSpeed,
                max = a2.MaxSpeed,
                get = function() -- Line: 737; upvalues: u567 (upval), a3 (val)
                    return u567[a3]
                end,
                set = function(a1) -- Line: 738; upvalues: u567 (upval), a3 (val)
                    u567[a3] = a1
                end,
            },
            {
                type = "axis",
                name = "Stiffness",
                adj = a2.AdjStiffness,
                min = a2.MinStiffness,
                max = a2.MaxStiffness,
                get = function() -- Line: 741; upvalues: u522 (upval), a4 (val)
                    return u522[a4]
                end,
                set = function(a1) -- Line: 742; upvalues: u522 (upval), a4 (val), a5 (val)
                    u522[a4] = a1
                    a5:SetFreq(a1)
                end,
            },
        },
    }
end

local u797 = {}
v18 = buildCustomEffectsGroup()
v19 = {
    type = "group",
    name = "Player Lock",
    modes = {
        {
            type = "toggle",
            name = "Enable",
            toggle = function()
                -- Line: 568
                -- upvalues: u507 (ref), DefaultZoom (ref), u46 (val), DefaultHeight (ref), u517 (ref)
                -- upvalues: findPlayerLockRootPart (val)
                u507 = not u507

                if u507 then
                    DefaultZoom = u46.PlayerLock.DefaultZoom
                    DefaultHeight = u46.PlayerLock.DefaultHeight
                    u517 = findPlayerLockRootPart(0)
                end
            end,
            isEnabled = function() -- Line: 753; upvalues: u507 (ref)
                return u507
            end,
        },
        {
            type = "cycle",
            name = "Target",
            items = function() -- Line: 755; upvalues: u515 (ref)
                return u515
            end,
            getIndex = function() -- Line: 756; upvalues: u516 (ref)
                return u516
            end,
            setIndex = function(a1) -- Line: 757; upvalues: u516 (ref), u515 (ref), u517 (ref)
                u516 = a1
                local v1 = u515[a1]
                local Character = v1 and v1.Character

                if not Character then
                    u517 = nil
                    return
                end

                local Humanoid = Character:FindFirstChildOfClass("Humanoid")
                u517 = Humanoid and Humanoid.RootPart or nil
            end,
            displayItem = function(a1) -- Line: 768
                return a1.Name
            end,
        },
    },
}
local v20 = {
    type = "group",
    name = if not u419 then "UI" else "UI Visibility",
    modes = {
        {
            type = "toggle",
            name = "Screen GUIs",
            toggle = function() -- Line: 577; upvalues: u518 (ref), u389 (ref), u355 (ref)
                u518 = not u518

                if u389 then
                    for k, v in pairs(u389.getScreenGuis()) do
                        if v.Parent and v ~= u355 then
                            v.Enabled = u518
                        end
                    end
                end
            end,
            isEnabled = function() -- Line: 774; upvalues: u518 (ref)
                return u518
            end,
        },
        {
            type = "toggle",
            name = "Leaderboard",
            toggle = function() -- Line: 588; upvalues: u519 (ref), StarterGui (val)
                u519 = not u519
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, u519)
            end,
            isEnabled = function() -- Line: 777; upvalues: u519 (ref)
                return u519
            end,
        },
    },
}
local v21 = makeSpeedStiffnessGroup("Movement", u46.Movement, "movement", "movement", u551)
local v22 = makeSpeedStiffnessGroup("Field of View", u46.Fov, "fov", "fov", u560)
local v23 = makeSpeedStiffnessGroup(if not u419 then "Tilt" else "Roll", u46.Roll, "roll", "roll", u564)
u797[1] = v18
u797[2] = v19
u797[3] = v20
u797[4] = v21
u797[5] = v22
u797[6] = v23
u797[7] = (makeSpeedStiffnessGroup(if not u419 then "Pan" else "Rotation", u46.Pan, "pan", "pan", u556))

if u419 then
    u797 = {u797[4], u797[7], u797[6], u797[5], u797[1], u797[2], u797[3]}
end

local isDisabled = nil
local nextEnabledIndex = nil

if u401 then
    function isDisabled(a1) -- Line: 791
        return a1.disabled and a1.disabled()
    end

    function nextEnabledIndex(a1, a2, a3) -- Line: 795; upvalues: isDisabled (ref)
        local v1 = #a1

        for i = 1, v1 do
            a2 = (a2 - 1 + a3) % v1 + 1

            if not isDisabled(a1[a2]) then
                return a2
            end
        end

        return a2
    end
end

function v20() -- Line: 805; upvalues: u572 (ref), u797 (ref), u571 (ref)
    if not (#u572 > 0) then
        return u797[u571]
    end

    local v1 = u572[#u572]

    return v1.modes[v1.index]
end

local function createBinding(a1, a2) -- Line: 816
    local InputBinding = Instance.new("InputBinding")

    if a2.keyCode then
        InputBinding.KeyCode = a2.keyCode
    end

    if a2.up then
        InputBinding.Up = a2.up
    end

    if a2.down then
        InputBinding.Down = a2.down
    end

    if a2.left then
        InputBinding.Left = a2.left
    end

    if a2.right then
        InputBinding.Right = a2.right
    end

    if a2.scale then
        InputBinding.Scale = a2.scale
    end

    if a2.vector2Scale then
        InputBinding.Vector2Scale = a2.vector2Scale
    end

    if a2.responseCurve then
        InputBinding.ResponseCurve = a2.responseCurve
    end

    if a2.primaryModifier then
        InputBinding.PrimaryModifier = a2.primaryModifier
    end

    InputBinding.Parent = a1

    return InputBinding
end

local function createAction(a1, a2) -- Line: 831; upvalues: createBinding (val)
    local InputAction = Instance.new("InputAction")
    InputAction.Name = a2.name
    InputAction.Type = a2.type
    InputAction.Parent = a1

    for i, v in ipairs(a2.bindings) do
        createBinding(InputAction, v)
    end

    return InputAction
end

function v23(a1, a2, a3) -- Line: 843
    local u3 = nil
    local u4 = 0

    return function(a1_2) -- Line: 845; upvalues: u3 (ref), a1 (val), u4 (ref), a2 (val), a3 (val)
        local v1 = math.abs(a1_2)

        if v1 > 0.01 then
            v1 = os.clock()

            if u3 ~= nil and v1 - u3 <= a1 then
                if a2 <= v1 - u4 then
                    a3()

                    u4 = v1
                end

                u3 = nil

                return
            end

            u3 = v1
        end
    end,
        function() -- Line: 859; upvalues: u3 (ref)
            u3 = nil
        end
end

;(function()
    -- Line: 863
    -- upvalues: u46 (val), u425 (ref), StarterPlayer (val), u531 (ref), createAction (val), u565 (val), u566 (val)
    -- upvalues: u569 (ref), u545 (ref), u564 (val), u568 (ref), u401 (ref), u570 (ref), u574 (ref), u572 (ref)
    -- upvalues: nextEnabledIndex (ref), u797 (ref), u571 (ref), u573 (ref), isDisabled (ref)
    local _script_2
    local Actions = u46.Actions

    if not u425 then
        _script_2 = script
    else
        local Folder = Instance.new("Folder")
        Folder.Name = "FreecamInput"
        Folder.Parent = StarterPlayer

        script.Destroying:Connect(function() -- Line: 871; upvalues: Folder (val)
            Folder:Destroy()
        end)

        _script_2 = Folder
    end

    local InputContext = Instance.new("InputContext")
    InputContext.Name = "FreecamToggleContext"
    InputContext.Priority = 3000
    InputContext.Sink = false
    InputContext.Enabled = true
    InputContext.Parent = _script_2
    u531 = createAction(InputContext, Actions.Toggle)
    local InputContext_2 = Instance.new("InputContext")
    InputContext_2.Name = "FreecamInputContext"
    InputContext_2.Priority = 2000
    InputContext_2.Sink = true
    InputContext_2.Enabled = false
    InputContext_2.Parent = _script_2
    u565._sinkContext = InputContext_2
    u566.Pan = createAction(InputContext_2, Actions.Pan)
    u566.MovementMove = createAction(InputContext_2, Actions.MovementMove)
    u566.MovementElevate = createAction(InputContext_2, Actions.MovementElevate)
    u566.Fov = createAction(InputContext_2, Actions.Fov)
    u566.Shift = createAction(InputContext_2, Actions.Shift)
    local v1 = createAction(InputContext_2, Actions.Tilt)
    u566.Tilt = v1
    local Threshold = u46.DoubleTap.Threshold
    local Debounce = u46.DoubleTap.Debounce

    local function u75() -- Line: 909; upvalues: u545 (upval), u564 (upval), u568 (upval)
        u545 = Vector3.new(u545.x, u545.y, 0)
        u564:Reset(0)

        u568 = true
    end

    local u76 = nil
    local u77 = 0

    function u569() -- Line: 859; upvalues: u76 (ref)
        u76 = nil
    end

    local function u82(a1) -- Line: 845; upvalues: u76 (ref), Threshold (val), u77 (ref), Debounce (val), u75 (val)
        local v1 = math.abs(a1)

        if v1 > 0.01 then
            v1 = os.clock()

            if u76 ~= nil and v1 - u76 <= Threshold then
                if Debounce <= v1 - u77 then
                    u75()

                    u77 = v1
                end

                u76 = nil

                return
            end

            u76 = v1
        end
    end

    v1.StateChanged:Connect(function(a1) -- Line: 915; upvalues: u568 (upval), u82 (ref); types: a1: number
        if not u568 then
            u82(a1)
            return
        end

        if (math.abs(a1)) < 0.01 then
            u568 = false
        end
    end)

    ;(createAction(InputContext_2, Actions.ModeToggle)).StateChanged:Connect(function(a1)
        -- Line: 924
        -- upvalues: u401 (upval), u570 (upval), u574 (upval), u572 (upval), nextEnabledIndex (upval), u797 (upval)
        -- upvalues: u571 (upval), u573 (upval)
        -- types: a1: boolean
        if not a1 then
            return
        end

        if not u401 then
            if u570 then
                if u573 then
                    u573 = false
                    return
                end

                if #u572 > 0 then
                    u572[#u572] = nil
                    return
                end

                u570 = false

                return
            end

            u570 = true

            return
        end

        if not u570 then
            u570 = true
            return
        end

        if u574 then
            u574 = false
            return
        end

        local v1 = #u572

        if not (v1 > 0) then
            v1 = nextEnabledIndex(u797, u571, -1)

            if v1 < u571 then
                u571 = v1
                return
            end

            u570 = false

            return
        end

        v1 = u572[#u572]
        local v2 = nextEnabledIndex(v1.modes, v1.index, -1)

        if v2 < v1.index then
            v1.index = v2
            return
        end

        u572[#u572] = nil
    end)

    ;(createAction(InputContext_2, Actions.ModeNext)).StateChanged:Connect(function(a1)
        -- Line: 965
        -- upvalues: u401 (upval), u570 (upval), u574 (upval), u572 (upval), nextEnabledIndex (upval), u571 (upval)
        -- upvalues: u797 (upval), u573 (upval)
        -- types: a1: boolean
        local v1

        if not a1 then
            return
        end

        if u401 then
            if not u570 then
                u570 = true
                return
            end

            if u574 then
                u574 = false
                return
            end

            if not (#u572 > 0) then
                u571 = nextEnabledIndex(u797, u571, 1)
                return
            end

            v1 = u572[#u572]
            v1.index = nextEnabledIndex(v1.modes, v1.index, 1)

            return
        end

        if not u570 or u573 then
            return
        end

        v1 = #u572

        if v1 > 0 then
            v1 = u572[#u572]
            v1.index = v1.index % #v1.modes + 1

            return
        end

        v1 = u797[u571]

        if v1.type == "group" then
            table.insert(
                u572,
                {index = 1, modes = v1.modes, groupName = v1.name}
            )
            return
        end

        if v1.type == "toggle" then
            v1.toggle()
            return
        end

        if v1.type == "cycle" then
            local v2 = v1.items()

            if not (#v2 > 0) then
                return
            end

            v1.setIndex(v1.getIndex() % #v2 + 1)

            return
        end

        if v1.type == "action" then
            v1.action()
            return
        end

        if v1.type == "axis" then
            u573 = true
        end
    end)

    local v2 = createAction(InputContext_2, Actions.ModeAxis)
    v2.StateChanged:Connect(function(a1)
        -- Line: 1004
        -- upvalues: u570 (upval), u401 (upval), u572 (upval), u797 (upval), u571 (upval), u574 (upval)
        -- upvalues: isDisabled (upval), u573 (upval)
        -- types: a1: number
        if u570 and a1 ~= 0 then
            local v1, v2

            if not u401 then
                if u573 then
                    return
                end

                v1 = #u572

                if v1 > 0 then
                    v2 = #u572

                    if not (v2 > 0) then
                        v1 = u797[u571]
                    else
                        v2 = u572[#u572]
                        v1 = v2.modes[v2.index]
                    end

                    if v1.type == "group" then
                        table.insert(
                            u572,
                            {index = 1, modes = v1.modes, groupName = v1.name}
                        )
                        return
                    end

                    if v1.type == "toggle" then
                        v1.toggle()
                        return
                    end

                    if v1.type ~= "cycle" then
                        if v1.type == "action" then
                            v1.action()
                            return
                        end

                        return
                    end

                    v2 = v1.items()

                    if #v2 == 0 then
                        return
                    end

                    if a1 > 0 then
                        v1.setIndex(v1.getIndex() % #v2 + 1)
                        return
                    end

                    if not (a1 < 0) then
                        return
                    end

                    v1.setIndex((v1.getIndex() - 2) % #v2 + 1)

                    return
                end

                if a1 > 0 then
                    u571 = u571 % #u797 + 1
                    return
                end

                if a1 < 0 then
                    u571 = (u571 - 2) % #u797 + 1
                end

                return
            end

            v2 = #u572

            if not (v2 > 0) then
                v1 = u797[u571]
            else
                v2 = u572[#u572]
                v1 = v2.modes[v2.index]
            end

            if u574 then
                if v1.type == "toggle" then
                    v1.toggle()
                    return
                end

                if v1.type ~= "cycle" then
                    if v1.type == "action" then
                        v1.action()
                        return
                    end

                    if v1.type == "axis" then
                        return
                    end

                    return
                end

                v2 = v1.items()

                if not (#v2 > 0) then
                    return
                end

                if a1 > 0 then
                    v1.setIndex(v1.getIndex() % #v2 + 1)
                    return
                end

                v1.setIndex((v1.getIndex() - 2) % #v2 + 1)

                return
            end

            if not (a1 > 0) then
                if a1 < 0 then
                    u574 = false

                    if #u572 > 0 then
                        u572[#u572] = nil
                        return
                    end

                    u570 = false

                    return
                end

                return
            end

            if isDisabled(v1) then
                return
            end

            if v1.type == "group" then
                table.insert(
                    u572,
                    {index = 1, modes = v1.modes, groupName = v1.name}
                )
                return
            end

            if v1.type == "action" then
                v1.action()
                return
            end

            u574 = true
        end
    end)

    u566.ModeAxis = v2
end)()

function u565.Movement() -- Line: 1079; upvalues: u566 (val), u567 (val), u46 (val)
    local State = u566.MovementMove:GetState()
    local v1 = Vector3.new(State.X, u566.MovementElevate:GetState(), State.Y)
    local movement = u567.movement

    return v1 * (movement * (u566.Shift:GetState() and u46.Movement.ShiftMul or 1))
end

function u565.Pan() -- Line: 1085; upvalues: u566 (val), u567 (val)
    local State = u566.Pan:GetState()
    return (Vector2.new(State.Y, -State.X)) * u567.pan
end

function u565.Fov() -- Line: 1090; upvalues: u566 (val), u567 (val)
    return (u566.Fov:GetState()) * u567.fov
end

function u565.Roll() -- Line: 1094; upvalues: u568 (ref), u566 (val), u567 (val)
    return (if not u568 then u566.Tilt:GetState() else 0) * u567.roll
end

function u565.ModeControl(a1)
    -- Line: 1098
    -- upvalues: u570 (ref), u401 (ref), u574 (ref), u572 (ref), u573 (ref), u797 (ref), u571 (ref), u566 (val)
    -- upvalues: clamp (val)
    local v1, v2

    if not u570 then
        return
    end

    if u401 then
        if not u574 then
            return
        end

        v2 = #u572

        if not (v2 > 0) then
            v1 = u797[u571]
        else
            v2 = u572[#u572]
            v1 = v2.modes[v2.index]
        end

        if v1.type ~= "axis" then
            return
        end

        v2 = (u566.ModeAxis:GetState()) * v1.adj * a1

        if v2 ~= 0 then
            v1.set((clamp(v1.get() + v2, v1.min, v1.max)))
        end

        return
    end

    if #u572 == 0 and not u573 then
        return
    end

    v2 = #u572

    if not (v2 > 0) then
        v1 = u797[u571]
    else
        v2 = u572[#u572]
        v1 = v2.modes[v2.index]
    end

    if v1.type ~= "axis" then
        return
    end

    v2 = (u566.ModeAxis:GetState()) * v1.adj * a1

    if v2 ~= 0 then
        v1.set((clamp(v1.get() + v2, v1.min, v1.max)))
    end
end

function u565.StartCapture() -- Line: 1113; upvalues: u565 (val)
    u565._sinkContext.Enabled = true
end

function u565.StopCapture()
    -- Line: 1117
    -- upvalues: u565 (val), u568 (ref), u569 (ref), u570 (ref), u401 (ref), u572 (ref), u574 (ref), u573 (ref)
    u565._sinkContext.Enabled = false
    u568 = false

    if u569 then
        u569()
    end

    u570 = false

    if not u401 then
        u572 = {}
    else
        table.clear(u572)

        u574 = false
    end

    u573 = false
end

function u565.getModeActive() -- Line: 1131; upvalues: u570 (ref)
    return u570
end

function u565.getModeName() -- Line: 1133; upvalues: u572 (ref), u797 (ref), u571 (ref)
    local v1
    local v2 = #u572

    if not (v2 > 0) then
        v1 = u797[u571]
    else
        v2 = u572[#u572]
        v1 = v2.modes[v2.index]
    end

    return v1.name
end

function u565.getModeBreadcrumb() -- Line: 1137; upvalues: u572 (ref)
    if #u572 == 0 then
        return ""
    end

    local v1 = {}

    for i, v in ipairs(u572) do
        table.insert(v1, v.groupName)
    end

    return table.concat(v1, " › ")
end

function u565.getModeDisplay() -- Line: 1145; upvalues: u572 (ref), u797 (ref), u571 (ref), u413 (ref)
    local v1
    local v2 = #u572

    if not (v2 > 0) then
        v1 = u797[u571]
    else
        v2 = u572[#u572]
        v1 = v2.modes[v2.index]
    end

    if v1.type == "group" then
        return ""
    end

    if v1.type == "axis" then
        return string.format(u413 and v1.format or "%.2f", v1.get())
    end

    if v1.type == "toggle" then
        if v1.isEnabled() then
            return "ON"
        end

        return "OFF"
    end

    if v1.type ~= "cycle" then
        if v1.type == "action" then
            return "(fire)"
        end

        return ""
    end

    v2 = v1.items()

    if #v2 == 0 then
        return "None"
    end

    local v3 = v2[v1.getIndex()]

    return v3 and v1.displayItem(v3) or "None"
end

function u565.getModeHint() -- Line: 1164; upvalues: u797 (ref), u571 (ref), u572 (ref), u573 (ref)
    local v1
    local v2 = u797[u571]

    local function lrVerb(a1) -- Line: 1167
        if a1 == "axis" then
            return "Hold to adjust"
        end

        if a1 == "toggle" then
            return "Tap to flip"
        end

        if a1 == "cycle" then
            return "Tap to cycle"
        end

        if a1 == "action" then
            return "Tap to fire"
        end

        if a1 == "group" then
            return "Enter"
        end

        return nil
    end

    local v3 = #u572

    if not (v3 > 0) then
        if u573 then
            local type_2 = v2.type
            v3 = if type_2 ~= "axis" then
                if type_2 ~= "toggle" then
                    if type_2 ~= "cycle" then
                        if type_2 ~= "action" then
                            if type_2 ~= "group" then nil else "Enter"
                        else
                            "Tap to fire"
                    else
                        "Tap to cycle"
                else
                    "Tap to flip"
            else
                "Hold to adjust"

            return {nav = "[↑] Back", action = v3 and "[←][→] " .. v3 or ""}
        end

        local type_3 = v2.type
        local v4 = if type_3 ~= "group" then
            if type_3 ~= "toggle" then
                if type_3 ~= "cycle" then
                    if type_3 ~= "action" then if type_3 ~= "axis" then "Select" else "Adjust" else "Fire"
                else
                    "Cycle"
            else
                "Flip"
        else
            "Enter"
        local name = u797[(u571 - 2) % #u797 + 1].name
        local name_2 = u797[u571 % #u797 + 1].name

        return {
            nav = "[↑] Close  [↓] " .. v4,
            action = "[←] " .. name .. "  [→] " .. name_2,
        }
    end

    v3 = u572[#u572]
    local v5 = "[↑] Back  [↓] " .. v3.modes[v3.index % #v3.modes + 1].name
    local v6 = #u572

    if not (v6 > 0) then
        v1 = u797[u571]
    else
        v6 = u572[#u572]
        v1 = v6.modes[v6.index]
    end

    local type = v1.type
    local v7 = if type ~= "axis" then
        if type ~= "toggle" then
            if type ~= "cycle" then
                if type ~= "action" then if type ~= "group" then nil else "Enter" else "Tap to fire"
            else
                "Tap to cycle"
        else
            "Tap to flip"
    else
        "Hold to adjust"
    v1 = {}
    v1.nav = v5
    v1.action = v7 and "[←][→] " .. v7 or ""

    return v1
end

function u565.getTintColorName() -- Line: 1206; upvalues: u644 (ref), u576 (val)
    if u644 >= 1 and u644 <= #u576 then
        return u576[u644].name
    end

    return "Custom"
end

function u565.getActiveGroupName() -- Line: 1212; upvalues: u570 (ref), u572 (ref)
    if u570 and #u572 ~= 0 then
        return u572[1].groupName
    end

    return nil
end

if u401 then
    u565._navigationStack = u572
    u565._modes = u797

    function u565._getModeIndex() -- Line: 1220; upvalues: u571 (ref)
        return u571
    end

    function u565._isMonitorItemSelected() -- Line: 1221; upvalues: u574 (ref)
        return u574
    end
end

local u941 = {}
local v24 = {
    key = "bloom",
    group = "Custom Post Processing",
    get = function() -- Line: 1228; upvalues: u369 (ref)
        return u369
    end,
    fmt = function(a1) -- Line: 1229
        return string.format("Intensity: %.2f  Size: %.1f\nThreshold: %.2f", a1.Intensity, a1.Size, a1.Threshold)
    end,
}
local v25 = {
    key = "blur",
    group = "Custom Post Processing",
    get = function() -- Line: 1231; upvalues: u370 (ref)
        return u370
    end,
    fmt = function(a1) -- Line: 1232
        return string.format("Size: %.1f", a1.Size)
    end,
}
local v26 = {
    key = "cc",
    group = "Custom Post Processing",
    get = function() -- Line: 1233; upvalues: u371 (ref)
        return u371
    end,
    fmt = function(a1) -- Line: 1234; upvalues: u565 (val)
        return string.format("Brightness: %.2f  Contrast: %.2f\nSaturation: %.2f  Tint: %s", a1.Brightness, a1.Contrast, a1.Saturation, u565.getTintColorName())
    end,
}
local v27 = {
    key = "sunrays",
    group = "Custom Post Processing",
    get = function() -- Line: 1236; upvalues: u372 (ref)
        return u372
    end,
    fmt = function(a1) -- Line: 1237
        return string.format("Intensity: %.2f  Spread: %.2f", a1.Intensity, a1.Spread)
    end,
}
local v28 = {
    key = "colorgrading",
    group = "Custom Post Processing",
    get = function() -- Line: 1239; upvalues: u373 (ref)
        return u373
    end,
    fmt = function(a1) -- Line: 1240
        return string.format("Color Grading: %s", a1.TonemapperPreset.Name)
    end,
}
local v29 = {
    key = "dof",
    group = "Custom Post Processing",
    get = function() -- Line: 1241; upvalues: u368 (ref)
        return u368
    end,
    fmt = function(a1) -- Line: 1242
        return string.format("Far: %.2f  Near: %.2f\nDistance: %.1f  Radius: %.1f", a1.FarIntensity, a1.NearIntensity, a1.FocusDistance, a1.InFocusRadius)
    end,
}
u941[1] = v24
u941[2] = v25
u941[3] = v26
u941[4] = v27
u941[5] = v28
u941[6] = v29

function v24(a1, a2) -- Line: 1246
    a1.bubble.Visible = a2 ~= ""

    if a2 ~= "" then
        a1.label.Text = a2
    end
end

local u998 = nil
local u1008 = nil
local u1012 = nil

if u401 then
    local u1006 = {}
    local u1007 = 12

    function u1008(a1) -- Line: 1256; upvalues: u1006 (ref), u1007 (ref), u998 (ref)
        local Frame_2, TextLabel_2, TextLabel_3, UICorner_2, UIPadding_2
        local Frame = Instance.new("Frame")
        Frame.Name = "FreecamMonitorPanel"
        Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        Frame.BackgroundTransparency = 0.2
        Frame.BorderSizePixel = 0
        Frame.Size = UDim2.new(0, 240, 0, 0)
        Frame.AutomaticSize = Enum.AutomaticSize.Y
        Frame.AnchorPoint = Vector2.new(1, 1)
        Frame.Position = UDim2.new(1, -16, 1, -16)
        Frame.Visible = false
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0, 8)
        UICorner.Parent = Frame
        local UIPadding = Instance.new("UIPadding")
        UIPadding.PaddingTop = UDim.new(0, 8)
        UIPadding.PaddingBottom = UDim.new(0, 8)
        UIPadding.PaddingLeft = UDim.new(0, 12)
        UIPadding.PaddingRight = UDim.new(0, 12)
        UIPadding.Parent = Frame
        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.FillDirection = Enum.FillDirection.Vertical
        UIListLayout.Padding = UDim.new(0, 1)
        UIListLayout.Parent = Frame
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "Breadcrumb"
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
        TextLabel.Font = Enum.Font.GothamMedium
        TextLabel.TextSize = 11
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.Size = UDim2.new(1, 0, 0, 16)
        TextLabel.LayoutOrder = 0
        TextLabel.Visible = false
        TextLabel.Parent = Frame
        u1006 = {}
        local v1 = u1007

        for i = 1, v1 do
            Frame_2 = Instance.new("Frame")
            Frame_2.Name = "Row" .. i
            Frame_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Frame_2.BackgroundTransparency = 1
            Frame_2.BorderSizePixel = 0
            Frame_2.Size = UDim2.new(1, 0, 0, 22)
            Frame_2.LayoutOrder = i
            Frame_2.Visible = false
            UICorner_2 = Instance.new("UICorner")
            UICorner_2.CornerRadius = UDim.new(0, 4)
            UICorner_2.Parent = Frame_2
            UIPadding_2 = Instance.new("UIPadding")
            UIPadding_2.PaddingLeft = UDim.new(0, 6)
            UIPadding_2.PaddingRight = UDim.new(0, 6)
            UIPadding_2.Parent = Frame_2
            TextLabel_2 = Instance.new("TextLabel")
            TextLabel_2.Name = "Name"
            TextLabel_2.BackgroundTransparency = 1
            TextLabel_2.TextColor3 = Color3.new(1, 1, 1)
            TextLabel_2.Font = Enum.Font.GothamMedium
            TextLabel_2.TextSize = 14
            TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
            TextLabel_2.Size = UDim2.new(0.55, 0, 1, 0)
            TextLabel_2.Position = UDim2.new(0, 0, 0, 0)
            TextLabel_2.Parent = Frame_2
            TextLabel_3 = Instance.new("TextLabel")
            TextLabel_3.Name = "Value"
            TextLabel_3.BackgroundTransparency = 1
            TextLabel_3.TextColor3 = Color3.fromRGB(180, 180, 180)
            TextLabel_3.Font = Enum.Font.GothamMedium
            TextLabel_3.TextSize = 14
            TextLabel_3.TextXAlignment = Enum.TextXAlignment.Right
            TextLabel_3.Size = UDim2.new(0.45, 0, 1, 0)
            TextLabel_3.Position = UDim2.new(0.55, 0, 0, 0)
            TextLabel_3.Parent = Frame_2
            Frame_2.Parent = Frame
            u1006[i] = {frame = Frame_2, nameLabel = TextLabel_2, valueLabel = TextLabel_3}
        end

        local TextLabel_4 = Instance.new("TextLabel")
        TextLabel_4.Name = "Hint"
        TextLabel_4.BackgroundTransparency = 1
        TextLabel_4.TextColor3 = Color3.fromRGB(120, 120, 120)
        TextLabel_4.Font = Enum.Font.Gotham
        TextLabel_4.TextSize = 12
        TextLabel_4.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel_4.Size = UDim2.new(1, 0, 0, 20)
        TextLabel_4.LayoutOrder = u1007 + 1
        TextLabel_4.Parent = Frame
        Frame.Parent = a1
        u998 = {panel = Frame, breadcrumb = TextLabel, hint = TextLabel_4}
    end

    local function u1009(a1) -- Line: 1361; upvalues: u413 (ref)
        if a1.type == "group" then
            return "›"
        end

        if a1.type == "toggle" then
            if a1.isEnabled() then
                return "On"
            end

            return "Off"
        end

        if a1.type == "axis" then
            return string.format(u413 and a1.format or "%.2f", a1.get())
        end

        if a1.type ~= "cycle" then
            if a1.type == "action" then
                return ""
            end

            return ""
        end

        local v1 = a1.items()

        if #v1 == 0 then
            return "--"
        end

        local v2 = v1[a1.getIndex()]

        return v2 and a1.displayItem(v2) or "--"
    end

    local function u1011(a1, a2, a3) -- Line: 1379
        if a1.type == "toggle" then
            if a1.isEnabled() then
                return Color3.fromRGB(0, 176, 111)
            end

            return Color3.fromRGB(150, 150, 150)
        end

        if a2 and a3 then
            return Color3.new(1, 1, 1)
        end

        return Color3.fromRGB(180, 180, 180)
    end

    function u1012()
        -- Line: 1393
        -- upvalues: u998 (ref), u565 (val), u1007 (ref), u1006 (ref), u1009 (ref), u1011 (ref), u419 (ref)
        local disabled, index, modes, v1, v2, v3, v4, valueLabel

        if not u998 then
            return
        end

        local panel = u998.panel

        if not u565.getModeActive() then
            panel.Visible = false
            return
        end

        panel.Visible = true
        local v5 = #u565._navigationStack

        if not (v5 > 0) then
            modes = u565._modes
            index = u565._getModeIndex()
        else
            v5 = u565._navigationStack[#u565._navigationStack]
            modes = v5.modes
            index = v5.index
        end

        v5 = u565.getModeBreadcrumb()
        u998.breadcrumb.Text = v5
        u998.breadcrumb.Visible = v5 ~= ""
        local v6 = u565._isMonitorItemSelected()
        local v7 = math.min(#modes, u1007)
        local v8 = u1007

        for i = 1, v8 do
            v4 = u1006[i]

            if not (i <= v7) then
                v4.frame.Visible = false
            else
                v1 = modes[i]
                v2 = i == index
                disabled = v1.disabled and v1.disabled()
                v4.frame.Visible = true

                if not v2 then
                    if not disabled then
                        v4.nameLabel.Text = "  " .. v1.name
                        v4.nameLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
                    else
                        v4.nameLabel.Text = "  " .. v1.name
                        v4.nameLabel.TextColor3 = Color3.fromRGB(80, 80, 80)
                    end

                    v4.nameLabel.Font = Enum.Font.GothamMedium
                    v4.frame.BackgroundTransparency = 1
                elseif not disabled then
                    v4.nameLabel.Text = "> " .. v1.name
                    v4.nameLabel.TextColor3 = Color3.new(1, 1, 1)
                    v4.nameLabel.Font = Enum.Font.GothamMedium
                    v3 = if not v6 then 1 else 0.88
                    v4.frame.BackgroundTransparency = v3
                else
                    if not disabled then
                        v4.nameLabel.Text = "  " .. v1.name
                        v4.nameLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
                    else
                        v4.nameLabel.Text = "  " .. v1.name
                        v4.nameLabel.TextColor3 = Color3.fromRGB(80, 80, 80)
                    end

                    v4.nameLabel.Font = Enum.Font.GothamMedium
                    v4.frame.BackgroundTransparency = 1
                end

                v4.valueLabel.Text = u1009(v1)
                valueLabel = v4.valueLabel
                v3 = disabled and Color3.fromRGB(60, 60, 60) or u1011(v1, v2, v6)
                valueLabel.TextColor3 = v3
            end
        end

        if not v6 then
            u998.hint.Text = "↑↓ Navigate   → Select   ← Back"
            return
        end

        if u419 then
            u998.hint.Text = "↑↓ Exit selection   ←→ Adjust"
            return
        end

        u998.hint.Text = "←→ Adjust   ↑↓ Exit selection"
    end
end

local function StepFreecam(a1)
    -- Line: 1467
    -- upvalues: u565 (val), u551 (val), u556 (val), u560 (val), u564 (val), u546 (ref), rad (val), tan (val)
    -- upvalues: sqrt (val), u46 (val), clamp (val), u520 (ref), u521 (ref), u545 (ref), u543 (ref), u507 (ref)
    -- upvalues: u517 (ref), DefaultZoom (ref), DefaultHeight (ref), u401 (ref), u1012 (ref), u387 (ref), u388 (ref)
    -- upvalues: u355 (ref), u515 (ref), u516 (ref), u941 (val), CurrentCamera (ref)
    local v1
    u565.ModeControl(a1)

    local v2 = u551:Update(a1, (u565.Movement()))
    local v3 = u556:Update(a1, (u565.Pan()))
    local v4 = u560:Update(a1, (u565.Fov()))
    local v5 = u564:Update(a1, (u565.Roll()))
    local v6 = sqrt(0.7002075382097097 / tan((rad(u546 / 2))))
    local v7 = u546
    u546 = clamp(u546 + v4 * u46.Fov.Gain * (a1 / v6), 1, 120)

    if 0.01 < (math.abs(u546 - v7)) then
        u520 = os.clock()
    end

    if 0.05 < v2.Magnitude
        or 0.0005 < v3.Magnitude
        or 0.0005 < (math.abs(v5))
        or 0.0005 < (math.abs(v4)) then
        u521 = os.clock()
    end

    local v8 = v3 * u46.Pan.Gain * (a1 / v6)
    u545 = u545
        + Vector3.new(v8.X, v8.Y, v5 * u46.Roll.Gain * (a1 / v6))

    local function wrapAngle(a1) -- Line: 1489
        local v1 = a1 % 6.283185307179586
        return v1 > 3.141592653589793 and v1 - 6.283185307179586 or v1
    end

    local v9 = u545.x % 6.283185307179586
    local v10 = v9 > 3.141592653589793 and v9 - 6.283185307179586 or v9
    local v11 = u545.y % 6.283185307179586
    local v12 = u545.z % 6.283185307179586
    u545 = Vector3.new(v10, v11 > 3.141592653589793 and v11 - 6.283185307179586 or v11, v12 > 3.141592653589793 and v12 - 6.283185307179586 or v12)
    local v13 = Vector3.new(v2.X, v2.Y, -v2.Z)
    v10 = (CFrame.new(u543)) * CFrame.fromOrientation(u545.x, u545.y, u545.z)
        * CFrame.new(v13 * u46.Movement.Gain * a1)

    if u507 and u517 and u517.Parent then
        local PlayerLock = u46.PlayerLock
        v11 = -v2.Z * u46.Movement.Gain.Z * a1
        v12 = v2.Y * u46.Movement.Gain.Y * a1
        DefaultZoom = clamp(DefaultZoom + v11, PlayerLock.MinZoom, PlayerLock.MaxZoom)
        DefaultHeight = clamp(DefaultHeight + v12, -PlayerLock.HeightRange, PlayerLock.HeightRange)
        local new = CFrame.new
        v1 = DefaultHeight
        v10 = (new(u517.Position + Vector3.new(0, v1, 0)))
            * CFrame.fromOrientation(u545.x, u545.y, u545.z)
            * CFrame.new(0, 0, DefaultZoom)
    end

    if u401 then
        u1012()
    elseif u387 and u387.Parent and u388 and u355 and u355.Parent then
        local mode = u388.mode

        if not u565.getModeActive() then
            u387.Visible = false
        else
            local v14, v15, v16
            v11 = os.clock() - u521

            if not (v11 < 2) then
                u388.status.bubble.Visible = false
            else
                v11 = {}
                v11[#v11 + 1] = (string.format("X: %.0f  Y: %.0f  Z: %.0f", u543.X, u543.Y, u543.Z))
                v11[#v11 + 1] = (string.format("Pitch: %.1f°  Yaw: %.1f°  Roll: %.1f°", math.deg(u545.X), math.deg(u545.Y), (math.deg(u545.Z))))

                if os.clock() - u520 < 2 then
                    v11[#v11 + 1] = (string.format("Field of View: %.1f", u546))
                end

                if a1 > 0 then
                    v12 = (v10.p - u543).Magnitude / a1

                    if v12 > 0.5 then
                        v11[#v11 + 1] = (string.format("Speed: %.1f", v12))
                    end
                end

                local status = u388.status
                v14 = table.concat(v11, "\n")
                status.bubble.Visible = v14 ~= ""

                if v14 ~= "" then
                    status.label.Text = v14
                end
            end

            if not u507 or not (#u515 > 0) or u565.getActiveGroupName() == "Player Lock" then
                u388.lock.bubble.Visible = false
            else
                local lock = u388.lock
                v12 = string.format("Lock: %s", u515[u516].Name)
                lock.bubble.Visible = v12 ~= ""

                if v12 ~= "" then
                    lock.label.Text = v12
                end
            end

            v11 = u565.getActiveGroupName()

            for i, v in ipairs(u941) do
                v15 = v.get()

                if not v15 or not v15.Enabled or v11 == v.group then
                    u388[v.key].bubble.Visible = false
                else
                    v1 = u388[v.key]
                    v16 = v.fmt(v15)
                    v1.bubble.Visible = v16 ~= ""

                    if v16 ~= "" then
                        v1.label.Text = v16
                    end
                end
            end

            mode.bubble.Visible = true
            v12 = u565.getModeBreadcrumb()
            mode.breadcrumb.Text = v12
            mode.breadcrumb.Visible = v12 ~= ""
            v14 = u565.getModeName()
            local v17 = u565.getModeDisplay()
            mode.title.Text = not (v17 == "") and v14 .. ": " .. v17 or v14
            local v18 = u565.getModeHint()
            mode.nav.Text = v18.nav
            mode.nav.Visible = v18.nav ~= ""
            mode.action.Text = v18.action
            mode.action.Visible = v18.action ~= ""
            u387.Visible = true
        end
    end

    u543 = v10.p
    CurrentCamera.CFrame = v10
    CurrentCamera.Focus = v10
    CurrentCamera.FieldOfView = u546
end

u389 = {}
local u1186 = nil
local u1187 = nil
local u1188 = nil
local u1189 = nil
local u1190 = nil
local u1191 = nil
local u1192 = {}
local u1193 = {Backpack = true, Chat = true, Health = true, PlayerList = true}
local u1194 = {BadgesNotificationsActive = true, PointsNotificationsActive = true}

function u389.Push()
    -- Line: 1600
    -- upvalues: u1193 (val), StarterGui (val), u1194 (val), LocalPlayer (ref), u1192 (ref), u504 (ref), u518 (ref)
    -- upvalues: u1191 (ref), CurrentCamera (ref), u1188 (ref), u1190 (ref), u1189 (ref), u1187 (ref)
    -- upvalues: UserInputService (val), u1186 (ref)
    local v1

    for k in pairs(u1193) do
        v1 = Enum.CoreGuiType[k]
        u1193[k] = (StarterGui:GetCoreGuiEnabled(v1))

        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType[k], false)
    end

    for k2 in pairs(u1194) do
        u1194[k2] = (StarterGui:GetCore(k2))
        StarterGui:SetCore(k2, false)
    end

    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if PlayerGui then
        for k3, v in pairs(PlayerGui:GetChildren()) do
            if v:IsA("ScreenGui") and v.Enabled then
                u1192[#u1192 + 1] = v
                v.Enabled = false
            end
        end

        u504 = PlayerGui.ChildAdded:Connect(function(a1) -- Line: 1617; upvalues: u1192 (upval), u518 (upval)
            if a1:IsA("ScreenGui") and a1.Enabled then
                u1192[#u1192 + 1] = a1
                a1.Enabled = u518
            end
        end)
    end

    u1191 = CurrentCamera.FieldOfView
    CurrentCamera.FieldOfView = 70
    u1188 = CurrentCamera.CameraType
    CurrentCamera.CameraType = Enum.CameraType.Custom
    u1190 = CurrentCamera.CFrame
    u1189 = CurrentCamera.Focus
    u1187 = UserInputService.MouseIconEnabled
    UserInputService.MouseIconEnabled = false
    u1186 = Enum.MouseBehavior.Default
    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
end

function u389.Pop()
    -- Line: 1641
    -- upvalues: u1193 (val), StarterGui (val), u1194 (val), u1192 (ref), u355 (ref), u504 (ref), CurrentCamera (ref)
    -- upvalues: u1191 (ref), u1188 (ref), u1190 (ref), u1189 (ref), UserInputService (val), u1187 (ref), u1186 (ref)
    for k, v in pairs(u1193) do
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType[k], v)
    end

    for k2, i in pairs(u1194) do
        StarterGui:SetCore(k2, i)
    end

    for k3, j in pairs(u1192) do
        if j.Parent and j ~= u355 then
            j.Enabled = true
        end
    end

    if u504 then
        u504:Disconnect()

        u504 = nil
    end

    u1192 = {}
    CurrentCamera.FieldOfView = u1191
    u1191 = nil
    CurrentCamera.CameraType = u1188
    u1188 = nil
    CurrentCamera.CFrame = u1190
    u1190 = nil
    CurrentCamera.Focus = u1189
    u1189 = nil
    UserInputService.MouseIconEnabled = u1187
    u1187 = nil
    UserInputService.MouseBehavior = u1186
    u1186 = nil
end

function u389.getScreenGuis() -- Line: 1666; upvalues: u1192 (ref)
    return u1192
end

local function removePlayerFromList(a1) -- Line: 1669; upvalues: u515 (ref), u516 (ref), u507 (ref)
    local v1

    for i, v in ipairs(u515) do
        if v == a1 then
            table.remove(u515, i)

            if u516 == i and u507 then
                u507 = false
                u516 = 1
            end

            if i < u516 then
                u516 = u516 - 1
            end

            v1 = u516

            if not (#u515 < v1) and not (u516 < 1) then
                break
            end

            u516 = 1

            return
        end
    end
end

local function initializePlayerList()
    -- Line: 1684
    -- upvalues: u515 (ref), Players (val), LocalPlayer (ref), u516 (ref), u505 (ref), u506 (ref)
    -- upvalues: removePlayerFromList (val)
    u515 = Players:GetPlayers()

    for i, v in ipairs(u515) do
        if v == LocalPlayer then
            u516 = i
            break
        end
    end

    u505 = Players.PlayerAdded:Connect(function(a1) -- Line: 1689; upvalues: u515 (upval)
        table.insert(u515, a1)
    end)
    u506 = Players.PlayerRemoving:Connect(removePlayerFromList)
end

local function StartFreecam()
    -- Line: 1693
    -- upvalues: initializePlayerList (val), CurrentCamera (ref), u545 (ref), u543 (ref), u546 (ref), u551 (val)
    -- upvalues: u556 (val), u560 (val), u564 (val), u355 (ref), LocalPlayer (ref), u401 (ref), u998 (ref), u1008 (ref)
    -- upvalues: u387 (ref), u388 (ref), u389 (ref), u436 (ref), u374 (val), u407 (ref), RunService (val)
    -- upvalues: StepFreecam (val), u565 (val)
    local class, v1, v2, v3
    initializePlayerList()

    local CFrame_2 = CurrentCamera.CFrame
    u545 = Vector3.new((CFrame_2:toEulerAnglesYXZ()))
    u543 = CFrame_2.p
    u546 = CurrentCamera.FieldOfView

    u551:Reset((Vector3.new()))
    u556:Reset((Vector2.new()))
    u560:Reset(0)
    u564:Reset(0)

    u355 = (LocalPlayer:WaitForChild("PlayerGui")):WaitForChild("Freecam")

    if not u401 then
        if not u387 or not u387.Parent then
            local v4, v5, v6
            local Frame = Instance.new("Frame")
            Frame.Name = "FreecamCustomGui"
            Frame.BackgroundTransparency = 1
            Frame.AutomaticSize = Enum.AutomaticSize.XY
            Frame.AnchorPoint = Vector2.new(1, 1)
            Frame.Position = UDim2.new(1, -16, 1, -16)
            Frame.Size = UDim2.new(0, 0, 0, 0)
            Frame.Visible = false
            local UIListLayout = Instance.new("UIListLayout")
            UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
            UIListLayout.FillDirection = Enum.FillDirection.Vertical
            UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
            UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
            UIListLayout.Padding = UDim.new(0, 6)
            UIListLayout.Parent = Frame

            local function makeBubble(a1, a2) -- Line: 1729; upvalues: Frame (val)
                local Frame_2 = Instance.new("Frame")
                Frame_2.Name = a1
                Frame_2.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
                Frame_2.BackgroundTransparency = 0.4
                Frame_2.BorderSizePixel = 0
                Frame_2.AutomaticSize = Enum.AutomaticSize.XY
                Frame_2.Size = UDim2.new(0, 0, 0, 0)
                Frame_2.LayoutOrder = a2
                Frame_2.Visible = false
                local UICorner = Instance.new("UICorner")
                UICorner.CornerRadius = UDim.new(0, 8)
                UICorner.Parent = Frame_2
                local UIPadding = Instance.new("UIPadding")
                UIPadding.PaddingTop = UDim.new(0, 8)
                UIPadding.PaddingBottom = UDim.new(0, 8)
                UIPadding.PaddingLeft = UDim.new(0, 12)
                UIPadding.PaddingRight = UDim.new(0, 12)
                UIPadding.Parent = Frame_2
                local TextLabel = Instance.new("TextLabel")
                TextLabel.Name = "Label"
                TextLabel.BackgroundTransparency = 1
                TextLabel.TextColor3 = Color3.new(1, 1, 1)
                TextLabel.Font = Enum.Font.GothamMedium
                TextLabel.TextSize = 14
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left
                TextLabel.AutomaticSize = Enum.AutomaticSize.XY
                TextLabel.Size = UDim2.new(0, 0, 0, 0)
                TextLabel.Parent = Frame_2
                Frame_2.Parent = Frame

                return Frame_2, TextLabel
            end

            local v7, v8 = makeBubble("BloomBubble", 1)
            v5, v2 = makeBubble("BlurBubble", 2)
            v3, v6 = makeBubble("CCBubble", 3)
            v1, v4 = makeBubble("SunRaysBubble", 4)
            local v9, v10 = makeBubble("ColorGradingBubble", 5)
            local v11, v12 = makeBubble("DofBubble", 6)
            local v13, v14 = makeBubble("LockBubble", 7)
            local v15, v16 = makeBubble("StatusBubble", 8)
            local Frame_2 = Instance.new("Frame")
            Frame_2.Name = "ModeBubble"
            Frame_2.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
            Frame_2.BackgroundTransparency = 0.4
            Frame_2.BorderSizePixel = 0
            Frame_2.AutomaticSize = Enum.AutomaticSize.XY
            Frame_2.Size = UDim2.new(0, 0, 0, 0)
            Frame_2.LayoutOrder = 9
            Frame_2.Visible = false
            local UICorner = Instance.new("UICorner")
            UICorner.CornerRadius = UDim.new(0, 8)
            UICorner.Parent = Frame_2
            local UIPadding = Instance.new("UIPadding")
            UIPadding.PaddingTop = UDim.new(0, 8)
            UIPadding.PaddingBottom = UDim.new(0, 8)
            UIPadding.PaddingLeft = UDim.new(0, 12)
            UIPadding.PaddingRight = UDim.new(0, 12)
            UIPadding.Parent = Frame_2
            local UIListLayout_2 = Instance.new("UIListLayout")
            UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
            UIListLayout_2.FillDirection = Enum.FillDirection.Vertical
            UIListLayout_2.Padding = UDim.new(0, 2)
            UIListLayout_2.Parent = Frame_2

            local function makeModeLabel(a1, a2, a3, a4, a5) -- Line: 1794; upvalues: Frame_2 (val)
                local TextLabel = Instance.new("TextLabel")
                TextLabel.Name = a1
                TextLabel.BackgroundTransparency = 1
                TextLabel.TextColor3 = a5
                TextLabel.Font = a3
                TextLabel.TextSize = a4
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left
                TextLabel.AutomaticSize = Enum.AutomaticSize.XY
                TextLabel.Size = UDim2.new(0, 0, 0, 0)
                TextLabel.LayoutOrder = a2
                TextLabel.Parent = Frame_2

                return TextLabel
            end

            local v17 = makeModeLabel("Breadcrumb", 1, Enum.Font.Gotham, 11, Color3.fromRGB(100, 100, 100))
            local v18 = makeModeLabel("Title", 2, Enum.Font.GothamBold, 14, Color3.new(1, 1, 1))
            local v19 = makeModeLabel("NavHint", 3, Enum.Font.Gotham, 12, Color3.fromRGB(120, 120, 120))
            local v20 = makeModeLabel("ActionHint", 4, Enum.Font.GothamMedium, 12, Color3.fromRGB(200, 200, 200))
            Frame_2.Parent = Frame
            u387 = Frame
            u388 = {
                bloom = {bubble = v7, label = v8},
                blur = {bubble = v5, label = v2},
                cc = {bubble = v3, label = v6},
                sunrays = {bubble = v1, label = v4},
                colorgrading = {bubble = v9, label = v10},
                dof = {bubble = v11, label = v12},
                lock = {bubble = v13, label = v14},
                status = {bubble = v15, label = v16},
                mode = {
                    bubble = Frame_2,
                    breadcrumb = v17,
                    title = v18,
                    nav = v19,
                    action = v20,
                },
            }
            Frame.Parent = u355
        end
    elseif not u998 then
        u1008(u355)
    end

    u389.Push()

    u355.Enabled = true

    local function makeEffect(a1, a2) -- Line: 1833; upvalues: CurrentCamera (upval)
        local v1 = Instance.new(a1)
        v1.Name = a2
        v1.Parent = CurrentCamera

        return v1
    end

    for i, v in ipairs(u436) do
        v2 = u374[v.key]
        class = v.class
        v1 = "Freecam" .. v.key
        v3 = Instance.new(class)
        v3.Name = v1
        v3.Parent = CurrentCamera

        if u407 and v.parent then
            v3.Parent = v.parent
        end

        for i2, i3 in ipairs(v.props) do
            v3[i3] = v2[i3]
        end

        v3.Enabled = v2.Enabled
        v.set(v3)
    end

    RunService:BindToRenderStep("Freecam", Enum.RenderPriority.Camera.Value, StepFreecam)
    u565.StartCapture()
end

local function StopFreecam()
    -- Line: 1854
    -- upvalues: u505 (ref), u506 (ref), u507 (ref), u516 (ref), u515 (ref), u435 (val), u430 (ref), u436 (ref)
    -- upvalues: u374 (val), u401 (ref), u998 (ref), u355 (ref), u518 (ref), u519 (ref), u565 (val), RunService (val)
    -- upvalues: u389 (ref)
    local v1, v2

    if u505 then
        u505:Disconnect()

        u505 = nil
    end

    if u506 then
        u506:Disconnect()

        u506 = nil
    end

    u507 = false
    u516 = 1
    u515 = {}

    u435()

    u430 = false

    for i, v in ipairs(u436) do
        v1 = v.get()

        if v1 then
            v2 = u374[v.key]
            v2.Enabled = v1.Enabled

            for i2, i3 in ipairs(v.props) do
                v2[i3] = v1[i3]
            end

            v1:Destroy()
            v.set(nil)
        end
    end

    if u401 and u998 then
        u998.panel.Visible = false
    end

    if u355 and u355.Parent then
        u355.Enabled = false
    end

    u518 = false
    u519 = false

    u565.StopCapture()
    RunService:UnbindFromRenderStep("Freecam")
    u389.Pop()
end

local u1329 = false

function v12() -- Line: 1889; upvalues: u1329 (ref), StopFreecam (val), StartFreecam (val), u395 (ref), u46 (val)
    if not u1329 then
        StartFreecam()
    else
        StopFreecam()
    end

    u1329 = not u1329

    if u395 then
        script:SetAttribute(u46.AttributeName, u1329)
    end
end

u531.StateChanged:Connect(function(a1)
    -- Line: 1897
    -- upvalues: u1329 (ref), StopFreecam (val), StartFreecam (val), u395 (ref), u46 (val)
    -- types: a1: boolean
    if a1 then
        if not u1329 then
            StartFreecam()
        else
            StopFreecam()
        end

        u1329 = not u1329

        if u395 then
            script:SetAttribute(u46.AttributeName, u1329)
        end
    end
end)

if u395 then
    script:SetAttribute(u46.AttributeName, u1329)

    ;(script:GetAttributeChangedSignal(u46.AttributeName)):Connect(function()
        -- Line: 1903
        -- upvalues: u46 (val), u1329 (ref), StartFreecam (val), StopFreecam (val)
        local Attribute = script:GetAttribute(u46.AttributeName)

        if typeof(Attribute) ~= "boolean" then
            script:SetAttribute(u46.AttributeName, u1329)
            return
        end

        if Attribute ~= u1329 then
            if Attribute then
                StartFreecam()

                u1329 = true

                return
            end

            StopFreecam()

            u1329 = false
        end
    end)
end

return {}