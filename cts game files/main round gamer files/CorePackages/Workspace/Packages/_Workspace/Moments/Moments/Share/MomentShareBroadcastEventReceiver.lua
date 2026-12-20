-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Share.MomentShareBroadcastEventReceiver
-- Decompile time: 3.63 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local LocalizationService = game:GetService("LocalizationService")
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local React = require(Parent.React)
local RobloxAppLocales = require(Parent.RobloxAppLocales)
local SetReplaceableToastMessage = require(Parent.ToastRodux).Thunks.SetReplaceableToastMessage
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local listenForMomentShareBroadcast = require(script.Parent.listenForMomentShareBroadcast)

return function()
    -- Line: 14
    -- upvalues: useDispatch (val), React (val), ExperienceService (val), listenForMomentShareBroadcast (val)
    -- upvalues: RobloxAppLocales (val), LocalizationService (val), SetReplaceableToastMessage (val)
    local u1 = useDispatch()
    local v1 = {u1}

    React.useEffect(
        function()
            -- Line: 17
            -- upvalues: ExperienceService (upval), listenForMomentShareBroadcast (upval), RobloxAppLocales (upval)
            -- upvalues: LocalizationService (upval), u1 (val), SetReplaceableToastMessage (upval)
            local u0 = false
            local u5 = ExperienceService:RegisterForExperienceJoin(function() -- Line: 20; upvalues: u0 (ref)
                u0 = true
            end)
            local u10 = ExperienceService:RegisterForExperienceLeave(function() -- Line: 23; upvalues: u0 (ref)
                u0 = false
            end)
            local u11 = nil
            local u17 = listenForMomentShareBroadcast({
                localize = function(a1)
                    -- Line: 29
                    -- upvalues: u11 (ref), RobloxAppLocales (upval), LocalizationService (upval)
                    -- types: a1: string
                    local v1 = u11
                        or RobloxAppLocales.Localization.new(LocalizationService.RobloxLocaleId)
                    u11 = v1

                    return v1:Format(a1)
                end,
                showToast = function(a1, a2)
                    -- Line: 35
                    -- upvalues: u1 (upval), SetReplaceableToastMessage (upval)
                    -- types: a1: string, a2: boolean
                    u1(
                        SetReplaceableToastMessage(
                            {isLocalized = true, toastMessage = a1},
                            a2
                        )
                    )
                end,
                shouldIgnore = function() -- Line: 38; upvalues: u0 (ref)
                    return u0
                end,
            })

            return function() -- Line: 43; upvalues: u17 (val), u5 (val), u10 (val)
                u17()

                if u5 then
                    u5:Disconnect()
                end

                if u10 then
                    u10:Disconnect()
                end
            end
        end,
        v1
    )

    return nil
end