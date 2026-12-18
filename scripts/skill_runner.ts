import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
