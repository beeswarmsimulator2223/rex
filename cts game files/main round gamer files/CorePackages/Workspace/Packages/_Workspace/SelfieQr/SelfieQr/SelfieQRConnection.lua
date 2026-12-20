-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SelfieQr.SelfieQr.SelfieQRConnection
-- Decompile time: 4.20 ms

local AvatarCreationService = game:GetService("AvatarCreationService")
local SelfieQr = script:FindFirstAncestor("SelfieQr")
local Parent = SelfieQr.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local SelfieQRCode = require(SelfieQr.SelfieQRCode)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useEventConnection = ReactUtils.useEventConnection

local function u26(a1)
    -- Line: 21
    -- upvalues: React (val), useEventConnection (val), AvatarCreationService (val)
    -- types: a1: table
    useEventConnection(
        AvatarCreationService.OpenSelfieQRCode,
        (React.useCallback(function(a1_2, a2) -- Line: 22; upvalues: a1 (val)
            a1.displaySelfieQRCode(true)

            a1.jobData.url = a1_2
            a1.jobData.jobId = a2
        end))
    )
    return React.createElement(
        React.Fragment,
        {},
        {}
    )
end

return function(a1)
    -- Line: 31
    -- upvalues: React (val), SelfieQRCode (val), u26 (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- types: a1: table
    local v1, v2 = React.useState(false)
    local current = React.useRef({url = "", jobId = ""}).current
    local v3 = nil

    if v1 then
        v3 = React.createElement(
            SelfieQRCode,
            {displaySelfieQRCode = v2, url = current.url, jobId = current.jobId}
        )
    end

    return React.createElement(
        React.Fragment,
        {},
        {
            EventListener = React.createElement(
                u26,
                {displaySelfieQRCode = v2, jobData = current}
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
                    {Dialog = v3}
                ),
        }
    )
end