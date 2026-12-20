-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ToastRodux.ToastRodux.Thunks.SetReplaceableToastMessage
-- Decompile time: 3.56 ms

local ToastRodux = script:FindFirstAncestor("ToastRodux")
local Parent = ToastRodux.Parent
local SharedFlags = require(Parent.SharedFlags)
local RemoveCurrentToastMessage = require(ToastRodux.Actions.RemoveCurrentToastMessage)
local SetCurrentToastMessage = require(ToastRodux.Actions.SetCurrentToastMessage)
local u20 = setmetatable(
    {},
    {__mode = "k"}
)

return function(a1, a2)
    -- Line: 20
    -- upvalues: u20 (val), RemoveCurrentToastMessage (val), SharedFlags (val), SetCurrentToastMessage (val)
    -- types: a1: table, a2: boolean
    return function(a1_2)
        -- Line: 21
        -- upvalues: a2 (val), u20 (upval), a1 (val), RemoveCurrentToastMessage (upval), SharedFlags (upval)
        -- upvalues: SetCurrentToastMessage (upval)
        if a2 then
            local v1 = u20[a1_2]

            if v1 ~= nil then
                v1.toastMessage = a1
                return
            end

            local currentToastMessage = a1_2:getState().CurrentToastMessages.currentToastMessage

            if currentToastMessage ~= nil
                and currentToastMessage.toastMessage == a1.toastMessage
                and currentToastMessage.isLocalized == a1.isLocalized then
                a1_2:dispatch((RemoveCurrentToastMessage()))

                local u21 = {toastMessage = a1}
                u20[a1_2] = u21

                task.delay(
                    math.max(0, SharedFlags.FIntMomentsLinkCopiedReplaceGapMs) / 1000,
                    function()
                        -- Line: 40
                        -- upvalues: u20 (upval), a1_2 (val), SetCurrentToastMessage (upval), u21 (val)
                        u20[a1_2] = nil
                        a1_2:dispatch((SetCurrentToastMessage(u21.toastMessage)))
                    end
                )

                return
            end
        end

        a1_2:dispatch((SetCurrentToastMessage(a1)))
    end
end