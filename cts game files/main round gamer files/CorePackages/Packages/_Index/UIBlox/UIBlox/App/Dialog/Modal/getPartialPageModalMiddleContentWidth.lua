-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Modal.getPartialPageModalMiddleContentWidth
-- Decompile time: 0.49 ms

local getModalWindowWidth = require(script.Parent.getModalWindowWidth)
return function(a1, a2) -- Line: 9; upvalues: getModalWindowWidth (val); types: a1: number, a2: number?
    return (getModalWindowWidth(a1)) - 2 * (a2 or 24)
end