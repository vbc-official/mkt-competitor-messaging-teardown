#!/usr/bin/env python3
"""Python runner and input validator for mkt-competitor-messaging-teardown."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "170",
  "slug": "mkt-competitor-messaging-teardown",
  "title": "Phân tích thông điệp đối thủ và tìm khoảng trống định vị",
  "description": "Thực hiện giải phẫu (Teardown) toàn diện thông điệp truyền thông, lời hứa giá trị, cấu trúc chào hàng và đánh giá khách hàng của 3-5 đối thủ cạnh tranh để tìm ra khoảng trống định vị (Positioning Gap) mà thương hiệu có thể chiếm lĩnh.",
  "category": "SEO, Nội dung, Social & Thương hiệu",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Thông tin doanh nghiệp mình",
      "detail": "Sản phẩm, mức giá, thông điệp hiện tại và điểm mạnh thực chất."
    },
    {
      "field": "Danh sách 3-5 đối thủ chính",
      "detail": "Tên thương hiệu và link Website/Fanpage/Sàn TMĐT của đối thủ trực tiếp hoặc gián tiếp."
    },
    {
      "field": "Dữ liệu quan sát được (nếu có)",
      "detail": "Các mẫu quảng cáo đối thủ đang chạy, tiêu đề trang chủ hoặc phản hồi khách hàng về đối thủ."
    },
    {
      "field": "Mục tiêu sử dụng kết quả",
      "detail": "Viết lại thông điệp Landing Page, tìm góc chạy Ads mới hay tái định vị toàn thương hiệu."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Thu thập Thông điệp bề mặt tại các điểm chạm công khai",
      "actions": [
        "Ghi lại nguyên văn câu Headline trên Trang chủ, Mô tả Bio mạng xã hội và 3-5 mẫu quảng cáo chạy lâu nhất của từng đối thủ (trên Meta Ad Library).",
        "Ghi nhận cấu trúc chào hàng (Offer): mức giá, gói combo, chính sách bảo hành/dùng thử và CTA chính."
      ]
    },
    {
      "stepTitle": "Giải phẫu Lời hứa giá trị và Giọng điệu (Messaging Matrix)",
      "actions": [
        "Lập bảng so sánh đối chiếu các đối thủ theo trục: Khách hàng họ nhắm tới | Nỗi đau họ đánh vào | Lời hứa chính | Bằng chứng họ đưa ra | Giọng văn.",
        "Nhận diện những câu sáo rỗng mà mọi đối thủ đều đang lặp lại (ví dụ: ai cũng nói 'giá rẻ nhất', 'uy tín 10 năm')."
      ]
    },
    {
      "stepTitle": "Khai thác Điểm yếu từ Đánh giá 1-3 sao của khách hàng đối thủ",
      "actions": [
        "Tổng hợp các phàn nàn lặp đi lặp lại trong phần đánh giá công khai (Google Maps, Shopee, TikTok, hội nhóm) về đối thủ (ví dụ: giao hàng chậm, tư vấn hời hợt, khó bảo hành, hướng dẫn khó hiểu).",
        "Đối chiếu xem doanh nghiệp của mình có giải quyết triệt để được những điểm yếu đó không."
      ]
    },
    {
      "stepTitle": "Xác định Khoảng trống Định vị (White Space) và Đề xuất Thông điệp mới",
      "actions": [
        "Tìm giao điểm giữa: [Điều khách hàng rất cần nhưng đối thủ đang bỏ quên] + [Năng lực thật sự của doanh nghiệp mình].",
        "Đề xuất 2-3 góc độ thông điệp mới (New Messaging Angles) và viết lại câu Headline trang chủ mẫu để tạo sự khác biệt rõ rệt."
      ]
    },
    {
      "stepTitle": "Thiết lập Ranh giới Pháp lý và Lịch theo dõi định kỳ",
      "actions": [
        "Đảm bảo mọi thông điệp mới chỉ tập trung khẳng định giá trị của mình, tuyệt đối không nêu tên hay công kích hạ bệ đối thủ vi phạm Luật Cạnh tranh.",
        "Cập nhật bảng Teardown mỗi quý một lần để nắm bắt sự chuyển dịch của thị trường."
      ]
    }
  ],
  "rules": [
    "Quy tắc Tìm White Space: Đừng cố nói 'tốt hơn' trên cùng một tiêu chí đối thủ đang dẫn đầu; hãy định nghĩa lại cuộc chơi bằng một tiêu chí mới có lợi cho mình.",
    "Quy tắc So sánh An toàn: Chỉ so sánh với 'giải pháp thông thường/truyền thống trên thị trường', không chỉ đích danh tên nhãn hiệu đối thủ trong quảng cáo.",
    "Tín hiệu Quảng cáo Thắng: Mẫu quảng cáo nào của đối thủ xuất hiện trên Ad Library liên tục > 60 ngày thường là mẫu đang mang lại hiệu quả kinh doanh tốt."
  ],
  "pitfalls": [
    "Sao chép y nguyên thông điệp và giao diện của đối thủ dẫn đầu, tự biến mình thành 'bản sao mờ nhạt'.",
    "Chỉ nhìn vào giá bán của đối thủ mà bỏ qua chính sách hậu mãi, trải nghiệm dịch vụ và nỗi đau ẩn sau đánh giá 2-3 sao.",
    "Đưa thông tin công kích, dìm hàng đối thủ vào bài viết bán hàng gây rủi ro kiện tụng theo Luật Cạnh tranh."
  ],
  "checklist": [
    "Bảng Ma trận Giải phẫu Thông điệp (Messaging Teardown Matrix) của 3-5 đối thủ.",
    "Tổng hợp các Điểm nghẽn/Phàn nàn phổ biến của khách hàng trên thị trường.",
    "Bản đồ Khoảng trống Định vị (White Space) và 3 góc độ thông điệp khác biệt đề xuất.",
    "Mẫu viết lại Headline trang chủ + 3 ý tưởng nội dung Ads đánh vào khoảng trống thị trường."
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
