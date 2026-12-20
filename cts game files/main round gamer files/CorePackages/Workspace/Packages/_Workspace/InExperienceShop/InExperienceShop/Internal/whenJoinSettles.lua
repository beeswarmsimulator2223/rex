-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Internal.whenJoinSettles
-- Decompile time: 4.62 ms

local Players = game:GetService("Players")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local FIntShopFetchOnGameJoinFallbackDelayMs = require(InExperienceShop.Flags.FIntShopFetchOnGameJoinFallbackDelayMs)
local scheduleFallback = require(script.Parent.scheduleFallback)
local ShopDebugLogger = require(script.Parent.ShopDebugLogger)
local u24 = FIntShopFetchOnGameJoinFallbackDelayMs / 1000

return function(a1)
    -- Line: 20
    -- upvalues: ShopDebugLogger (val), Players (val), u24 (val), scheduleFallback (val)
    -- types: a1: function
    local u1 = false

    local function fire(a1_2)
        -- Line: 22
        -- upvalues: u1 (ref), ShopDebugLogger (upval), a1 (val)
        -- types: a1_2: string
        if u1 then
            return
        end

        u1 = true
        ShopDebugLogger.logLazy(function() -- Line: 27; upvalues: a1_2 (val)
            return "whenJoinSettles: settled path=" .. a1_2
        end)

        a1(a1_2)
    end

    task.spawn(function() -- Line: 33; upvalues: Players (upval), u1 (ref), ShopDebugLogger (upval), a1 (val)
        xpcall(
            function() -- Line: 36; upvalues: Players (upval), u1 (upval), ShopDebugLogger (upval), a1 (upval)
                while not Players.LocalPlayer do
                    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

                    if u1 then
                        return
                    end
                end

                local LocalPlayer = Players.LocalPlayer
                assert(LocalPlayer ~= nil, "LocalPlayer must be non-nil after the wait loop")

                if LocalPlayer.Character and LocalPlayer:HasAppearanceLoaded() then
                    if u1 then
                        return
                    end

                    u1 = true
                    local logLazy = ShopDebugLogger.logLazy
                    local u28 = "primary"

                    logLazy(function() -- Line: 27; upvalues: u28 (val)
                        return "whenJoinSettles: settled path=" .. u28
                    end)

                    a1("primary")

                    return
                end

                if u1 then
                    return
                end

                LocalPlayer.CharacterAppearanceLoaded:Once(function()
                    -- Line: 60
                    -- upvalues: u1 (upval), ShopDebugLogger (upval), a1 (upval)
                    if u1 then
                        return
                    end

                    u1 = true
                    local logLazy = ShopDebugLogger.logLazy
                    local u4 = "primary"

                    logLazy(function() -- Line: 27; upvalues: u4 (val)
                        return "whenJoinSettles: settled path=" .. u4
                    end)

                    a1("primary")
                end)
            end,
            function(a1) -- Line: 63
                warn("[InExperienceShop] whenJoinSettles path 1 errored: " .. tostring(a1))
            end
        )
    end)

    ShopDebugLogger.logLazy(function() -- Line: 70; upvalues: u24 (upval)
        return "whenJoinSettles: scheduled fallback delaySeconds=" .. u24
    end)

    scheduleFallback(
        u24,
        function() -- Line: 73; upvalues: u1 (ref), ShopDebugLogger (upval), a1 (val)
            if u1 then
                return
            end

            u1 = true
            local logLazy = ShopDebugLogger.logLazy
            local u4 = "fallback"

            logLazy(function() -- Line: 27; upvalues: u4 (val)
                return "whenJoinSettles: settled path=" .. u4
            end)

            a1("fallback")
        end
    )
end