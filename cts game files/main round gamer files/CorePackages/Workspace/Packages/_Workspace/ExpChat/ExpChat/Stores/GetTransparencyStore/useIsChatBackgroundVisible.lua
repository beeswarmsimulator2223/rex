-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetTransparencyStore.useIsChatBackgroundVisible
-- Decompile time: 2.62 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent_2 = ExpChat.Parent
local React = require(Parent_2.React)
local SignalsReact = require(Parent_2.SignalsReact)
local Config = require(ExpChat.Config)
local Parent = require(script.Parent)

return function() -- Line: 12; upvalues: Parent (val), SignalsReact (val), React (val), Config (val)
    local v1 = Parent(false)
    local u9 = SignalsReact.useSignalState(v1.getIsFocused or v1.getIsTextBoxFocused)
    local u14 = SignalsReact.useSignalState(v1.getLastActivity)
    local v2, u19 = React.useState(true)
    local v3 = {u14, u9}

    React.useEffect(
        function() -- Line: 20; upvalues: u9 (val), u19 (val), Config (upval), u14 (val)
            if u9 then
                u19(true)
                return nil
            end

            local v1 = Config.ChatWindowBackgroundFadeOutTime - (os.clock() - u14)

            if v1 <= 0 then
                u19(false)
                return nil
            end

            u19(true)

            local u23 = task.delay(
                v1,
                function() -- Line: 32; upvalues: u19 (upval)
                    u19(false)
                end
            )

            return function() -- Line: 35; upvalues: u23 (val)
                pcall(task.cancel, u23)
            end
        end,
        v3
    )

    return v2
end