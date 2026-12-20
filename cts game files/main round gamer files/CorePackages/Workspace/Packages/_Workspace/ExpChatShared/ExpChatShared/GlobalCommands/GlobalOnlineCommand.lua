-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.GlobalCommands.GlobalOnlineCommand
-- Decompile time: 1.52 ms

local TextChatService = game:GetService("TextChatService")
local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local u16 = require(ExpChatShared.Logger):new("ExpChat/GlobalCommand/Online")

require(script.Parent.types)

local FFlagExpChatUseUpdatedUserCountStrings = require(ExpChatShared.Flags.FFlagExpChatUseUpdatedUserCountStrings)

return {
    name = script.Name,
    alias = {"/online"},
    clientRun = function(a1, a2, a3, a4)
        -- Line: 15
        -- upvalues: TextChatService (val), u16 (val), FFlagExpChatUseUpdatedUserCountStrings (val)
        local success, err = pcall(function() -- Line: 16; upvalues: TextChatService (upval), a2 (val)
            return TextChatService:GetChatableUserCountAsync(a2, "global")
        end)

        if success then
            return {
                metadata = "Roblox.GlobalOnline.Info",
                key = if not FFlagExpChatUseUpdatedUserCountStrings then
                    if err ~= 1 then
                        "CoreScripts.TextChat.Online.Success.Plural"
                    else
                        "CoreScripts.TextChat.Online.Success.Singular"
                else
                    if err ~= 1 then
                        "CoreScripts.TextChat.Online.Success.Plural2"
                    else
                        "CoreScripts.TextChat.Online.Success.Singular3",
                args = {RBX_COUNT = err},
            }
        end

        u16:warning("GetChatableUserCountAsync ({}) failed: {}", "global", (tostring(err)))

        return nil
    end,
}