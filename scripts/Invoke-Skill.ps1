<#
.SYNOPSIS
PowerShell runner for standalone skill repository mkt-competitor-messaging-teardown.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mkt-competitor-messaging-teardown'
)

$ErrorActionPreference = 'Stop'
$SkillId = '170'
$SkillSlug = 'mkt-competitor-messaging-teardown'
$RepoUrl = 'https://github.com/vbc-official/mkt-competitor-messaging-teardown.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin doanh nghiệp mình'; Detail = 'Sản phẩm, mức giá, thông điệp hiện tại và điểm mạnh thực chất.' },
    @{ Field = 'Danh sách 3-5 đối thủ chính'; Detail = 'Tên thương hiệu và link Website/Fanpage/Sàn TMĐT của đối thủ trực tiếp hoặc gián tiếp.' },
    @{ Field = 'Dữ liệu quan sát được (nếu có)'; Detail = 'Các mẫu quảng cáo đối thủ đang chạy, tiêu đề trang chủ hoặc phản hồi khách hàng về đối thủ.' },
    @{ Field = 'Mục tiêu sử dụng kết quả'; Detail = 'Viết lại thông điệp Landing Page, tìm góc chạy Ads mới hay tái định vị toàn thương hiệu.' }
)
$Checklist = @(
    'Bảng Ma trận Giải phẫu Thông điệp (Messaging Teardown Matrix) của 3-5 đối thủ.',
    'Tổng hợp các Điểm nghẽn/Phàn nàn phổ biến của khách hàng trên thị trường.',
    'Bản đồ Khoảng trống Định vị (White Space) và 3 góc độ thông điệp khác biệt đề xuất.',
    'Mẫu viết lại Headline trang chủ + 3 ý tưởng nội dung Ads đánh vào khoảng trống thị trường.'
)

$WorkflowSteps = @(
    @{ Step = 'Thu thập Thông điệp bề mặt tại các điểm chạm công khai'; Actions = @('Ghi lại nguyên văn câu Headline trên Trang chủ, Mô tả Bio mạng xã hội và 3-5 mẫu quảng cáo chạy lâu nhất của từng đối thủ (trên Meta Ad Library).', 'Ghi nhận cấu trúc chào hàng (Offer): mức giá, gói combo, chính sách bảo hành/dùng thử và CTA chính.') },
    @{ Step = 'Giải phẫu Lời hứa giá trị và Giọng điệu (Messaging Matrix)'; Actions = @('Lập bảng so sánh đối chiếu các đối thủ theo trục: Khách hàng họ nhắm tới | Nỗi đau họ đánh vào | Lời hứa chính | Bằng chứng họ đưa ra | Giọng văn.', 'Nhận diện những câu sáo rỗng mà mọi đối thủ đều đang lặp lại (ví dụ: ai cũng nói ''giá rẻ nhất'', ''uy tín 10 năm'').') },
    @{ Step = 'Khai thác Điểm yếu từ Đánh giá 1-3 sao của khách hàng đối thủ'; Actions = @('Tổng hợp các phàn nàn lặp đi lặp lại trong phần đánh giá công khai (Google Maps, Shopee, TikTok, hội nhóm) về đối thủ (ví dụ: giao hàng chậm, tư vấn hời hợt, khó bảo hành, hướng dẫn khó hiểu).', 'Đối chiếu xem doanh nghiệp của mình có giải quyết triệt để được những điểm yếu đó không.') },
    @{ Step = 'Xác định Khoảng trống Định vị (White Space) và Đề xuất Thông điệp mới'; Actions = @('Tìm giao điểm giữa: [Điều khách hàng rất cần nhưng đối thủ đang bỏ quên] + [Năng lực thật sự của doanh nghiệp mình].', 'Đề xuất 2-3 góc độ thông điệp mới (New Messaging Angles) và viết lại câu Headline trang chủ mẫu để tạo sự khác biệt rõ rệt.') },
    @{ Step = 'Thiết lập Ranh giới Pháp lý và Lịch theo dõi định kỳ'; Actions = @('Đảm bảo mọi thông điệp mới chỉ tập trung khẳng định giá trị của mình, tuyệt đối không nêu tên hay công kích hạ bệ đối thủ vi phạm Luật Cạnh tranh.', 'Cập nhật bảng Teardown mỗi quý một lần để nắm bắt sự chuyển dịch của thị trường.') }
)
$Rules = @(
    'Quy tắc Tìm White Space: Đừng cố nói ''tốt hơn'' trên cùng một tiêu chí đối thủ đang dẫn đầu; hãy định nghĩa lại cuộc chơi bằng một tiêu chí mới có lợi cho mình.',
    'Quy tắc So sánh An toàn: Chỉ so sánh với ''giải pháp thông thường/truyền thống trên thị trường'', không chỉ đích danh tên nhãn hiệu đối thủ trong quảng cáo.',
    'Tín hiệu Quảng cáo Thắng: Mẫu quảng cáo nào của đối thủ xuất hiện trên Ad Library liên tục > 60 ngày thường là mẫu đang mang lại hiệu quả kinh doanh tốt.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Phân tích thông điệp đối thủ và tìm khoảng trống định vị'
            Category = 'SEO, Nội dung, Social & Thương hiệu'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
