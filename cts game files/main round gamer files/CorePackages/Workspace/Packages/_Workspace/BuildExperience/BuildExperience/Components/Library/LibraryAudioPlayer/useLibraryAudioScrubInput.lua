-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryAudioPlayer.useLibraryAudioScrubInput
-- Decompile time: 10.48 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local UserInputService = game:GetService("UserInputService")

local function isPointerPress(a1) -- Line: 18; types: a1: userdata
    local v1 = true

    if a1.UserInputType ~= Enum.UserInputType.Touch then
        v1 = a1.UserInputType == Enum.UserInputType.MouseButton1
    end

    return v1
end

return function(a1) -- Line: 25; upvalues: React (val), UserInputService (val); types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)
    local u12 = React.useRef(a1)
    u12.current = a1

    local function progressAt(a1) -- Line: 31; upvalues: u4 (val); types: a1: vector
        local current = u4.current

        if current ~= nil and not (current.AbsoluteSize.X <= 0) then
            return (math.clamp((a1.X - current.AbsolutePosition.X) / current.AbsoluteSize.X, 0, 1))
        end

        return 0
    end

    local function stop() -- Line: 39; upvalues: u8 (val)
        local current = u8.current

        if current == nil then
            return
        end

        u8.current = nil

        for i, j in current.connections do
            j:Disconnect()
        end
    end

    local function finish() -- Line: 52; upvalues: u8 (val), u12 (val)
        if u8.current == nil then
            return
        end

        local current = u8.current

        if current ~= nil then
            u8.current = nil

            for i, j in current.connections do
                j:Disconnect()
            end
        end

        local onScrubEnded = u12.current.onScrubEnded

        if onScrubEnded ~= nil then
            onScrubEnded()
        end
    end

    local v1 = React.useCallback(
        function(a1, a2)
            -- Line: 63
            -- upvalues: u12 (val), u8 (val), UserInputService (upval), u4 (val), finish (val)
            -- types: a1: userdata, a2: userdata
            local current = u12.current

            if current.onScrub ~= nil then
                local v1 = true

                if a2.UserInputType ~= Enum.UserInputType.Touch then
                    v1 = a2.UserInputType == Enum.UserInputType.MouseButton1
                end

                if v1 then
                    if u8.current ~= nil then
                        local current_2 = u8.current

                        if current_2 ~= nil then
                            u8.current = nil

                            for i, j in current_2.connections do
                                j:Disconnect()
                            end
                        end

                        local onScrubEnded = u12.current.onScrubEnded

                        if onScrubEnded ~= nil then
                            onScrubEnded()
                        end
                    end

                    local u41 = a2.UserInputType == Enum.UserInputType.Touch

                    local function isSamePointer(a1, a2_2)
                        -- Line: 70
                        -- upvalues: u41 (val), a2 (val)
                        -- types: a1: userdata, a2_2: boolean
                        if u41 then
                            return a1 == a2
                        end

                        local UserInputType = a1.UserInputType

                        return UserInputType
                            == (if not a2_2 then
                                Enum.UserInputType.MouseButton1
                            else
                                Enum.UserInputType.MouseMovement)
                    end

                    u8.current = {
                        connections = {
                            UserInputService.InputChanged:Connect(function(a1)
                                -- Line: 79
                                -- upvalues: u12 (upval), u41 (val), a2 (val), u4 (upval)
                                -- types: a1: userdata
                                local onScrub = u12.current.onScrub

                                if onScrub ~= nil
                                    and (if not u41 then
                                        a1.UserInputType == Enum.UserInputType.MouseMovement
                                    else
                                        a1 == a2) then
                                    local Position = a1.Position
                                    local current = u4.current

                                    onScrub(if current == nil then 0 else if not (current.AbsoluteSize.X <= 0) then math.clamp((Position.X - current.AbsolutePosition.X) / current.AbsoluteSize.X, 0, 1) else 0)
                                end
                            end),
                            UserInputService.InputEnded:Connect(function(a1)
                                -- Line: 85
                                -- upvalues: u41 (val), a2 (val), u12 (upval), u4 (upval), u8 (upval)
                                -- types: a1: userdata
                                if not (if not u41 then
                                    a1.UserInputType == Enum.UserInputType.MouseButton1
                                else
                                    a1 == a2) then
                                    return
                                end

                                local onScrub = u12.current.onScrub

                                if onScrub ~= nil then
                                    local Position = a1.Position
                                    local current = u4.current

                                    onScrub(if current == nil then 0 else if not (current.AbsoluteSize.X <= 0) then math.clamp((Position.X - current.AbsolutePosition.X) / current.AbsoluteSize.X, 0, 1) else 0)
                                end

                                if u8.current == nil then
                                    return
                                end

                                local current_2 = u8.current

                                if current_2 ~= nil then
                                    u8.current = nil

                                    for i, j in current_2.connections do
                                        j:Disconnect()
                                    end
                                end

                                local onScrubEnded = u12.current.onScrubEnded

                                if onScrubEnded ~= nil then
                                    onScrubEnded()
                                end
                            end),
                            (UserInputService.WindowFocusReleased:Connect(finish)),
                        },
                    }

                    if current.onScrubStarted ~= nil then
                        current.onScrubStarted()
                    end

                    local onScrub = current.onScrub
                    local Position = a2.Position
                    local current_3 = u4.current

                    onScrub(if current_3 == nil then 0 else if not (current_3.AbsoluteSize.X <= 0) then math.clamp((Position.X - current_3.AbsolutePosition.X) / current_3.AbsoluteSize.X, 0, 1) else 0)
                end
            end
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 104; upvalues: u8 (val)
            return function() -- Line: 105; upvalues: u8 (upval)
                local current = u8.current

                if current == nil then
                    return
                end

                u8.current = nil

                for i, j in current.connections do
                    j:Disconnect()
                end
            end
        end,
        {}
    )

    return u4, v1
end