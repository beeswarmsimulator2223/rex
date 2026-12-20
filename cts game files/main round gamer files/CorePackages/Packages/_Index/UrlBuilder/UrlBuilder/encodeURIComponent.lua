-- Script path: game:GetService("CorePackages").Packages._Index.UrlBuilder.UrlBuilder.encodeURIComponent
-- Decompile time: 0.32 ms

local function formatCharacter(a1) -- Line: 1
    return string.format("%%%02X", a1:byte(1, 1))
end

return function(a1) -- Line: 5; upvalues: formatCharacter (val)
    return a1:gsub("[^%w_%-%!%.%~%*%'%(%)]", formatCharacter)
end