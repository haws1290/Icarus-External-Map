-- Mods/ExternalMap/scripts/main.lua
print("[MapBridge] Initializing Continuous Physics Tracking Engine...")

local logPath = "Mods/ExternalMap/player_pos.log"

LoopAsync(40, function()
    local PlayerController = FindFirstOf("PlayerController")
    if not PlayerController or not PlayerController:IsValid() then 
        return false -- Keep looping, wait for controller to load
    end

    local Pawn = PlayerController.AcknowledgedPawn or PlayerController.Pawn
    if not Pawn or not Pawn:IsValid() then 
        return false -- Keep looping, wait for character to spawn
    end

    local Movement = Pawn.CharacterMovement
    if not Movement or not Movement:IsValid() then 
        return false -- Keep looping, wait for movement component
    end

    local Loc = Movement.LastUpdateLocation
    local Rot = PlayerController.ControlRotation or Pawn.RelativeRotation

    if Loc and Rot then
        local packet = string.format('{"X":%.2f,"Y":%.2f,"Z":%.2f,"Yaw":%.2f}', Loc.X, Loc.Y, Loc.Z, Rot.Yaw)
        
        os.remove(logPath)
        local file = io.open(logPath, "w")
        if file then
            file:write(packet .. "\n")
            file:flush()
            file:close()
        end
    end

    return false -- ⭐ CRITICAL: Returning false forces UE4SS to repeat this loop forever!
end)

print("[MapBridge] Infinite loop background worker engaged.")