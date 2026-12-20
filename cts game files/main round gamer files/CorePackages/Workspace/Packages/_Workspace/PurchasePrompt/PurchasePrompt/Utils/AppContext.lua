-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.AppContext
-- Decompile time: 0.67 ms

return {
    Enum = {IN_APP = "IN_APP", IN_EXPERIENCE = "IN_EXPERIENCE"},
    get = function() -- Line: 14
        if game.GameId == 0 then
            return "IN_APP"
        end

        return "IN_EXPERIENCE"
    end,
}