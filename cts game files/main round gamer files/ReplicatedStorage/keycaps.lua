-- Script path: game:GetService("ReplicatedStorage").keycaps
-- Decompile time: 58.38 ms

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local u25 = {}
local BindableEvent = Instance.new("BindableEvent")
u25.changed = BindableEvent.Event
u25.TAG = "ui-keys"
local u31 = {
    LeftShift = "SHIFT",
    RightShift = "SHIFT",
    LeftControl = "CTRL",
    RightControl = "CTRL",
    LeftAlt = "ALT",
    RightAlt = "ALT",
    LeftMeta = "CMD",
    RightMeta = "CMD",
    LeftSuper = "WIN",
    RightSuper = "WIN",
    Space = "SPACE",
    Tab = "TAB",
    CapsLock = "CAPS",
    Return = "ENTER",
    KeypadEnter = "ENTER",
    Backspace = "BKSP",
    Escape = "ESC",
    Delete = "DEL",
    Insert = "INS",
    Home = "HOME",
    End = "END",
    PageUp = "PG UP",
    PageDown = "PG DN",
    Up = "↑",
    Down = "↓",
    Left = "←",
    Right = "→",
    MouseButton1 = "LMB",
    MouseButton2 = "RMB",
    MouseButton3 = "MMB",
    MouseWheel = "WHEEL",
    MouseMovement = "MOUSE",
}
local u32 = {
    DPadUp = "D-PAD UP",
    DPadDown = "D-PAD DOWN",
    DPadLeft = "D-PAD LEFT",
    DPadRight = "D-PAD RIGHT",
    Thumbstick1 = "L STICK",
    Thumbstick2 = "R STICK",
}
local u33 = {
    Zero = "0",
    One = "1",
    Two = "2",
    Three = "3",
    Four = "4",
    Five = "5",
    Six = "6",
    Seven = "7",
    Eight = "8",
    Nine = "9",
    Period = ".",
    Divide = "/",
    Multiply = "*",
    Minus = "-",
    Plus = "+",
    Equals = "=",
}
local u34 = {
    [Enum.KeyCode.DPadUp] = "u",
    [Enum.KeyCode.DPadDown] = "d",
    [Enum.KeyCode.DPadLeft] = "l",
    [Enum.KeyCode.DPadRight] = "r",
}
local u43 = {
    [Enum.UserInputType.MouseButton1] = "l",
    [Enum.UserInputType.MouseButton2] = "r",
    [Enum.UserInputType.MouseButton3] = "m",
    [Enum.UserInputType.MouseWheel] = "m",
    [Enum.UserInputType.MouseMovement] = "b",
}
local u54 = {}
u54[Enum.KeyCode.MouseLeftButton] = Enum.UserInputType.MouseButton1
u54[Enum.KeyCode.MouseRightButton] = Enum.UserInputType.MouseButton2
u54[Enum.KeyCode.MouseMiddleButton] = Enum.UserInputType.MouseButton3
local u61 = {
    [Enum.UserInputType.MouseButton1] = true,
    [Enum.UserInputType.MouseButton2] = true,
    [Enum.UserInputType.MouseButton3] = true,
}
local u68 = nil
local u69 = nil
local u70 = nil
local u71 = false
local u72 = nil
local u73 = {}
local u74 = {}
local u75 = {}
local u76 = {}

local function gamepad(a1) -- Line: 126
    if typeof(a1) == "EnumItem" and a1.EnumType == Enum.KeyCode then
        local Name = a1.Name
        local v1 = true

        if Name:sub(1, 6) ~= "Button" then
            v1 = true

            if Name:sub(1, 4) ~= "DPad" then
                v1 = Name:sub(1, 10) == "Thumbstick"
            end
        end

        return v1
    end

    return false
end

u25.gamepad = gamepad

function u25.canonical(a1) -- Line: 122; upvalues: u54 (val)
    return u54[a1] or a1
end

local function system() -- Line: 139
    local v1 = rawget(_G, "keybindSystem")
    return not (type(v1) ~= "table") and v1 or nil
end

function u25.device() -- Line: 145; upvalues: UserInputService (val)
    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        return "touch"
    end

    local v1 = rawget(_G, "keybindSystem")
    local v2 = not (type(v1) ~= "table") and v1 or nil

    if v2 and v2.getCurrentPlatform then
        local success, err = pcall(v2.getCurrentPlatform, v2)

        if success then
            if err ~= "console" and err ~= "pc" then
                if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
                    return "console"
                end

                return "pc"
            end

            return err
        end
    end

    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        return "console"
    end

    return "pc"
end

local function str(a1, a2) -- Line: 163; upvalues: UserInputService (val)
    local success, err = pcall(UserInputService.GetStringForKeyCode, UserInputService, a1, a2)

    if success and typeof(err) == "string" and not err:find("^%s*$") then
        return err
    end

    return nil
end

function u25.name(a1)
    -- Line: 173
    -- upvalues: u54 (val), u31 (val), gamepad (val), u32 (val), UserInputService (val), u33 (val)
    local v1 = a1
    local v2 = u54[v1] or v1

    if typeof(v2) ~= "EnumItem" then
        return string.upper((tostring(v2)))
    end

    local Name = v2.Name

    if u31[Name] then
        return u31[Name]
    end

    if v2.EnumType ~= Enum.KeyCode then
        return string.upper(Name)
    end

    if gamepad(v2) then
        if u32[Name] then
            return u32[Name]
        end

        local success, err = pcall(UserInputService.GetStringForKeyCode, UserInputService, v2, nil)

        return string.upper((((if not success then nil else if typeof(err) ~= "string" then nil else if err:find("^%s*$") then nil else err) or Name):gsub("^Button", "")))
    end

    if u33[Name] then
        return u33[Name]
    end

    local v3 = Name:match("^Keypad(.+)$")

    if v3 then
        local v4 = u33[v3] or string.upper(v3)
        return "NUM " .. v4
    end

    local success_2, err_2 = pcall(UserInputService.GetStringForKeyCode, UserInputService, v2, nil)
    v3 = if not success_2 then
        nil
    else
        if typeof(err_2) ~= "string" then nil else if err_2:find("^%s*$") then nil else err_2

    if not v3 then
        local success_3, err_3 = pcall(UserInputService.GetStringForKeyCode, UserInputService, v2, Enum.KeyCodeStringFormat.Abbreviated)
        v3 = if not success_3 then
            nil
        else
            if typeof(err_3) ~= "string" then nil else if err_3:find("^%s*$") then nil else err_3
    end

    return string.upper(v3 or Name)
end

function u25.image(a1) -- Line: 215; upvalues: u54 (val), gamepad (val), UserInputService (val)
    local v1 = a1
    local v2 = u54[v1] or v1

    if not gamepad(v2) then
        return ""
    end

    local success, err = pcall(UserInputService.GetImageForKeyCode, UserInputService, v2)

    return success and not (typeof(err) ~= "string") and err or ""
end

local function defaultof(a1) -- Line: 227; upvalues: u68 (ref), ReplicatedStorage (val)
    u68 = u68 or require(ReplicatedStorage:WaitForChild("defaultkeybinds"))

    for k, v in pairs(u68) do
        if type(v) == "table" and v[a1] then
            return v[a1]
        end
    end

    return nil
end

local function lookup(a1, a2) -- Line: 239; upvalues: defaultof (val)
    local v1 = rawget(_G, "keybindSystem")
    local v2 = not (type(v1) ~= "table") and v1 or nil

    if v2 and v2.getBindingSequence then
        local success, err = pcall(v2.getBindingSequence, v2, a1)

        if success then
            return not (type(err) ~= "table") and table.clone(err) or {}
        end
    end

    v2 = defaultof(a1)
    local bindings = v2 and v2.bindings and v2.bindings[a2]

    return not (type(bindings) ~= "table") and table.clone(bindings) or {}
end

local function parse(a1) -- Line: 256; upvalues: u54 (val)
    local err, err_2, success, success_2
    local v1 = {}

    for i in string.gmatch(a1, "[^,%+%s]+") do
        success, err = pcall(function() -- Line: 260; upvalues: i (val)
            return Enum.KeyCode[i]
        end)

        if not success or not err then
            success_2, err_2 = pcall(function() -- Line: 267; upvalues: i (val)
                return Enum.UserInputType[i]
            end)

            if success_2 and err_2 then
                table.insert(v1, err_2)
            end
        else
            table.insert(v1, u54[err] or err)
        end
    end

    return v1
end

u25.parse = parse

function u25.sequence(a1, a2) -- Line: 282; upvalues: u25 (val), lookup (val)
    local v1 = a2 or u25.device()

    if v1 == "touch" then
        v1 = "pc"
    end

    if type(a1) == "table" then
        return a1
    end

    if type(a1) == "string" then
        return (lookup(a1, v1))
    end

    return {}
end

function u25.text(a1, a2) -- Line: 298; upvalues: u25 (val)
    local v1 = {}

    for i, v in ipairs(u25.sequence(a1, a2)) do
        v1[i] = (u25.name(v))
    end

    return table.concat(v1, " + ")
end

local function wanted(a1, a2) -- Line: 308; upvalues: parse (val), lookup (val)
    if a2 ~= "touch" and a1:GetAttribute("hide") ~= true then
        local Attribute = a1:GetAttribute("seq")

        if type(Attribute) == "string" and Attribute ~= "" then
            return (parse(Attribute))
        end

        local Attribute_2 = a1:GetAttribute(if a2 ~= "console" then "keys" else "pad")

        if type(Attribute_2) == "string" and Attribute_2 ~= "" then
            return (parse(Attribute_2))
        end

        local Attribute_3 = a1:GetAttribute("action")

        if type(Attribute_3) == "string" and Attribute_3 ~= "" then
            return (lookup(Attribute_3, a2))
        end

        return {}
    end

    return {}
end

local function plan(a1) -- Line: 334; upvalues: u54 (val), u25 (val), u34 (val), u43 (val), u69 (ref)
    local v1, v2
    local v3 = {}

    for i, v in ipairs(a1) do
        v2 = v
        v1 = u54[v2] or v2

        if i > 1 then
            table.insert(
                v3,
                {kind = "plus"}
            )
        end

        v2 = u25.image(v1)

        if u34[v1] then
            table.insert(
                v3,
                {kind = "dpad", input = v1, dir = u34[v1]}
            )
        elseif not u43[v1] or not u69 then
            if v2 == "" then
                table.insert(
                    v3,
                    {kind = "cap", input = v1, text = u25.name(v1)}
                )
            else
                table.insert(
                    v3,
                    {kind = "pad", input = v1, image = v2}
                )
            end
        elseif u69:FindFirstChild("mouse") then
            table.insert(
                v3,
                {kind = "mouse", input = v1, dir = u43[v1]}
            )
        elseif v2 == "" then
            table.insert(
                v3,
                {kind = "cap", input = v1, text = u25.name(v1)}
            )
        else
            table.insert(
                v3,
                {kind = "pad", input = v1, image = v2}
            )
        end
    end

    return v3
end

local function tag(a1, a2, a3) -- Line: 360
    if a3 and not a1:HasTag(a2) then
        a1:AddTag(a2)
        return
    end

    if not a3 and a1:HasTag(a2) then
        a1:RemoveTag(a2)
    end
end

local function unhold(a1) -- Line: 368; upvalues: u75 (val)
    local input

    for i, v in ipairs(a1.parts) do
        input = v.input and u75[v.input]

        if input then
            input[v.inst] = nil

            if next(input) == nil then
                u75[v.input] = nil
            end
        end

        v.input = nil
    end
end

local function fill(a1, a2) -- Line: 384; upvalues: u75 (val), u76 (val)
    local v1, v2, v3

    if a2.kind == "cap" then
        local face = a1.inst:FindFirstChild("face")

        if face then
            if face.Text ~= a2.text then
                face.Text = a2.text
            end

            v3 = utf8.len(a2.text) or #a2.text
            v2 = v3 > 1

            if not v2 then
                if not v2 and face:HasTag("ui-keywide") then
                    face:RemoveTag("ui-keywide")
                end
            elseif not face:HasTag("ui-keywide") then
                face:AddTag("ui-keywide")
            elseif not v2 and face:HasTag("ui-keywide") then
                face:RemoveTag("ui-keywide")
            end

            v2 = a2.text == "SPACE"

            if not v2 then
                if not v2 and face:HasTag("ui-keyspace") then
                    face:RemoveTag("ui-keyspace")
                end
            elseif not face:HasTag("ui-keyspace") then
                face:AddTag("ui-keyspace")
            elseif not v2 and face:HasTag("ui-keyspace") then
                face:RemoveTag("ui-keyspace")
            end
        end
    elseif a2.kind == "pad" then
        local glyph = a1.inst:FindFirstChild("glyph")

        if glyph and glyph.Image ~= a2.image then
            glyph.Image = a2.image
        end

        v1 = a2.image:match("(%w+)@?%d*x?%.png$")
        v2 = v1 and "ui-pad-" .. v1 or nil

        if a1.mark ~= v2 then
            if a1.mark then
                local inst = a1.inst
                local mark = a1.mark

                if inst:HasTag(mark) then
                    inst:RemoveTag(mark)
                end
            end

            if v2 then
                local inst_2 = a1.inst

                if not inst_2:HasTag(v2) then
                    inst_2:AddTag(v2)
                end
            end

            a1.mark = v2
        end
    else
        local v4

        if a2.kind == "dpad" then
            for i, v in ipairs(a1.inst:GetChildren()) do
                v4 = v.Name == a2.dir

                if not v4 then
                    if not v4 and v:HasTag("ui-keyarmon") then
                        v:RemoveTag("ui-keyarmon")
                    end
                elseif not v:HasTag("ui-keyarmon") then
                    v:AddTag("ui-keyarmon")
                elseif not v4 and v:HasTag("ui-keyarmon") then
                    v:RemoveTag("ui-keyarmon")
                end
            end
        elseif a2.kind == "mouse" then
            for i2, i3 in ipairs(a1.inst:GetChildren()) do
                v4 = i3.Name == a2.dir

                if not v4 then
                    if not v4 and i3:HasTag("ui-keyarmon") then
                        i3:RemoveTag("ui-keyarmon")
                    end
                elseif not i3:HasTag("ui-keyarmon") then
                    i3:AddTag("ui-keyarmon")
                elseif not v4 and i3:HasTag("ui-keyarmon") then
                    i3:RemoveTag("ui-keyarmon")
                end
            end
        end
    end

    a1.input = a2.input

    if a2.input then
        local input = a2.input
        v3 = u75[a2.input] or {}
        u75[input] = v3
        v1 = u75[a2.input]
        v1[a1.inst] = true
        local inst_3 = a1.inst

        if u76[a2.input] == true and not inst_3:HasTag("ui-held") then
            inst_3:AddTag("ui-held")
            return
        end

        if not v2 and inst_3:HasTag("ui-held") then
            inst_3:RemoveTag("ui-held")
        end
    end
end

local function shade(a1, a2) -- Line: 432
    local inst = a1.inst

    if a1.kind == "cap" then
        local face = inst:FindFirstChild("face")
        inst.BackgroundTransparency = a2

        if not face then
            return
        end

        face.BackgroundTransparency = a2
        face.TextTransparency = a2

        return
    end

    if a1.kind == "pad" then
        local glyph = inst:FindFirstChild("glyph")

        if not glyph then
            return
        end

        glyph.ImageTransparency = a2

        return
    end

    if a1.kind ~= "dpad" and a1.kind ~= "mouse" then
        inst.TextTransparency = a2
        return
    end

    for i, v in ipairs(inst:GetChildren()) do
        v.BackgroundTransparency = a2
    end
end

local function fade(a1) -- Line: 459; upvalues: shade (val)
    local Attribute = a1.slot:GetAttribute("fade")
    local v1 = not (type(Attribute) ~= "number") and math.clamp(Attribute, 0, 1) or 0

    if v1 == a1.faded then
        return
    end

    a1.faded = v1

    for i, v in ipairs(a1.parts) do
        shade(v, v1)
    end
end

local function render(a1)
    -- Line: 475
    -- upvalues: plan (val), wanted (val), u25 (val), unhold (val), fill (val), u69 (ref), shade (val)
    local kind, text
    local slot = a1.slot
    local v1 = plan((wanted(slot, u25.device())))
    local v2 = table.create(#v1)
    local v3 = a1

    for i, v in ipairs(v1) do
        kind = v.kind
        text = v.text or v.image or v.dir or ""
        v2[i] = kind .. ":" .. text
    end

    v2 = table.concat(v2, "|")

    if v2 ~= v3.sig then
        v3.sig = v2
        unhold(v3)

        local v4 = #v1 == #v3.parts

        if v4 then
            for i2, i3 in ipairs(v1) do
                if v3.parts[i2].kind ~= i3.kind then
                    v4 = false
                    break
                end
            end
        end

        if not v4 then
            local v5, v6

            for i4, j in ipairs(v3.parts) do
                j.inst:Destroy()
            end

            table.clear(v3.parts)

            for i5, k in ipairs(v1) do
                v5 = u69[k.kind]:Clone()
                v6 = {kind = k.kind, inst = v5}
                v5.LayoutOrder = i5
                v3.parts[i5] = v6

                fill(v6, k)

                if v3.faded and 0 < v3.faded then
                    shade(v6, v3.faded)
                end

                v5.Parent = slot
            end
        else
            for i6, n in ipairs(v1) do
                fill(v3.parts[i6], n)
            end
        end
    end

    v2 = #v1 > 0

    if slot.Visible ~= v2 then
        slot.Visible = v2
    end

    if slot:GetAttribute("bound") ~= v2 then
        slot:SetAttribute("bound", v2)
    end
end

local function eligible(a1) -- Line: 541; upvalues: u70 (ref)
    local v1 = a1:IsA("GuiObject")

    if v1 then
        v1 = false

        if u70 ~= nil then
            v1 = a1:IsDescendantOf(u70) or a1:IsDescendantOf(workspace)
        end
    end

    return v1
end

local u98 = nil

local function forget(a1) -- Line: 547; upvalues: u74 (val)
    local v1 = u74[a1]

    if v1 then
        u74[a1] = nil
        v1:Disconnect()
    end
end

local function watch(a1) -- Line: 556; upvalues: u74 (val), u70 (ref), u98 (ref)
    if u74[a1] then
        return
    end

    u74[a1] = (a1.AncestryChanged:Connect(function()
        -- Line: 561
        -- upvalues: a1 (val), u74 (upval), u70 (upval), u98 (upval)
        local v1

        if not a1.Parent then
            v1 = u74[a1]

            if not v1 then
                return
            end

            u74[a1] = nil
            v1:Disconnect()

            return
        end

        local v2 = a1:IsA("GuiObject")

        if v2 then
            v2 = false

            if u70 ~= nil then
                v2 = a1:IsDescendantOf(u70) or a1:IsDescendantOf(workspace)
            end
        end

        if v2 then
            v1 = u74[a1]

            if v1 then
                u74[a1] = nil
                v1:Disconnect()
            end

            u98(a1)
        end
    end))
end

local function drop(a1) -- Line: 571; upvalues: u73 (val), u74 (val), unhold (val), u70 (ref), u98 (ref)
    local v1 = u73[a1]

    if not v1 then
        local v2 = u74[a1]

        if v2 then
            u74[a1] = nil
            v2:Disconnect()
        end

        return
    end

    u73[a1] = nil
    unhold(v1)

    for i, v in ipairs(v1.conns) do
        v:Disconnect()
    end

    if a1.Parent and a1:HasTag("ui-keys") then
        if u74[a1] then
            return
        end

        u74[a1] = (a1.AncestryChanged:Connect(function()
            -- Line: 561
            -- upvalues: a1 (val), u74 (upval), u70 (upval), u98 (upval)
            local v1

            if not a1.Parent then
                v1 = u74[a1]

                if not v1 then
                    return
                end

                u74[a1] = nil
                v1:Disconnect()

                return
            end

            local v2 = a1:IsA("GuiObject")

            if v2 then
                v2 = false

                if u70 ~= nil then
                    v2 = a1:IsDescendantOf(u70) or a1:IsDescendantOf(workspace)
                end
            end

            if v2 then
                v1 = u74[a1]

                if v1 then
                    u74[a1] = nil
                    v1:Disconnect()
                end

                u98(a1)
            end
        end))
    end
end

function u98(a1)
    -- Line: 592
    -- upvalues: u73 (val), u70 (ref), u74 (val), u98 (ref), render (val), fade (val), drop (val)
    if not u73[a1] and a1:HasTag("ui-keys") then
        local v1 = a1:IsA("GuiObject")

        if v1 then
            v1 = false

            if u70 ~= nil then
                v1 = a1:IsDescendantOf(u70) or a1:IsDescendantOf(workspace)
            end
        end

        if not v1 then
            if a1:IsA("GuiObject") then
                if u74[a1] then
                    return
                end

                u74[a1] = (a1.AncestryChanged:Connect(function()
                    -- Line: 561
                    -- upvalues: a1 (val), u74 (upval), u70 (upval), u98 (upval)
                    local v1

                    if not a1.Parent then
                        v1 = u74[a1]

                        if not v1 then
                            return
                        end

                        u74[a1] = nil
                        v1:Disconnect()

                        return
                    end

                    local v2 = a1:IsA("GuiObject")

                    if v2 then
                        v2 = false

                        if u70 ~= nil then
                            v2 = a1:IsDescendantOf(u70) or a1:IsDescendantOf(workspace)
                        end
                    end

                    if v2 then
                        v1 = u74[a1]

                        if v1 then
                            u74[a1] = nil
                            v1:Disconnect()
                        end

                        u98(a1)
                    end
                end))
            end

            return
        end

        v1 = u74[a1]

        if v1 then
            u74[a1] = nil
            v1:Disconnect()
        end

        for i, v in ipairs(a1:GetChildren()) do
            if v:HasTag("ui-keypart") then
                v:Destroy()
            end
        end

        local u57 = {slot = a1}
        u57.parts = {}
        u57.conns = {}
        u73[a1] = u57

        for i2, i3 in ipairs({"action", "keys", "pad", "seq", "hide"}) do
            table.insert(
                u57.conns,
                ((a1:GetAttributeChangedSignal(i3)):Connect(function()
                    -- Line: 618
                    -- upvalues: u73 (upval), a1 (val), u57 (val), render (upval)
                    if u73[a1] == u57 then
                        render(u57)
                    end
                end))
            )
        end

        table.insert(
            u57.conns,
            ((a1:GetAttributeChangedSignal("fade")):Connect(function()
                -- Line: 625
                -- upvalues: u73 (upval), a1 (val), u57 (val), fade (upval)
                if u73[a1] == u57 then
                    fade(u57)
                end
            end))
        )

        table.insert(
            u57.conns,
            (a1.AncestryChanged:Connect(function() -- Line: 631; upvalues: a1 (val), u70 (upval), drop (upval)
                local v1 = a1:IsA("GuiObject")

                if v1 then
                    v1 = false

                    if u70 ~= nil then
                        v1 = a1:IsDescendantOf(u70) or a1:IsDescendantOf(workspace)
                    end
                end

                if not v1 then
                    drop(a1)
                end
            end))
        )

        table.insert(
            u57.conns,
            (a1.Destroying:Connect(function() -- Line: 637; upvalues: drop (upval), a1 (val)
                drop(a1)
            end))
        )

        render(u57)
        fade(u57)
    end
end

local function refresh(a1) -- Line: 645; upvalues: u73 (val), render (val), BindableEvent (val)
    local v1 = a1

    for k, v in pairs(u73) do
        if not v1 or k:GetAttribute("action") == v1 then
            render(v)
        end
    end

    BindableEvent:Fire(v1)
end

u25.refresh = refresh

local function hook() -- Line: 657; upvalues: u72 (ref), refresh (val)
    local v1 = rawget(_G, "keybindSystem")
    local v2 = not (type(v1) ~= "table") and v1 or nil

    if not v2 then
        return false
    end

    if u72 == v2 then
        return true
    end

    u72 = v2

    if type(v2.listenForPlatformChanges) == "function" then
        v2:listenForPlatformChanges(function() -- Line: 671; upvalues: refresh (upval)
            task.defer(refresh)
        end)
    end

    local updateBinding = v2.updateBinding

    if type(updateBinding) == "function" then
        function v2.updateBinding(a1, ...) -- Line: 679; upvalues: updateBinding (val), refresh (upval)
            local v1 = updateBinding(a1, ...)
            task.defer(refresh)

            return v1
        end
    end

    refresh()

    return true
end

local function inputof(a1) -- Line: 693; upvalues: u54 (val), u61 (val)
    if a1.KeyCode ~= Enum.KeyCode.Unknown then
        local KeyCode = a1.KeyCode
        return u54[KeyCode] or KeyCode
    end

    if u61[a1.UserInputType] then
        return a1.UserInputType
    end

    return nil
end

local function setheld(a1, a2) -- Line: 705; upvalues: u75 (val)
    local v1 = u75[a1]

    if v1 then
        local v2 = a2

        for k in pairs(v1) do
            if not v2 then
                if not v2 and k:HasTag("ui-held") then
                    k:RemoveTag("ui-held")
                end
            elseif not k:HasTag("ui-held") then
                k:AddTag("ui-held")
            elseif not v2 and k:HasTag("ui-held") then
                k:RemoveTag("ui-held")
            end
        end
    end
end

local function releaseall() -- Line: 715; upvalues: u76 (val), setheld (val)
    for k in pairs(u76) do
        setheld(k, false)
    end

    table.clear(u76)
end

function u25.slot(a1, a2) -- Line: 723; upvalues: u69 (ref), ReplicatedStorage (val)
    local v1 = (u69 or (ReplicatedStorage:WaitForChild("gui")):WaitForChild("keys")).bind:Clone()

    if a1 then
        v1:SetAttribute("action", a1)
    end

    v1.Parent = a2

    return v1
end

function u25.start()
    -- Line: 736
    -- upvalues: u71 (ref), refresh (val), RunService (val), u69 (ref), ReplicatedStorage (val), u70 (ref)
    -- upvalues: Players (val), CollectionService (val), u98 (ref), drop (val), UserInputService (val), u54 (val)
    -- upvalues: u61 (val), u76 (val), setheld (val), releaseall (val), hook (val)
    if u71 then
        refresh()
        return
    end

    if not RunService:IsClient() then
        return
    end

    u71 = true
    u69 = (ReplicatedStorage:WaitForChild("gui")):WaitForChild("keys")
    u70 = Players.LocalPlayer:WaitForChild("PlayerGui")

    ;(CollectionService:GetInstanceAddedSignal("ui-keys")):Connect(u98)
    ;(CollectionService:GetInstanceRemovedSignal("ui-keys")):Connect(drop)

    for i, v in ipairs(CollectionService:GetTagged("ui-keys")) do
        u98(v)
    end

    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
        -- Line: 758
        -- upvalues: refresh (upval)
        refresh()
    end)

    UserInputService.GamepadConnected:Connect(function() -- Line: 762; upvalues: refresh (upval)
        refresh()
    end)

    UserInputService.GamepadDisconnected:Connect(function() -- Line: 766; upvalues: refresh (upval)
        refresh()
    end)

    UserInputService.InputBegan:Connect(function(a1, a2)
        -- Line: 770
        -- upvalues: u54 (upval), u61 (upval), UserInputService (upval), u76 (upval), setheld (upval)
        local UserInputType

        if a1.KeyCode == Enum.KeyCode.Unknown then
            UserInputType = if not u61[a1.UserInputType] then nil else a1.UserInputType
        else
            local KeyCode = a1.KeyCode
            UserInputType = u54[KeyCode] or KeyCode
        end

        if UserInputType and not a2 and not UserInputService:GetFocusedTextBox() then
            u76[UserInputType] = true
            setheld(UserInputType, true)
        end
    end)

    UserInputService.InputEnded:Connect(function(a1)
        -- Line: 781
        -- upvalues: u54 (upval), u61 (upval), u76 (upval), setheld (upval)
        local UserInputType

        if a1.KeyCode == Enum.KeyCode.Unknown then
            UserInputType = if not u61[a1.UserInputType] then nil else a1.UserInputType
        else
            local KeyCode = a1.KeyCode
            UserInputType = u54[KeyCode] or KeyCode
        end

        if UserInputType and u76[UserInputType] then
            u76[UserInputType] = nil
            setheld(UserInputType, false)
        end
    end)

    UserInputService.TextBoxFocused:Connect(releaseall)
    UserInputService.WindowFocusReleased:Connect(releaseall)

    task.spawn(function() -- Line: 793; upvalues: hook (upval)
        local v1 = 0

        while not hook() do
            if not (v1 < 60) then
                break
            end

            task.wait(1)

            v1 = v1 + 1
        end
    end)
end

return u25