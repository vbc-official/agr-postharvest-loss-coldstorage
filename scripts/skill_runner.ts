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
