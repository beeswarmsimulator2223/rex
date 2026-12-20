-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.useSliderCaptureKeys
-- Decompile time: 1.81 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local UserInputService = require(Foundation.Utility.Wrappers.Services).UserInputService
local constants = require(script.Parent.constants)

local function isCaptureKey(a1) -- Line: 10; upvalues: constants (val)
    local v1 = true

    if table.find(constants.enter, a1) == nil then
        v1 = table.find(constants.thumbSwitch, a1) ~= nil
    end

    return v1
end

return function(a1, a2)
    -- Line: 14
    -- upvalues: React (val), UserInputService (val), constants (val)
    -- types: a1: boolean, a2: function
    local u5 = React.useRef(a2)
    u5.current = a2
    local v1 = {a1}

    React.useEffect(
        function() -- Line: 18; upvalues: a1 (val), UserInputService (upval), constants (upval), u5 (val)
            if not a1 then
                return
            end

            local u6 = UserInputService.InputBegan:Connect(function(a1)
                -- Line: 23
                -- upvalues: constants (upval), u5 (upval)
                -- types: a1: userdata
                local KeyCode = a1.KeyCode
                local v1 = true

                if table.find(constants.enter, KeyCode) == nil then
                    v1 = table.find(constants.thumbSwitch, KeyCode) ~= nil
                end

                if v1 then
                    u5.current()
                end
            end)

            return function() -- Line: 28; upvalues: u6 (val)
                u6:Disconnect()
            end
        end,
        v1
    )
end