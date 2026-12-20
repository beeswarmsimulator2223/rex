-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.shouldReportMessageRender
-- Decompile time: 0.56 ms

local u0 = {}
return function(a1) -- Line: 4; upvalues: u0 (val); types: a1: table
    if not a1.isHistorical then
        return true
    end

    if u0[a1.messageId] then
        return false
    end

    u0[a1.messageId] = true

    return true
end