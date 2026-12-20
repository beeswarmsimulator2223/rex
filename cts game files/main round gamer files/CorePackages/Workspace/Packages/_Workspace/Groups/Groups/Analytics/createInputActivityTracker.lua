-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Analytics.createInputActivityTracker
-- Decompile time: 2.77 ms

local u0 = {
    [Enum.UserInputType.Keyboard] = true,
    [Enum.UserInputType.MouseButton1] = true,
    [Enum.UserInputType.MouseButton2] = true,
    [Enum.UserInputType.MouseButton3] = true,
    [Enum.UserInputType.Touch] = true,
}
local u11 = {[Enum.UserInputType.MouseWheel] = true, [Enum.UserInputType.Touch] = true}

local function defaultInputSource() -- Line: 49
    return (game:GetService("UserInputService"))
end

return function(a1) -- Line: 54; upvalues: u0 (val), u11 (val); types: a1: table
    local clock = a1.clock
    local inputSource = a1.inputSource or game:GetService("UserInputService")
    local u10 = clock()
    local u12 = {}
    local v1 = inputSource.InputBegan:Connect(function(a1) -- Line: 64; upvalues: u0 (upval), u10 (ref), clock (val)
        if u0[a1.UserInputType] then
            u10 = clock()
        end
    end)
    local InputChanged = inputSource.InputChanged
    u12[1] = v1
    u12[2] = InputChanged:Connect(function(a1) -- Line: 69; upvalues: u11 (upval), u10 (ref), clock (val)
        if u11[a1.UserInputType] then
            u10 = clock()
        end
    end)

    return {
        reset = function() -- Line: 59; upvalues: u10 (ref), clock (val)
            u10 = clock()
        end,
        getTimeSinceLastAction = function() -- Line: 78; upvalues: clock (val), u10 (ref)
            return (math.max(0, (clock()) - u10))
        end,
        dispose = function() -- Line: 81; upvalues: u12 (val)
            for i, j in u12 do
                j:Disconnect()
            end
        end,
    }
end