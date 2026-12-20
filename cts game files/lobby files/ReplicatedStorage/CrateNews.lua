-- Script path: game:GetService("ReplicatedStorage").CrateNews
-- Decompile time: 3.09 ms

local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PlusUltraModule = require(ReplicatedStorage:WaitForChild("PlusUltraModule"))
local u16 = {}
local u17 = nil
local u18 = nil
local u19 = {}

local function changed() -- Line: 15; upvalues: u19 (val)
    for i, v in ipairs(u19) do
        task.spawn(v)
    end
end

function u16.unseen(a1) -- Line: 22; upvalues: u18 (ref), PlusUltraModule (val)
    local v1 = {}

    if not u18 then
        return v1
    end

    local v2 = a1

    for i, v in ipairs(PlusUltraModule.news()) do
        if not u18[v.key] then
            if v2 == nil or v.crate == v2 then
                table.insert(v1, v)
            end
        end
    end

    return v1
end

function u16.markseen(a1) -- Line: 35; upvalues: u16 (val), u18 (ref), u19 (val), u17 (ref)
    local v1 = u16.unseen(a1)

    if #v1 == 0 then
        return
    end

    local v2 = {}

    for i, v in ipairs(v1) do
        u18[v.key] = true
        table.insert(v2, v.key)
    end

    for i2, i3 in ipairs(u19) do
        task.spawn(i3)
    end

    if u17 then
        task.spawn(pcall, u17.InvokeServer, u17, "seen", v2)
    end
end

function u16.onchanged(a1) -- Line: 51; upvalues: u19 (val)
    table.insert(u19, a1)
end

if RunService:IsClient() and RunService:IsRunning() then
    task.spawn(function() -- Line: 56; upvalues: u17 (ref), ReplicatedStorage (val), u18 (ref), u19 (val)
        local err, success, v1
        u17 = ReplicatedStorage:WaitForChild("CrateNewsRemote", 30)

        if not u17 then
            return
        end

        for i = 1, 10 do
            v1 = u17
            success, err = pcall(u17.InvokeServer, v1, "get")

            if success and type(err) == "table" then
                u18 = err

                for i2, v in ipairs(u19) do
                    task.spawn(v)
                end

                return
            end

            task.wait(1)
        end
    end)
end

return u16