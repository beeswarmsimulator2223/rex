-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.AvatarMoment.observeGuiOnScreen
-- Decompile time: 3.30 ms

local function isOnScreen(a1) -- Line: 1; types: a1: userdata
    if not a1:IsDescendantOf(game) then
        return false
    end

    local Parent = a1

    while Parent ~= nil do
        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        if Parent:IsA("LayerCollector") and not Parent.Enabled then
            return false
        end

        Parent = Parent.Parent
    end

    return true
end

return function(a1, a2) -- Line: 18; upvalues: isOnScreen (val); types: a1: userdata, a2: function
    local u2 = {}
    local u3 = nil
    local u4 = false

    local function evaluate() -- Line: 23; upvalues: u4 (ref), isOnScreen (upval), a1 (val), u3 (ref), a2 (val)
        if u4 then
            return
        end

        local v1 = isOnScreen(a1)

        if v1 ~= u3 then
            u3 = v1
            a2(v1)
        end
    end

    local function disconnectAncestors() -- Line: 34; upvalues: u2 (val)
        for i, j in u2 do
            j:Disconnect()
        end

        table.clear(u2)
    end

    local function rewire()
        -- Line: 41
        -- upvalues: u2 (val), a1 (val), evaluate (val), u4 (ref), isOnScreen (upval), u3 (ref), a2 (val)
        for i, j in u2 do
            j:Disconnect()
        end

        table.clear(u2)

        local Parent = a1

        while Parent ~= nil do
            if Parent:IsA("GuiObject") then
                table.insert(u2, ((Parent:GetPropertyChangedSignal("Visible")):Connect(evaluate)))
            elseif Parent:IsA("LayerCollector") then
                table.insert(u2, ((Parent:GetPropertyChangedSignal("Enabled")):Connect(evaluate)))
            end

            Parent = Parent.Parent
        end

        if u4 then
            return
        end

        local v1 = isOnScreen(a1)

        if v1 ~= u3 then
            u3 = v1
            a2(v1)
        end
    end

    local u12 = a1.AncestryChanged:Connect(rewire)

    rewire()

    return function() -- Line: 58; upvalues: u4 (ref), u12 (val), u2 (val)
        u4 = true
        u12:Disconnect()

        for i, j in u2 do
            j:Disconnect()
        end

        table.clear(u2)
    end
end