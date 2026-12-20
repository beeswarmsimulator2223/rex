-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.lib.b64
-- Decompile time: 3.67 ms

function enc(a1) -- Line: 6
    local v1 = {"", "==", "="}
    return (((a1:gsub(
        ".",
        function(a1) -- Line: 7
            local v1 = ""
            local v2 = a1:byte()

            for i = 8, 1, -1 do
                v1 = v1 .. (if not (0 < v2 % 2 ^ i - v2 % 2 ^ (i - 1)) then "0" else "1")
            end

            return v1
        end
    )) .. "0000"):gsub(
        "%d%d%d?%d?%d?%d?",
        function(a1) -- Line: 11
            if #a1 < 6 then
                return ""
            end

            local v1 = 0

            for i = 1, 6 do
                v1 = v1 + (not (a1:sub(i, i) ~= "1") and 2 ^ (6 - i) or 0)
            end

            return ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"):sub(v1 + 1, v1 + 1)
        end
    ))
        .. v1[#a1 % 3 + 1]
end

function dec(a1) -- Line: 20
    return ((string.gsub(a1, "[^ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=]", ""):gsub(
        ".",
        function(a1) -- Line: 22
            if a1 == "=" then
                return ""
            end

            local v1 = ""
            local v2 = ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"):find(a1) - 1

            for i = 6, 1, -1 do
                v1 = v1 .. (if not (0 < v2 % 2 ^ i - v2 % 2 ^ (i - 1)) then "0" else "1")
            end

            return v1
        end
    )):gsub(
        "%d%d%d?%d?%d?%d?%d?%d?",
        function(a1) -- Line: 27
            if #a1 ~= 8 then
                return ""
            end

            local v1 = 0

            for i = 1, 8 do
                v1 = v1 + (not (a1:sub(i, i) ~= "1") and 2 ^ (7 - i) or 0)
            end

            return (string.char(v1))
        end
    ))
end

function safe_enc(a1, a2) -- Line: 35
    local _print, v1

    if a2 == nil then
        a2 = true
    end

    local v2 = ""
    local v3 = {}
    local v4 = a1

    while #v4 > 0 do
        table.insert(v3, (v4:sub(1, 204798)))

        v4 = v4:sub(204799)
    end

    for i, v in ipairs(v3) do
        if a2 then
            _print = print
            v1 = #v3

            _print(("[http] Encoding B64 chunk %s/%s"):format(i, v1))
        end

        v2 = v2 .. enc(v)
        wait()
    end

    return v2
end

return {encode = safe_enc, decode = dec}