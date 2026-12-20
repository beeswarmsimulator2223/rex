-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Utility.getAvailableMethodsOfAbuse
-- Decompile time: 1.32 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local Constants = require(AbuseReportMenu.Components.Constants)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

function getAvailableMethodsOfAbuse(a1, a2)
    -- Line: 7
    -- upvalues: RobloxTranslator (val), Constants (val)
    -- types: a1: boolean, a2: boolean
    local v1 = {
        {
            label = RobloxTranslator:FormatByKey(Constants.localizationKeys[Constants.AbuseMethods.TextChat]),
            subLabel = RobloxTranslator:FormatByKey("Feature.SettingsHub.MethodOfAbuse.Text.Subtitle"),
            identifier = Constants.AbuseMethods.TextChat,
        },
    }

    if not a2 then
        v1[#v1 + 1] = {
            label = RobloxTranslator:FormatByKey(Constants.localizationKeys[Constants.AbuseMethods.Other]),
            subLabel = RobloxTranslator:FormatByKey("Feature.SettingsHub.MethodOfAbuse.Other.Subtitle"),
            identifier = Constants.AbuseMethods.Other,
        }
    else
        v1[#v1 + 1] = {
            label = RobloxTranslator:FormatByKey(Constants.localizationKeys[Constants.AbuseMethods.Avatar]),
            subLabel = RobloxTranslator:FormatByKey("Feature.SettingsHub.MethodOfAbuse.AvatarSubtitle"),
            identifier = Constants.AbuseMethods.Avatar,
        }
    end

    if a1 then
        table.insert(
            v1,
            1,
            {
                label = RobloxTranslator:FormatByKey(Constants.localizationKeys[Constants.AbuseMethods.VoiceChat]),
                subLabel = RobloxTranslator:FormatByKey("Feature.SettingsHub.MethodOfAbuse.VoiceChat.Subtitle"),
                identifier = Constants.AbuseMethods.VoiceChat,
            }
        )
    end

    return v1
end

return getAvailableMethodsOfAbuse