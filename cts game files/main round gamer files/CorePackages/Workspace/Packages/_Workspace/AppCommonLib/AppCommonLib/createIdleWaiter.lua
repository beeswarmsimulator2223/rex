-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.createIdleWaiter
-- Decompile time: 5.97 ms

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local u10 = {
    [Enum.UserInputType.MouseMovement] = true,
    [Enum.UserInputType.Accelerometer] = true,
    [Enum.UserInputType.Gyro] = true,
    [Enum.UserInputType.Focus] = true,
    [Enum.UserInputType.None] = true,
}

return function(a1) -- Line: 41; upvalues: UserInputService (val), RunService (val), u10 (val); types: a1: table?
    local idleSeconds = if a1 == nil then
        1
    else
        if a1.idleSeconds == nil then 1 else a1.idleSeconds
    local longFrameSeconds = if a1 == nil then
        0.05
    else
        if a1.longFrameSeconds == nil then 0.05 else a1.longFrameSeconds
    local inputBegan = if a1 == nil then
        UserInputService.InputBegan
    else
        if a1.inputBegan == nil then UserInputService.InputBegan else a1.inputBegan
    local inputChanged = if a1 == nil then
        UserInputService.InputChanged
    else
        if a1.inputChanged == nil then UserInputService.InputChanged else a1.inputChanged
    local heartbeat = if a1 == nil then
        RunService.Heartbeat
    else
        if a1.heartbeat == nil then RunService.Heartbeat else a1.heartbeat
    local clock = if a1 == nil then
        os.clock
    else
        if a1.clock == nil then os.clock else a1.clock
    local u34 = clock()
    local u36 = clock()

    local function onInput(a1) -- Line: 63; upvalues: u10 (upval), u34 (ref), clock (val); types: a1: userdata
        if not u10[a1.UserInputType] then
            u34 = clock()
        end
    end

    local u38 = {}
    local v1 = inputBegan:Connect(onInput)
    local v2 = inputChanged:Connect(onInput)
    u38[1] = v1
    u38[2] = v2
    u38[3] = heartbeat:Connect(function(a1)
        -- Line: 72
        -- upvalues: u36 (ref), clock (val), longFrameSeconds (val), u34 (ref)
        -- types: a1: number
        u36 = clock()

        if longFrameSeconds < a1 then
            u34 = u36
        end
    end)

    return {
        isIdle = function() -- Line: 80; upvalues: clock (val), u36 (ref), longFrameSeconds (val), u34 (ref), idleSeconds (val)
            local v1 = clock()

            if longFrameSeconds < v1 - u36 then
                return false
            end

            return idleSeconds <= v1 - u34
        end,
        destroy = function() -- Line: 90; upvalues: u38 (val)
            for i, j in u38 do
                j:Disconnect()
            end
        end,
    }
end