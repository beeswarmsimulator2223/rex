-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.reportAvatarEditorServiceCounter
-- Decompile time: 1.76 ms

local Constants = require(script.Parent.Constants)
local sendAXCounterV2 = require(script.Parent.sendAXCounterV2)
local AVATAR_EDITOR_SERVICE_COUNTER_STATUS = Constants.AVATAR_EDITOR_SERVICE_COUNTER_STATUS

return function(a1, a2, a3)
    -- Line: 11
    -- upvalues: AVATAR_EDITOR_SERVICE_COUNTER_STATUS (val), sendAXCounterV2 (val)
    -- types: a1: string
    local v1 = {status = a2}

    if a2 == AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Error and a3 ~= nil then
        v1.message = string.sub(if typeof(a3) ~= "EnumItem" then tostring(a3) else a3.Name, 1, 256)
    end

    sendAXCounterV2(a1, v1)
end