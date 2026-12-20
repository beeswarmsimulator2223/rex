-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Network.resolveSourceLanguageName
-- Decompile time: 1.14 ms

return function(a1, a2) -- Line: 19; types: a1: table?, a2: string?
    if a1 ~= nil and a2 ~= nil then
        local locale

        for k, v in pairs(a1) do
            locale = v.locale

            if locale and locale.language and locale.language.languageCode == a2 then
                return locale.language.name
            end
        end

        return nil
    end

    return nil
end