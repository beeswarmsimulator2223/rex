-- Script path: game:GetService("CorePackages").Packages._Index.FocusNavigationUtils.FocusNavigationUtils.mockableWarn
-- Decompile time: 0.78 ms

local _warn = warn
return (setmetatable(
    {
        mock = function(a1) -- Line: 4; upvalues: _warn (ref)
            _warn = a1
        end,
        unmock = function() -- Line: 7; upvalues: _warn (ref)
            _warn = warn
        end,
    },
    {
        __call = function(a1, ...) -- Line: 11; upvalues: _warn (ref)
            _warn(...)
        end,
    }
))