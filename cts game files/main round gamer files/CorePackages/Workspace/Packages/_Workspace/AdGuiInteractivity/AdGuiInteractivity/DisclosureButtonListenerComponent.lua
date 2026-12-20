-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.DisclosureButtonListenerComponent
-- Decompile time: 3.43 ms

local AdService = game:GetService("AdService")
local AdGuiInteractivity = script:FindFirstAncestor("AdGuiInteractivity")
local Parent = AdGuiInteractivity.Parent
local React = require(Parent.React)
local t = require(Parent.t)
local getScreenPositionFromGuiObjectInput = require(AdGuiInteractivity.getScreenPositionFromGuiObjectInput)
local ImmersiveBrandedAdMenu = require(AdGuiInteractivity.ImmersiveBrandedAdMenu)
local AdsInteractivityTelemetry = require(AdGuiInteractivity.AdsInteractivityTelemetry)
local u37 = t.interface({
    disclosureButton = t.instanceIsA("GuiButton"),
    inputObject = t.instanceIsA("InputObject"),
    advertiserName = t.string,
    campaignId = t.string,
    immersiveBrandedAdId = t.string,
})

return function()
    -- Line: 35
    -- upvalues: React (val), AdService (val), u37 (val), AdsInteractivityTelemetry (val)
    -- upvalues: getScreenPositionFromGuiObjectInput (val), ImmersiveBrandedAdMenu (val)
    local v1, u4 = React.useState(nil)
    React.useEffect(
        function()
            -- Line: 39
            -- upvalues: AdService (upval), u37 (upval), AdsInteractivityTelemetry (upval), u4 (val)
            -- upvalues: getScreenPositionFromGuiObjectInput (upval)
            function AdService.OnImmersiveBrandedAdDisclosureButtonActivated(a1)
                -- Line: 40
                -- upvalues: u37 (upval), AdsInteractivityTelemetry (upval), u4 (upval)
                -- upvalues: getScreenPositionFromGuiObjectInput (upval)
                -- types: a1: table
                if not (u37(a1)) then
                    return
                end

                AdsInteractivityTelemetry.logImmersiveBrandedAdButtonClickCounter("disclosure")

                u4({
                    menuScreenPosition = getScreenPositionFromGuiObjectInput(a1.disclosureButton, a1.inputObject),
                    advertiserName = a1.advertiserName,
                    campaignId = a1.campaignId,
                    immersiveBrandedAdId = a1.immersiveBrandedAdId,
                })
            end

            return function() -- Line: 55; upvalues: AdService (upval)
                function AdService.OnImmersiveBrandedAdDisclosureButtonActivated() -- Line: 56
                end
            end
        end,
        {}
    )

    local v2 = React.useCallback(
        function() -- Line: 60; upvalues: u4 (val)
            u4(nil)
        end,
        {}
    )

    if not v1 then
        return nil
    end

    return React.createElement(
        ImmersiveBrandedAdMenu,
        {
            screenPosition = v1.menuScreenPosition,
            advertiserName = v1.advertiserName,
            campaignId = v1.campaignId,
            immersiveBrandedAdId = v1.immersiveBrandedAdId,
            onDismiss = v2,
        }
    )
end