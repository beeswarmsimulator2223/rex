-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Actions.UpdateChatVisible
-- Decompile time: 0.95 ms

local CorePackages = game:GetService("CorePackages")
local Parent_2 = script.Parent.Parent
local FFlagTopBarDeprecateChatRodux = require(Parent_2.Flags.FFlagTopBarDeprecateChatRodux)
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator

if FFlagTopBarDeprecateChatRodux then
    return nil
end

return (makeActionCreator(
    script.Name,
    function(a1) -- Line: 11
        return {visible = a1}
    end
))