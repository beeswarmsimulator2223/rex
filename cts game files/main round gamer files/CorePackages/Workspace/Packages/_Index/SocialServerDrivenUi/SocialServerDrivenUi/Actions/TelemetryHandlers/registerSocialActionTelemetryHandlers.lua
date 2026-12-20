-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Actions.TelemetryHandlers.registerSocialActionTelemetryHandlers
-- Decompile time: 1.91 ms

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local getSduiTelemetryHandlerNameRegistry = (require(Parent.SduiCoreSystem)).getSduiTelemetryHandlerNameRegistry
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiSearchPeoplePlayerTileTelemetry = SharedFlags.FFlagSduiSearchPeoplePlayerTileTelemetry
local FFlagSduiSocialUpsellButtonClickTelemetry = SharedFlags.FFlagSduiSocialUpsellButtonClickTelemetry

return function()
    -- Line: 10
    -- upvalues: getSduiTelemetryHandlerNameRegistry (val), FFlagSduiSearchPeoplePlayerTileTelemetry (val)
    -- upvalues: FFlagSduiSocialUpsellButtonClickTelemetry (val)
    getSduiTelemetryHandlerNameRegistry().registerTelemetryHandlers({
        PlayerTileClick = if not FFlagSduiSearchPeoplePlayerTileTelemetry then
            nil
        else
            {
                lazyHandler = function() -- Line: 14
                    return require(script.Parent.SduiPlayerTileClickTelemetryHandler)
                end,
            },
        SocialUpsellButtonClick = if not FFlagSduiSocialUpsellButtonClickTelemetry then
            nil
        else
            {
                lazyHandler = function() -- Line: 21
                    return require(script.Parent.SduiSocialUpsellButtonClickTelemetryHandler)
                end,
            },
        SocialProofTextClick = {
            lazyHandler = function() -- Line: 27
                return require(script.Parent.SduiSocialProofTextClickTelemetryHandler)
            end,
        },
    })
end