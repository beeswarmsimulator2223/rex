-- Script path: game:GetService("ReplicatedStorage").defaultkeybinds.sequence
-- Decompile time: 19.47 ms

local UserInputService = game:GetService("UserInputService")
local u5 = {}
u5.__index = u5
local u6 = {}
u6[Enum.KeyCode.MouseLeftButton] = Enum.UserInputType.MouseButton1
u6[Enum.KeyCode.MouseRightButton] = Enum.UserInputType.MouseButton2
u6[Enum.KeyCode.MouseMiddleButton] = Enum.UserInputType.MouseButton3

local function canonicalInput(a1) -- Line: 12; upvalues: u6 (val)
    return u6[a1] or a1
end

local function canonicalSequence(a1) -- Line: 16; upvalues: u6 (val)
    if type(a1) ~= "table" then
        return a1
    end

    local v1 = table.create(#a1)

    for i, v in ipairs(a1) do
        v1[i] = u6[v] or v
    end

    return v1
end

function u5.new(a1, a2) -- Line: 27; upvalues: u5 (val), UserInputService (val)
    local u5_2 = setmetatable(
        {},
        u5
    )
    u5_2.bindings = {}
    u5_2.activeBindings = {}
    u5_2.pressedInputsInOrder = {}
    u5_2.recheckOnRelease = a1 ~= false
    u5_2.targetGamepad = a2 or Enum.UserInputType.Gamepad1
    u5_2.currentPlatform = if not UserInputService.GamepadEnabled then "pc" else "console"
    u5_2.platformChangeCallbacks = {}
    u5_2.lastInputConnection = UserInputService.LastInputTypeChanged:Connect(function(a1)
        -- Line: 37
        -- upvalues: u5_2 (val)
        local v1 = "pc"

        if a1.Name:match("^Gamepad")
            or a1 == Enum.UserInputType.Gamepad1
            or a1 == Enum.UserInputType.Gamepad2
            or a1 == Enum.UserInputType.Gamepad3
            or a1 == Enum.UserInputType.Gamepad4 then
            v1 = "console"
        end

        if v1 ~= u5_2.currentPlatform then
            u5_2.currentPlatform = v1

            for i, v in ipairs(u5_2.platformChangeCallbacks) do
                v(v1)
            end
        end
    end)

    return u5_2
end

function u5.listenForPlatformChanges(a1, a2) -- Line: 59
    table.insert(a1.platformChangeCallbacks, a2)
end

function u5.getCurrentPlatform(a1) -- Line: 63
    return a1.currentPlatform
end

function u5.bind(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: canonicalSequence (val)
    local bindings_2, v1
    local v2 = canonicalSequence(a3)

    for i, v in ipairs(a1.bindings) do
        if v.name == a2 and v.platform == a6 then
            bindings_2 = a1.bindings
            v1 = {
                name = a2,
                sequence = v2,
                callback = a4,
                length = #v2,
                recheck = a5,
                platform = a6,
            }
            bindings_2[i] = v1

            a1:sortBindings()

            return
        end
    end

    table.insert(
        a1.bindings,
        {
            name = a2,
            sequence = v2,
            callback = a4,
            length = #v2,
            recheck = a5,
            platform = a6,
        }
    )

    a1:sortBindings()
end

function u5:sortBindings() -- Line: 97
    table.sort(
        self.bindings,
        function(a1, a2) -- Line: 98
            return a2.length < a1.length
        end
    )
end

function u5.unbind(a1, a2) -- Line: 103
    local v1 = false

    for i = #a1.bindings, 1, -1 do
        if a1.bindings[i].name == a2 then
            table.remove(a1.bindings, i)

            v1 = true
        end
    end

    if v1 then
        a1.activeBindings[a2] = nil
    end

    return v1
end

function u5.unbindPlatform(a1, a2, a3) -- Line: 117
    for i, v in ipairs(a1.bindings) do
        if v.name == a2 and v.platform == a3 then
            table.remove(a1.bindings, i)
            return true
        end
    end

    return false
end

function u5.onInputPressed(a1, a2) -- Line: 127; upvalues: u6 (val)
    local v1 = a2
    local v2 = u6[v1] or v1

    for i, v in ipairs(a1.pressedInputsInOrder) do
        if v == v2 then
            return
        end
    end

    table.insert(a1.pressedInputsInOrder, v2)
end

function u5:getBindingSequence(a2) -- Line: 139
    local v1 = self:getBinding(a2)

    if v1 then
        return v1.sequence
    end

    return nil
end

local function formatInput(a1) -- Line: 147; upvalues: u6 (val)
    local v1 = a1
    local v2 = u6[v1] or v1
    v1 = {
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
        [Enum.KeyCode.ButtonL2] = "L2",
        [Enum.KeyCode.ButtonR2] = "R2",
        [Enum.KeyCode.ButtonL2] = "LT",
        [Enum.KeyCode.ButtonR2] = "RT",
        [Enum.KeyCode.ButtonSelect] = "⧉",
        [Enum.KeyCode.ButtonStart] = "☰",
        [Enum.KeyCode.LeftControl] = "Ctrl",
        [Enum.KeyCode.LeftAlt] = "Alt",
        [Enum.KeyCode.LeftShift] = "Shift",
        [Enum.KeyCode.Space] = "Space",
    }
    local v3 = {
        [Enum.UserInputType.MouseButton1] = "LMB",
        [Enum.UserInputType.MouseButton2] = "RMB",
        [Enum.UserInputType.MouseButton3] = "MMB",
    }

    if typeof(v2) == "EnumItem" then
        if v2.EnumType == Enum.KeyCode then
            if v1[v2] then
                return v1[v2]
            end

            return v2.Name
        end

        if v2.EnumType == Enum.UserInputType and v3[v2] then
            return v3[v2]
        end
    end

    return (tostring(v2))
end

function u5.getKeybindString(a1, a2, a3) -- Line: 207
    local v1 = a1:getBindingSequence(a2)

    if v1 and #v1 ~= 0 then
        local v2 = {}

        for i, v in ipairs(v1) do
            table.insert(v2, (a1:formatInput(v, a3)))
        end

        return ((((((((((table.concat(v2, " + ")):gsub("One", "1")):gsub("Two", "2")):gsub("Three", "3")):gsub("Four", "4")):gsub("Five", "5")):gsub("Six", "6")):gsub("Seven", "7")):gsub("Eight", "8")):gsub("Nine", "9")):gsub("Zero", "0")
    end

    return "Not Bound"
end

function u5.onInputReleased(a1, a2) -- Line: 221; upvalues: u6 (val)
    local recheck, v1, v2
    local v3 = a2
    local v4 = u6[v3] or v3

    for i, v in ipairs(a1.pressedInputsInOrder) do
        if v == v4 then
            table.remove(a1.pressedInputsInOrder, i)

            v1 = a1

            for k, i2 in pairs(a1.activeBindings) do
                v2 = false

                for i3, j in ipairs(v1.bindings) do
                    if v2 then
                        break
                    end

                    if j.name == k then
                        recheck = j.recheck

                        if recheck == nil then
                            recheck = v1.recheckOnRelease
                        end

                        if recheck then
                            for i4, k2 in ipairs(j.sequence) do
                                if k2 == v4 then
                                    j.callback()

                                    v1.activeBindings[k] = nil
                                    v2 = true
                                    break
                                end
                            end
                        end
                    end
                end
            end

            return
        end
    end
end

function u5:getBinding(a2) -- Line: 261
    local v1 = nil
    local v2 = nil
    local v3, v4 = a2, self

    for i, v in ipairs(self.bindings) do
        if v.name == v3 then
            if v.platform == v4.currentPlatform and #v.sequence > 0 then
                return v
            end

            v2 = v2 or v

            if not v1 and #v.sequence > 0 then
                v1 = v
            end
        end
    end

    return v1 or v2
end

function u5:isInputDown(a2) -- Line: 277; upvalues: UserInputService (val)
    if typeof(a2) == "EnumItem" then
        if a2.EnumType == Enum.KeyCode then
            local Name = a2.Name

            if not Name:match("^Button")
                and not Name:match("^DPad")
                and not Name:match("^Thumbstick") then
                return UserInputService:IsKeyDown(a2)
            end

            if UserInputService:GetGamepadConnected(self.targetGamepad) then
                return UserInputService:IsGamepadButtonDown(self.targetGamepad, a2)
            end

            return false
        end

        if a2.EnumType == Enum.UserInputType then
            if a2 ~= Enum.UserInputType.MouseButton1
                and a2 ~= Enum.UserInputType.MouseButton2
                and a2 ~= Enum.UserInputType.MouseButton3 then
                return false
            end

            return UserInputService:IsMouseButtonPressed(a2)
        end
    end

    return false
end

function u5:sequenceMatches(a2) -- Line: 301
    local v1

    if #a2.sequence == 0 then
        return false
    end

    for i, v in ipairs(a2.sequence) do
        v1 = false

        for i2, i3 in ipairs(self.pressedInputsInOrder) do
            if i3 == v then
                v1 = true
                break
            end
        end

        if not v1 then
            return false
        end
    end

    return true
end

function u5:allKeysDown(a2) -- Line: 323
    if #a2.sequence == 0 then
        return false
    end

    for i, v in ipairs(a2.sequence) do
        if not self:isInputDown(v) then
            return false
        end
    end

    return true
end

function u5.isSubsetOf(a1, a2, a3) -- Line: 335
    local v1

    if a3.length <= a2.length then
        return false
    end

    for i, v in ipairs(a2.sequence) do
        v1 = false

        for i2, i3 in ipairs(a3.sequence) do
            if v == i3 then
                v1 = true
                break
            end
        end

        if not v1 then
            return false
        end
    end

    return true
end

function u5.formatInput(a1, a2, a3) -- Line: 356; upvalues: u6 (val)
    local v1 = a2
    local v2 = u6[v1] or v1

    if a3 and a3[v2] then
        return a3[v2]
    end

    if typeof(v2) == "EnumItem" and v2.EnumType == Enum.KeyCode then
        return v2.Name
    end

    return (tostring(v2))
end

function u5.updateBinding(a1, a2, a3, a4) -- Line: 373; upvalues: canonicalSequence (val)
    local v1 = canonicalSequence(a3)
    local v2 = a4 or a1.currentPlatform
    local v3 = nil

    for i, v in ipairs(a1.bindings) do
        if v.name == a2 and v.platform == v2 then
            v3 = v
            break
        end
    end

    if not v3 then
        for i2, i3 in ipairs(a1.bindings) do
            if i3.name == a2 and i3.platform == nil then
                v3 = i3
                break
            end
        end
    end

    if not v3 then
        return false
    end

    v3.sequence = v1
    v3.length = #v1

    a1:sortBindings()

    return true
end

function u5.checkBindings(a1) -- Line: 401
    local recheck, v1, v2
    local v3 = {}
    local v4 = {}

    for i, v in ipairs(a1.bindings) do
        if a1:sequenceMatches(v) then
            table.insert(v3, v)
        end
    end

    local v5 = a1

    for i2, i3 in ipairs(v3) do
        v1 = false

        for i4, j in ipairs(v5.bindings) do
            if i3 ~= j and v5:isSubsetOf(i3, j) and v5:allKeysDown(j) then
                v1 = true
                break
            end
        end

        if not v1 then
            table.insert(v4, i3)
        end
    end

    v3 = {}

    for k, k2 in pairs(v5.activeBindings) do
        v3[k] = k2
    end

    for k3, n in pairs(v5.activeBindings) do
        recheck = nil
        v2 = false

        for i5, m in ipairs(v5.bindings) do
            if m.name == k3 then
                if recheck == nil then
                    recheck = m.recheck

                    if recheck == nil then
                        recheck = v5.recheckOnRelease
                    end
                end

                if v5:sequenceMatches(m) then
                    v2 = true
                end
            end
        end

        if recheck or not v2 then
            v5.activeBindings[k3] = nil
        end
    end

    for i6, i52 in ipairs(v4) do
        v1 = v3[i52.name] or v5.activeBindings[i52.name]
        v5.activeBindings[i52.name] = true

        if not v1 then
            i52.callback()
        end
    end
end

function u5:isActionActive(a2) -- Line: 461
    local v1
    local v2, v3 = a2, self

    for i, v in ipairs(self.bindings) do
        if v.name == v2 and v3:sequenceMatches(v) then
            v1 = false

            for i2, i3 in ipairs(v3.bindings) do
                if i3 ~= v and v3:isSubsetOf(v, i3) and v3:allKeysDown(i3) then
                    v1 = true
                    break
                end
            end

            if not v1 then
                return true
            end
        end
    end

    return false
end

function u5.getActiveActions(a1) -- Line: 481
    local v1 = {}
    local v2 = {}

    for i, v in ipairs(a1.bindings) do
        if not v2[v.name] and a1:isActionActive(v.name) then
            v2[v.name] = true
            table.insert(v1, v.name)
        end
    end

    return v1
end

function u5.areActionKeysPressed(a1, a2) -- Line: 495
    local v1
    local v2, v3 = a2, a1

    for i, v in ipairs(a1.bindings) do
        if v.name == v2 then
            v1 = #v.sequence

            if v1 > 0 then
                v1 = true

                for i2, i3 in ipairs(v.sequence) do
                    if not v3:isInputDown(i3) then
                        v1 = false
                        break
                    end
                end

                if v1 then
                    return true
                end
            end
        end
    end

    return false
end

function u5:reset() -- Line: 513
    self.activeBindings = {}
    self.pressedInputsInOrder = {}
end

function u5.destroy(a1) -- Line: 518
    if a1.lastInputConnection then
        a1.lastInputConnection:Disconnect()
    end

    a1:reset()
end

return u5