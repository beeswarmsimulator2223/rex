-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.sideSheetSystemScrimPolicy
-- Decompile time: 0.63 ms

return {
    shouldShowSystemScrim = function(a1, a2, a3) -- Line: 10; types: a1: boolean, a2: boolean, a3: boolean
        return a1 or a2 or a3
    end,
    getScrimTapAction = function(a1, a2, a3) -- Line: 21; types: a1: boolean, a2: boolean, a3: boolean
        if a1 then
            return "Resume"
        end

        if a2 then
            return "CloseSideSheet"
        end

        if a3 then
            return "CloseStandaloneChat"
        end

        return "Ignore"
    end,
}