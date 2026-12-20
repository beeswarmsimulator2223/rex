-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands.Whisper.getNameFromWhisper
-- Decompile time: 1.13 ms

local function getArgs(a1, a2) -- Line: 2; types: a1: string, a2: table
    local v1, v2

    for k, v in pairs(a2) do
        v1 = v .. " "
        v2 = string.len(v1)

        if string.sub(a1, 1, v2):lower() == v1 then
            return (string.sub(a1, v2 + 1))
        end
    end

    return nil
end

return function(a1, a2) -- Line: 15; upvalues: getArgs (val); types: a1: string, a2: table
    local v1 = getArgs(a1, a2)

    if v1 then
        return string.split(v1, " ")[1]
    end

    return nil
end