--[[
    KILLSTREAK MODDED SKINS SCRIPT
    KILLSTREAK 1000 MOD
]]

local plr = game.Players.LocalPlayer
local char = plr.Character
local function aurora(limb)
    local aura1 = limb.aura1
    local aura2 = limb.aura2
    local aura3 = limb.aura3
    local aura4 = limb.aura4
    local aura5 = limb.s
    aura1.Color = ColorSequence.new(Color3.fromRGB(85, 85, 255))
    aura2.Color = ColorSequence.new(Color3.fromRGB(85, 85, 255))
    aura3.Color = ColorSequence.new(Color3.fromRGB(85, 85, 255))
    aura4.Color = ColorSequence.new(Color3.fromRGB(85, 85, 255))
    aura5.Color = ColorSequence.new(Color3.fromRGB(85, 85, 255))
end
local function natasha()
    local cooldown = 1.5
    local deb = false
    local plr = game.Players.LocalPlayer
    local glove
    if plr.Backpack:FindFirstChild("Killstreak") then
        glove = plr.Backpack:FindFirstChild("Killstreak")
    elseif plr.Character:FindFirstChild("Killstreak") then
        glove = plr.Character:FindFirstChild("Killstreak")
    end
    glove.LocalScript:Destroy()
    glove.Activated:Connect(function()
        local event = game.ReplicatedStorage.TheForce
        if deb == false then
            deb = true
            event:FireServer(plr)
            plr.PlayerGui.UI.Main.CooldownUI:Fire("Soul Snatcher", 1.5)
            task.wait(cooldown)
            deb = false
        end
    end)
end
aurora(char.Head)
aurora(char.Torso)
aurora(char["Left Arm"])
aurora(char["Left Leg"])
aurora(char["Right Arm"])
aurora(char["Right Leg"])
local attach = Instance.new("Attachment", char.HumanoidRootPart)
local particle = Instance.new("ParticleEmitter", attach)
local particle2 = Instance.new("ParticleEmitter", attach)
particle.Brightness = 1
particle.LightEmission = 1
particle.LightInfluence = 1
particle2.Brightness = 1
particle2.LightEmission = 1
particle2.LightInfluence = 1
particle.Color = ColorSequence.new(Color3.fromRGB(85, 85, 255))
particle.Rate = 50
particle.Speed = NumberRange.new(0)
particle.ZOffset = 1
particle2.ZOffset = 1
particle2.Speed = NumberRange.new(0)
particle.Lifetime = NumberRange.new(1)
particle2.Lifetime = NumberRange.new(1)
particle2.Rate = 50
particle2.LockedToPart = true
particle.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 5.5), NumberSequenceKeypoint.new(1, 0)})
particle2.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
particle2.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 5.5), NumberSequenceKeypoint.new(1, 0)})
char.Nametag.TextLabel.TextStrokeColor3 = Color3.fromRGB(85, 85, 255)
char.Animate.idle.Animation1.AnimationId = "rbxassetid://17796128404"
char.Animate.idle.Animation2.AnimationId = "rbxassetid://17796128404"
char.Animate.walk.WalkAnim.AnimationId = "rbxassetid://17796136357"
char.Highlight.OutlineColor = Color3.fromRGB(85, 85, 255)
char.Humanoid.WalkSpeed = 80
local light = Instance.new("PointLight", char.Torso)
light.Brightness = 5
light.Color = Color3.fromRGB(85, 85, 255)
local light2 = Instance.new("PointLight", char.Torso)
light2.Brightness = 5
light2.Color = Color3.fromRGB(255,255,255)
natasha()
print("1000")
