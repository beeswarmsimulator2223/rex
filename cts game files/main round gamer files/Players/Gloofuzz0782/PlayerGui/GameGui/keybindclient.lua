-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.newsettings.keybindclient
-- Decompile time: 17.94 ms

local err, success
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local defaultkeybinds = ReplicatedStorage:WaitForChild("defaultkeybinds")
local sequence = require(defaultkeybinds:WaitForChild("sequence"))
local u128 = require(defaultkeybinds)
local LocalPlayer = Players.LocalPlayer
local u202 = {
    [Enum.KeyCode.ButtonA] = "<font color=\"rgb(112, 240, 91)\">Ⓐ</font>",
    [Enum.KeyCode.ButtonB] = "<font color=\"rgb(236, 84, 127)\">Ⓑ</font>",
    [Enum.KeyCode.ButtonX] = "<font color=\"rgb(92, 129, 226)\">Ⓧ</font>",
    [Enum.KeyCode.ButtonY] = "<font color=\"rgb(226, 219, 55)\">Ⓨ</font>",
    [Enum.KeyCode.DPadLeft] = "◄",
    [Enum.KeyCode.DPadRight] = "►",
    [Enum.KeyCode.DPadUp] = "▲",
    [Enum.KeyCode.DPadDown] = "▼",
    [Enum.KeyCode.ButtonL3] = "Ⓛ",
    [Enum.KeyCode.ButtonR3] = "Ⓡ",
    [Enum.KeyCode.ButtonL1] = "L1",
    [Enum.KeyCode.ButtonR1] = "R1",
    [Enum.KeyCode.ButtonL2] = "LT",
    [Enum.KeyCode.ButtonR2] = "RT",
    [Enum.KeyCode.ButtonSelect] = "⧉",
    [Enum.KeyCode.ButtonStart] = "☰",
    [Enum.KeyCode.LeftControl] = "Ctrl",
    [Enum.KeyCode.LeftShift] = "Shift",
    [Enum.KeyCode.Space] = "Space",
    [Enum.KeyCode.Tilde] = "~",
    [Enum.UserInputType.MouseButton1] = "LMB",
    [Enum.UserInputType.MouseButton2] = "RMB",
    [Enum.UserInputType.MouseButton3] = "MMB",
}
local u230 = {
    One = "1",
    Two = "2",
    Three = "3",
    Four = "4",
    Five = "5",
    Six = "6",
    Seven = "7",
    Eight = "8",
    Nine = "9",
    Zero = "0",
}

local function getPlatform() -- Line: 50; upvalues: UserInputService (val)
    if UserInputService.GamepadEnabled then
        return "console"
    end

    return "pc"
end

local u172 = if not UserInputService.GamepadEnabled then "pc" else "console"
local u120 = ReplicatedStorage:WaitForChild("getkeybinds")
local v1 = nil

for i = 1, 25 do
    success, err = pcall(function() -- Line: 64; upvalues: u120 (val)
        return u120:InvokeServer()
    end)

    if success and err then
        v1 = err
        break
    end

    if i ~= 25 then
        task.wait(1.5)
    else
        warn("Failed to load keybinds after " .. 25 .. " attempts, using defaults")
    end
end

local function findSavedAction(a1, a2) -- Line: 78
    if type(a1) ~= "table" then
        return nil
    end

    for k, v in pairs(a1) do
        if type(v) == "table" and type(v[a2]) == "table" then
            return v[a2]
        end
    end

    return nil
end

local u135 = (function(a1, a2) -- Line: 90; upvalues: findSavedAction (val)
    local bindings, console, pc, v1, v2, v3, v4

    if type(a2) ~= "table" then
        return a1
    end

    local v5 = {}

    for k, v in pairs(a1) do
        v5[k] = {}

        for k2, i in pairs(v) do
            v1 = findSavedAction(a2, k2)
            bindings = v1 and v1.bindings

            if not bindings or not i.bindings then
                v5[k][k2] = i
            else
                v2 = v5[k]
                v3 = {
                    ident = i.ident,
                    recheck = i.recheck,
                    hidden = i.hidden,
                    dev = i.dev,
                    persist = i.persist,
                }
                v4 = {}
                pc = not (bindings.pc == nil) and bindings.pc or i.bindings.pc
                v4.pc = pc
                console = not (bindings.console == nil) and bindings.console
                    or i.bindings.console
                v4.console = console
                v3.bindings = v4
                v2[k2] = v3
            end
        end
    end

    return v5
end)(u128, v1)
local u144 = sequence.new(false)
local u153 = ReplicatedStorage:WaitForChild("keybindRemote")
local u154 = nil
local u155 = {}
local u159 = Instance.new("BindableEvent")

local function notify(a1) -- Line: 131; upvalues: u159 (val)
    u159:Fire(a1)
end

local function makeActionCallback(a1) -- Line: 144
    return function() -- Line: 145; upvalues: a1 (val)
        if shared.customiselive then
            return
        end

        local success, err = pcall(function() -- Line: 149; upvalues: a1 (upval)
            if not _G[a1] then
                return
            end

            _G[a1]()
        end)

        if not success and workspace:GetAttribute("keybind_debug") then
            warn(err)
        end
    end
end

;(function() -- Line: 161; upvalues: u135 (val), u144 (val)
    local v1

    for k, v in pairs(u135) do
        for k2, i in pairs(v) do
            for k3, j in pairs(i.bindings) do
                if type(j) == "table" and #j > 0 then
                    v1 = i.recheck or false
                    u144:bind(
                        k2,
                        j,
                        function() -- Line: 145; upvalues: k2 (val)
                            if shared.customiselive then
                                return
                            end

                            local success, err = pcall(function() -- Line: 149; upvalues: k2 (upval)
                                if not _G[k2] then
                                    return
                                end

                                _G[k2]()
                            end)

                            if not success and workspace:GetAttribute("keybind_debug") then
                                warn(err)
                            end
                        end,
                        v1,
                        k3
                    )
                end
            end
        end
    end
end)()

local function applyLiveBinding(a1, a2, a3) -- Line: 176; upvalues: u135 (val), u144 (val)
    if a3 and #a3 > 0 then
        local v1

        for k, v in pairs(u135) do
            if v[a1] then
                v1 = v[a1]
                u144:bind(
                    a1,
                    a3,
                    function() -- Line: 145; upvalues: a1 (val)
                        if shared.customiselive then
                            return
                        end

                        local success, err = pcall(function() -- Line: 149; upvalues: a1 (upval)
                            if not _G[a1] then
                                return
                            end

                            _G[a1]()
                        end)

                        if not success and workspace:GetAttribute("keybind_debug") then
                            warn(err)
                        end
                    end,
                    v1 and v1.recheck or false,
                    a2
                )

                return
            end
        end

        v1 = nil
        u144:bind(
            a1,
            a3,
            function() -- Line: 145; upvalues: a1 (val)
                if shared.customiselive then
                    return
                end

                local success, err = pcall(function() -- Line: 149; upvalues: a1 (upval)
                    if not _G[a1] then
                        return
                    end

                    _G[a1]()
                end)

                if not success and workspace:GetAttribute("keybind_debug") then
                    warn(err)
                end
            end,
            v1 and v1.recheck or false,
            a2
        )

        return
    end

    u144:unbindPlatform(a1, a2)
end

u144:listenForPlatformChanges(function(a1) -- Line: 185; upvalues: u172 (ref), u159 (val)
    if a1 ~= u172 then
        u172 = a1
        u159:Fire(nil)

        if _G.KeybindChanged then
            _G.KeybindChanged:Fire()
        end
    end
end)

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 195
    -- upvalues: u154 (ref), u155 (ref), u159 (val), u144 (val)
    local v1 = true

    if a1.UserInputType ~= Enum.UserInputType.MouseButton2 then
        v1 = a1.UserInputType == Enum.UserInputType.MouseButton3
    end

    if not v1 and a2 then
        return
    end

    if a1.UserInputType == Enum.UserInputType.MouseButton2
        and shared.overMap
        and not u154 then
        return
    end

    if a1.UserInputType ~= Enum.UserInputType.Keyboard
        and a1.UserInputType ~= Enum.UserInputType.MouseButton2
        and a1.UserInputType ~= Enum.UserInputType.MouseButton3
        and not a1.UserInputType.Name:match("^Gamepad") then
        return
    end

    local KeyCode = not (a1.KeyCode == Enum.KeyCode.Unknown) and a1.KeyCode
        or a1.UserInputType

    if not u154 then
        u144:onInputPressed(KeyCode)
        u144:checkBindings()

        return
    end

    if a1.KeyCode ~= Enum.KeyCode.Thumbstick1
        and a1.KeyCode ~= Enum.KeyCode.Thumbstick2 then
        local v2 = false

        for i, v in ipairs(u155) do
            if v == KeyCode then
                v2 = true
                break
            end
        end

        if v2 then
            return
        end

        table.insert(u155, KeyCode)
        u159:Fire(u154)
    end
end)

UserInputService.InputEnded:Connect(function(a1, a2) -- Line: 236; upvalues: u154 (ref), u144 (val)
    local v1 = true

    if a1.UserInputType ~= Enum.UserInputType.MouseButton2 then
        v1 = a1.UserInputType == Enum.UserInputType.MouseButton3
    end

    if not v1 and a2 then
        return
    end

    if a1.UserInputType == Enum.UserInputType.Keyboard
        or a1.UserInputType == Enum.UserInputType.MouseButton2
        or a1.UserInputType == Enum.UserInputType.MouseButton3
        or a1.UserInputType.Name:match("^Gamepad") then
        local KeyCode = not (a1.KeyCode == Enum.KeyCode.Unknown) and a1.KeyCode
            or a1.UserInputType

        if not u154 then
            u144:onInputReleased(KeyCode)
            u144:checkBindings()
        end
    end
end)

_G.keybindSystem = u144
_G.KeybindChanged = Instance.new("BindableEvent")
local __G = _G

function __G.getKeybind(a1) -- Line: 261; upvalues: u144 (val), u202 (val)
    return (u144:getKeybindString(a1, u202))
end

_G.KeybindChanged.Event:Connect(function() -- Line: 265; upvalues: LocalPlayer (val), u144 (val), u202 (val)
    local Attribute, v1
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

    if not PlayerGui then
        return
    end

    for i, v in ipairs(PlayerGui:GetDescendants()) do
        Attribute = v:GetAttribute("kbAction")

        if Attribute then
            if v:IsA("TextLabel") or v:IsA("TextButton") then
                if not v:HasTag("bar-tab") then
                    v1 = u144:getKeybindString(Attribute, u202)
                    v.Text = v1 .. (v:GetAttribute("kbSuffix") or "")
                end
            elseif v:IsA("TextBox") and not v:HasTag("bar-tab") then
                v1 = u144:getKeybindString(Attribute, u202)
                v.Text = v1 .. (v:GetAttribute("kbSuffix") or "")
            end
        end
    end
end)

local __G_2 = _G

function __G_2.clearkeybindconns() -- Line: 280; upvalues: u135 (val)
    for k, v in pairs(u135) do
        for k2, i in pairs(v) do
            if _G[k2] and not i.persist then
                _G[k2] = nil
            end
        end
    end
end

local function saveBinding(a1, a2, a3) -- Line: 309; upvalues: u153 (val), u172 (ref)
    if not (if a1 ~= "delete" then
        u153:InvokeServer("update", a2, u172, a3)
    else
        u153:InvokeServer("delete", a2, u172)) then
        warn("Failed to save keybind:", a2)
    end
end

local function setBinding(a1, a2, a3)
    -- Line: 321
    -- upvalues: applyLiveBinding (val), u172 (ref), u135 (val), u159 (val), saveBinding (val)
    local v1
    applyLiveBinding(a1, u172, a2)

    for k, v in pairs(u135) do
        if v[a1] then
            v1 = v[a1]

            if v1 then
                v1.bindings[u172] = a2
            end

            u159:Fire(a1)

            if _G.KeybindChanged then
                _G.KeybindChanged:Fire(a1)
            end

            task.spawn(saveBinding, a3, a1, a2)

            return
        end
    end

    v1 = nil

    if v1 then
        v1.bindings[u172] = a2
    end

    u159:Fire(a1)

    if _G.KeybindChanged then
        _G.KeybindChanged:Fire(a1)
    end

    task.spawn(saveBinding, a3, a1, a2)
end

local function formatSequence(a1) -- Line: 375; upvalues: u144 (val), u202 (val), u230 (val)
    local v1 = {}

    for i, v in ipairs(a1) do
        table.insert(v1, (u144:formatInput(v, u202)))
    end

    local v2 = table.concat(v1, " + ")

    for k, i2 in pairs(u230) do
        v2 = v2:gsub(k, i2)
    end

    return v2
end

local u234 = {
    driving = 1,
    helicopter = 2,
    drone = 3,
    weapons = 4,
    sensors = 5,
    view = 6,
    building = 7,
    utility = 8,
}
local _shared = shared
_shared.keybindEngine = {
    platform = function() -- Line: 459; upvalues: u172 (ref)
        return u172
    end,
    categories = function() -- Line: 423; upvalues: u135 (val), u234 (val)
        local v1 = {}

        for k in pairs(u135) do
            table.insert(v1, k)
        end

        table.sort(
            v1,
            function(a1, a2) -- Line: 428; upvalues: u234 (upval)
                local v1 = u234[a1] or 100
                local v2 = u234[a2] or 100

                if v1 ~= v2 then
                    return v1 < v2
                end

                return a1 < a2
            end
        )

        return v1
    end,
    actions = function(a1) -- Line: 438; upvalues: u135 (val)
        local u2 = u135[a1]
        local v1 = {}

        if not u2 then
            return v1
        end

        for k in pairs(u2) do
            table.insert(v1, k)
        end

        table.sort(
            v1,
            function(a1, a2) -- Line: 447; upvalues: u2 (val)
                local v1 = tostring(u2[a1].ident or a1):lower()
                local v2 = tostring(u2[a2].ident or a2):lower()

                if v1 ~= v2 then
                    return v1 < v2
                end

                return a1 < a2
            end
        )

        return v1
    end,
    info = function(a1) -- Line: 135; upvalues: u135 (val)
        for k, v in pairs(u135) do
            if v[a1] then
                return v[a1]
            end
        end

        return nil
    end,
    displayString = function(a1)
        -- Line: 387
        -- upvalues: u154 (ref), u155 (ref), u172 (ref), formatSequence (val), u144 (val), u202 (val)
        if u154 ~= a1 then
            return (u144:getKeybindString(a1, u202))
        end

        if #u155 ~= 0 then
            return (formatSequence(u155))
        end

        if u172 == "console" then
            return "Press buttons..."
        end

        return "Press keys..."
    end,
    sequence = function(a1) -- Line: 397; upvalues: u154 (ref), u155 (ref), u135 (val), u172 (ref)
        local v1, v2

        if u154 == a1 then
            return table.clone(u155)
        end

        for k, v in pairs(u135) do
            if v[a1] then
                v1 = v[a1]
                v2 = v1 and v1.bindings[u172]

                return not (type(v2) ~= "table") and table.clone(v2) or {}
            end
        end

        v1 = nil
        v2 = v1 and v1.bindings[u172]

        return not (type(v2) ~= "table") and table.clone(v2) or {}
    end,
    hasBinding = function(a1) -- Line: 406; upvalues: u135 (val), u172 (ref)
        local v1, v2, v3

        for k, v in pairs(u135) do
            if v[a1] then
                v1 = v[a1]
                v2 = v1 and v1.bindings[u172]
                v3 = false

                if v2 ~= nil then
                    v3 = #v2 > 0
                end

                return v3
            end
        end

        v1 = nil
        v2 = v1 and v1.bindings[u172]
        v3 = false

        if v2 ~= nil then
            v3 = #v2 > 0
        end

        return v3
    end,
    rebinding = function() -- Line: 468; upvalues: u154 (ref)
        return u154
    end,
    startRebind = function(a1) -- Line: 300; upvalues: u154 (ref), u155 (ref), u159 (val)
        if u154 and u154 then
            local v1 = u154
            u154 = nil
            u155 = {}

            u159:Fire(v1)
        end

        u154 = a1
        u155 = {}

        u159:Fire(a1)
    end,
    confirmRebind = function() -- Line: 334; upvalues: u154 (ref), u155 (ref), u159 (val), setBinding (val)
        local v1

        if not u154 then
            return
        end

        local v2 = u154

        if #u155 ~= 0 then
            v1 = u155
            u154 = nil
            u155 = {}

            setBinding(v2, v1, "update")

            return
        end

        if not u154 then
            return
        end

        v1 = u154
        u154 = nil
        u155 = {}

        u159:Fire(v1)
    end,
    cancelRebind = function() -- Line: 290; upvalues: u154 (ref), u155 (ref), u159 (val)
        if not u154 then
            return
        end

        local v1 = u154
        u154 = nil
        u155 = {}

        u159:Fire(v1)
    end,
    deleteKeybind = function(a1) -- Line: 349; upvalues: u154 (ref), u155 (ref), u159 (val), setBinding (val)
        if u154 == a1 and u154 then
            local v1 = u154
            u154 = nil
            u155 = {}

            u159:Fire(v1)
        end

        setBinding(
            a1,
            {},
            "delete"
        )
    end,
    resetToDefault = function(a1) -- Line: 356; upvalues: u154 (ref), u155 (ref), u159 (val), u128 (val), u172 (ref), setBinding (val)
        local v1, v2

        if u154 == a1 and u154 then
            v1 = u154
            u154 = nil
            u155 = {}

            u159:Fire(v1)
        end

        v1 = {}

        for k, v in pairs(u128) do
            if v[a1] then
                v2 = v[a1].bindings[u172]

                if not v2 then
                    break
                end

                for i, i2 in ipairs(v2) do
                    table.insert(v1, i2)
                end

                break
            end
        end

        setBinding(a1, v1, "update")
    end,
    changed = u159.Event,
}