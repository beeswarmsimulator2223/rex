-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.set_sounds
-- Decompile time: 2.59 ms

local v1
local CollectionService = game:GetService("CollectionService")

game:GetService("ReplicatedStorage")

function s() -- Line: 4
    local u4 = script.select:Clone()
    u4.Parent = game.SoundService

    u4:Play()

    task.delay(
        0.5,
        function() -- Line: 9; upvalues: u4 (ref)
            if u4 then
                u4:Destroy()

                u4 = nil
            end
        end
    )
end

task.wait(2)

if _G.clicksoundconns then
    for k, v in pairs(_G.clicksoundconns) do
        v:Disconnect()
    end
end

_G.clicksoundconns = {}

while task.wait(3) do
    for k2, i in pairs(CollectionService:GetTagged("clicksound")) do
        if not _G.clicksoundconns[i] and i:IsA("GuiButton") then
            v1 = i.MouseButton1Click:Connect(function() -- Line: 33
                s()
            end)
            _G.clicksoundconns[i] = v1
        end
    end

    for k3, j in pairs(_G.clicksoundconns) do
        if not k3 or not k3.Parent then
            j:Disconnect()

            if k3 then
                _G.clicksoundconns[k3] = nil
            end
        end
    end
end