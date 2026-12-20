-- Script path: game:GetService("CorePackages").Packages._Index["Otter-31ab8d40-0.1.4"].Otter.instant
-- Decompile time: 0.56 ms

local function step(a1, a2, a3) -- Line: 1
    return {complete = true, value = a1.__targetValue}
end

return function(a1) -- Line: 8; upvalues: step (val)
    return {__targetValue = a1, step = step}
end