-- Script path: game:GetService("CorePackages").Packages._Index.MarkdownCore.MarkdownCore.Utils.Highlighter.Utility
-- Decompile time: 0.56 ms

return {
    sanitizeRichText = function(a1) -- Line: 3; types: a1: string
        return string.gsub(string.gsub(string.gsub(string.gsub(string.gsub(a1, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"), "\"", "&quot;"), "'", "&apos;")
    end,
    convertTabsToSpaces = function(a1) -- Line: 11; types: a1: string
        return string.gsub(a1, "\t", "    ")
    end,
    removeControlChars = function(a1) -- Line: 15; types: a1: string
        return string.gsub(a1, "[\000\001\002\003\004\005\006\007\008\011\012\r\014\015\016\017\018\019\020\021\022\023\024\025\026\027\028\029\030\031]+", "")
    end,
}