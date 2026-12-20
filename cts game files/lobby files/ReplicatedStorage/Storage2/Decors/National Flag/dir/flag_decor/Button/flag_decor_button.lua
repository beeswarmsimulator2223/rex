-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors["National Flag"].dir.flag_decor.Button.flag_decor_button
-- Decompile time: 1.27 ms

if not workspace:GetAttribute("garage") then
    script.Disabled = true
    return
end

local Parent = script.Parent
local to = Parent:WaitForChild("to")

local function gone() -- Line: 9; upvalues: to (val)
    local Value = to.Value
    return not (Value and Value:IsDescendantOf(workspace))
end

to.Changed:Connect(function() -- Line: 14; upvalues: to (val), Parent (val)
    local Value = to.Value

    if not (Value and Value:IsDescendantOf(workspace)) then
        Parent:Destroy()
    end
end)

task.spawn(function() -- Line: 20; upvalues: to (val), Parent (val)
    local Value

    while true do
        Value = to.Value

        if not (Value and Value:IsDescendantOf(workspace)) then
            break
        end

        task.wait(0.5)
    end

    Parent:Destroy()
end)