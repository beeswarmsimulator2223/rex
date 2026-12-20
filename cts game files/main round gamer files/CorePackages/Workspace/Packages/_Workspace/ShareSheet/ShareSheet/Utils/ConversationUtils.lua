-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Utils.ConversationUtils
-- Decompile time: 0.64 ms

return {
    getDisplayName = function(a1) -- Line: 3; types: a1: table
        local titleForViewer = a1.titleForViewer

        if titleForViewer and titleForViewer ~= "" then
            return titleForViewer
        end

        return a1.title or ""
    end,
}