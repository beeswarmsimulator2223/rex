-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Impressions.registerSocialImpressions
-- Decompile time: 1.62 ms

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiImpressionEventType = SduiCoreSystem.SduiImpressionEventType
local getSduiImpressionHandlerRegistry = SduiCoreSystem.getSduiImpressionHandlerRegistry
local FFlagSduiSearchPeoplePlayerTileTelemetry = (require(Parent.SharedFlags)).FFlagSduiSearchPeoplePlayerTileTelemetry

return function()
    -- Line: 12
    -- upvalues: SduiImpressionEventType (val), FFlagSduiSearchPeoplePlayerTileTelemetry (val)
    -- upvalues: SocialServerDrivenUi (val), getSduiImpressionHandlerRegistry (val)
    local v1 = {}
    local playerTileImpressions = SduiImpressionEventType.playerTileImpressions
    v1[playerTileImpressions] = if not FFlagSduiSearchPeoplePlayerTileTelemetry then
        nil
    else
        {
            skipItemImpressionsLog = true,
            lazyHandler = function() -- Line: 16; upvalues: SocialServerDrivenUi (upval)
                return require(SocialServerDrivenUi.Impressions.SduiPlayerTileImpressionsHandler)
            end,
        }
    v1[SduiImpressionEventType.socialProofTextImpressions] = {
        skipItemImpressionsLog = true,
        lazyHandler = function() -- Line: 23; upvalues: SocialServerDrivenUi (upval)
            return require(SocialServerDrivenUi.Impressions.SduiSocialProofTextImpressionsHandler)
        end,
    }

    getSduiImpressionHandlerRegistry().registerImpressionHandlerConfigs(v1)
end