-- Script path: game:GetService("ReplicatedStorage").PlaneCockpit.hudscale
-- Decompile time: 17.82 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local settings = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("settings"))
local u15 = {GLOBAL = "uiscale", HOTBAR = 60}
local u18 = {}
local u19 = {}
local u20 = false
local BindableEvent = Instance.new("BindableEvent")
u15.changed = BindableEvent.Event

function u15.sizekey(a1) -- Line: 17
    return (("hud_%*"):format(a1))
end

function u15.showkey(a1) -- Line: 21
    return (("hud_%*_on"):format(a1))
end

function u15.size(a1) -- Line: 25; upvalues: settings (val), u15 (val)
    local v1 = settings.get(u15.GLOBAL) or 1

    if a1 then
        v1 = v1 * (settings.get(u15.sizekey(a1)) or 1)
    end

    return v1
end

function u15.shown(a1) -- Line: 35; upvalues: settings (val), u15 (val)
    return settings.get(u15.showkey(a1)) ~= 0
end

function u15.lift(a1) -- Line: 39; upvalues: settings (val), u15 (val)
    return (math.floor((u15.size()) * (a1 + u15.HOTBAR * (((settings.get((u15.sizekey("hotbar")))) or 1) - 1)) + 0.5))
end

function u15.of(a1) -- Line: 45
    local UIScale
    local v1 = 1
    local Parent = a1

    while Parent do
        UIScale = Parent:FindFirstChildOfClass("UIScale")

        if UIScale then
            v1 = v1 * UIScale.Scale
        end

        if Parent:IsA("LayerCollector") then
            break
        end

        Parent = Parent.Parent
    end

    return v1 > 0 and v1 or 1
end

local function alive(a1) -- Line: 64
    local v1 = false

    if a1.Parent ~= nil then
        v1 = a1:IsDescendantOf(game)
    end

    return v1
end

local function fit(a1, a2) -- Line: 68; upvalues: u15 (val)
    local v1 = u15.size()
    local Parent = a1.Parent

    if Parent and Parent:IsA("GuiBase2d") then
        local AbsoluteSize = Parent.AbsoluteSize
        local v2 = AbsoluteSize.X * a1.Size.X.Scale + a1.Size.X.Offset
        local v3 = AbsoluteSize.Y * a1.Size.Y.Scale + a1.Size.Y.Offset
        local UISizeConstraint = a1:FindFirstChildOfClass("UISizeConstraint")

        if UISizeConstraint then
            v2 = math.clamp(v2, UISizeConstraint.MinSize.X, (math.max(UISizeConstraint.MinSize.X, UISizeConstraint.MaxSize.X)))
            v3 = math.clamp(v3, UISizeConstraint.MinSize.Y, (math.max(UISizeConstraint.MinSize.Y, UISizeConstraint.MaxSize.Y)))
        end

        if v2 > 0 and v3 > 0 and 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y then
            v1 = math.min(v1, AbsoluteSize.X / v2, AbsoluteSize.Y / v3)
        end
    end

    if a2.Scale ~= v1 then
        a2.Scale = v1
    end
end

local function refresh() -- Line: 93; upvalues: u18 (val), u15 (val), u20 (ref), u19 (val), fit (val)
    local v1

    for k, v in pairs(u18) do
        v1 = false

        if k.Parent ~= nil then
            v1 = k:IsDescendantOf(game)
        end

        if not v1 then
            u18[k] = nil
        else
            v1 = u15.size(v)

            if k.Scale ~= v1 then
                k.Scale = v1
            end
        end
    end

    if u20 then
        return
    end

    for k2, i in pairs(u19) do
        v1 = false

        if k2.Parent ~= nil then
            v1 = k2:IsDescendantOf(game)
        end

        if not v1 then
            u19[k2] = nil
        else
            fit(i, k2)
        end
    end
end

function u15.bind(a1, a2) -- Line: 117; upvalues: u18 (val), u15 (val)
    local UIScale = a2 and a2:FindFirstChildOfClass("UIScale")

    if not UIScale then
        return nil
    end

    u18[UIScale] = a1 or false
    UIScale.Scale = u15.size(a1)

    return UIScale
end

function u15.window(a1) -- Line: 128; upvalues: u19 (val), u20 (ref), fit (val)
    local UIScale = a1

    if UIScale then
        UIScale = a1:FindFirstChildOfClass("UIScale")
    end

    if UIScale and not u19[UIScale] then
        u19[UIScale] = a1

        if not u20 then
            fit(a1, UIScale)
        end

        local Parent = a1.Parent

        if Parent and Parent:IsA("GuiObject") then
            (Parent:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                -- Line: 142
                -- upvalues: u19 (upval), UIScale (val), u20 (upval), fit (upval), a1 (val)
                if u19[UIScale] and not u20 then
                    fit(a1, UIScale)
                end
            end)
        end

        return UIScale
    end

    return UIScale
end

function u15.hold(a1) -- Line: 152; upvalues: u20 (ref), refresh (val)
    local v1 = a1 == true

    if u20 == v1 then
        return
    end

    if not v1 then
        refresh()
    end
end

settings.changed:Connect(function(a1) -- Line: 164; upvalues: u15 (val), refresh (val), BindableEvent (val)
    if a1 == u15.GLOBAL or type(a1) == "string" and string.sub(a1, 1, 4) == "hud_" then
        refresh()
        BindableEvent:Fire(a1)
    end
end)

return u15