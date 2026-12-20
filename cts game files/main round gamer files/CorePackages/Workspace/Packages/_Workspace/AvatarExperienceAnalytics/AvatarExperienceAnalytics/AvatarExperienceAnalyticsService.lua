-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.AvatarExperienceAnalyticsService
-- Decompile time: 1.77 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local open3DFullView = require(AvatarExperienceAnalytics.open3DFullView)
local close3DFullView = require(AvatarExperienceAnalytics.close3DFullView)
local AnalyticsService = require(AvatarExperienceAnalytics.AnalyticsService)
local reportAvatarEventCounterV1 = require(AvatarExperienceAnalytics.reportAvatarEventCounterV1)
local Constants = require(AvatarExperienceAnalytics.Constants)
local v1 = {}
local u21 = nil

function v1.get(a1)
    -- Line: 17
    -- upvalues: u21 (ref), AnalyticsService (val), open3DFullView (val), close3DFullView (val)
    -- upvalues: reportAvatarEventCounterV1 (val), Constants (val)
    if u21 then
        return u21
    end

    local u3 = AnalyticsService
    local v1 = {
        open3DFullView = function(a1) -- Line: 26; upvalues: open3DFullView (upval), u3 (val)
            open3DFullView(u3.EventStream, a1)
        end,
        close3DFullView = function(a1) -- Line: 30; upvalues: close3DFullView (upval), u3 (val)
            close3DFullView(u3.EventStream, a1)
        end,
        toggleCameraInEditorAndShop = function(a1, a2) -- Line: 35; upvalues: u3 (val), reportAvatarEventCounterV1 (upval), Constants (upval)
            u3.EventStream:sendTelemetryEvent(
                "CameraInEditorAndCatalogButton",
                "CameraInEditorAndCatalogButton_Toggle",
                {
                    actionName = if not a1 then "Button Disabled" else "Button Enabled",
                    pageName = a2,
                }
            )

            reportAvatarEventCounterV1(if not a1 then Constants.AVATAR_EVENT_COUNTER_NAME.AXCameraDisabled else Constants.AVATAR_EVENT_COUNTER_NAME.AXCameraEnabled)
        end,
    }
    u21 = v1

    return v1
end

return v1