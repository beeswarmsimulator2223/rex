-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.getChannelsWithKeptHistory
-- Decompile time: 1.01 ms

return function(a1, a2) -- Line: 2; types: a1: table, a2: number
    local TextChannel
    local v1 = {}

    if a2 <= 0 then
        return v1
    end

    for i, j in a1 do
        TextChannel = j.TextChannel

        if TextChannel then
            v1[TextChannel.Name] = j
        end
    end

    return v1
end