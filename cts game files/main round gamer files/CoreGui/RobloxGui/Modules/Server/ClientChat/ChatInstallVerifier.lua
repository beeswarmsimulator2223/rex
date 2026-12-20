-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.ChatInstallVerifier
-- Decompile time: 1.87 ms

local v1
local Players = game:GetService("Players")
local StarterPlayer = game:GetService("StarterPlayer")

local function waitForChildOfClass(a1, a2) -- Line: 10
    local v1 = a1:FindFirstChildOfClass(a2)

    while true do
        if not v1 then
            v1 = v2.ChildAdded:Wait()
            continue
        end

        if v1.ClassName == a2 then
            break
        end

        v1 = v2.ChildAdded:Wait()
    end

    return v1
end

local u15 = waitForChildOfClass(Players.LocalPlayer, "PlayerScripts")
local u19 = waitForChildOfClass(StarterPlayer, "StarterPlayerScripts")

function VerifyScriptExistence() -- Line: 22; upvalues: u15 (val), u19 (val)
    local Value = script:WaitForChild("ScriptToVerify").Value

    if not u15:FindFirstChild(Value) then
        local v1 = u19:FindFirstChild(Value)

        if v1 then
            local Archivable = v1.Archivable
            v1.Archivable = true
            local v2 = v1:Clone()
            v2.Parent = u15
            v1.Archivable = Archivable
        end
    end
end

VerifyScriptExistence()
script:Destroy()