-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["PromptFit.local 2"]
-- Decompile time: 8.48 ms

local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local u14 = setmetatable(
    {},
    {__mode = "k"}
)

local function scaleOf(a1) -- Line: 7
    local UIScale
    local v1 = 1
    local Parent = a1

    while Parent do
        if Parent:IsA("LayerCollector") then
            break
        end

        UIScale = Parent:FindFirstChildOfClass("UIScale")

        if UIScale then
            v1 = v1 * UIScale.Scale
        end

        Parent = Parent.Parent
    end

    return v1
end

local function verticalList(a1) -- Line: 20
    local UIListLayout = a1:FindFirstChildOfClass("UIListLayout")

    if UIListLayout and UIListLayout.FillDirection == Enum.FillDirection.Vertical then
        return UIListLayout
    end

    return nil
end

local function covers(a1) -- Line: 28
    local v1 = {}

    for i, j in a1:GetChildren() do
        if j:IsA("Folder") then
            for k, n in j:GetChildren() do
                if n:IsA("GuiObject") and n.Size.Y.Scale ~= 0 then
                    table.insert(v1, n)
                end
            end
        end
    end

    return v1
end

local function eligible(a1) -- Line: 42; upvalues: covers (val)
    local v1

    if a1.AutomaticSize ~= Enum.AutomaticSize.Y then
        return false
    end

    for i, j in a1:GetChildren() do
        if j:IsA("GuiObject") and j.Size.Y.Scale ~= 0 then
            return false
        end
    end

    local UIListLayout = a1:FindFirstChildOfClass("UIListLayout")
    local v2 = if not UIListLayout then
        nil
    else
        if UIListLayout.FillDirection ~= Enum.FillDirection.Vertical then nil else UIListLayout

    if v2 == nil then
        v1 = #covers(a1) > 0
    else
        v1 = true

        if v2.Padding.Scale == 0 then
            v1 = #covers(a1) > 0
        end
    end

    return v1
end

local function fit(a1) -- Line: 55; upvalues: u14 (val), eligible (val), covers (val), scaleOf (val), PlayerGui (val)
    if not u14[a1] and eligible(a1) then
        local Offset, Scale
        u14[a1] = true
        local UIListLayout = a1:FindFirstChildOfClass("UIListLayout")
        local u15 = if not UIListLayout then
            nil
        else
            if UIListLayout.FillDirection ~= Enum.FillDirection.Vertical then
                nil
            else
                UIListLayout

        if not u15 then
            Scale = 0
        else
            Scale = u15.Padding.Scale

            if not Scale then
                Scale = 0
            end
        end

        if not u15 then
            Offset = 0
        else
            Offset = u15.Padding.Offset

            if not Offset then
                Offset = 0
            end
        end

        local u33 = covers(a1)
        local u34 = false

        local function update()
            -- Line: 66
            -- upvalues: u34 (ref), a1 (val), scaleOf (upval), Offset (val), Scale (val), u15 (val), u33 (val)
            u34 = false

            if not a1.Parent then
                return
            end

            local v1 = scaleOf(a1)

            if v1 <= 0 then
                return
            end

            local v2 = 0
            local v3 = 0

            for i, j in a1:GetChildren() do
                if j:IsA("GuiObject") and j.Visible then
                    v2 = v2 + 1
                    v3 = v3 + j.AbsoluteSize.Y / v1
                end
            end

            v1 = Offset + math.floor(Scale * v3 + 0.5)

            if u15 and Scale ~= 0 then
                u15.Padding = UDim.new(0, v1)
            end

            local v4 = math.ceil(v3 + (u15 and v1 * math.max(0, v2 - 1) or 0))

            for k, n in u33 do
                n.Size = UDim2.new(n.Size.X.Scale, n.Size.X.Offset, 0, v4)
            end
        end

        local function queue() -- Line: 92; upvalues: u34 (ref), update (val)
            if not u34 then
                u34 = true
                task.defer(update)
            end
        end

        local function watch(a1) -- Line: 99; upvalues: queue (val)
            if a1:IsA("GuiObject") then
                (a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(queue)
                ;(a1:GetPropertyChangedSignal("Visible")):Connect(queue)
            end
        end

        for i, j in a1:GetChildren() do
            if j:IsA("GuiObject") then
                (j:GetPropertyChangedSignal("AbsoluteSize")):Connect(queue)
                ;(j:GetPropertyChangedSignal("Visible")):Connect(queue)
            end
        end

        a1.ChildAdded:Connect(function(a1) -- Line: 109; upvalues: queue (val), u34 (ref), update (val)
            if a1:IsA("GuiObject") then
                (a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(queue)
                ;(a1:GetPropertyChangedSignal("Visible")):Connect(queue)
            end

            if not u34 then
                u34 = true
                task.defer(update)
            end
        end)

        a1.ChildRemoved:Connect(queue)

        local u70 = {}

        local function rewire() -- Line: 116; upvalues: u70 (val), a1 (val), PlayerGui (upval), queue (val)
            for i, j in u70 do
                j:Disconnect()
            end

            table.clear(u70)

            local Parent = a1

            while Parent do
                if Parent == PlayerGui then
                    break
                end

                if Parent:IsA("GuiObject") then
                    table.insert(u70, ((Parent:GetPropertyChangedSignal("Visible")):Connect(queue)))
                elseif Parent:IsA("LayerCollector") then
                    table.insert(u70, ((Parent:GetPropertyChangedSignal("Enabled")):Connect(queue)))
                end

                Parent = Parent.Parent
            end
        end

        rewire()

        a1.AncestryChanged:Connect(function() -- Line: 132; upvalues: rewire (val), u34 (ref), update (val)
            rewire()

            if not u34 then
                u34 = true
                task.defer(update)
            end
        end)

        update()
    end
end

local function consider(a1) -- Line: 139; upvalues: fit (val)
    if a1:IsA("GuiObject") then
        if a1.AutomaticSize ~= Enum.AutomaticSize.Y then
            return
        end

        task.defer(fit, a1)

        return
    end

    if a1:IsA("UIListLayout") or a1:IsA("Folder") then
        local Parent = a1.Parent

        if Parent
            and Parent:IsA("GuiObject")
            and Parent.AutomaticSize == Enum.AutomaticSize.Y then
            task.defer(fit, Parent)
        end
    end
end

PlayerGui.DescendantAdded:Connect(consider)

for i, j in PlayerGui:GetDescendants() do
    consider(j)
end