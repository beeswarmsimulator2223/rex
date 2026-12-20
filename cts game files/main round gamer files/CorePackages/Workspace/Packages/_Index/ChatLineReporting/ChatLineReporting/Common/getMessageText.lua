-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Common.getMessageText
-- Decompile time: 0.39 ms

function getMessageText(a1, a2, a3) -- Line: 2; types: a1: boolean?, a2: string?, a3: string?
    if a2 ~= nil and a2 ~= "" then
        if a1 then
            return a2 or ""
        end

        return a3 or ""
    end

    return a3 or ""
end

return getMessageText