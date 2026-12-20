-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.U13PolicyToastStorage
-- Decompile time: 0.95 ms

local perUserAppStorage = require(script.Parent.perUserAppStorage)
return {
    hasBeenShown = function() -- Line: 9; upvalues: perUserAppStorage (val)
        return perUserAppStorage.getEntry("ExpChatDictationU13PolicyToast").shown == true
    end,
    markShown = function() -- Line: 14; upvalues: perUserAppStorage (val)
        perUserAppStorage.updateEntry(
            "ExpChatDictationU13PolicyToast",
            function(a1) -- Line: 15; types: a1: table
                if a1.shown == true then
                    return nil
                end

                a1.shown = true

                return a1
            end
        )
    end,
}