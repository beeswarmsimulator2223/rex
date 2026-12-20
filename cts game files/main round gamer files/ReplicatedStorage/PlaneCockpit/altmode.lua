-- Script path: game:GetService("ReplicatedStorage").PlaneCockpit.altmode
-- Decompile time: 13.50 ms

local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local abscache = require(script.Parent:WaitForChild("abscache"))
local flightdeck = require(script.Parent:WaitForChild("flightdeck"))
local u36 = {}
local u39 = Enum.ContextActionPriority.High.Value + 100
local u40 = {
    Enum.UserInputType.MouseWheel,
    Enum.UserInputType.MouseButton1,
    Enum.UserInputType.MouseButton2,
    Enum.UserInputType.MouseButton3,
}
local BindableEvent = Instance.new("BindableEvent")
u36.changed = BindableEvent.Event
local u49 = false
local u50 = false
local u51 = {}
local u52 = nil

local function altdown() -- Line: 30; upvalues: UserInputService (val)
    return UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt)
end

function u36.held() -- Line: 34; upvalues: u49 (ref)
    return u49
end

local function shown(a1) -- Line: 38
    local Parent = a1

    while Parent do
        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        if Parent:IsA("LayerCollector") then
            return Parent.Enabled and Parent:IsDescendantOf(game)
        end

        Parent = Parent.Parent
    end

    return false
end

function u36.over(a1) -- Line: 56; upvalues: shown (val), UserInputService (val), GuiService (val), abscache (val)
    if a1 and shown(a1) then
        local v1 = (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()
        local v2 = abscache.position(a1)
        local v3 = abscache.size(a1)
        local v4 = false

        if v2.X <= v1.X then
            v4 = false

            if v1.X < v2.X + v3.X then
                v4 = false

                if v2.Y <= v1.Y then
                    v4 = v1.Y < v2.Y + v3.Y
                end
            end
        end

        return v4
    end

    return false
end

function u36.bind(a1, a2) -- Line: 68; upvalues: u51 (val)
    local u2 = {gui = a1, wheel = a2.wheel, click = a2.click}
    table.insert(u51, u2)

    return function() -- Line: 73; upvalues: u51 (upval), u2 (val)
        local v1 = table.find(u51, u2)

        if v1 then
            table.remove(u51, v1)
        end
    end
end

local function under() -- Line: 82; upvalues: u51 (val), u36 (val)
    for i = #u51, 1, -1 do
        if u36.over(u51[i].gui) then
            return u51[i]
        end
    end

    return nil
end

local function take() -- Line: 92
    return Enum.ContextActionResult.Sink
end

UserInputService.InputChanged:Connect(function(a1) -- Line: 96; upvalues: u49 (ref), under (val)
    debug.profilebegin("altmode.input")

    if u49 and a1.UserInputType == Enum.UserInputType.MouseWheel then
        local v1 = under()

        if v1 and v1.wheel then
            task.spawn(v1.wheel, if not (0 < a1.Position.Z) then -1 else 1)
        end

        debug.profileend()

        return
    end

    debug.profileend()
end)

UserInputService.InputBegan:Connect(function(a1) -- Line: 108; upvalues: u49 (ref), under (val)
    if u49 and a1.UserInputType == Enum.UserInputType.MouseButton1 then
        local v1 = under()

        if v1 and v1.click then
            task.spawn(v1.click)
        end
    end
end)

local function set(a1)
    -- Line: 118
    -- upvalues: u49 (ref), u52 (ref), UserInputService (val), ContextActionService (val), take (val), u39 (val)
    -- upvalues: u40 (val), BindableEvent (val)
    if a1 == u49 then
        return
    end

    u49 = a1

    if not a1 then
        ContextActionService:UnbindAction("altmode")

        if u52 ~= nil then
            UserInputService.MouseIconEnabled = u52
            u52 = nil
        end
    else
        u52 = UserInputService.MouseIconEnabled
        ContextActionService:BindActionAtPriority("altmode", take, false, u39, (table.unpack(u40)))
    end

    BindableEvent:Fire(a1)
end

RunService.RenderStepped:Connect(function()
    -- Line: 139
    -- upvalues: UserInputService (val), u50 (ref), set (val), flightdeck (val), u49 (ref)
    debug.profilebegin("altmode")

    local v1 = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt)

    if not v1 then
        u50 = false
    end

    local v2 = v1

    if v2 then
        v2 = not u50

        if v2 then
            v2 = false

            if flightdeck.now ~= nil then
                v2 = UserInputService:GetFocusedTextBox() == nil
            end
        end
    end

    set(v2)

    if u49 then
        if UserInputService.MouseBehavior ~= Enum.MouseBehavior.Default then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        end

        if not UserInputService.MouseIconEnabled then
            UserInputService.MouseIconEnabled = true
        end
    end

    debug.profileend()
end)

UserInputService.WindowFocusReleased:Connect(function()
    -- Line: 162
    -- upvalues: u50 (ref), UserInputService (val), u49 (ref), ContextActionService (val), u52 (ref)
    -- upvalues: BindableEvent (val)
    u50 = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt)

    if u49 == false then
        return
    end

    u49 = false
    ContextActionService:UnbindAction("altmode")

    if u52 ~= nil then
        UserInputService.MouseIconEnabled = u52
        u52 = nil
    end

    BindableEvent:Fire(false)
end)

return u36