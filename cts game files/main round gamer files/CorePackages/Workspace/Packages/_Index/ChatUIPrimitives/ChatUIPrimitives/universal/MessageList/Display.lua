-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Display
-- Decompile time: 0.75 ms

return {
    getMode = function(a1, a2) -- Line: 14; types: a1: table?, a2: string?
        if a1 ~= nil then
            return a1.mode
        end

        return a2
    end,
    shouldShowInlineAvatars = function(a1) -- Line: 18; types: a1: table?
        local v1 = false

        if a1 ~= nil then
            v1 = false

            if a1.mode == "inline" then
                v1 = a1.showAvatars == true
            end
        end

        return v1
    end,
}