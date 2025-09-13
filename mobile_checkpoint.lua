local Players = game:GetService("Players")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

local checkpointsFolder = workspace:FindFirstChild("Checkpoints")
if not checkpointsFolder then
    checkpointsFolder = Instance.new("Folder")
    checkpointsFolder.Name = "Checkpoints"
    checkpointsFolder.Parent = workspace

    for i = 1, 5 do
        local cp = Instance.new("Part")
        cp.Name = "Checkpoint" .. i
        cp.Size = Vector3.new(6,1,6)
        cp.Position = Vector3.new(i * 15, 3, 0)
        cp.Anchored = true
        cp.CanCollide = true
        cp.BrickColor = BrickColor.new("Bright green")
        cp.Parent = checkpointsFolder
    end
end

local lastCheckpoint = nil

local function safeTeleportTo(part)
    if not part or not part:IsA("BasePart") then return end
    local character = player.Character or player.CharacterAdded:Wait()
    local hrp = character:WaitForChild("HumanoidRootPart", 5)
    if hrp then
        hrp.CFrame = part.CFrame + Vector3.new(0, 3, 0)
    end
end

for _, cp in ipairs(checkpointsFolder:GetChildren()) do
    if cp:IsA("BasePart") then
        cp.Touched:Connect(function(hit)
            local char = player.Character
            if char and hit.Parent == char then
                lastCheckpoint = cp
            end
        end)
    end
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TeleportGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = PlayerGui

local button = Instance.new("TextButton")
button.Size = UDim2.new(0,150,0,50)
button.Position = UDim2.new(0.05,0,0.85,0)
button.BackgroundColor3 = Color3.fromRGB(50,200,50)
button.Text = "Teleport"
button.TextScaled = true
button.Parent = screenGui

button.MouseButton1Click:Connect(function()
    if lastCheckpoint then
        safeTeleportTo(lastCheckpoint)
    else
        local first = checkpointsFolder:FindFirstChildWhichIsA("BasePart")
        if first then safeTeleportTo(first) end
    end
end)

player.CharacterAdded:Connect(function()
    task.wait(1)
    if lastCheckpoint then
        safeTeleportTo(lastCheckpoint)
    end
end)
