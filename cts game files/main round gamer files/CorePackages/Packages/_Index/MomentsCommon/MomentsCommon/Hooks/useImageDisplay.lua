-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Hooks.useImageDisplay
-- Decompile time: 3.18 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local ContentProvider = game:GetService("ContentProvider")
local React = require(Parent.React)
local Signal = require(MomentsCommon.Utils.Signal)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local useToggleState = require(MomentsCommon.Hooks.useToggleState)

return function(a1, a2)
    -- Line: 22
    -- upvalues: useRef (val), Signal (val), useToggleState (val), useEffect (val), ContentProvider (val)
    -- upvalues: useCallback (val)
    -- types: a1: boolean, a2: userdata
    local u4 = useRef(nil)
    local u7 = useRef(nil)
    local u10 = useRef(false)
    local u15 = useRef(Signal.new())
    local u18 = useToggleState(false)
    local v1 = {u18.enabled, a2}

    useEffect(
        function() -- Line: 33; upvalues: u4 (val), a2 (val), u10 (val), u7 (val), ContentProvider (upval), u15 (val)
            local current = u4.current

            if not current then
                return
            end

            if a2 then
                u10.current = false

                if a2.SourceType == Enum.ContentSourceType.Uri then
                    u7.current = a2.Uri
                    task.spawn(function()
                        -- Line: 44
                        -- upvalues: ContentProvider (upval), a2 (upval), u7 (upval), u10 (upval), u15 (upval)
                        ContentProvider:PreloadAsync(
                            {a2.Uri},
                            function(a1, a2_2) -- Line: 45; upvalues: u7 (upval), a2 (upval), u10 (upval), u15 (upval)
                                if u7.current ~= a2.Uri then
                                    return
                                end

                                if a2_2 == Enum.AssetFetchStatus.Success then
                                    u10.current = true
                                    u15.current:fire()
                                end
                            end
                        )
                    end)
                end

                if a2.SourceType == Enum.ContentSourceType.Object then
                    u10.current = true
                    u15.current:fire()
                end

                current.ImageContent = a2
            end
        end,
        v1
    )

    v1 = {u18.toggle}

    return {
        isLoadedRef = u10,
        onImageLoadedSignalRef = u15,
        ref = u4,
        updateRef = useCallback(
            function(a1) -- Line: 67; upvalues: u18 (val), u4 (val); types: a1: userdata
                u18.toggle()

                u4.current = a1
            end,
            v1
        ),
    }
end