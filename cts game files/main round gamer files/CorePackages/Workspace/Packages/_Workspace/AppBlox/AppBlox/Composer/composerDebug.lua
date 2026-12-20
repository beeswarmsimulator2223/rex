-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.Composer.composerDebug
-- Decompile time: 0.54 ms

local u0 = false
return {
    setEnabled = function(a1) -- Line: 6; upvalues: u0 (ref); types: a1: boolean
        u0 = a1
    end,
    isEnabled = function() -- Line: 10; upvalues: u0 (ref)
        return u0
    end,
    log = function(a1, a2) -- Line: 14; upvalues: u0 (ref); types: a1: string, a2: string?
        if not u0 then
            return
        end

        if a2 then
            print((("[Composer] %* | %*"):format(a1, a2)))
            return
        end

        print((("[Composer] %*"):format(a1)))
    end,
}