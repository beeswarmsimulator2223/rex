-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.AvatarMoment.useAvatarMomentFramerateHold
-- Decompile time: 4.39 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local React = require(Parent.React)
local VideoPlaybackCoordinator = require(Parent.VideoUtils).VideoPlaybackCoordinator
local observeGuiOnScreen = require(script.Parent.observeGuiOnScreen)

return function(a1)
    -- Line: 34
    -- upvalues: React (val), VideoPlaybackCoordinator (val), observeGuiOnScreen (val)
    -- types: a1: table
    local v1 = {a1}
    local u6 = React.useMemo(
        function() -- Line: 35; upvalues: VideoPlaybackCoordinator (upval), a1 (val), observeGuiOnScreen (upval)
            local u2 = VideoPlaybackCoordinator.new()
            local u3 = false
            local u4 = false
            local u5 = nil

            local function setShown(a1_2)
                -- Line: 54
                -- upvalues: u3 (ref), a1 (upval), u4 (ref), u2 (val)
                -- types: a1_2: boolean
                local current = a1_2 and a1.current

                if current == u4 then
                    return
                end

                u4 = current

                if current then
                    u2:requestPlayback("AvatarMomentScene", false, 0)
                    return
                end

                u2:cancelPlayback("AvatarMomentScene", "AvatarMomentSceneStopped")
            end

            return {
                setShown = setShown,
                trackPage = function(a1_2)
                    -- Line: 70
                    -- upvalues: u5 (ref), u3 (ref), a1 (upval), u4 (ref), u2 (val), observeGuiOnScreen (upval)
                    -- upvalues: setShown (val)
                    -- types: a1_2: userdata
                    if u5 ~= nil then
                        u5()

                        u5 = nil
                        u3 = false
                        local current = u3 and a1.current

                        if current ~= u4 then
                            u4 = current

                            if not current then
                                u2:cancelPlayback("AvatarMomentScene", "AvatarMomentSceneStopped")
                            else
                                u2:requestPlayback("AvatarMomentScene", false, 0)
                            end
                        end
                    end

                    u5 = observeGuiOnScreen(a1_2, setShown)
                end,
                untrackPage = function() -- Line: 59; upvalues: u5 (ref), u3 (ref), a1 (upval), u4 (ref), u2 (val)
                    if u5 == nil then
                        return
                    end

                    u5()

                    u5 = nil
                    u3 = false
                    local current = u3 and a1.current

                    if current == u4 then
                        return
                    end

                    u4 = current

                    if current then
                        u2:requestPlayback("AvatarMomentScene", false, 0)
                        return
                    end

                    u2:cancelPlayback("AvatarMomentScene", "AvatarMomentSceneStopped")
                end,
                refresh = function() -- Line: 41; upvalues: u3 (ref), a1 (upval), u4 (ref), u2 (val)
                    local current = u3 and a1.current

                    if current == u4 then
                        return
                    end

                    u4 = current

                    if current then
                        u2:requestPlayback("AvatarMomentScene", false, 0)
                        return
                    end

                    u2:cancelPlayback("AvatarMomentScene", "AvatarMomentSceneStopped")
                end,
            }
        end,
        v1
    )
    local v2 = {u6}

    React.useEffect(
        function() -- Line: 79; upvalues: u6 (val)
            return function() -- Line: 80; upvalues: u6 (upval)
                u6.untrackPage()
                u6.setShown(false)
            end
        end,
        v2
    )

    return u6
end