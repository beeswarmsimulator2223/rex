-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatAttachmentTile.collapseWhitespace
-- Decompile time: 0.68 ms

local u0 = {
    [" "] = " ",
    [" "] = " ",
    [" "] = " ",
    [" "] = " ",
    [" "] = " ",
    ["　"] = " ",
    [" "] = " ",
    [" "] = " ",
}
return function(a1) -- Line: 14; upvalues: u0 (val); types: a1: string
    return (string.match(string.gsub(string.gsub(a1, utf8.charpattern, u0), "%s+", " "), "^ ?(.-) ?$"))
end