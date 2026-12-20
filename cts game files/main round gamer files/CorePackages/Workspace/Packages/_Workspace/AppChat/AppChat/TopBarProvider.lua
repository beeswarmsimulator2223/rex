-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.TopBarProvider
-- Decompile time: 1.28 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)

return function(a1) -- Line: 17; upvalues: GetTopBarStore (val), SignalsReact (val), React (val); types: a1: table
    local screenName = a1.screenName
    local render = a1.render
    local u5 = GetTopBarStore(false)
    local u12 = SignalsReact.useSignalState((u5.getScreenTopBar(screenName)))

    return render(
        (React.useMemo(
            function() -- Line: 25; upvalues: screenName (val), u12 (val), u5 (val)
                return {
                    getScreenTopBar = function(a1)
                        -- Line: 27
                        -- upvalues: screenName (upval), u12 (upval), u5 (upval)
                        -- types: a1: string
                        if a1 == screenName then
                            return u12
                        end

                        return u5.getScreenTopBar(a1)(false)
                    end,
                    setScreenTopBar = u5.setScreenTopBar,
                }
            end,
            {screenName, u12, u5.getScreenTopBar, u5.setScreenTopBar}
        ))
    )
end