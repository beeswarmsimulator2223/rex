-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedLogging.UnifiedLogging.ContentType
-- Decompile time: 0.36 ms

return {
    Badge = "Badge",
    Filter = "Filter",
    User = "User",
    Game = "Game",
    Song = "Song",
    Dialog = if not (require(script.Parent.FFlagLuaAppUnifiedLoggingDialogContentType)) then nil else "Dialog",
}