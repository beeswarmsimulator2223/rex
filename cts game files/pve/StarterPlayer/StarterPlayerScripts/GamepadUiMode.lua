-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GamepadUiMode
-- Decompile time: 15.02 ms

local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local GamepadService = game:GetService("GamepadService")
local u25 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local function cursorOn() -- Line: 9; upvalues: GamepadService (val)
    return GamepadService.GamepadCursorEnabled == true
end

local function shown(a1) -- Line: 13; upvalues: u25 (val)
    local Parent = a1

    while Parent do
        if Parent == u25 then
            break
        end

        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        if Parent:IsA("LayerCollector") and not Parent.Enabled then
            return false
        end

        Parent = Parent.Parent
    end

    return Parent == u25
end

local function selectable(a1) -- Line: 27; upvalues: shown (val)
    local Selectable = a1:IsA("GuiObject")

    if Selectable then
        Selectable = a1.Selectable

        if Selectable then
            Selectable = a1.Active

            if Selectable then
                Selectable = false

                if 0 < a1.AbsoluteSize.X then
                    Selectable = shown(a1)
                end
            end
        end
    end

    return Selectable
end

local function firstIn(a1) -- Line: 31; upvalues: shown (val)
    local Selectable

    if not a1 then
        return nil
    end

    for i, v in ipairs(a1:GetDescendants()) do
        Selectable = v:IsA("GuiObject")

        if Selectable then
            Selectable = v.Selectable

            if Selectable then
                Selectable = v.Active

                if Selectable then
                    Selectable = false

                    if 0 < v.AbsoluteSize.X then
                        Selectable = shown(v)
                    end
                end
            end
        end

        if Selectable then
            return v
        end
    end

    return nil
end

local function boxTarget() -- Line: 43; upvalues: u25 (val), firstIn (val)
    local GameGui = u25:FindFirstChild("GameGui")
    local newsettings = GameGui and GameGui:FindFirstChild("newsettings")

    if newsettings and newsettings.Visible then
        local v1 = firstIn(newsettings)

        if v1 then
            return v1
        end
    end

    local Other = u25:FindFirstChild("Other")
    local v2 = firstIn(Other and Other:FindFirstChild("UnibarLeftFrame"))

    if v2 then
        return v2
    end

    for i, v in ipairs(u25:GetChildren()) do
        if v:IsA("ScreenGui") and v.Enabled then
            v2 = firstIn(v)

            if v2 then
                return v2
            end
        end
    end

    return nil
end

local function boxOn() -- Line: 68; upvalues: GuiService (val), u25 (val)
    local SelectedObject = GuiService.SelectedObject
    local v1 = false

    if SelectedObject ~= nil then
        v1 = SelectedObject:IsDescendantOf(u25)
    end

    return v1
end

local function setCursor(a1) -- Line: 73; upvalues: GamepadService (val)
    pcall(function() -- Line: 74; upvalues: a1 (val), GamepadService (upval)
        if a1 then
            GamepadService:EnableGamepadCursor(nil)
            return
        end

        GamepadService:DisableGamepadCursor()
    end)
end

local u33 = nil

local function applyIntended()
    -- Line: 85
    -- upvalues: u33 (ref), GamepadService (val), GuiService (val), boxTarget (val)
    if u33 == "cursor" then
        local u1 = true
        pcall(function() -- Line: 74; upvalues: u1 (val), GamepadService (upval)
            if u1 then
                GamepadService:EnableGamepadCursor(nil)
                return
            end

            GamepadService:DisableGamepadCursor()
        end)

        return
    end

    if u33 == "box" then
        local u6 = false
        pcall(function() -- Line: 74; upvalues: u6 (val), GamepadService (upval)
            if u6 then
                GamepadService:EnableGamepadCursor(nil)
                return
            end

            GamepadService:DisableGamepadCursor()
        end)

        GuiService.SelectedObject = boxTarget()

        return
    end

    if u33 == "off" then
        local u14 = false
        pcall(function() -- Line: 74; upvalues: u14 (val), GamepadService (upval)
            if u14 then
                GamepadService:EnableGamepadCursor(nil)
                return
            end

            GamepadService:DisableGamepadCursor()
        end)

        GuiService.SelectedObject = nil
    end
end

local u35 = false
local u36 = false

;(game:GetService("RunService")).Heartbeat:Connect(function()
    -- Line: 99
    -- upvalues: u35 (ref), GamepadService (val), u36 (ref), GuiService (val), u25 (val)
    u35 = GamepadService.GamepadCursorEnabled == true
    local SelectedObject = GuiService.SelectedObject
    local v1 = false

    if SelectedObject ~= nil then
        v1 = SelectedObject:IsDescendantOf(u25)
    end

    u36 = v1
end)

local function cycle()
    -- Line: 104
    -- upvalues: u35 (ref), u33 (ref), u36 (ref), GamepadService (val), GuiService (val), boxTarget (val)
    u33 = if not u35 then if not u36 then "cursor" else "off" else "box"

    if u33 == "cursor" then
        local u6 = true
        pcall(function() -- Line: 74; upvalues: u6 (val), GamepadService (upval)
            if u6 then
                GamepadService:EnableGamepadCursor(nil)
                return
            end

            GamepadService:DisableGamepadCursor()
        end)
    elseif u33 == "box" then
        local u11 = false
        pcall(function() -- Line: 74; upvalues: u11 (val), GamepadService (upval)
            if u11 then
                GamepadService:EnableGamepadCursor(nil)
                return
            end

            GamepadService:DisableGamepadCursor()
        end)

        GuiService.SelectedObject = boxTarget()
    elseif u33 == "off" then
        local u19 = false
        pcall(function() -- Line: 74; upvalues: u19 (val), GamepadService (upval)
            if u19 then
                GamepadService:EnableGamepadCursor(nil)
                return
            end

            GamepadService:DisableGamepadCursor()
        end)

        GuiService.SelectedObject = nil
    end

    task.defer(function()
        -- Line: 113
        -- upvalues: u33 (upval), GamepadService (upval), GuiService (upval), boxTarget (upval)
        if u33 == "cursor" and not (GamepadService.GamepadCursorEnabled == true) then
            u33 = "box"
        end

        if u33 == "cursor" then
            local u8 = true
            pcall(function() -- Line: 74; upvalues: u8 (val), GamepadService (upval)
                if u8 then
                    GamepadService:EnableGamepadCursor(nil)
                    return
                end

                GamepadService:DisableGamepadCursor()
            end)

            return
        end

        if u33 == "box" then
            local u13 = false
            pcall(function() -- Line: 74; upvalues: u13 (val), GamepadService (upval)
                if u13 then
                    GamepadService:EnableGamepadCursor(nil)
                    return
                end

                GamepadService:DisableGamepadCursor()
            end)

            GuiService.SelectedObject = boxTarget()

            return
        end

        if u33 == "off" then
            local u21 = false
            pcall(function() -- Line: 74; upvalues: u21 (val), GamepadService (upval)
                if u21 then
                    GamepadService:EnableGamepadCursor(nil)
                    return
                end

                GamepadService:DisableGamepadCursor()
            end)

            GuiService.SelectedObject = nil
        end
    end)
end

local u48 = 0

UserInputService.InputBegan:Connect(function(a1)
    -- Line: 123
    -- upvalues: u48 (ref), u35 (ref), u33 (ref), u36 (ref), GamepadService (val), GuiService (val), boxTarget (val)
    if a1.KeyCode ~= Enum.KeyCode.ButtonSelect then
        return
    end

    local v1 = os.clock()

    if v1 - u48 < 0.2 then
        return
    end

    u48 = v1
    u33 = if not u35 then if not u36 then "cursor" else "off" else "box"

    if u33 == "cursor" then
        local u14 = true
        pcall(function() -- Line: 74; upvalues: u14 (val), GamepadService (upval)
            if u14 then
                GamepadService:EnableGamepadCursor(nil)
                return
            end

            GamepadService:DisableGamepadCursor()
        end)
    elseif u33 == "box" then
        local u19 = false
        pcall(function() -- Line: 74; upvalues: u19 (val), GamepadService (upval)
            if u19 then
                GamepadService:EnableGamepadCursor(nil)
                return
            end

            GamepadService:DisableGamepadCursor()
        end)

        GuiService.SelectedObject = boxTarget()
    elseif u33 == "off" then
        local u27 = false
        pcall(function() -- Line: 74; upvalues: u27 (val), GamepadService (upval)
            if u27 then
                GamepadService:EnableGamepadCursor(nil)
                return
            end

            GamepadService:DisableGamepadCursor()
        end)

        GuiService.SelectedObject = nil
    end

    task.defer(function()
        -- Line: 113
        -- upvalues: u33 (upval), GamepadService (upval), GuiService (upval), boxTarget (upval)
        if u33 == "cursor" and not (GamepadService.GamepadCursorEnabled == true) then
            u33 = "box"
        end

        if u33 == "cursor" then
            local u8 = true
            pcall(function() -- Line: 74; upvalues: u8 (val), GamepadService (upval)
                if u8 then
                    GamepadService:EnableGamepadCursor(nil)
                    return
                end

                GamepadService:DisableGamepadCursor()
            end)

            return
        end

        if u33 == "box" then
            local u13 = false
            pcall(function() -- Line: 74; upvalues: u13 (val), GamepadService (upval)
                if u13 then
                    GamepadService:EnableGamepadCursor(nil)
                    return
                end

                GamepadService:DisableGamepadCursor()
            end)

            GuiService.SelectedObject = boxTarget()

            return
        end

        if u33 == "off" then
            local u21 = false
            pcall(function() -- Line: 74; upvalues: u21 (val), GamepadService (upval)
                if u21 then
                    GamepadService:EnableGamepadCursor(nil)
                    return
                end

                GamepadService:DisableGamepadCursor()
            end)

            GuiService.SelectedObject = nil
        end
    end)
end)

UserInputService.InputEnded:Connect(function(a1) -- Line: 135; upvalues: u33 (ref), applyIntended (val)
    if a1.KeyCode == Enum.KeyCode.ButtonSelect and u33 then
        task.defer(applyIntended)
    end
end)