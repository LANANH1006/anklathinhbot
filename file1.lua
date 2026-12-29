-- Đảm bảo người chơi đã load xong
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Tạo ScreenGui chứa giao diện
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MoneyDisplayGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- TextLabel hiển thị Số Tiền Hiện Tại (Phần luôn tăng)
local currentMoneyLabel = Instance.new("TextLabel")
currentMoneyLabel.Name = "CurrentMoneyLabel"
currentMoneyLabel.Size = UDim2.new(0, 300, 0, 50)
currentMoneyLabel.Position = UDim2.new(0.02, 0, 0.05, 0) -- Góc trên bên trái
currentMoneyLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
currentMoneyLabel.BackgroundTransparency = 0.5
currentMoneyLabel.TextColor3 = Color3.fromRGB(0, 255, 0) -- Màu xanh lá
currentMoneyLabel.TextScaled = true
currentMoneyLabel.Font = Enum.Font.SourceSansBold
currentMoneyLabel.Text = "Tiền: 0"
currentMoneyLabel.Parent = screenGui

-- TextLabel hiển thị Số Tiền Được Cộng Thêm (+...)
local addedMoneyLabel = Instance.new("TextLabel")
addedMoneyLabel.Name = "AddedMoneyLabel"
addedMoneyLabel.Size = UDim2.new(0, 300, 0, 40)
addedMoneyLabel.Position = UDim2.new(0.02, 0, 0.12, 0) -- Nằm ngay dưới ô tiền hiện tại
addedMoneyLabel.BackgroundTransparency = 1
addedMoneyLabel.TextColor3 = Color3.fromRGB(255, 255, 0) -- Màu vàng
addedMoneyLabel.TextScaled = true
addedMoneyLabel.Font = Enum.Font.SourceSansBold
addedMoneyLabel.Text = ""
addedMoneyLabel.Parent = screenGui

-- Hàm định dạng số cho dễ đọc (Ví dụ: 1,000,000 thay vì 1000000)
local function formatNumber(amount)
	local formatted = tostring(amount)
	while true do
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k == 0) then
			break
		end
	end
	return formatted
end

-- Tìm đường dẫn chứa tiền của người chơi trong Driving Empire
-- Thường nằm ở leaderstats hoặc PlayerValues
local function findCashValue()
	local leaderstats = player:FindFirstChild("leaderstats")
	if leaderstats then
		local cash = leaderstats:FindFirstChild("Cash") or leaderstats:FindFirstChild("Money") or leaderstats:FindFirstChild("Valuta")
		if cash then return cash end
	end
	
	-- Tìm kiếm tổng quát hơn nếu không nằm trong leaderstats
	for _, v in ipairs(player:GetChildren()) do
		if v:IsA("Folder") or v:IsA("Configuration") then
			local cash = v:FindFirstChild("Cash") or v:FindFirstChild("Money")
			if cash and (cash:IsA("IntValue") or cash:IsA("NumberValue")) then
				return cash
			end
		end
	end
	
	return nil
end

local cashValue = nil
-- Đợi đến khi tìm thấy giá trị tiền trong game
repeat
	cashValue = findCashValue()
	task.wait(1)
until cashValue

-- Lưu lại số tiền ban đầu khi mới vào game
local initialCash = cashValue.Value
local lastCash = initialCash

-- Hiển thị giá trị ban đầu lên màn hình
currentMoneyLabel.Text = "Tiền Hiện Tại: $" .. formatNumber(lastCash)

-- Lắng nghe sự thay đổi tiền
cashValue.Changed:Connect(function(newCash)
	local difference = newCash - lastCash
	
	if difference > 0 then
		-- Nếu tiền tăng lên, hiển thị số tiền đã cộng
		addedMoneyLabel.Text = "+ $" .. formatNumber(difference)
		
		-- Hiệu ứng nhạt dần hoặc biến mất sau 2 giây (tùy chọn)
		task.delay(2, function()
			-- Chỉ xóa nếu không có cộng tiền mới trong 2 giây đó
			if addedMoneyLabel.Text == "+ $" .. formatNumber(difference) then
				addedMoneyLabel.Text = ""
			end
		end)
	elseif difference < 0 then
		-- Nếu tiền giảm (mua xe, độ xe...)
		addedMoneyLabel.Text = "- $" .. formatNumber(math.abs(difference))
		task.delay(2, function()
			if addedMoneyLabel.Text == "- $" .. formatNumber(math.abs(difference)) then
				addedMoneyLabel.Text = ""
			end
		end)
	end
	
	-- Cập nhật lại số tiền hiện tại (luôn tăng/giảm theo game)
	lastCash = newCash
	currentMoneyLabel.Text = "Tiền Hiện Tại: $" .. formatNumber(newCash)
end)
