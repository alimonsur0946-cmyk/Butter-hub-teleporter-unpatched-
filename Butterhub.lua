-- Butter Hub UI + Magic Carpet Teleport Script
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

-- Teleport function
local function teleportToBase()
    local base = workspace:FindFirstChild("Base")
    if base and character:FindFirstChild("HumanoidRootPart") then
        character.HumanoidRootPart.CFrame = base.CFrame + Vector3.new(0, 5, 0)
    end
end

-- Magic Carpet teleport on activate
local tool = character:WaitForChild("MagicCarpet", 10)
if tool then
    tool.Activated:Connect(function()
        teleportToBase()
    end)
end

-- Detect if mobile
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

-- Build UI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ButterHub"
screenGui.ResetOnSpawn = false
screenGui.Parent = player.PlayerGui

-- Main frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 120)
frame.BackgroundColor3 = Color3.fromRGB(255, 213, 100)
frame.BorderSizePixel = 0
frame.Active = true
frame.Parent = screenGui

-- Position: top right for mobile, center for PC
if isMobile then
    frame.Position = UDim2.new(1, -230, 0, 10) -- top right with small margin
else
    frame.Position = UDim2.new(0.5, -110, 0.8, 0) -- center-bottom for PC
end

local corne
