#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="170"
SKILL_SLUG="mkt-competitor-messaging-teardown"
REPO_URL="https://github.com/vbc-official/mkt-competitor-messaging-teardown.git"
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
  printf '  - %s: %s\n' "Thông tin doanh nghiệp mình" "Sản phẩm, mức giá, thông điệp hiện tại và điểm mạnh thực chất."
  printf '  - %s: %s\n' "Danh sách 3-5 đối thủ chính" "Tên thương hiệu và link Website/Fanpage/Sàn TMĐT của đối thủ trực tiếp hoặc gián tiếp."
  printf '  - %s: %s\n' "Dữ liệu quan sát được (nếu có)" "Các mẫu quảng cáo đối thủ đang chạy, tiêu đề trang chủ hoặc phản hồi khách hàng về đối thủ."
  printf '  - %s: %s\n' "Mục tiêu sử dụng kết quả" "Viết lại thông điệp Landing Page, tìm góc chạy Ads mới hay tái định vị toàn thương hiệu."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng Ma trận Giải phẫu Thông điệp (Messaging Teardown Matrix) của 3-5 đối thủ."
  printf '%s\n' "2. [ ] Tổng hợp các Điểm nghẽn/Phàn nàn phổ biến của khách hàng trên thị trường."
  printf '%s\n' "3. [ ] Bản đồ Khoảng trống Định vị (White Space) và 3 góc độ thông điệp khác biệt đề xuất."
  printf '%s\n' "4. [ ] Mẫu viết lại Headline trang chủ + 3 ý tưởng nội dung Ads đánh vào khoảng trống thị trường."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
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
