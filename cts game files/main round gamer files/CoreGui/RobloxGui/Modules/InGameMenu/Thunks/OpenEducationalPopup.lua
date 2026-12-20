-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Thunks.OpenEducationalPopup
-- Decompile time: 1.40 ms

local Parent_2 = script.Parent.Parent
local OpenNativeClosePrompt = require(Parent_2.Actions.OpenNativeClosePrompt)

return function(a1, a2, a3) -- Line: 6; upvalues: OpenNativeClosePrompt (val)
    local function getDisplayCount() -- Line: 7; upvalues: a2 (val)
        return tonumber((a2:GetItem("NativeCloseLuaPromptDisplayCount"))) or 0
    end

    local function setDisplayCount(a1) -- Line: 11; upvalues: a2 (val)
        a2:SetItem("NativeCloseLuaPromptDisplayCount", (tostring(a1)))
        a2:flush()
    end

    local NotificationTypeList = a1:GetNotificationTypeList()

    return function(a1_2)
        -- Line: 18
        -- upvalues: a2 (val), a3 (val), a1 (val), NotificationTypeList (val), OpenNativeClosePrompt (upval)
        local closingApp = (a1_2:getState()).nativeClosePrompt.closingApp
        local v1 = tonumber((a2:GetItem("NativeCloseLuaPromptDisplayCount"))) or 0

        if not closingApp and not (a3 <= v1) then
            a1_2:dispatch((OpenNativeClosePrompt()))
            a2:SetItem("NativeCloseLuaPromptDisplayCount", (tostring(v1 + 1)))
            a2:flush()

            return
        end

        a1:BroadcastNotification("", NotificationTypeList.NATIVE_EXIT)
    end
end