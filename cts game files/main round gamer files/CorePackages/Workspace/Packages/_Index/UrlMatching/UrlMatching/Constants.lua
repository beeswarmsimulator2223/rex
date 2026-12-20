-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UrlMatching.UrlMatching.Constants
-- Decompile time: 1.38 ms

local Regex = require(script.Parent.Regex)
local v1 = Regex.oneOf({Regex.set("\\w\\-\\.\\_\\~\\!\\$\\&\\'\\*\\+\\,\\;\\=\\(\\)\\:\\@"), "\\%[A-Fa-f0-9]{2}"})
local v2 = Regex.oneOf({
    Regex.set("\\w\\-\\.\\_\\~\\!\\$\\&\\'\\*\\+\\,\\;\\=\\(\\)\\:\\@\\/\\?"),
    "\\%[A-Fa-f0-9]{2}",
})
local v3 = Regex.oneOf({
    Regex.set("\\w\\-\\.\\_\\~\\!\\$\\&\\'\\*\\+\\,\\;\\=\\(\\)\\:\\@\\/\\?\\#"),
    "\\%[A-Fa-f0-9]{2}",
})
local v4 = {"com", "net", "org", "[a-z]{2}"}
local v5 = "\\w(?:[\\w\\-]{0,61}\\w)?"
    .. Regex.DOT
        .. (Regex.zeroOrMore((Regex.oneOf(v4)) .. Regex.DOT)) .. Regex.oneOf(v4)

return {
    ANY_DOMAIN_NAME = "\\w(?:[\\w\\-]{0,61}\\w)?",
    PATH_CHAR = v1,
    QUERY_CHAR = v2,
    FRAGMENT_CHAR = v3,
    ANY_HOSTNAME_PATTERN = v5,
    HTTP_PROTOCOL_PATTERNS = {"https", "http"},
    COMMON_TLD_PATTERNS = v4,
    ANY_DOMAIN_PATTERN = v5,
}