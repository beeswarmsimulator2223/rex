-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders._Utils.applyDefaultClothing
-- Decompile time: 2.35 ms

local RunService = game:GetService("RunService")
local checkApplyDefaultClothing = require(script.Parent.checkApplyDefaultClothing)

local function pumpScheduler() -- Line: 23; upvalues: RunService (val)
    if RunService:IsRunning() then
        task.wait()
        return
    end

    wait(0)
end

return function(a1, a2)
    -- Line: 32
    -- upvalues: checkApplyDefaultClothing (val), RunService (val)
    -- types: a1: userdata, a2: number?
    local v1 = if a2 == nil then 8 else a2
    local u30 = false
    local u41 = false
    local u46 = nil

    task.spawn(function()
        -- Line: 37
        -- upvalues: u41 (ref), u46 (ref), checkApplyDefaultClothing (upval), a1 (val), u30 (ref)
        local success, err = pcall(checkApplyDefaultClothing, a1)
        u41 = success
        u46 = err
        u30 = true
    end)

    local v2 = os.clock()

    while not u30 do
        if not (os.clock() - v2 < v1) then
            break
        end

        if not RunService:IsRunning() then
            wait(0)
        else
            task.wait()
        end
    end

    if not u30 then
        warn("applyDefaultClothing: timed out")
        return a1
    end

    if not u41 then
        local v3 = u46
        warn((("applyDefaultClothing: %*"):format(v3)))

        return a1
    end

    local v4 = u46

    if typeof(v4) == "Instance" and u46:IsA("HumanoidDescription") then
        return u46
    end

    return a1
end