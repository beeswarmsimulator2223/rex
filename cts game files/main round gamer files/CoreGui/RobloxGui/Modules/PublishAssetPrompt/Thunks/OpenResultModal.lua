-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Thunks.OpenResultModal
-- Decompile time: 0.65 ms

local Parent_2 = script.Parent.Parent
local OpenResultModal = require(Parent_2.Actions.OpenResultModal)

return function(a1) -- Line: 13; upvalues: OpenResultModal (val)
    return function(a1_2) -- Line: 14; upvalues: OpenResultModal (upval), a1 (val)
        a1_2:dispatch((OpenResultModal(a1)))
    end
end