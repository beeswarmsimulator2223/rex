-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SelfieConsent.SelfieConsent.SelfieConsentConnection
-- Decompile time: 2.86 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local AvatarCreationService = game:GetService("AvatarCreationService")
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local ReactUtils = require(Parent.ReactUtils)
local React = require(Parent.React)
local SelfieConsentPrompt = require(Parent_2.SelfieConsentPrompt)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useEventConnection = ReactUtils.useEventConnection

local function u23(a1)
    -- Line: 21
    -- upvalues: React (val), useEventConnection (val), AvatarCreationService (val)
    -- types: a1: table
    useEventConnection(
        AvatarCreationService.OpenSelfieConsent,
        (React.useCallback(function() -- Line: 22; upvalues: a1 (val)
            a1.displaySelfieConsent(true)
        end))
    )
    return React.createElement(
        React.Fragment,
        {},
        {}
    )
end

return function(a1)
    -- Line: 29
    -- upvalues: React (val), SelfieConsentPrompt (val), u23 (val), FocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val)
    -- types: a1: table
    local v1, v2 = React.useState(false)
    local v3 = nil

    if v1 then
        v3 = React.createElement(
            SelfieConsentPrompt,
            {displaySelfieConsent = v2}
        )
    end

    return React.createElement(
        React.Fragment,
        {},
        {
            EventListener = React.createElement(
                u23,
                {displaySelfieConsent = v2}
            ),
            FocusNavigationCoreScriptsWrapper = if v3 == nil then
                nil
            else
                React.createElement(
                    FocusRoot,
                    {
                        isIsolated = true,
                        isAutoFocusRoot = true,
                        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                    },
                    {Prompt = v3}
                ),
        }
    )
end