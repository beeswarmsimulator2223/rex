-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.JoinLifecycle.whenJoinSettles
-- Decompile time: 4.92 ms

local Players = game:GetService("Players")
local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local FIntOffersPrefetchOnGameJoinFallbackDelayMs = require(InExperienceOffers.Flags.FIntOffersPrefetchOnGameJoinFallbackDelayMs)
local scheduleFallback = require(script.Parent.scheduleFallback)
local OffersDebugLogger = require(InExperienceOffers.Internal.OffersDebugLogger)
local u23 = FIntOffersPrefetchOnGameJoinFallbackDelayMs / 1000

return function(a1)
    -- Line: 15
    -- upvalues: OffersDebugLogger (val), Players (val), u23 (val), scheduleFallback (val)
    -- types: a1: function
    local u1 = false

    local function fire(a1_2)
        -- Line: 17
        -- upvalues: u1 (ref), OffersDebugLogger (upval), a1 (val)
        -- types: a1_2: string
        if u1 then
            return
        end

        u1 = true
        OffersDebugLogger.logLazy(function() -- Line: 22; upvalues: a1_2 (val)
            return "whenJoinSettles: settled path=" .. a1_2
        end)

        a1(a1_2)
    end

    task.spawn(function() -- Line: 28; upvalues: Players (upval), u1 (ref), OffersDebugLogger (upval), a1 (val)
        xpcall(
            function() -- Line: 30; upvalues: Players (upval), u1 (upval), OffersDebugLogger (upval), a1 (upval)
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
                    local logLazy = OffersDebugLogger.logLazy
                    local u28 = "primary"

                    logLazy(function() -- Line: 22; upvalues: u28 (val)
                        return "whenJoinSettles: settled path=" .. u28
                    end)

                    a1("primary")

                    return
                end

                if u1 then
                    return
                end

                LocalPlayer.CharacterAppearanceLoaded:Once(function()
                    -- Line: 51
                    -- upvalues: u1 (upval), OffersDebugLogger (upval), a1 (upval)
                    if u1 then
                        return
                    end

                    u1 = true
                    local logLazy = OffersDebugLogger.logLazy
                    local u4 = "primary"

                    logLazy(function() -- Line: 22; upvalues: u4 (val)
                        return "whenJoinSettles: settled path=" .. u4
                    end)

                    a1("primary")
                end)
            end,
            function(a1) -- Line: 54
                warn("[InExperienceOffers] whenJoinSettles path 1 errored: " .. tostring(a1))
            end
        )
    end)

    OffersDebugLogger.logLazy(function() -- Line: 60; upvalues: u23 (upval)
        return "whenJoinSettles: scheduled fallback delaySeconds=" .. u23
    end)

    scheduleFallback(
        u23,
        function() -- Line: 63; upvalues: u1 (ref), OffersDebugLogger (upval), a1 (val)
            if u1 then
                return
            end

            u1 = true
            local logLazy = OffersDebugLogger.logLazy
            local u4 = "fallback"

            logLazy(function() -- Line: 22; upvalues: u4 (val)
                return "whenJoinSettles: settled path=" .. u4
            end)

            a1("fallback")
        end
    )
end