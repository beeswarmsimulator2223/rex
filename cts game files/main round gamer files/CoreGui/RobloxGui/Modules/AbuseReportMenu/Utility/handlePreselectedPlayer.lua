-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Utility.handlePreselectedPlayer
-- Decompile time: 1.40 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local RobloxGui = (game:GetService("CoreGui")).RobloxGui
local Constants = require(AbuseReportMenu.Components.Constants)
local TnSIXPWrapper = require(AbuseReportMenu.IXP.TnSIXPWrapper)
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default

local function v1(a1) -- Line: 11; upvalues: default (val); types: a1: userdata
    return (default:getRecentUsersInteractionData())[tostring(a1.UserId)] ~= nil
end

function handlePreselectedPlayer(a1, a2, a3, a4)
    -- Line: 16
    -- upvalues: default (val), Constants (val), TnSIXPWrapper (val)
    -- types: a1: userdata, a2: boolean, a3: function, a4: function
    if not a2 then
        if not TnSIXPWrapper.getReportAnythingAvatarEnabled() then
            a4({
                selection = "None",
                type = Constants.AnalyticsActions.SetPreselectedAbuseSelection,
            })
        else
            a3({
                type = Constants.PlayerMenuActions.UpdateMethodOfAbuse,
                methodOfAbuse = Constants.AbuseMethods.TextChat,
            })

            a4({
                type = Constants.AnalyticsActions.SetTypeOfAbuseSelection,
                selection = Constants.AbuseMethods.TextChat,
            })

            a4({
                type = Constants.AnalyticsActions.SetPreselectedAbuseSelection,
                selection = Constants.AbuseMethods.TextChat,
            })
        end
    elseif (default:getRecentUsersInteractionData())[tostring(a1.UserId)] ~= nil then
        a3({
            type = Constants.PlayerMenuActions.UpdateMethodOfAbuse,
            methodOfAbuse = Constants.AbuseMethods.VoiceChat,
        })

        a4({
            type = Constants.AnalyticsActions.SetTypeOfAbuseSelection,
            selection = Constants.AbuseMethods.VoiceChat,
        })

        a4({
            type = Constants.AnalyticsActions.SetPreselectedAbuseSelection,
            selection = Constants.AbuseMethods.VoiceChat,
        })
    elseif not TnSIXPWrapper.getReportAnythingAvatarEnabled() then
        a4({selection = "None", type = Constants.AnalyticsActions.SetPreselectedAbuseSelection})
    else
        a3({
            type = Constants.PlayerMenuActions.UpdateMethodOfAbuse,
            methodOfAbuse = Constants.AbuseMethods.TextChat,
        })

        a4({
            type = Constants.AnalyticsActions.SetTypeOfAbuseSelection,
            selection = Constants.AbuseMethods.TextChat,
        })

        a4({
            type = Constants.AnalyticsActions.SetPreselectedAbuseSelection,
            selection = Constants.AbuseMethods.TextChat,
        })
    end

    a3({type = Constants.PlayerMenuActions.SetPreselectedPlayer, player = a1})
end

return handlePreselectedPlayer