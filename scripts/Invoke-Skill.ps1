<#
.SYNOPSIS
PowerShell runner for standalone skill repository agr-postharvest-loss-coldstorage.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/agr-postharvest-loss-coldstorage'
)

$ErrorActionPreference = 'Stop'
$SkillId = '384'
$SkillSlug = 'agr-postharvest-loss-coldstorage'
$RepoUrl = 'https://github.com/vbc-official/agr-postharvest-loss-coldstorage.git'

$RequiredInputs = @(
    @{ Field = 'Loại nông sản & đặc tính'; Detail = 'Tên sản phẩm (hô hấp đột biến như xoài/chuối/bơ hay không đột biến như cam/nho/rau lá), độ chín khi thu hoạch.' },
    @{ Field = 'Sản lượng & thời gian lưu kho'; Detail = 'Khối lượng thu hoạch mỗi ngày (tấn/ngày), thời gian bảo quản mục tiêu (vài ngày đi siêu thị hay vài tuần đi tàu biển).' },
    @{ Field = 'Hiện trạng thiết bị sơ chế'; Detail = 'Có hệ thống làm mát nhanh (hydro-cooling, forced-air cooling), bồn rửa, máy sấy hay kho lạnh hiện hữu chưa.' },
    @{ Field = 'Điểm gây hao hụt hiện tại'; Detail = 'Tỷ lệ dập nát khi vận chuyển từ vườn, tỷ lệ thối cuống, mất nước hay cháy lạnh đang ghi nhận.' }
)
$Checklist = @(
    'Bảng tra cứu thông số Nhiệt độ - Độ ẩm - Thời gian bảo quản tối ưu theo nhóm nông sản',
    'Quy trình vận hành chuẩn (SOP) thu hoạch, làm mát nhanh và sơ chế giảm hao hụt',
    'Ma trận phân nhóm tương thích (tránh để chung hàng sinh Ethylene và hàng nhạy Ethylene)',
    'Checklist kiểm tra thiết kế kho lạnh, xếp pallet và giám sát Data Logger'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Giảm tổn thất sau thu hoạch, sơ chế và bảo quản kho lạnh nông sản'
            Category = 'Nông nghiệp, OCOP, HTX & ESG Xanh'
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
