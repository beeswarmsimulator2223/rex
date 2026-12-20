-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Common.recordedModalActions
-- Decompile time: 0.81 ms

local Parent = (script:FindFirstAncestor("SocialServerDrivenUi")).Parent
require(Parent.AppChatNetworking)

local v1 = {View = "RecordHasSeen", Close = "RecordDontShowAgain"}
local u10 = {[v1.View] = "record_has_seen", [v1.Close] = "record_dont_show_again"}

return {
    ModalAction = v1,
    toRecordedModalAction = function(a1) -- Line: 23; upvalues: u10 (val)
        if typeof(a1) == "string" then
            return u10[a1]
        end

        return nil
    end,
}