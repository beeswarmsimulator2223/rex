-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.formatTimestamp
-- Decompile time: 0.48 ms

return function(a1, a2, a3) -- Line: 27; types: a1: number, a2: number?, a3: string?
    local v1 = math.abs(a1 - (a2 or DateTime.now().UnixTimestampMillis))
    local v2 = "LT"

    if v1 >= 31536000000 then
        v2 = "MMM D, YYYY, LT"
    elseif v1 >= 432000000 then
        v2 = "MMM D, LT"
    elseif v1 >= 86400000 then
        v2 = "dddd LT"
    end

    return DateTime.fromUnixTimestampMillis(a1):FormatLocalTime(v2, a3 or "en-us")
end