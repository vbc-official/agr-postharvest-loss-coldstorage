#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="384"
SKILL_SLUG="agr-postharvest-loss-coldstorage"
REPO_URL="https://github.com/vbc-official/agr-postharvest-loss-coldstorage.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Loại nông sản & đặc tính" "Tên sản phẩm (hô hấp đột biến như xoài/chuối/bơ hay không đột biến như cam/nho/rau lá), độ chín khi thu hoạch."
  printf '  - %s: %s\n' "Sản lượng & thời gian lưu kho" "Khối lượng thu hoạch mỗi ngày (tấn/ngày), thời gian bảo quản mục tiêu (vài ngày đi siêu thị hay vài tuần đi tàu biển)."
  printf '  - %s: %s\n' "Hiện trạng thiết bị sơ chế" "Có hệ thống làm mát nhanh (hydro-cooling, forced-air cooling), bồn rửa, máy sấy hay kho lạnh hiện hữu chưa."
  printf '  - %s: %s\n' "Điểm gây hao hụt hiện tại" "Tỷ lệ dập nát khi vận chuyển từ vườn, tỷ lệ thối cuống, mất nước hay cháy lạnh đang ghi nhận."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng tra cứu thông số Nhiệt độ - Độ ẩm - Thời gian bảo quản tối ưu theo nhóm nông sản"
  printf '%s\n' "2. [ ] Quy trình vận hành chuẩn (SOP) thu hoạch, làm mát nhanh và sơ chế giảm hao hụt"
  printf '%s\n' "3. [ ] Ma trận phân nhóm tương thích (tránh để chung hàng sinh Ethylene và hàng nhạy Ethylene)"
  printf '%s\n' "4. [ ] Checklist kiểm tra thiết kế kho lạnh, xếp pallet và giám sát Data Logger"
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Chuẩn hóa thời điểm và kỹ thuật thu hoạch tại vườn"
  printf '   - %s\n' "Thu hoạch vào lúc sáng sớm hoặc chiều mát khi nhiệt độ đồng ruộng thấp; tránh thu hoạch ngay sau mưa lớn để hạn chế nấm bệnh xâm nhập."
  printf '   - %s\n' "Sử dụng kéo cắt cuống chuyên dụng, sọt nhựa có lót xốp/bọt biển, tuyệt đối không đổ đống trực tiếp xuống đất hoặc chất quá cao gây dập cơ học."
  printf '%s\n' "2. Thực hiện làm mát nhanh (Pre-cooling) để hạ nhiệt đồng ruộng"
  printf '   - %s\n' "Đưa nông sản vào khu vực râm mát và làm mát nhanh trong vòng 2-4 giờ sau thu hoạch bằng không khí cưỡng bức (Forced-air cooling) hoặc nước lạnh (Hydro-cooling với rau/quả chịu nước)."
  printf '   - %s\n' "Không đưa trực tiếp nông sản đang nóng vào kho lạnh bảo quản lâu dài vì sẽ gây ngưng tụ ẩm trên bề mặt quả và làm quá tải máy nén kho."
  printf '%s\n' "3. Sơ chế, làm sạch và xử lý bảo quản an toàn"
  printf '   - %s\n' "Loại bỏ ngay các quả bị trầy xước, dập nát, sâu bệnh để tránh lây nhiễm chéo bào tử nấm và kích thích sinh khí Ethylene."
  printf '   - %s\n' "Rửa sạch bằng nước đạt chuẩn sinh hoạt có bổ sung chất khử trùng được phép dùng trong thực phẩm (như Clo nồng độ kiểm soát hoặc Ozone/Peracetic acid), sau đó làm khô ráo hoàn toàn bề mặt trước khi đóng gói."
  printf '%s\n' "4. Cài đặt thông số kho lạnh theo ngưỡng tương thích nhóm sản phẩm"
  printf '   - %s\n' "Phân nhóm kho lạnh theo dải nhiệt độ: Nhóm chịu lạnh (0-2 độ C, độ ẩm 90-95% cho bắp cải, cà rốt, táo) và Nhóm nhiệt đới nhạy cảm lạnh (10-13 độ C, độ ẩm 85-90% cho xoài, chuối, thanh long, bơ)."
  printf '   - %s\n' "Không lưu trữ chung sản phẩm sinh nhiều Ethylene (chuối, xoài, táo, cà chua chín) với sản phẩm nhạy cảm Ethylene (xà lách, dưa chuột, bông cải xanh, hoa)."
  printf '%s\n' "5. Thiết kế bao bì thông thoáng và giám sát chuỗi lạnh"
  printf '   - %s\n' "Sử dụng thùng carton hoặc sọt có lỗ thoáng khí sắp xếp thẳng hàng theo luồng gió của dàn lạnh, chừa khoảng trống cách tường và sàn pallet tối thiểu 10-15 cm."
  printf '   - %s\n' "Đặt nhiệt kế tự ghi (Data Logger) trong kho và trong container vận chuyển để theo dõi liên tục biến động nhiệt độ - độ ẩm."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Quy tắc Q10 trong sinh lý sau thu hoạch: Cứ giảm 10 độ C nhiệt độ bảo quản, tốc độ hô hấp và hư hỏng của nông sản giảm từ 2 đến 3 lần."
  printf '  * %s\n' "Ngưỡng tổn thương lạnh (Chilling Injury): Trái cây nhiệt đới (chuối, xoài, dứa, chanh leo) nếu bảo quản dưới 7-10 độ C sẽ bị thâm vỏ, sượng ruột và không chín được."
  printf '  * %s\n' "Tỷ lệ thông thoáng thùng carton đóng gói kho lạnh: Diện tích lỗ thoáng nên chiếm khoảng 5-8% diện tích bề mặt vách thùng và phải thẳng hàng với hướng gió."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
