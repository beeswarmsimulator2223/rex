-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.PlainText.plainTextTranslation
-- Decompile time: 0.70 ms

require(script.Parent.PlainTextTypes)
return {
    shouldOfferTranslation = function(a1, a2) -- Line: 6; types: a2: boolean
        if not a2 then
            return false
        end

        local translatedText = a1.translatedText

        if translatedText == nil then
            return false
        end

        local v1 = false

        if translatedText.text ~= "" then
            v1 = translatedText.text ~= a1.displayText.text
        end

        return v1
    end,
    resolveDisplayText = function(a1, a2) -- Line: 19; types: a2: boolean
        local translatedText = a1.translatedText

        if a2 and translatedText ~= nil and translatedText.text ~= "" then
            return translatedText.text
        end

        return a1.displayText.text
    end,
}