-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.testHelpers
-- Decompile time: 4.51 ms

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local InExperienceLocales = require(Parent.InExperienceLocales)
local Signals = require(Parent.Signals)
local ExperienceGuidelinesRatingDisplayMocks = require(Parent.DataHydration.ExperienceGuidelinesRatingDisplayMocks)
local LocalizationService = game:GetService("LocalizationService")

return {
    makeAnimationBindings = function() -- Line: 13; upvalues: React (val)
        return {
            keyart = {
                rotation = React.createBinding(15),
                sizeScale = React.createBinding(1),
                coverTransparency = React.createBinding(1),
            },
            frame = {
                rotation = React.createBinding(-15),
                sizeScale = React.createBinding(1),
                groupTransparency = React.createBinding(0),
            },
            title = {
                reveal = React.createBinding(1),
                slide = React.createBinding(UDim.new(0, 0)),
            },
            creator = {
                reveal = React.createBinding(1),
                slide = React.createBinding(UDim.new(0, 0)),
            },
            verified = {reveal = React.createBinding(1)},
        }
    end,
    makeStatusPanelProps = function(a1) -- Line: 39
        local v1 = {
            status = "",
            statusText = "",
            followUserId = 0,
            isSubjectToChinaPolicies = false,
            onAutoJoinNewServer = function() -- Line: 47
            end,
            onJoinNewServer = function() -- Line: 48
            end,
            onJoinTheLine = function() -- Line: 49
            end,
            onShowConnectionHealth = function() -- Line: 50
            end,
        }

        if a1 then
            for i, j in a1 do
                v1[i] = j
            end
        end

        return v1
    end,
    makeRatingDisplay = function(a1)
        -- Line: 60
        -- upvalues: Signals (val), ExperienceGuidelinesRatingDisplayMocks (val)
        -- types: a1: table?
        local v1 = {
            controller = {
                getPhase = Signals.createSignal("Displaying"),
                getDisplayRating = Signals.createSignal(ExperienceGuidelinesRatingDisplayMocks.PEGI_7),
                reportPresented = function() -- Line: 65
                end,
            },
            requestDismiss = function(a1) -- Line: 67; types: a1: function
                a1()
            end,
            registerSlot = function() -- Line: 70
            end,
            getSlotHidden = Signals.createSignal(false),
            getCompact = Signals.createSignal(false),
            destroy = function() -- Line: 73
            end,
        }

        if a1 then
            for i, j in a1 do
                v1[i] = j
            end
        end

        return v1
    end,
    renderWithFoundation = function(a1, a2)
        -- Line: 83
        -- upvalues: React (val), Foundation (val), Localization (val), InExperienceLocales (val)
        -- upvalues: LocalizationService (val)
        -- types: a1: function
        return a1(
            React.createElement(
                Foundation.FoundationProvider,
                {colorMode = Foundation.Enums.ColorMode.Dark},
                {
                    Localization = React.createElement(
                        Localization.LocalizationProvider,
                        {
                            localization = InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId),
                        },
                        {Subject = a2}
                    ),
                }
            )
        )
    end,
}