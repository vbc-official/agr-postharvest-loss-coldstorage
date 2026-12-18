#!/usr/bin/env python3
"""Python runner and input validator for agr-postharvest-loss-coldstorage."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "384",
  "slug": "agr-postharvest-loss-coldstorage",
  "title": "Giảm tổn thất sau thu hoạch, sơ chế và bảo quản kho lạnh nông sản",
  "description": "Hướng dẫn thiết lập quy trình thu hoạch đúng độ chín, làm mát nhanh (pre-cooling), phân loại sơ chế, xử lý chống nấm bệnh và vận hành kho lạnh bảo quản theo dải nhiệt độ - độ ẩm tối ưu cho từng nhóm rau quả.",
  "category": "Nông nghiệp, OCOP, HTX & ESG Xanh",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Loại nông sản & đặc tính",
      "detail": "Tên sản phẩm (hô hấp đột biến như xoài/chuối/bơ hay không đột biến như cam/nho/rau lá), độ chín khi thu hoạch."
    },
    {
      "field": "Sản lượng & thời gian lưu kho",
      "detail": "Khối lượng thu hoạch mỗi ngày (tấn/ngày), thời gian bảo quản mục tiêu (vài ngày đi siêu thị hay vài tuần đi tàu biển)."
    },
    {
      "field": "Hiện trạng thiết bị sơ chế",
      "detail": "Có hệ thống làm mát nhanh (hydro-cooling, forced-air cooling), bồn rửa, máy sấy hay kho lạnh hiện hữu chưa."
    },
    {
      "field": "Điểm gây hao hụt hiện tại",
      "detail": "Tỷ lệ dập nát khi vận chuyển từ vườn, tỷ lệ thối cuống, mất nước hay cháy lạnh đang ghi nhận."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Chuẩn hóa thời điểm và kỹ thuật thu hoạch tại vườn",
      "actions": [
        "Thu hoạch vào lúc sáng sớm hoặc chiều mát khi nhiệt độ đồng ruộng thấp; tránh thu hoạch ngay sau mưa lớn để hạn chế nấm bệnh xâm nhập.",
        "Sử dụng kéo cắt cuống chuyên dụng, sọt nhựa có lót xốp/bọt biển, tuyệt đối không đổ đống trực tiếp xuống đất hoặc chất quá cao gây dập cơ học."
      ]
    },
    {
      "stepTitle": "Thực hiện làm mát nhanh (Pre-cooling) để hạ nhiệt đồng ruộng",
      "actions": [
        "Đưa nông sản vào khu vực râm mát và làm mát nhanh trong vòng 2-4 giờ sau thu hoạch bằng không khí cưỡng bức (Forced-air cooling) hoặc nước lạnh (Hydro-cooling với rau/quả chịu nước).",
        "Không đưa trực tiếp nông sản đang nóng vào kho lạnh bảo quản lâu dài vì sẽ gây ngưng tụ ẩm trên bề mặt quả và làm quá tải máy nén kho."
      ]
    },
    {
      "stepTitle": "Sơ chế, làm sạch và xử lý bảo quản an toàn",
      "actions": [
        "Loại bỏ ngay các quả bị trầy xước, dập nát, sâu bệnh để tránh lây nhiễm chéo bào tử nấm và kích thích sinh khí Ethylene.",
        "Rửa sạch bằng nước đạt chuẩn sinh hoạt có bổ sung chất khử trùng được phép dùng trong thực phẩm (như Clo nồng độ kiểm soát hoặc Ozone/Peracetic acid), sau đó làm khô ráo hoàn toàn bề mặt trước khi đóng gói."
      ]
    },
    {
      "stepTitle": "Cài đặt thông số kho lạnh theo ngưỡng tương thích nhóm sản phẩm",
      "actions": [
        "Phân nhóm kho lạnh theo dải nhiệt độ: Nhóm chịu lạnh (0-2 độ C, độ ẩm 90-95% cho bắp cải, cà rốt, táo) và Nhóm nhiệt đới nhạy cảm lạnh (10-13 độ C, độ ẩm 85-90% cho xoài, chuối, thanh long, bơ).",
        "Không lưu trữ chung sản phẩm sinh nhiều Ethylene (chuối, xoài, táo, cà chua chín) với sản phẩm nhạy cảm Ethylene (xà lách, dưa chuột, bông cải xanh, hoa)."
      ]
    },
    {
      "stepTitle": "Thiết kế bao bì thông thoáng và giám sát chuỗi lạnh",
      "actions": [
        "Sử dụng thùng carton hoặc sọt có lỗ thoáng khí sắp xếp thẳng hàng theo luồng gió của dàn lạnh, chừa khoảng trống cách tường và sàn pallet tối thiểu 10-15 cm.",
        "Đặt nhiệt kế tự ghi (Data Logger) trong kho và trong container vận chuyển để theo dõi liên tục biến động nhiệt độ - độ ẩm."
      ]
    }
  ],
  "rules": [
    "Quy tắc Q10 trong sinh lý sau thu hoạch: Cứ giảm 10 độ C nhiệt độ bảo quản, tốc độ hô hấp và hư hỏng của nông sản giảm từ 2 đến 3 lần.",
    "Ngưỡng tổn thương lạnh (Chilling Injury): Trái cây nhiệt đới (chuối, xoài, dứa, chanh leo) nếu bảo quản dưới 7-10 độ C sẽ bị thâm vỏ, sượng ruột và không chín được.",
    "Tỷ lệ thông thoáng thùng carton đóng gói kho lạnh: Diện tích lỗ thoáng nên chiếm khoảng 5-8% diện tích bề mặt vách thùng và phải thẳng hàng với hướng gió."
  ],
  "pitfalls": [
    "Đưa cả container nông sản nhiệt độ 32 độ C trực tiếp vào kho lạnh thiết kế chỉ để duy trì nhiệt độ (holding room), làm hàng ở giữa đống bị hấp hơi thối nhũn.",
    "Cài chung một nhiệt độ 4 độ C cho tất cả các loại trái cây nhiệt đới khiến xoài, chuối, thanh long bị cháy lạnh thâm đen vỏ.",
    "Xếp hàng kín khít từ sàn lên sát trần và áp sát tường khiến luồng khí lạnh không tuần hoàn được, tạo điểm nóng cục bộ."
  ],
  "checklist": [
    "Bảng tra cứu thông số Nhiệt độ - Độ ẩm - Thời gian bảo quản tối ưu theo nhóm nông sản",
    "Quy trình vận hành chuẩn (SOP) thu hoạch, làm mát nhanh và sơ chế giảm hao hụt",
    "Ma trận phân nhóm tương thích (tránh để chung hàng sinh Ethylene và hàng nhạy Ethylene)",
    "Checklist kiểm tra thiết kế kho lạnh, xếp pallet và giám sát Data Logger"
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
