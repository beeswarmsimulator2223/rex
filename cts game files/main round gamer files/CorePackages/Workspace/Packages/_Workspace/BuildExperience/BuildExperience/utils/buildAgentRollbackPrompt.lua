-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.buildAgentRollbackPrompt
-- Decompile time: 1.32 ms

local u5 = game:DefineFastString("BuildAgentRollbackVersionPrompt", "<system_reminder>The user reverted the game to version {versionNumber}. Call restore_version.")
local u11 = game:DefineFastString("BuildAgentRollbackNotePrompt", " Add note title {title} and description {description}")

local function fill(a1, a2) -- Line: 8; types: a1: string, a2: table
    return (a1:gsub(
        "{(%w+)}",
        function(a1) -- Line: 9; upvalues: a2 (val)
            return (tostring(a2[a1]))
        end
    ))
end

return function(a1, a2, a3) -- Line: 14; upvalues: u5 (val), u11 (val); types: a1: number, a2: string?, a3: string?
    local u4 = {versionNumber = a1}
    local v1 = u5:gsub(
        "{(%w+)}",
        function(a1) -- Line: 9; upvalues: u4 (val)
            return (tostring(u4[a1]))
        end
    )
    local v2 = ""

    if a2 ~= nil and a2 ~= "" and a3 ~= nil and a3 ~= "" then
        local u13 = {title = a2, description = a3}
        v2 = u11:gsub(
            "{(%w+)}",
            function(a1) -- Line: 9; upvalues: u13 (val)
                return (tostring(u13[a1]))
            end
        )
    end

    return v1 .. v2 .. "</system_reminder>"
end