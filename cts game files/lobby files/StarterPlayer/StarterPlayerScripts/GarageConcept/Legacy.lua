-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageConcept.Legacy
-- Decompile time: 12.80 ms

local Bridge = require(script.Parent.Bridge)
local u5 = {}
local u6 = false
local u7 = {}
local u8 = {}
local u9 = false
local u10 = nil
local u11 = {
    {"TopBar", "FrameBar"},
    {"TopBar", "statcard"},
    {"TopBar", "statcardtoggle"},
    {"TopBar", "Stripes"},
    {"TopBar", "Red"},
    {"Garage", "Frame", "Center"},
    {"Garage", "Frame", "Slider", "ImageLabel"},
    {"Garage", "Frame", "SlotHighlight"},
    {"Garage", "Frame", "Left", "BG"},
    {"Garage", "Frame", "Left", "MusicTitle"},
    {"Garage", "Frame", "Left", "Folder", "Customise", "TextLabel"},
    {"Garage", "Frame", "Left", "Folder", "Customise", "ImageLabel"},
    {"Garage", "Stats2"},
}
local u67 = {{"Garage", "Frame", "Left", "Folder", "Inventory"}, {"Garage", "Frame", "Left", "Folder", "Music"}}

local function resolve(a1) -- Line: 32; upvalues: Bridge (val)
    local gui = Bridge.gui

    for i, v in ipairs(a1) do
        gui = gui and gui:FindFirstChild(v)
    end

    return gui
end

local function hold(a1, a2, a3) -- Line: 40; upvalues: u7 (val), u8 (val), u6 (ref)
    if not a1 then
        return
    end

    local v1 = (a1:GetFullName()) .. "." .. a2

    if not u7[v1] then
        u7[v1] = {inst = a1, prop = a2, value = a1[a2]}
    end

    a1[a2] = a3
    table.insert(
        u8,
        ((a1:GetPropertyChangedSignal(a2)):Connect(function()
            -- Line: 49
            -- upvalues: u6 (upval), a1 (val), a2 (val), a3 (val)
            if u6 and a1[a2] ~= a3 then
                task.defer(function() -- Line: 51; upvalues: u6 (upval), a1 (upval), a2 (upval), a3 (upval)
                    if u6 and a1.Parent and a1[a2] ~= a3 then
                        a1[a2] = a3
                    end
                end)
            end
        end))
    )
end

local function has(a1, a2) -- Line: 60
    return (pcall(function() -- Line: 61; upvalues: a1 (val), a2 (val)
        return a1[a2]
    end))
end

local function ghost(a1) -- Line: 66; upvalues: hold (val)
    if not a1 then
        return
    end

    for i, v in ipairs({"BackgroundTransparency", "TextTransparency", "ImageTransparency"}) do
        if pcall(function() -- Line: 61; upvalues: a1 (val), v (val)
            return a1[v]
        end) then
            hold(a1, v, 1)
        end
    end

    local u16 = "Interactable"

    if pcall(function() -- Line: 61; upvalues: a1 (val), u16 (val)
        return a1[u16]
    end) then
        hold(a1, "Interactable", false)
    end

    for i2, i3 in ipairs(a1:GetChildren()) do
        if i3:IsA("GuiObject") then
            hold(i3, "Visible", false)
        elseif i3:IsA("UIStroke") then
            hold(i3, "Enabled", false)
        end
    end
end

function u5.enable()
    -- Line: 87
    -- upvalues: u6 (ref), u11 (val), hold (val), Bridge (val), u67 (val), ghost (val), u7 (val)
    local gui_3, gui_4

    if u6 then
        return
    end

    u6 = true

    for i, v in ipairs(u11) do
        gui_4 = Bridge.gui

        for i2, i3 in ipairs(v) do
            gui_4 = gui_4 and gui_4:FindFirstChild(i3)
        end

        hold(gui_4, "Visible", false)
    end

    for i4, j in ipairs(u67) do
        gui_3 = Bridge.gui

        for i5, k in ipairs(j) do
            gui_3 = gui_3 and gui_3:FindFirstChild(k)
        end

        ghost(gui_3)
    end

    local gui = Bridge.gui

    for i6, n in ipairs({"Garage", "Frame", "Left"}) do
        gui = gui and gui:FindFirstChild(n)
    end

    hold(gui, "ImageTransparency", 1)

    local v1 = {"Garage", "PenSim"}
    local gui_2 = Bridge.gui

    for i7, m in ipairs(v1) do
        gui_2 = gui_2 and gui_2:FindFirstChild(m)
    end

    if gui_2 then
        v1 = (gui_2:GetFullName()) .. ".Visible"
        local v2 = u7[v1] or {prop = "Visible", inst = gui_2, value = gui_2.Visible}
        u7[v1] = v2
        v1 = (gui_2:GetFullName()) .. ".Position"
        v2 = u7[v1] or {prop = "Position", inst = gui_2, value = gui_2.Position}
        u7[v1] = v2
        v1 = (gui_2:GetFullName()) .. ".AnchorPoint"
        v2 = u7[v1] or {prop = "AnchorPoint", inst = gui_2, value = gui_2.AnchorPoint}
        u7[v1] = v2
        gui_2.Visible = false
    end
end

function u5.disable() -- Line: 111; upvalues: u6 (ref), u9 (ref), u8 (val), u7 (val)
    if not u6 then
        return
    end

    u6 = false
    u9 = false

    for i, v in ipairs(u8) do
        v:Disconnect()
    end

    table.clear(u8)

    for k, i2 in pairs(u7) do
        if i2.inst and i2.inst.Parent then
            pcall(function() -- Line: 123; upvalues: i2 (val)
                i2.inst[i2.prop] = i2.value
            end)
        end
    end

    table.clear(u7)
end

function u5.isActive() -- Line: 131; upvalues: u6 (ref)
    return u6
end

function u5.customiseButton() -- Line: 135; upvalues: Bridge (val)
    local gui = Bridge.gui

    for i, v in ipairs({"Garage", "Frame", "Left", "Folder", "Customise"}) do
        gui = gui and gui:FindFirstChild(v)
    end

    return gui
end

function u5.penSimParent() -- Line: 139; upvalues: Bridge (val)
    local gui = Bridge.gui

    for i, v in ipairs({"Garage", "PenSim"}) do
        gui = gui and gui:FindFirstChild(v)
    end

    return gui and gui.Parent
end

function u5.setPenSim(a1, a2) -- Line: 144; upvalues: u9 (ref), u10 (ref), u5 (val)
    u9 = not not a1
    u10 = a2

    u5.updatePenSim(true)
end

function u5.penSimOpen() -- Line: 150; upvalues: u9 (ref)
    return u9
end

function u5.updatePenSim(a1) -- Line: 154; upvalues: Bridge (val), u6 (ref), u9 (ref), u10 (ref)
    local v1 = {"Garage", "PenSim"}
    local gui = Bridge.gui

    for i, v in ipairs(v1) do
        gui = gui and gui:FindFirstChild(v)
    end

    if gui and u6 then
        v1 = u9 and a1

        if gui.Visible ~= v1 then
            gui.Visible = v1
        end

        if v1 and u10 then
            if gui.AnchorPoint ~= u10.anchor then
                gui.AnchorPoint = u10.anchor
            end

            if gui.Position ~= u10.position then
                gui.Position = u10.position
            end
        end
    end
end

return u5