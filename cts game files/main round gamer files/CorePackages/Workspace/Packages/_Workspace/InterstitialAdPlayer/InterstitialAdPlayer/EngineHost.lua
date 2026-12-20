-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.EngineHost
-- Decompile time: 2.07 ms

local Parent = script.Parent
local AdSession = require(Parent.AdSession)

require(Parent.types)

return {
    createEngineHost = function(a1) -- Line: 21; upvalues: AdSession (val); types: a1: table
        local u1 = nil
        local u2 = true
        local u3 = nil

        a1.visibilityChanged.Event:Connect(function(a1)
            -- Line: 28
            -- upvalues: u2 (ref), u3 (ref)
            -- types: a1: boolean
            u2 = a1

            if u3 then
                u3(a1)
            end
        end)

        return {
            config = a1.ad,
            userId = a1.userId,
            experience = a1.experience,
            reportResult = function(a1_2) -- Line: 39; upvalues: u1 (ref), AdSession (upval), a1 (val)
                u1 = a1_2

                if a1_2 == AdSession.Result.Cancelled then
                    a1.finished:Fire(a1_2)
                end
            end,
            reportReadyToEnter = function() -- Line: 46; upvalues: a1 (val), u1 (ref)
                a1.finished:Fire(u1)
            end,
            requestScreenOrientation = function(a1_2) -- Line: 49; upvalues: a1 (val)
                if a1.screenOrientationRequested then
                    a1.screenOrientationRequested:Fire(a1_2)
                end
            end,
            subscribeVisibility = function(a1) -- Line: 54; upvalues: u3 (ref), u2 (ref); types: a1: function
                u3 = a1

                if not u2 then
                    a1(false)
                end

                return function() -- Line: 59; upvalues: u3 (upval), a1 (val)
                    if u3 == a1 then
                        u3 = nil
                    end
                end
            end,
        }
    end,
}