-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.createCurrentScreenOrientationSignal
-- Decompile time: 1.93 ms

local Players = game:GetService("Players")
local Parent = (script:FindFirstAncestor("SplitPane")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 7; upvalues: Signals (val), Players (val)
    local v1, u4 = Signals.createSignal(nil)
    local u25 = nil
    local u31 = nil

    local function connectToPlayerGui(a1) -- Line: 13; upvalues: u4 (val), u25 (ref); types: a1: userdata
        u4(a1.CurrentScreenOrientation)

        u25 = (a1:GetPropertyChangedSignal("CurrentScreenOrientation")):Connect(function()
            -- Line: 15
            -- upvalues: u4 (upval), a1 (val)
            u4(a1.CurrentScreenOrientation)
        end)
    end

    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if not PlayerGui then
            u31 = LocalPlayer.ChildAdded:Connect(function(a1) -- Line: 26; upvalues: u31 (ref), u4 (val), u25 (ref)
                if a1:IsA("PlayerGui") then
                    if u31 then
                        u31:Disconnect()
                    end

                    u31 = nil
                    u4(a1.CurrentScreenOrientation)

                    u25 = (a1:GetPropertyChangedSignal("CurrentScreenOrientation")):Connect(function()
                        -- Line: 15
                        -- upvalues: u4 (upval), a1 (val)
                        u4(a1.CurrentScreenOrientation)
                    end)
                end
            end)
        else
            u4(PlayerGui.CurrentScreenOrientation)

            u25 = (PlayerGui:GetPropertyChangedSignal("CurrentScreenOrientation")):Connect(function()
                -- Line: 15
                -- upvalues: u4 (val), PlayerGui (val)
                u4(PlayerGui.CurrentScreenOrientation)
            end)
        end
    end

    return v1,
        function() -- Line: 39; upvalues: u25 (ref), u31 (ref)
            if u25 then
                u25:Disconnect()
            end

            if u31 then
                u31:Disconnect()
            end
        end
end