"use strict";

const stations = [
  ["S01", "온빛역", "G01", "D01", 0, 0], ["S02", "솔마루역", "G01", "D02", 1, 0],
  ["S03", "해오름역", "G02", "D03", 2, 0], ["S04", "별하역", "G02", "D04", 3, 0],
  ["S05", "다온역", "G03", "D05", 0, 1], ["S06", "새봄역", "G03", "D06", 1, 1],
  ["S07", "여울역", "G04", "D07", 2, 1], ["S08", "푸른뜰역", "G04", "D08", 3, 1],
  ["S09", "다온마루역", "G03", "D05", 0, 2], ["S10", "새봄마루역", "G03", "D06", 1, 2],
  ["S11", "여울누리역", "G04", "D07", 2, 2], ["S12", "푸른뜰어울림역", "G04", "D08", 3, 2],
].map(([id, name, district, ward, x, y]) => ({ id, name, district, ward, x, y }));
const stationById = new Map(stations.map(station => [station.id, station]));
const links = [
  ["S01", "S02"], ["S01", "S05"], ["S02", "S03"], ["S02", "S06"], ["S03", "S04"],
  ["S03", "S07"], ["S04", "S08"], ["S05", "S06"], ["S05", "S09"], ["S06", "S07"],
  ["S06", "S10"], ["S07", "S08"], ["S07", "S11"], ["S08", "S12"], ["S09", "S10"],
  ["S10", "S11"], ["S11", "S12"],
];
const initialRoute = ["S01", "S02", "S03", "S04", "S08", "S07"];
const operatingRoute = ["S01", "S02", "S03", "S04", "S08", "S12"];
const scenes = {
  planning: { day: 1, minute: 411, cash: 1000000, available: 1000000, sampleAssets: 1500000 },
  operations: { day: 5, minute: 5844, cash: 1271900, available: 1071900, sampleAssets: 1800000 },
};
const gameMinutesPerDay = 1440;
const gameMinutesPerMs = gameMinutesPerDay / 600000;
const mapPalette = {
  background: "#edf0ed", route: "#254d7e", connection: "#687887", labels: "#495b68", grid: "#d7ddd8",
  description: "행정 구획과 노선 연결",
};
const popupTitles = {
  plan: ["S01 · 노선 계획", "계획 브리핑"],
  jobs: ["신규 사업", "사업 관리"],
  company: ["회사 현황", "회사 정보"],
  assets: ["총 자산 상세", "회사 재정 상태"],
  finance: ["P07 · 재무·보고", "영업 브리핑"],
};
const popupPlacements = new Map();
const popupTransparency = new Map();
const popupSlots = [
  { side: "right", top: 18 }, { side: "left", top: 44 }, { side: "center", top: 96 },
  { side: "right", top: 145 }, { side: "left", top: 184 },
];
const maxTransparency = 45;
const popupInset = 12;
const minPopupWidth = 320;
const minPopupHeight = 260;
let popupGesture = null;
const scenarios = ["normal", "locked", "empty", "error", "long"];
const tenders = {
  B01: { round: "B01-R1", project: "P-A", issuer: "C01 시청", stations: ["S01", "S02", "S03", "S04", "S08", "S12"] },
  B02: { round: "B02-R1", project: "P-B", issuer: "정부", stations: ["S01", "S05", "S09", "S10", "S11", "S12"] },
};
const tenderTerms = { opens: "게임일 1 06:00 · T360", closes: "게임일 2 06:00 · T1800", fare: 100, government: 800000, duration: 2880 };
const bidCases = {
  normal: { label: "정상 자금 · 낙찰 예시", freeCash: 1000000, score: "86", awarded: true },
  fraction: { label: "낮은 점수 · 탈락 예시", freeCash: 799999, score: "79.99997", awarded: false },
};
// Recorded VP-01 P-A prediction for the exact six-station plan, from 06:00 to 24:00.
const proposalSample = { route: operatingRoute, boarded: 4860, completed: 4852, fare: 485200, operating: 108000,
  cost: 600000, duration: 2880, permission: 800000 };
// S01's full-service-cycle fixture includes late arrivals on the following morning.
const planForecastSample = { completed: 4860, fare: 486000, cost: 108000, start: 360, end: 1800 };
const constructionModes = {
  standard: { name: "표준 공사", cost: 600000, minutes: 2880, note: "표준 공기와 공사비를 적용합니다." },
  fast: { name: "빠른 공사", cost: 720000, minutes: 1440, note: "공기는 짧아지며 첫 안전 검증 결함은 수리해야 합니다." },
};
const constructionSteps = {
  choose: { phase: "select", status: "사업계약 효력", title: "공사 업체를 선택하세요", reason: "사업계약과 정부 지급을 확인했습니다. 공사비와 공기를 비교하세요.",
    button: "공사 계약 요청", next: "contractRequested" },
  contractRequested: { phase: "select", status: "처리 대기", title: "공사 계약을 요청했습니다", reason: "공사 계약은 06:00~24:00에 효력이 발생합니다. 야간 요청은 다음 06:00에 처리됩니다.",
    button: "공사 계약 효력 보기", next: "contracted" },
  contracted: { phase: "build", status: "착공 전", title: "공사 계약이 체결됐습니다", reason: "실제 착공 시점부터 공기를 계산합니다.",
    button: "착공 요청", next: "startRequested" },
  startRequested: { phase: "build", status: "처리 대기", title: "착공을 요청했습니다", reason: "효력을 확인한 뒤 공정이 진행됩니다.",
    button: "착공 효력 보기", next: "building" },
  building: { phase: "build", status: "공사 중", title: "공사를 시작했습니다", reason: "착공 효력이 발생했습니다. 이 시점의 누적 공정과 기성은 0입니다.",
    button: "중간 공정 보기", next: "midpoint" },
  suspended: { phase: "build", status: "미지급 · 공정 중단", title: "기성 미지급으로 공정이 중단됐습니다",
    reason: "미지급 기성 209 전액을 지급할 수 있어야 재개됩니다. 중단 중에는 공정이 늘지 않습니다.",
    button: "자금 확보 사례 보기", next: "resumeReady" },
  resumeReady: { phase: "build", status: "재개 가능", title: "미지급 기성 지급을 요청할 수 있습니다",
    reason: "재개에 필요한 공사 재원이 확보된 예시입니다. 요청이 처리되기 전까지 미지급과 공정은 그대로입니다.",
    button: "공정 재개 요청", next: "resumeRequested" },
  resumeRequested: { phase: "build", status: "재개 처리 대기", title: "재개를 요청했습니다",
    reason: "효력 시점에 미지급 기성 전액을 지급할 수 있는지 확인합니다.",
    button: "지급·재개 효력 보기", next: "resumed" },
  resumed: { phase: "build", status: "재개 효력", title: "미지급 기성을 지급하고 공사를 재개했습니다",
    reason: "재개 시점의 공정은 그대로입니다. 다음 구간부터 공정이 다시 늘어납니다.",
    button: "중간 공정 보기", next: "midpoint" },
  midpoint: { phase: "build", status: "공사 중", title: "공정률 50%에 도달했습니다", reason: "진행한 공정, 발생한 기성, 실제 지급과 미지급분을 각각 확인하세요.",
    button: "완공 결과 보기", next: "completed" },
  completed: { phase: "trial", status: "완공", title: "시범운행을 시작할 수 있습니다", reason: "공사를 마쳤습니다. 시범운행과 안전 검증을 거친 뒤 개통할 수 있습니다.",
    button: "시범운행 요청", next: "trialRunning" },
  trialRunning: { phase: "trial", status: "시범운행 중", title: "시범운행을 진행합니다", reason: "시범운행은 60게임분입니다. 일반 승객 운행은 개통 이후에 시작됩니다.",
    button: "시범운행 결과 보기", next: "trialPassed" },
  trialPassed: { phase: "safety", status: "시범운행 통과", title: "안전 검증을 요청할 수 있습니다", reason: "시범운행 결과를 확인했습니다. 안전 검증은 별도 절차입니다.",
    button: "안전 검증 요청", next: "safetyRunning" },
  safetyRunning: { phase: "safety", status: "안전 검증 중", title: "안전 검증을 진행합니다", reason: "안전 검증은 60게임분입니다. 검증을 통과해야 개통할 수 있습니다.",
    button: "안전 검증 결과 보기" },
  defect: { phase: "safety", status: "안전 검증 실패", title: "안전 결함 1건을 수리해야 합니다", reason: "빠른 공사의 첫 안전 검증에서 결함이 확인됐습니다. 수리비 20,000 전액을 먼저 지급해야 수리를 시작합니다.",
    button: "수리비 지급·수리 요청", next: "repairRunning" },
  repairRunning: { phase: "safety", status: "수리 중", title: "수리를 진행합니다", reason: "수리비는 사업 제한자금에서 우선 지급됐습니다. 수리에는 30게임분이 걸립니다.",
    button: "수리 완료 보기", next: "repaired" },
  repaired: { phase: "safety", status: "수리 완료", title: "안전 재시험을 요청하세요", reason: "결함을 수리했습니다. 개통 전에 안전 재시험을 통과해야 합니다.",
    button: "안전 재시험 요청", next: "retestRunning" },
  retestRunning: { phase: "safety", status: "안전 재시험 중", title: "안전 재시험을 진행합니다", reason: "안전 재시험은 60게임분입니다.",
    button: "안전 재시험 결과 보기", next: "safetyPassed" },
  safetyPassed: { phase: "open", status: "안전 검증 통과", title: "개통을 요청할 수 있습니다", reason: "시범운행과 안전 검증을 모두 통과했습니다.",
    button: "개통 요청", next: "openRequested" },
  openRequested: { phase: "open", status: "처리 대기", title: "개통을 요청했습니다", reason: "개통 효력이 발생하면 일반 승객 운행을 시작할 수 있습니다.",
    button: "개통 효력 보기", next: "opened" },
  opened: { phase: "open", status: "개통 완료", title: "P-A 노선이 개통됐습니다", reason: "개통 효력이 발생했습니다. 다음 업무는 영업 현황 확인입니다." },
};
const proposalPages = ["analysis", "submission", "review"];
const proposalExamples = {
  normal: "정상 허가",
  persuasion: "보류 후 설득 성공",
  retry: "부적합 후 신규 사실로 재접수",
};
const proposalReviewSteps = {
  cityRequested: { status: "접수 대기", title: "시청 심사를 요청했습니다", reason: "요청이 접수되면 심사 중으로 바뀝니다.",
    label: "시청 접수 보기", next: "cityReview" },
  cityReview: { status: "시청 심사 중", title: "시청에서 사업성을 검토합니다", reason: "접수한 계획과 예측을 기준으로 심사하며 초안 편집이 잠깁니다.",
    label: "시청 판정 보기", next: "cityApproved" },
  cityApproved: { status: "시청 승인", title: "국토교통부 심사를 요청할 수 있습니다", reason: "예상 하루 운임이 운영비 이상이어서 시청 심사를 통과했습니다.",
    label: "정부 심사 요청", next: "governmentRequested" },
  governmentRequested: { status: "접수 대기", title: "국토교통부 심사를 요청했습니다", reason: "최종 허가를 받을 계획 사본을 접수 단계에서 확인합니다.",
    label: "정부 접수 보기", next: "governmentReview" },
  governmentReview: { status: "정부 심사 중", title: "국토교통부에서 최종 심사 중입니다", reason: "접수한 계획을 심사하는 동안 편집이 잠깁니다.",
    label: "정부 판정 보기", next: "permitted" },
  governmentHeld: { status: "정부 보류", title: "설득을 한 번 요청할 수 있습니다", reason: "보류된 사업의 계획으로 설득을 요청합니다.",
    label: "설득 요청", next: "persuasionRequested" },
  persuasionRequested: { status: "설득 접수 대기", title: "설득을 요청했습니다", reason: "같은 보류 판정의 설득 기회는 한 번입니다.",
    label: "설득 접수 보기", next: "persuasionReview" },
  persuasionReview: { status: "설득 심사 중", title: "설득 요청이 접수됐습니다", reason: "접수한 계획으로 심사하는 동안 중복 요청이 제한됩니다.",
    label: "설득 결과 보기", next: "permitted" },
  governmentRejected: { status: "정부 부적합", title: "관련 신규 사실을 기다립니다", reason: "현재 심사 결과로는 같은 사업을 다시 접수할 수 없습니다.",
    label: "신규 사실 발생 사례 보기", next: "factObserved" },
  factObserved: { status: "신규 사실 발생", title: "변경된 수요로 예측을 다시 확인하세요", reason: "관련 수요가 바뀌어 이전 예측과 시청 승인만으로 재접수할 수 없습니다.",
    label: "갱신 예측 확인", next: "retryForecast" },
  retryForecast: { status: "현재 예측 확인", title: "현재 계획으로 시청 승인을 다시 받으세요", reason: "새 수요판이 적용된 예측을 재접수 근거로 사용합니다.",
    label: "시청 재심사 요청", next: "retryCityRequested" },
  retryCityRequested: { status: "시청 재심사 접수 대기", title: "시청 재심사를 요청했습니다", reason: "갱신한 예측을 첨부했습니다.",
    label: "시청 재심사 접수 보기", next: "retryCityReview" },
  retryCityReview: { status: "시청 재심사 중", title: "현재 계획으로 시청 심사 중입니다", reason: "현재 시청 승인이 있어야 정부에 재접수할 수 있습니다.",
    label: "시청 재심사 결과 보기", next: "retryReady" },
  retryReady: { status: "재접수 가능", title: "신규 사실로 정부에 재접수할 수 있습니다", reason: "현재 예측, 시청 승인 및 미사용 신규 사실을 확인했습니다.",
    label: "정부 재접수 요청", next: "retryRequested" },
  retryRequested: { status: "재접수 대기", title: "정부에 재접수를 요청했습니다", reason: "아직 실제 접수되지 않았습니다. 신규 사실은 미사용입니다.",
    label: "정부 재접수 결과 보기", next: "retryReview" },
  retryReview: { status: "정부 재심사 중", title: "재접수됐고 신규 사실을 한 번 사용했습니다", reason: "같은 신규 사실을 다시 사용할 수 없습니다.",
    label: "재심사 판정 보기", next: "permitted" },
  permitted: { status: "정부 적합", title: "최종 허가를 받았습니다", reason: "정부 허가액이 정해졌습니다. 사업계약이 효력을 얻기 전에는 지급되지 않습니다.",
    label: "사업계약 요청", next: "contractRequested" },
  contractRequested: { status: "계약 처리 대기", title: "사업계약을 요청했습니다", reason: "계약 효력과 실제 지급 여부를 확인하세요.",
    label: "계약 효력·지급 보기", next: "contracted" },
  contracted: { status: "사업 확보", title: "계약 효력과 정부 지급을 확인했습니다", reason: "지급액은 이 사업의 제한자금에 귀속됩니다. 공사업체 계약과 착공은 P05에서 진행합니다." },
};
function newProposalDrafts() {
  return Object.fromEntries(["P-A", "P-B"].map(slot => [slot, {
    route: [], station: null, prediction: "uncalculated", review: null, submitted: null, example: "normal",
  }]));
}
const taskItems = [
  ["plan", "route", "노선 계획"], ["jobs", "jobs", "사업 관리"],
  ["company", "firm", "회사 정보"], ["finance", "book", "재무·보고"],
];
const query = new URLSearchParams(location.search);
const requestedPopup = query.get("screen");
const initialPopup = Object.hasOwn(popupTitles, requestedPopup) ? requestedPopup : null;
const initialScenario = query.get("state");
const requestedTender = query.get("tender");
const initialTender = initialPopup === "jobs" && Object.hasOwn(tenders, requestedTender) ? requestedTender : null;
const popupLauncher = id => id === "assets" ? "hud-assets" : `task-${id}`;
const openPanels = initialPopup ? new Map([[initialPopup, { slot: 0, opener: popupLauncher(initialPopup) }]]) : new Map();
if (initialTender) Object.assign(openPanels.get("jobs"), { view: "market", tender: initialTender, selectedTender: initialTender });
if (query.get("capture") === "game") document.body.classList.add("game-capture");
const state = {
  scenario: scenarios.includes(initialScenario) ? initialScenario : "normal", scene: initialPopup === "finance" ? "operations" : "planning",
  station: "S12", route: [...initialRoute], revision: 6, editing: false, planNotice: "", financeNotice: "",
  planHistory: [], planForecast: { status: "idle" },
  reportVisible: initialPopup === "finance", bidCase: "normal", bidStep: "ready",
  proposalSlot: null, proposalDrafts: newProposalDrafts(),
  constructionRuns: {},
};
const playback = { minute: scenes[state.scene].minute, rate: 1, running: false, sampledAt: performance.now() };
const preview = document.querySelector("#preview");
const workTools = document.querySelector("#work-tools");
const scenarioControl = document.querySelector("#scenario");
const live = document.querySelector("#announce");
const number = new Intl.NumberFormat("ko-KR");
const format = value => number.format(value);
const icon = name => `<span class="marker ${name}" aria-hidden="true"></span>`;
const focusKey = key => `data-focus="${key}"`;
const panelFocus = (popup, key = "popup-title") => ({ popup, key });

function clockValue() {
  const minute = Math.floor(playback.minute);
  const dayMinute = minute % gameMinutesPerDay;
  const pad = value => String(value).padStart(2, "0");
  return {
    day: Math.floor(minute / gameMinutesPerDay) + 1,
    time: `${pad(Math.floor(dayMinute / 60))}:${pad(dayMinute % 60)}`,
  };
}

function advanceClock(now = performance.now()) {
  if (playback.running) playback.minute += (now - playback.sampledAt) * gameMinutesPerMs * playback.rate;
  playback.sampledAt = now;
}

function resetClock() {
  Object.assign(playback, { minute: scenes[state.scene].minute, rate: 1, running: false, sampledAt: performance.now() });
}

function refreshClockReadout() {
  const display = preview.querySelector("[data-clock-value]");
  if (!display) return;
  const { day, time } = clockValue();
  const value = `게임일 ${day} · ${time}`;
  if (display.textContent !== value) display.textContent = value;
}

function hud() {
  const scene = scenes[state.scene];
  const { day, time } = clockValue();
  const timeAction = playback.running ? "정지" : "재개";
  const assetsOpen = openPanels.has("assets");
  return `<header class="hud">
    <div class="hud-title"><span class="emblem">${icon("route")}</span><div><strong>시철 회사</strong>
      <small>MetroManager · 도시 C01</small></div></div>
    <section class="time-panel" aria-label="게임 시간과 배속">
      <div class="time-readout"><strong data-clock-value>게임일 ${day} · ${time}</strong>
        <small id="time-mode">${playback.running ? "진행 중" : "일시정지"} · 시간 조작 예시</small></div>
      <div class="time-actions" role="group" aria-label="시간 조작">
        <button type="button" class="time-toggle" data-time-toggle ${focusKey("time-toggle")} aria-label="게임 시간 ${timeAction}">${timeAction}</button>
        <div class="time-speeds" role="group" aria-label="게임 배속">${[1, 2, 4].map(rate =>
          `<button type="button" data-rate="${rate}" ${focusKey(`time-rate-${rate}`)} aria-pressed="${playback.rate === rate}">${rate}×</button>`).join("")}</div>
      </div>
    </section>
    <section class="asset-summary" aria-label="회사 총 자산">
      <div><span>총 자산</span><strong>${format(scene.sampleAssets)}</strong><small>예시</small></div>
      <button type="button" class="asset-help" data-action="asset-details" ${focusKey("hud-assets")}
        aria-label="회사 재정 상태 ${assetsOpen ? "닫기" : "열기"}" aria-expanded="${assetsOpen}"${assetsOpen ? ' aria-controls="popup-assets"' : ""}>?</button>
    </section>
  </header>`;
}

function showingOperations() {
  return state.scene === "operations";
}

function mapRoute() {
  const jobs = openPanels.get("jobs");
  if (jobs?.operation) {
    const run = state.constructionRuns[jobs.construction.source];
    return { route: jobs.operation.sample ? operatingRoute : run.route, label: "P-A 운영 노선 · 예시" };
  }
  return showingOperations() ? { route: operatingRoute, label: "P-A 운영 노선" } : { route: state.route, label: "계획 노선" };
}

function mapMarkup() {
  const { route, label: routeLabel } = mapRoute();
  const nodes = stations.map(station => {
    const order = route.indexOf(station.id) + 1;
    const selected = state.station === station.id;
    const label = `${station.name} · ${station.id} · ${station.ward}${order ? ` · ${routeLabel} 순서 ${order}` : ""}`;
    return `<button type="button" class="map-node" data-station="${station.id}" data-in-route="${Boolean(order)}"
      data-map-node="${station.id}" ${focusKey(`map-${station.id}`)} aria-pressed="${selected}" aria-label="${label}">
      <span class="node-dot" aria-hidden="true">${order || station.id.slice(1)}</span>
      <span class="station-label">${station.name}</span></button>`;
  }).join("");
  return `<div class="map-stage" aria-label="C01 노선 지도">
    <canvas id="map-art" aria-hidden="true"></canvas>
    <div class="map-label" tabindex="-1" ${focusKey("map")}><strong>C01 도시 지도</strong><small>${mapPalette.description} · 후보역 12개</small></div>
    <div class="map-stations" role="group" aria-label="지도에서 역 정보 읽기">${nodes}</div>
    <div class="map-key" aria-hidden="true"><span><i></i>${routeLabel}</span><span><i class="candidate-key"></i>연결 후보</span><span><i class="selected-key"></i>선택 역</span></div>
  </div>`;
}

function syncWorkTools() {
  workTools.querySelectorAll("button").forEach(button => {
    const id = button.dataset.task;
    const open = openPanels.has(id);
    button.setAttribute("aria-expanded", String(open));
    if (open) button.setAttribute("aria-controls", `popup-${id}`);
    else button.removeAttribute("aria-controls");
  });
}

function connected(a, b) {
  return links.some(([start, end]) => (start === a && end === b) || (start === b && end === a));
}

function routeIssue(route) {
  if (route.length < 6 || route.length > 8) return "계획에는 서로 다른 역이 6~8개 필요합니다.";
  if (new Set(route).size !== route.length) return "같은 역은 한 번만 포함할 수 있습니다.";
  if (route.some((id, i) => i > 0 && !connected(route[i - 1], id))) return "연결된 후보역을 이웃 순서에 두세요.";
  return "";
}

function routeOperation(operation) {
  const route = [...state.route];
  const index = route.indexOf(state.station);
  const end = route.at(-1);
  if (operation === "add" && index === -1 && route.length < 8 && (!end || connected(end, state.station))) {
    route.push(state.station);
  } else if (operation === "remove" && index >= 0) {
    route.splice(index, 1);
  } else if (operation === "up" && index > 0) {
    [route[index - 1], route[index]] = [route[index], route[index - 1]];
  } else if (operation === "down" && index >= 0 && index < route.length - 1) {
    [route[index], route[index + 1]] = [route[index + 1], route[index]];
  } else {
    return false;
  }
  state.planHistory.push(state.route);
  updatePlanRoute(route);
  return true;
}

function updatePlanRoute(route, undone = false) {
  const { current, previous } = state.planForecast;
  state.route = route;
  state.revision += 1;
  state.planForecast = { status: "idle", previous: current ?? previous };
  state.planNotice = undone ? `이전 역 순서를 복원했습니다 · 계획판 ${state.revision}`
    : `계획판 ${state.revision}에 반영했습니다.`;
}

function isReferenceRoute(route) {
  return route.length === operatingRoute.length && route.every((id, index) => id === operatingRoute[index]);
}

function calculatePlanForecast() {
  if (state.scenario === "locked" || routeIssue(state.route)) return;
  const { current, previous } = state.planForecast;
  const status = state.scenario === "error" ? "failed" : state.scenario === "empty" || !isReferenceRoute(state.route) ? "missing" : "ready";
  if (status === "ready") {
    state.planForecast = { status, current: { revision: state.revision }, previous };
  } else {
    state.planForecast = { status, previous: current ?? previous };
  }
  render({ focus: panelFocus("plan", "plan-predict") });
}

function planForecastValues(result) {
  const { completed, fare, cost, start, end } = planForecastSample;
  return `<p class="sub">검증 예시 · 계획판 ${result.revision} · T${start}~T${end} (종료분 제외)</p>
    ${ledgerRows([["예상 완료 통행", completed], ["예상 운임", fare], ["예상 운영비", cost]])}`;
}

function renderPlanForecast(locked, issue) {
  const forecast = state.planForecast;
  const status = { idle: "미계산", ready: "계산 완료", missing: "예측 자료 없음", failed: "계산 실패" }[forecast.status];
  const reason = locked ? "계획이 잠겨 있어 새 예측을 계산할 수 없습니다." : issue ||
    ({ idle: "현재 노선으로 예측을 확인할 수 있습니다.", ready: "금액 단위는 게임 통화입니다.",
      missing: "이 노선과 일치하는 검증 자료가 없습니다. 기본 계획의 마지막 여울역을 푸른뜰어울림역으로 바꾼 6역 경로의 예측을 확인할 수 있습니다.",
      failed: "예측 입력 자료를 확인할 수 없습니다. 정상 상태에서 다시 계산하세요." })[forecast.status];
  return `<section class="ledger plan-forecast" aria-labelledby="plan-forecast-title">
    <h2 id="plan-forecast-title">노선 예측 <span class="pill">${status}</span></h2>
    <p class="sub" id="plan-forecast-reason">${reason}</p>
    ${forecast.current ? planForecastValues(forecast.current) : ""}
    ${forecast.previous ? disclosure("plan-previous-forecast", "이전 결과 · 비교용", planForecastValues(forecast.previous)) : ""}
    ${action("plan-predict", "예측 계산", { disabled: locked || Boolean(issue), description: "plan-forecast-reason" })}
  </section>`;
}

function action(id, label, options = {}) {
  const { primary = false, disabled = false, description } = options;
  return `<button type="button" class="action${primary ? " primary" : ""}" data-action="${id}" ${focusKey(id)}
    ${disabled ? "disabled" : ""}${description ? ` aria-describedby="${description}"` : ""}>${label}</button>`;
}

function summary(status, context, title, description) {
  return `<section class="brief-summary">
    <div class="brief-meta"><span class="pill">${status}</span><small>${context}</small></div>
    <h2>${title}</h2><p>${description}</p>
  </section>`;
}

function disclosure(id, label, content) {
  return `<details class="brief-disclosure" data-detail="${id}"><summary ${focusKey(`detail-${id}`)}>${label}</summary><div>${content}</div></details>`;
}

function renderPlan() {
  const station = stationById.get(state.station);
  const index = state.route.indexOf(station.id);
  const locked = state.scenario === "locked";
  const error = routeIssue(state.route);
  const noAdd = index !== -1 ? "이미 계획에 포함된 역입니다."
    : state.route.length >= 8 ? "한 계획에는 최대 8역을 넣을 수 있습니다."
    : state.route.length && !connected(state.route.at(-1), station.id) ? "선택한 역은 현재 종점과 바로 연결되지 않습니다." : "";
  const list = stations.map(item => `<li><button type="button" data-station="${item.id}"
    ${focusKey(`list-${item.id}`)} aria-pressed="${station.id === item.id}"><code>${item.id}</code><b>${item.name}</b></button></li>`).join("");
  const plan = state.route.map((id, i) => `<li><span>${i + 1}</span><span>${stationById.get(id).name}</span></li>`).join("");
  const title = locked ? "계획 편집이 잠겼습니다" : error ? "다음 업무 전에 계획을 보완하세요" : "노선 계획 조건을 충족했습니다";
  const reason = locked ? "심사 접수 상태 예시입니다. 지도와 목록의 역 정보는 열람할 수 있습니다."
    : error || "다음 업무에서 공고와 회사 제안 후보를 확인할 수 있습니다.";
  const next = error ? "계획 검증 조건을 충족하면 다음 업무로 이동할 수 있습니다."
    : "후보 조회로 응찰·심사 요청이 발생하지 않습니다.";
  const editingActions = state.editing ? `<div class="edit-actions" aria-label="선택한 역의 편집 동작">
    ${action("add", "종점에 추가", { primary: true, disabled: Boolean(noAdd), description: "edit-reason" })}
    ${action("up", "앞으로", { disabled: index <= 0 })}
    ${action("down", "뒤로 순서 이동", { disabled: index < 0 || index >= state.route.length - 1 })}
    ${action("remove", "계획에서 제거", { disabled: index < 0 })}
    ${action("plan-undo", "되돌리기", { disabled: locked || !state.planHistory.length, description: "plan-undo-reason" })}
    <span class="sr-only" id="plan-undo-reason">${state.planHistory.length ? "직전 편집을 되돌립니다." : "되돌릴 이력이 없습니다."}</span>
  </div><p id="edit-reason" class="reason">${noAdd || "선택한 역을 종점 다음에 추가할 수 있습니다."}</p>` : "";
  return {
    body: `${summary(locked ? "편집 잠금" : error ? "조건 미충족" : "계획 유효", `도시 C01 · ${state.route.length}역 · 계획판 ${state.revision}`, title, reason)}
      <section class="brief-proof"><h2>판단 근거</h2>
        <p id="plan-reason" class="sub">${locked ? "역 정보와 이미 작성된 결과는 열람할 수 있습니다." : error || "서로 다른 6~8역과 연결 순서를 확인했습니다."}</p>
        <ol class="route-list" aria-label="계획 순서">${plan}</ol></section>
      <section class="current-station"><div><p class="sub">${state.editing ? "편집할 역" : "읽는 역"}</p><h2>${station.name}</h2>
        <p class="sub">${station.id} · ${station.district} 구 · ${station.ward} 동</p></div>
        <span class="pill">${index >= 0 ? `계획 ${index + 1}번째` : "후보역"}</span></section>
      ${editingActions}
      ${disclosure("stations", "후보역 전체 이름 · 12개", `<ul class="station-list" aria-label="후보역 12개">${list}</ul>`)}
      ${renderPlanForecast(locked, error)}
      ${state.planNotice ? `<p class="sub">${state.planNotice}</p>` : ""}`,
    footer: `<p class="next-context"><b>다음 업무</b> ${next}</p>
      ${action("edit", state.editing ? "읽기 모드" : "계획 편집", { disabled: locked, description: "plan-reason" })}
      ${action("next-plan", "다음 업무 보기", { primary: true, disabled: Boolean(error), description: "plan-reason" })}`,
  };
}

function renderJobs() {
  const jobs = openPanels.get("jobs");
  if (jobs.operation) return renderOperationPath(jobs.operation);
  if (jobs.construction) return renderConstruction(state.constructionRuns[jobs.construction.source]);
  if (jobs.tender) return renderTender(jobs.tender);
  const from = jobs.returnTo?.popup;
  if (jobs.view === "market") return renderTenderMarket(jobs.selectedTender, from);
  if (jobs.view === "proposal") return renderProposal(jobs.proposalPage ?? "analysis");
  return {
    view: "chooser",
    body: `<section class="brief-summary"><h2>어떤 방식으로 사업을 시작할까요?</h2></section>
      <div class="jobs-paths">
        <button class="jobs-path" type="button" data-action="job-route-market" ${focusKey("job-route-market")}>
          <span class="jobs-path-icon">${icon("jobs")}</span>
          <span class="jobs-path-category">공공입찰</span>
          <strong>National Market</strong>
          <span class="jobs-path-description">발주기관의 공고와 조건을 확인한 뒤 참여할 입찰을 선택합니다.</span>
          <span class="jobs-path-link">입찰 목록 보기 <span aria-hidden="true">→</span></span>
        </button>
        <button class="jobs-path jobs-path-proposal" type="button" data-action="job-route-proposal" ${focusKey("job-route-proposal")}>
          <span class="jobs-path-icon">${icon("route")}</span>
          <span class="jobs-path-category">회사 제안</span>
          <strong>교통수요 분석</strong>
          <span class="jobs-path-description">교통수요를 검토해 제안할 노선을 구상하고 회사 사업으로 제시합니다.</span>
          <span class="jobs-path-link">교통수요 분석 열기 <span aria-hidden="true">→</span></span>
        </button>
      </div>`,
    footer: from === "plan" ? action("back", "노선 계획으로 돌아가기") : action("close", "지도에서 계속"),
  };
}

function renderTenderMarket(selected, from, archived = false) {
  const rows = Object.entries(tenders).map(([id, tender]) => `<tr data-selected="${selected === id}">
    <th scope="row"><button type="button" class="tender-row" data-action="open-tender" data-tender="${id}" ${focusKey(`tender-${id}`)}>
      <strong>${tender.round}</strong><small>${tender.project}</small><span class="tender-row-arrow" aria-hidden="true">›</span>
    </button></th>
    <td>${tender.issuer}</td><td><span class="tender-deadline">T1800</span></td>
    <td><span class="pill">${tenderStatus(tenderStage(id, archived))}</span></td>
  </tr>`).join("");
  return {
    view: "market",
    label: "P01 · 공공입찰",
    body: `${summary("공공입찰", from === "finance" ? "P-A · 확정 마감일 4에서 조회" : "도시 C01",
      "National Market", "공고 번호를 선택하면 고정 조건과 응찰 상태를 볼 수 있습니다.")}
      <table class="tender-list" aria-label="C01 공공입찰 공고">
        <thead><tr><th scope="col">공고 · 사업</th><th scope="col">발주기관</th><th scope="col">마감</th><th scope="col">상태</th></tr></thead>
        <tbody>${rows}</tbody>
      </table>`,
    footer: from === "finance" ? action("back", "재무·보고로 돌아가기", { primary: true }) : action("jobs-home", "사업 유형"),
  };
}

function proposalProgress(page) {
  const current = proposalPages.indexOf(page);
  const labels = ["교통수요 분석", "제안서 확인", "심사·사업계약"];
  return `<ol class="proposal-progress" aria-label="회사 제안 진행 단계">${labels.map((label, index) =>
    `<li${current === index ? ' aria-current="step"' : ""}><span aria-hidden="true">${index + 1}</span> ${label}</li>`).join("")}</ol>`;
}

function proposalRoute(route) {
  if (!route.length) return '<p class="sub">아직 선택한 역이 없습니다.</p>';
  return `<ol class="route-list" aria-label="제안 노선 순서">${route.map((id, index) =>
    `<li><span>${index + 1}</span><span>${stationById.get(id).name} <small>${id}</small></span></li>`).join("")}</ol>`;
}

function proposalPrediction() {
  const { boarded, completed, fare, operating, cost, duration } = proposalSample;
  return `<section class="proposal-data" aria-label="예상 수요와 사업성">
    <h3>예상 수요·비용 <small>검증 예시 · 06:00~24:00</small></h3>
    <dl class="proposal-metrics">
      <div><dt>예상 승차</dt><dd>${format(boarded)}<small>회</small></dd></div>
      <div><dt>완료 통행</dt><dd>${format(completed)}<small>건</small></dd></div>
      <div><dt>하루 사업성</dt><dd>+${format(fare - operating)}</dd></div>
    </dl>
    <p class="sub">하루 예상 운임 ${format(fare)} − 운영비 ${format(operating)} · 게임 통화</p>
    <p class="sub">표준 공사비 ${format(cost)} · 공기 ${format(duration)}게임분</p>
  </section>`;
}

function proposalSlotButtons() {
  return `<div class="proposal-controls" role="group" aria-label="제안 슬롯">${["P-A", "P-B"].map(slot =>
    `<button type="button" class="action" data-action="proposal-slot" data-slot="${slot}"
      aria-pressed="${state.proposalSlot === slot}" ${focusKey(`proposal-slot-${slot}`)}>${slot}</button>`).join("")}</div>`;
}

function proposalEditor(draft) {
  const selected = stationById.get(draft.station);
  const index = draft.route.indexOf(draft.station);
  const locked = Boolean(draft.review);
  const options = stations.map(({ id, name, ward }) =>
    `<option value="${id}"${draft.station === id ? " selected" : ""}>${name} · ${id} / ${ward}</option>`).join("");
  return disclosure("proposal-stations", "후보역 선택·순서 편집",
    `<label class="proposal-station" for="proposal-station">후보역
      <select id="proposal-station" ${focusKey("proposal-station")}><option value="">열람할 역 선택</option>${options}</select></label>
    <p class="sub">${selected ? `${selected.name} · ${selected.id} / ${selected.ward} 동` : "도시 C01 후보역 12개"}</p>
    <div class="proposal-controls">
      ${action("proposal-add", "역 추가", { disabled: locked || !selected || index !== -1 || draft.route.length >= 8 })}
      ${action("proposal-remove", "역 제거", { disabled: locked || index < 0 })}
      ${action("proposal-up", "앞으로", { disabled: locked || index <= 0 })}
      ${action("proposal-down", "뒤로", { disabled: locked || index < 0 || index >= draft.route.length - 1 })}
    </div>`);
}

function renderProposalAnalysis(draft) {
  const issue = draft ? routeIssue(draft.route) : "제안 슬롯을 먼저 선택하세요.";
  const contractExists = showingOperations() && state.proposalSlot === "P-A";
  const status = contractExists ? "운영 중" : !draft ? "슬롯 선택" : draft.review ? "제출한 예시"
    : { ready: "예측 확인", missing: "자료 미공급", stale: "예측 갱신 필요" }[draft.prediction] ?? "노선 검토";
  const reason = contractExists ? "현재 영업 장면의 P-A는 이미 운영 중인 사업입니다. P-B 후보를 살펴보세요."
    : draft?.review ? "제출한 제안의 심사·계약 상태를 이어서 확인할 수 있습니다."
    : issue || (draft.prediction === "missing" ? "이 노선의 예측 자료가 공급되지 않았습니다."
      : draft.prediction === "stale" ? "노선이 바뀌었습니다. 현재 노선의 예측을 다시 확인하세요."
        : draft.prediction === "ready" ? "현재 노선의 예측이 준비됐습니다. 제안서를 확인하세요."
          : "제출 전에 현재 노선의 예측을 확인하세요.");
  return {
    label: "회사 제안 · 교통수요 분석",
    body: `${summary(status, state.proposalSlot ? `도시 C01 · ${state.proposalSlot}` : "시철 · 도시 C01",
      "교통수요 분석", "제안할 노선을 고르고 예상 수요와 비용을 확인합니다.")}
      ${proposalProgress("analysis")}
      ${!contractExists && draft?.prediction === "ready" ? proposalPrediction() : ""}${proposalSlotButtons()}
      ${draft && !contractExists ? `<section class="proposal-data"><h3>${state.proposalSlot} 제안 노선 · ${draft.route.length}역</h3>
        ${proposalRoute(draft.route)}
        <div class="proposal-controls">
          ${state.proposalSlot === "P-A" && !draft.review ? action("proposal-load", "검증 예시 노선 불러오기") : ""}
          ${action("proposal-predict", "예측 확인", { disabled: Boolean(issue) || Boolean(draft.review), description: "proposal-reason" })}
        </div></section>${proposalEditor(draft)}` : ""}`,
    footer: `<p id="proposal-reason" class="next-context">${reason}</p>
      ${action("jobs-home", "사업 유형")}
      ${draft?.review ? action("proposal-review", "심사·계약 보기", { primary: true, disabled: contractExists })
        : action("proposal-submission", "제안서 확인", { primary: true, disabled: contractExists || Boolean(issue) || draft?.prediction !== "ready",
          description: "proposal-reason" })}`,
  };
}

function renderProposalSubmission(draft) {
  return {
    label: "회사 제안 · 제안서 확인",
    body: `${summary("제출 전", `${state.proposalSlot} · C01 시청`, "제출할 제안서를 확인하세요",
      "시청은 이 노선과 현재 예측을 기준으로 사업성을 검토합니다.")}
      ${proposalProgress("submission")}
      ${proposalPrediction()}
      <label class="proposal-station proposal-example" for="proposal-example">심사 예시
        <select id="proposal-example" ${focusKey("proposal-example")}>${Object.entries(proposalExamples).map(([id, label]) =>
          `<option value="${id}"${draft.example === id ? " selected" : ""}>${label}</option>`).join("")}</select></label>
      <section class="proposal-data"><h3>제안 노선</h3>${proposalRoute(draft.route)}</section>`,
    footer: `<p class="next-context">시청 승인 뒤 국토교통부 최종 심사를 요청합니다.</p>
      ${action("proposal-analysis", "교통수요 분석")}
      ${action("proposal-submit", "시청 심사 요청", { primary: true })}`,
  };
}

function proposalPermission(draft) {
  return draft.example === "persuasion" ? 640000 : proposalSample.permission;
}

function renderProposalReview(draft) {
  const { review } = draft;
  const step = proposalReviewSteps[review];
  const permitted = ["permitted", "contractRequested", "contracted"].includes(review);
  const contracted = review === "contracted";
  const city = { cityRequested: "접수 대기", cityReview: "심사 중", factObserved: "갱신 필요", retryForecast: "재승인 필요",
    retryCityRequested: "재심사 접수 대기", retryCityReview: "재심사 중" }[review] ?? "승인";
  const government = permitted ? (draft.example === "persuasion" ? "설득 성공 · 적합" : "적합")
    : ({ governmentRequested: "접수 대기", governmentReview: "심사 중", governmentHeld: "보류",
      persuasionRequested: "설득 접수 대기", persuasionReview: "설득 심사 중", retryRequested: "재접수 대기",
      retryReview: "재심사 중" })[review] ?? (review.startsWith("retry") || review === "factObserved" || review === "governmentRejected" ? "부적합" : "요청 전");
  const contract = contracted ? "효력 발생" : review === "contractRequested" ? "처리 대기" : "요청 전";
  const amount = proposalPermission(draft);
  const fact = draft.example === "retry" && (review === "governmentRejected" || review === "factObserved"
    || review.startsWith("retry") || permitted);
  const factUsed = review === "retryReview" || permitted;
  const headline = review === "permitted" && draft.example === "persuasion" ? "설득에 성공해 감액 허가를 받았습니다" : step.title;
  return {
    label: "회사 제안 · 심사·사업계약",
    body: `${summary(step.status, `${state.proposalSlot} · ${proposalExamples[draft.example]} 예시`, headline, step.reason)}
      ${proposalProgress("review")}
      <dl class="proposal-states"><div><dt>C01 시청</dt><dd>${city}</dd></div>
      <div><dt>국토교통부</dt><dd>${government}</dd></div><div><dt>사업계약</dt><dd>${contract}</dd></div></dl>
      ${fact ? `<section class="proposal-data"><h3>재접수 근거 · 신규 사실 E01</h3>
        <p class="sub">${review === "governmentRejected" ? "아직 발생하지 않았습니다."
          : factUsed ? "실제 접수에서 한 번 사용했습니다." : "발생 · 미사용"}</p></section>` : ""}
      ${permitted ? `<section class="proposal-data"><h3>허가와 지급</h3>
        <p><strong>정부 허가액</strong> ${format(amount)} · 게임 통화</p>
        <p><strong>정부 지급</strong> ${contracted ? `${format(amount)} · ${state.proposalSlot} 사업 제한자금` : "아직 지급되지 않음"}</p></section>` : ""}
      ${disclosure("proposal-snapshot", "최초 제출 노선과 예측", proposalRoute(draft.submitted) + proposalPrediction())}
      ${disclosure("proposal-other-outcomes", "다른 심사 결과와 다음 행동", `<ul class="proposal-outcomes">
        <li>시청 거부 시 초안을 수정하고 다시 제출할 수 있습니다.</li>
        <li>정부 보류 시 설득 기회가 한 번 주어지며, 성공 시 감액된 사업비로 허가됩니다.</li>
        <li>정부 부적합 또는 설득 실패 후에는 관련 신규 사실이 있을 때 재접수할 수 있습니다.</li></ul>`)}`,
    footer: `${action("proposal-analysis", "교통수요 분석")}
      ${review === "governmentRejected" ? action("proposal-blocked-retry", "정부 재접수 요청", { disabled: true }) : ""}
      ${step.next ? action("proposal-advance", step.label, { primary: true })
        : action("open-construction", "공사·검증·개통", { primary: true })}`,
  };
}

function renderProposal(page) {
  const draft = state.proposalDrafts[state.proposalSlot];
  const available = draft && !(showingOperations() && state.proposalSlot === "P-A");
  const current = !available ? "analysis" : page;
  const content = current === "submission" ? renderProposalSubmission(draft)
    : current === "review" ? renderProposalReview(draft) : renderProposalAnalysis(draft);
  return { ...content, view: "proposal", body: `<div data-proposal-page="${current}">${content.body}</div>` };
}

function tenderStage(id, archived = false) {
  if (archived || state.scene === "operations") return id === "B01" ? "archive" : "closed";
  if (id !== "B01") return "read";
  if (state.bidStep === "decided") return bidCases[state.bidCase].awarded ? "won" : "lost";
  return state.bidStep;
}

function tenderStatus(stage) {
  return {
    ready: "접수 중", read: "접수 중", pending: "처리 대기", accepted: "접수 완료",
    won: "낙찰", lost: "탈락", archive: "낙찰", closed: "접수 종료",
  }[stage];
}

const tenderGuidance = {
  ready: ["응찰할 수 있습니다", "관할·공기·진행 중인 사업 조건을 충족합니다. 요청을 보내면 T361에 처리됩니다."],
  pending: ["응찰 요청을 보냈습니다", "T360에 요청했습니다. T361의 접수 결과를 확인하세요."],
  accepted: ["응찰이 접수됐습니다", "T361에 접수됐습니다. 낙찰 여부는 마감 시점 T1800에 결정됩니다."],
  won: ["공공입찰에 낙찰됐습니다", "T1800 마감 판정이 확정됐습니다. 사업 계약과 정부 지급을 각각 확인하세요."],
  lost: ["공공입찰에서 탈락했습니다", "마감 당시 점수가 경쟁자보다 낮았습니다. 이 회차의 접수가 종료됐습니다."],
  archive: ["지난 공고의 결과를 확인합니다", "운영 중인 P-A의 낙찰 기록입니다. 이 회차는 접수가 종료됐습니다."],
  read: ["공고 조건을 확인하세요", "이 비교 장면에서는 B02의 조건을 읽을 수 있습니다. 응찰 예시는 B01에서 확인하세요."],
  closed: ["응찰 접수가 종료됐습니다", "T1800 이후 이 회차에는 신규 응찰을 할 수 없습니다."],
};

function renderTender(id, archived = false) {
  const tender = tenders[id];
  const stage = tenderStage(id, archived);
  const example = bidCases[state.bidCase];
  const [title, description] = tenderGuidance[stage];
  const demo = id === "B01" && stage !== "archive";
  const decided = stage === "won" || stage === "lost";
  const hadRequest = stage === "pending" || stage === "accepted" || decided;
  const receipt = stage === "pending" ? "요청 T360 · 처리 예정 T361"
    : hadRequest ? "요청 T360 · 유효 접수 T361" : "표시할 접수 이력 없음";
  const bidReason = tenderBidReason(stage);
  const next = stage === "pending" ? action("confirm-bid-example", "접수 결과 보기", { primary: true })
    : stage === "accepted" ? action("close-bid-example", "마감 판정 보기", { primary: true }) : "";
  const exampleChooser = demo ? `<div class="tender-example"><label for="bid-example">응찰 예시</label>
    <select id="bid-example" ${focusKey("bid-example")}>${Object.entries(bidCases).map(([key, value]) =>
      `<option value="${key}" ${key === state.bidCase ? "selected" : ""}>${value.label}</option>`).join("")}</select>
    <small>예시 시작 T360 · 자유현금 ${format(example.freeCash)}</small></div>` : "";
  const decision = decided ? `<section class="tender-result" data-outcome="${stage}">
    <h3>마감 판정 · T1800</h3>
    <dl class="tender-scores"><div><dt>우리 점수</dt><dd>${example.score}</dd></div><div><dt>경쟁자 점수</dt><dd>80</dd></div></dl>
    <p class="sub">마감 당시 자유현금 ${format(example.freeCash)} · 게임 통화</p>
    </section>` : stage === "archive" ? `<section class="tender-result" data-outcome="won"><h3>마감 결과 · 낙찰</h3>
      <p>공개점수 86 대 80</p></section>` : "";
  const contract = decided ? `<section class="ledger tender-contract"><h3>사업 계약과 정부 지급</h3>
    ${ledgerRows(stage === "won" ? [["사업 계약", "B01-R1-BUSINESS · T1800 효력"],
      ["정부 지급", "800,000 · T1800"], ["자금 귀속", "P-A 사업 제한금"]]
      : [["사업 계약", "미체결"], ["정부 지급", "0"], ["공사 단계", "진입 조건 미충족"]])}
    </section>` : "";
  return {
    view: "detail",
    label: "P02 · 공고 상세",
    body: `${summary(tenderStatus(stage), `${tender.round} · ${tender.project} · ${tender.issuer}`, title, description)}
      ${exampleChooser}
      ${decision}${contract}
      <section class="tender-terms"><h3>공고의 고정 조건</h3>
      ${ledgerRows([["접수 시작", tenderTerms.opens], ["접수 마감", tenderTerms.closes],
        ["운임 · 게임 통화", tenderTerms.fare], ["정부 사업비 · 게임 통화", tenderTerms.government],
        ["공기", `${format(tenderTerms.duration)}게임분 · 착공 효력부터`]])}</section>
      ${demo ? `<section class="tender-record"><h3>응찰 기록</h3><p>${receipt}</p></section>` : ""}
      ${disclosure("tender-route", "공고 노선 · 6개 역", `<ol class="route-list">${tender.stations.map((station, index) =>
        `<li><span>${index + 1}</span><span>${stationById.get(station).name}</span></li>`).join("")}</ol>`)}
      ${disclosure("tender-rules", "공개 평가 기준", '<p class="sub">마감 시점의 이행능력 70%와 재무점수 30%를 합산합니다. 경쟁자 공개점수는 80점이며 동점이면 경쟁자가 우선합니다.</p>')}`,
    footer: `<p class="next-context" id="tender-bid-reason">${bidReason}</p>
      ${action("tender-list", "공고 목록")}
      ${action("request-bid-example", "응찰 요청", { primary: stage === "ready", disabled: stage !== "ready", description: "tender-bid-reason" })}
      ${stage === "won" ? action("open-construction", "공사·검증·개통", { primary: true }) : next}`,
  };
}

function tenderBidReason(stage) {
  return {
    ready: "응찰 예시 · 요청과 접수는 별도 단계입니다.",
    pending: "중복 요청할 수 없습니다. 접수 결과를 먼저 확인하세요.",
    accepted: "이미 접수된 회차입니다. 마감 판정을 확인할 수 있습니다.",
    won: "사업계약과 정부 지급 확인 · 공사 업체를 선택할 수 있습니다.",
    lost: "접수 종료 · 신규 응찰이 불가합니다. 목록에서 다른 공고를 확인할 수 있습니다.",
    archive: "접수 종료 · 보고에서 찾아온 공고는 읽기 전용입니다.",
    read: "공고 열람 예시 · B02의 응찰 조작은 이 목업에서 제공되지 않습니다.",
    closed: "접수 종료 · 이 회차의 신규 응찰이 불가합니다.",
  }[stage];
}

function constructionMilestones(phase) {
  const phases = [["select", "업체 선택"], ["build", "공사"], ["trial", "시범운행"], ["safety", "안전 검증"], ["open", "개통"]];
  const current = phases.findIndex(([id]) => id === phase);
  return `<ol class="construction-milestones" aria-label="공사 진행 단계">${phases.map(([, label], index) =>
    `<li${index === current ? ' aria-current="step"' : ""}${index < current ? ' data-complete="true"' : ""}>
      <span aria-hidden="true">${index < current ? "✓" : index + 1}</span> ${label}</li>`).join("")}</ol>`;
}

function constructionChoices(run) {
  return `<div class="construction-choices" role="group" aria-label="업체별 공사 조건">${Object.entries(constructionModes).map(([id, mode]) =>
    `<button type="button" data-action="construction-mode" data-mode="${id}" ${focusKey(`construction-mode-${id}`)}
      aria-pressed="${run.mode === id}"${run.step === "choose" && mode.cost <= run.payment ? "" : " disabled"}>
      <strong>${mode.name} 업체</strong>
      <span class="construction-terms"><span>공사비 <b>${format(mode.cost)}</b></span>
        <span>공기 <b>${format(mode.minutes)}</b>게임분</span></span>
      <small>${mode.cost > run.payment ? "이 사업의 지급액을 넘는 방식에는 추가 약정 조건이 필요합니다." : mode.note}</small>
    </button>`).join("")}</div>`;
}

function constructionProgress(run, mode) {
  const recovery = ["suspended", "resumeReady", "resumeRequested", "resumed"].includes(run.step);
  const percent = recovery ? 0.1 : { contracted: 0, startRequested: 0, building: 0, midpoint: 50 }[run.step] ?? 100;
  const elapsed = recovery ? 3 : mode.minutes * percent / 100;
  const accrued = recovery ? 625 : mode.cost * percent / 100;
  const paid = recovery && run.step !== "resumed" ? 416 : accrued;
  return `<section class="construction-data" aria-labelledby="construction-progress">
    <div class="construction-progress-label"><h3 id="construction-progress">${mode.name} · 공정</h3>
      <strong>${percent}%</strong></div>
    <progress value="${percent}" max="100" aria-labelledby="construction-progress">${percent}%</progress>
    <p class="sub">수행 ${format(elapsed)} / ${format(mode.minutes)}게임분</p>
    <dl class="construction-values">
      <div><dt>발생 기성</dt><dd>${format(accrued)}</dd></div>
      <div><dt>실제 지급</dt><dd>${format(paid)}</dd></div>
      <div><dt>공사 미지급</dt><dd>${format(accrued - paid)}</dd></div>
    </dl>
  </section>`;
}

function constructionChecks(run, phase) {
  const trial = { completed: "대기", trialRunning: "진행 중" }[run.step] ?? "통과";
  const safety = phase === "open" ? "통과" : { safetyRunning: "진행 중", defect: "실패 · 결함 1건",
    repairRunning: "수리 중", repaired: "재시험 대기", retestRunning: "재시험 중" }[run.step] ?? "대기";
  const opening = run.step === "opened" ? "효력 발생" : run.step === "openRequested" ? "요청 처리 대기"
    : phase === "open" ? "요청 가능" : "검증 통과 필요";
  return `<section class="construction-data" aria-label="개통 전 확인 조건">
    <dl class="construction-values">
      <div><dt>시범운행 · 60게임분</dt><dd>${trial}</dd></div>
      <div><dt>안전 검증 · 60게임분</dt><dd>${safety}</dd></div>
      <div><dt>개통</dt><dd>${opening}</dd></div>
    </dl>
    ${run.repairPaid ? `<p class="sub">수리비 별도 지급 ${format(run.repairPaid)} · 공사 기성과 별도</p>` : ""}
  </section>`;
}

function renderConstruction(run) {
  const step = constructionSteps[run.step];
  const mode = constructionModes[run.mode];
  const returnLabel = run.source === "tender" ? "공고 상세" : "사업계약 결과";
  const currentData = step.phase === "select" ? constructionChoices(run) : step.phase === "build"
    ? constructionProgress(run, mode) : constructionChecks(run, step.phase);
  const handoff = disclosure("construction-handoff", "사업 인계와 노선", `
    <p class="sub">P-A · ${run.source === "tender" ? "B01-R1 낙찰" : "회사 제안 최종 허가"} · 사업계약 유효</p>
    <p class="sub">정부 지급 ${format(run.payment)} · P-A 사업 제한자금</p>
    ${mode ? `<p class="sub">${mode.name} · 공사비 ${format(mode.cost)} · ${format(mode.minutes)}게임분</p>` : ""}
    ${proposalRoute(run.route)}`);
  return {
    view: "construction",
    label: "P05 · 공사·검증·개통",
    body: `<div data-construction-step="${run.step}">
      ${summary(step.status, run.paymentExample ? "P-A · 미지급 검증 사례" :
        `P-A · ${run.source === "tender" ? "공공입찰" : "회사 제안"} 진행 예시`, step.title, step.reason)}
      ${constructionMilestones(step.phase)}
      ${currentData}${handoff}</div>`,
    footer: `${action("construction-back", returnLabel)}
      ${step.button ? action("construction-advance", step.button, { primary: true, disabled: !mode })
        : action("operation-open", "영업 현황 보기", { primary: true })}
      ${run.step === "building" && run.mode === "standard" ? action("construction-payment-example", "미지급 사례 보기") : ""}
      ${run.step === "suspended" ? action("construction-blocked-resume", "공정 재개 요청", { disabled: true, description: "construction-resume-reason" }) : ""}
      ${run.step === "suspended" ? '<p id="construction-resume-reason" class="next-context">재개 불가 · 미지급 기성 전액을 지급할 수 있어야 합니다.</p>' : ""}
      ${run.step === "defect" ? action("construction-blocked-open", "개통 요청", { disabled: true, description: "construction-opening-reason" }) : ""}
      ${run.step === "defect" ? '<p id="construction-opening-reason" class="next-context">개통하려면 수리 후 안전 재시험을 통과해야 합니다.</p>' : ""}`,
  };
}

const reportRows = [
  ["운영비 발생", 20600], ["운영비 즉시 지급", 20600], ["미지급 운영비 후정산", 0],
  ["운영비 지급 합계", 20600], ["도착 운임", 91900], ["정부금", 0],
  ["공사비 발생", 155417], ["공사 기성 지급", 155625],
];
const currentRows = [
  ["운영비 발생", 0], ["운영비 즉시 지급", 0], ["미지급 운영비 후정산", 0],
  ["운영비 지급 합계", 0], ["도착 운임", 600], ["정부금", 0], ["공사비 발생", 0], ["공사 기성 지급", 0],
];
const closingFunds = [["제한현금", 200000], ["자유현금", 1071300], ["예약금", 0], ["신규약정 가용금", 1071300], ["미지급금", 0]];
const operations = [["서비스 게임분", 206], ["요청 통행", 925], ["탑승 통행", 925], ["완료 통행", 919],
  ["미탑승 통행", 0], ["늦은 완료 통행", 0], ["기초 이동 중", 0], ["마감 시 이동 중", 6], ["만족도", "50점 → 55점"]];

// Both observations are from r06-completion-game; the night sample has only verified finance values.
const operationSamples = {
  active: { minute: 6617, label: "14:17 · 영업 중", completed: 2242, fare: 224200, cost: 49700,
    activity: [["요청 통행", 2241], ["탑승 통행", 2241], ["미탑승", 0], ["늦은 완료", 0],
      ["기초 이동 중", 6], ["현재 이동 중", 5], ["서비스 게임분", 498], ["현재 만족도", "55점"]] },
  night: { minute: 5844, label: "01:24 · 영업시간 외", fare: 600, cost: 0,
    funds: [["총현금", 1271900], ["제한현금", 200000], ["자유현금", 1071900], ["예약금", 0]] },
};
const openingSample = { completed: 0, fare: 0, cost: 0 };
const operationTitleContext = "사업 P-A · 공공입찰 B01-R1";

function operationMetrics(sample) {
  const metrics = [
    ["완료 통행", sample.completed, "통행"],
    ["도착 운임 · 게임 통화", sample.fare, ""],
    ["운영비 발생 · 게임 통화", sample.cost, ""],
  ].filter(([, value]) => value !== undefined);
  return `<dl class="operation-metrics" aria-label="미마감 영업 지표">${metrics.map(([label, value, unit]) =>
    `<div><dt>${label}</dt><dd>${format(value)}${unit ? `<span>${unit}</span>` : ""}</dd></div>`).join("")}</dl>`;
}

function operationSamplesPicker(selected) {
  return `<div class="proposal-controls operation-samples" role="group" aria-label="기록 사례의 관측 시점">
    ${Object.entries(operationSamples).map(([id, sample]) =>
      `<button type="button" class="action" data-action="operation-sample" data-sample="${id}"
        aria-pressed="${id === selected}" ${focusKey(`operation-sample-${id}`)}>${sample.label}</button>`).join("")}
  </div>`;
}

function renderOperationForecast(route) {
  const matchingRoute = isReferenceRoute(route);
  const current = matchingRoute && isReferenceRoute(state.route) ? state.planForecast.current : null;
  const estimate = current ? planForecastValues(current) : "<p class='sub'>현재 노선과 일치하는 S01 예측이 없습니다. 노선 계획에서 예측을 계산할 수 있습니다.</p>";
  const reference = matchingRoute && !current ? disclosure("operation-reference", "6역 검증 예측 표본",
    `<p class="sub">검증 표본 · T360~T1800 (종료분 제외) · 게임 통화</p>
      ${ledgerRows([["예상 완료 통행", planForecastSample.completed], ["예상 운임", planForecastSample.fare]])}`) : "";
  return disclosure("operation-forecast", "예측과 영업 실적", `<section class="ledger">
    <h2>노선 예측</h2>${estimate}
    ${reference}
    <p class="sub">예측은 고정 기간의 값입니다. 위 영업 실적은 화면에 표시된 시점까지의 누계입니다.</p>
  </section>`);
}

function renderOperationStatus(flow) {
  const sample = operationSamples[flow.sample];
  const isNight = flow.sample === "night";
  const run = state.constructionRuns[openPanels.get("jobs").construction.source];
  const source = run.source === "tender" ? operationTitleContext : "사업 P-A · 회사 제안";
  const unavailable = state.scenario === "empty" || state.scenario === "error";
  const title = unavailable ? (state.scenario === "empty" ? "영업 자료가 아직 없습니다" : "영업 자료를 불러오지 못했습니다")
    : !sample ? "개통 직후 첫 집계를 기다립니다" : isNight ? "영업시간 외 · 신규 탑승 불가" : "영업 중 · 신규 탑승 가능";
  const status = unavailable ? (state.scenario === "empty" ? "자료 없음" : "자료 오류") : sample ? "기록 사례" : "개통 효력";
  const reason = unavailable ? "실적과 첫 보고의 상태를 확인할 수 없습니다."
    : !sample ? "개통 시점의 예시입니다. 운행 실적이 있는 날이 마감되면 첫 보고를 볼 수 있습니다."
      : isNight ? "다음 신규 탑승은 06:00부터 가능합니다. 도착 운임과 운영비는 게임일 5 미마감 값입니다."
        : "게임일 5 미마감 실적입니다. 확정된 첫 보고는 마감일 4에 있습니다.";
  const route = sample ? operatingRoute : run.route;
  return {
    view: "operations",
    label: "P06 · 영업 현황",
    body: `<div class="operation-view" data-operation-page="${flow.page}">
      ${summary(status, sample ? `${operationTitleContext} · 게임일 5 · T${sample.minute}` : source, title, reason)}
      ${sample ? operationSamplesPicker(flow.sample) : ""}
      ${unavailable ? "" : operationMetrics(sample ?? openingSample)}
      ${!unavailable && sample?.activity ? disclosure("operation-activity", "통행·서비스·만족도 상세",
        `<section class="ledger">${ledgerRows(sample.activity)}</section>`) : ""}
      ${unavailable ? "" : renderOperationForecast(route)}
      ${disclosure("operation-source", "운영 노선과 관측 근거", `${proposalRoute(route)}
        <p class="sub">${sample ? "기록 r06-completion-game · B01-R1 · 개통 T5554 · 영업시간 06:00~24:00"
          : "개통 효력 직후 · 이 사업의 운영 노선 · 첫 집계 전"}</p>`)}
    </div>`,
    footer: `<p id="operation-report-reason" class="next-context">${unavailable ? "정상 관측 자료에서 보고를 열 수 있습니다."
      : sample ? "첫 실적 보고 · 마감일 4" : "이 개통 예시의 확정 보고는 아직 없습니다."}</p>
      ${sample ? action("operation-own", "개통 직후로 돌아가기") : action("operation-back", "개통 결과")}
      ${!sample ? action("operation-example", "B01-R1 기록 사례 보기", { primary: true }) : ""}
      ${action("operation-report", "첫 실적 보고 보기", { primary: Boolean(sample), disabled: !sample || unavailable,
        description: "operation-report-reason" })}`,
  };
}

function renderOperationReport(flow) {
  const sample = operationSamples[flow.sample];
  const current = `<section class="ledger current"><h2>게임일 5 · 미마감 · T${sample.minute}</h2>
    ${ledgerRows([["도착 운임", sample.fare], ["운영비 발생", sample.cost], ...(sample.funds ?? [])])}
    <p class="sub">이 관측에서 확인된 당일 값입니다.</p></section>`;
  return {
    view: "operation-report",
    label: "P07 · 재무·보고",
    body: `<div class="operation-view" data-operation-page="report">
      ${summary("마감일 4 · 확정", operationTitleContext, "첫 영업 실적이 마감됐습니다",
        "개통 T5554부터 마감 T5760까지 서비스 206게임분, 완료 919통행입니다.")}
      ${firstReportMetrics()}
      <div class="report-periods has-closed-report">
        ${disclosure("fixed", "마감 보고 원값 · 자금·운영·식별자", firstReportDetails())}
        ${disclosure("current", `현재 미마감 · 게임일 5 · T${sample.minute}`, current)}
      </div>
    </div>`,
    footer: `${action("operation-status", "영업 현황으로 돌아가기")}
      ${action("operation-query", "공고 조회", { primary: true })}`,
  };
}

function renderOperationPath(flow) {
  if (flow.page === "report") return renderOperationReport(flow);
  if (flow.page === "market") {
    const content = renderTenderMarket(flow.tender, "finance", true);
    return { ...content, footer: action("operation-report-back", "같은 보고로 돌아가기", { primary: true }) };
  }
  if (flow.page === "detail") {
    const content = renderTender(flow.tender, true);
    return { ...content, footer: action("operation-list-back", "공고 목록", { primary: true }) };
  }
  return renderOperationStatus(flow);
}

function currentFunds() {
  const scene = scenes[state.scene];
  return [["제한현금", scene.cash - scene.available], ["자유현금", scene.available], ["예약금", 0],
    ["신규약정 가용금", scene.available], ["미지급금", 0]];
}

function ledgerRows(rows) {
  return `<dl>${rows.map(([label, value]) => `<div><dt>${label}</dt><dd>${typeof value === "number" ? format(value) : value}</dd></div>`).join("")}</dl>`;
}

function renderCompany(id) {
  const scene = scenes[state.scene];
  const fromAssets = id === "assets";
  return {
    body: `${fromAssets ? '<p class="asset-note">상단 총 자산은 시안용 예시입니다. 아래 자금은 비교 장면의 관측값입니다.</p>' : ""}
      <section class="ledger current"><h2>현재 자금 · 관측 게임일 ${scene.day}, T${scene.minute}</h2>
      <div class="metric">${format(scene.cash)}</div><div class="metric-caption">총현금 · 게임 통화</div>
      ${ledgerRows(currentFunds())}<p class="sub">${state.scene === "operations" ? "사업별 제한현금 · P-A 200,000 · 예약금 0"
        : "사업별 제한현금·예약금 없음"}</p></section>${longAmount()}`,
    footer: fromAssets ? action("close", "돌아가기", { primary: true }) : action("company-finance", "재무·보고 열기", { primary: true }),
  };
}

function longAmount() {
  if (state.scenario !== "long") return "";
  return '<section class="ledger breakdown"><h2>TEST_ONLY · 12자리 금액 표기</h2><div class="metric">123,456,789,012</div><div class="metric-caption">표기 예시 · 게임 통화</div></section>';
}

function firstReportDetails() {
  return `<section class="ledger fixed"><h2>게임일 4 · 확정 보고</h2>${ledgerRows([...reportRows, ...closingFunds, ...operations])}
    <p class="sub">P-A 제한현금 200,000 · 예약금 0</p><div class="report-key">P-A · r06-completion-game · run--9223371983654222431/day-4</div></section>`;
}

function firstReportMetrics() {
  return `<dl class="metrics" aria-label="마감일 4의 주요 금액, 게임 통화">
    <div><dt>도착 운임</dt><dd data-amount>91,900</dd></div>
    <div><dt>운영비</dt><dd class="cost-values"><span>발생 <strong data-amount>20,600</strong></span>
      <span>지급 <strong data-amount>20,600</strong></span></dd></div>
    <div><dt>마감 총현금</dt><dd data-amount>1,271,300</dd></div></dl>`;
}

function renderFinance() {
  const scene = scenes[state.scene];
  const error = state.scenario === "error";
  const empty = state.scenario === "empty" || state.scene !== "operations";
  const report = state.reportVisible && !error && !empty;
  const reason = error ? "보고 자료 오류 · 이번 장면에서 공고 조회를 할 수 없습니다."
    : empty ? "유효한 마감 보고 없음 · 첫 실적 보고 후 공고 조회가 가능합니다."
    : report ? "첫 실적 보고 근거로 후보를 조회할 수 있습니다."
    : "첫 실적 보고를 먼저 열어 주세요.";
  const title = report ? "첫 영업 실적이 마감됐습니다"
    : error ? "보고 자료를 확인할 수 없습니다" : empty ? "유효한 마감 보고가 없습니다" : "첫 영업 보고를 선택하세요";
  const todayFares = state.scene === "operations" ? currentRows.find(([label]) => label === "도착 운임")[1] : 0;
  const current = `<section class="ledger current"><h2>게임일 ${scene.day} · 현재 미마감</h2>
    <div class="metric">${format(scene.cash)}</div><div class="metric-caption">현재 총현금 · 게임 통화</div>
    ${ledgerRows(state.scene === "operations" ? currentRows : currentRows.map(([label]) => [label, 0]))}
    ${ledgerRows(currentFunds())}${state.scene === "operations" ? "<p class='sub'>P-A 제한현금 200,000 · 예약금 0</p>" : ""}</section>`;
  const proof = report ? "서비스 206게임분, 완료 919통행의 첫 실적 보고입니다. 도착 운임과 마감 자금을 구분해 읽습니다." : reason;
  return {
    body: `${summary(report ? "마감일 4 · 확정" : error ? "자료 오류" : "보고 대기",
        state.scene === "operations" ? "사업 P-A · 공공입찰 B01-R1" : "도시 C01 · 영업 전", title,
        report ? "마감일 4의 실적과 게임일 5 현재 누계를 따로 확인합니다. 단위는 게임 통화입니다." : reason)}
      ${report ? firstReportMetrics() : ""}
      <div class="report-heading">
      <label class="sr-only" for="report-day">마감 보고일</label><select id="report-day" ${focusKey("report-day")} ${error || empty ? "disabled" : ""}>
      <option value="" ${report ? "" : "selected"}>보고일 선택</option><option value="4" ${report ? "selected" : ""}>마감일 4</option></select>
      ${action("first-report", "첫 실적 보고 보기", {
      disabled: error || empty, description: "query-reason",
      })}</div><section class="brief-proof"><h2>판단 근거</h2><p class="sub">${proof}</p>
      <div class="report-periods${report ? " has-closed-report" : ""}">
        ${report ? disclosure("fixed", "마감 보고 원값 · 자금·운영·식별자", firstReportDetails()) : ""}
        ${disclosure("current", `현재 미마감 · 게임일 ${scene.day} 운임 ${format(todayFares)} · 총현금 ${format(scene.cash)}`, current)}
      </div></section>
      ${longAmount()}
      ${state.financeNotice ? `<p class="sub">${state.financeNotice}</p>` : ""}`,
    footer: `<p class="next-context" id="query-reason"><b>다음 업무</b> ${report
      ? "첫 실적 보고로 공고를 조회할 수 있습니다. 조회는 응찰·계약을 생성하지 않습니다." : reason}</p>
      ${action("query", "공고 조회", { primary: true, disabled: !report, description: "query-reason" })}
      ${action("refresh", "자료 다시 확인")}`,
  };
}

function detailsState(parent) {
  return Object.fromEntries([...parent.querySelectorAll("details[data-detail]")].map(box => [box.dataset.detail, box.open]));
}

function restoreDetails(parent, saved) {
  parent.querySelectorAll("details[data-detail]").forEach(box => {
    if (Object.hasOwn(saved, box.dataset.detail)) box.open = saved[box.dataset.detail];
  });
}

const popupContent = { plan: renderPlan, jobs: renderJobs, company: renderCompany, assets: renderCompany, finance: renderFinance };

function renderPopup(id) {
  const [label, title] = popupTitles[id];
  const content = popupContent[id](id);
  const transparency = popupTransparency.get(id) ?? 0;
  return `<section class="popup" id="popup-${id}" data-popup="${id}"${content.view ? ` data-jobs-view="${content.view}"` : ""} aria-labelledby="popup-title-${id}"
    data-translucent="${transparency > 0}" style="--popup-surface-opacity: ${100 - transparency}%">
    <div class="popup-title" data-popup-gesture="move" title="제목 표시줄을 끌어 창 이동">
      <div><label class="popup-transparency" for="popup-transparency-${id}">
        <span>투명도</span><input id="popup-transparency-${id}" type="range" min="0" max="${maxTransparency}" step="5"
          value="${transparency}" title="창 배경 투명도 조절" aria-valuetext="${transparency}% 투명" ${focusKey("popup-transparency")}>
        <span aria-hidden="true" data-transparency-value>${transparency}%</span></label>
        <small>${content.label ?? label}</small><h1 id="popup-title-${id}" tabindex="-1" ${focusKey("popup-title")}>${title}</h1></div>
      <div class="popup-title-actions">
        <select class="popup-layout-control" aria-label="창 배치와 크기" ${focusKey("popup-layout")}>
          <option value="" selected>창 배치</option><option value="left">왼쪽 배치</option><option value="right">오른쪽 배치</option>
          <option value="compact">좁게 보기</option><option value="wide">넓게 보기</option><option value="reset">기본 배치</option>
        </select>
        <button type="button" data-action="close" ${focusKey("popup-close")} aria-label="팝업 닫기">×</button>
      </div></div>
    <div class="popup-body">${content.body}</div>
    <div class="popup-footer">${content.footer}</div>
    <span class="popup-grip" data-popup-gesture="resize-left" title="왼쪽 모서리를 끌어 창 크기 조절" aria-hidden="true"></span>
    <span class="popup-grip" data-popup-gesture="resize-right" title="오른쪽 모서리를 끌어 창 크기 조절" aria-hidden="true"></span>
    </section>`;
}

function popupBounds(panel) {
  const scene = panel.closest(".scene");
  const origin = scene.getBoundingClientRect();
  return {
    x: popupInset, y: popupInset,
    right: origin.width - popupInset,
    bottom: origin.height - popupInset,
    origin,
  };
}

function fitPopup(panel, placement = popupPlacements.get(panel.dataset.popup) ?? {}) {
  const { x, y, right, bottom, origin } = popupBounds(panel);
  const slot = openPanels.get(panel.dataset.popup).slot;
  const defaults = popupSlots[slot];
  panel.style.maxWidth = `${right - x}px`;
  panel.style.maxHeight = `${bottom - y}px`;
  panel.style.width = placement.width == null ? "" : `${placement.width}px`;
  panel.style.height = placement.height == null ? "" : `${placement.height}px`;
  const { width, height } = panel.getBoundingClientRect();
  const anchor = slot === 0 && panel.dataset.popup === "assets" ? preview.querySelector(".asset-help").getBoundingClientRect() : null;
  let left = placement.left ?? (anchor ? anchor.right - origin.left - width : right - width);
  const side = placement.side ?? (placement.left == null && !anchor ? defaults.side : "");
  if (side === "left") left = x;
  if (side === "right") left = right - width;
  if (side === "center") left = (x + right - width) / 2;
  left = Math.max(x, Math.min(left, right - width));
  const top = Math.max(y, Math.min(placement.top ?? defaults.top, bottom - height));
  panel.style.left = `${left}px`;
  panel.style.top = `${top}px`;
}

function updateMapTabStops() {
  const panels = [...preview.querySelectorAll(".popup")];
  preview.querySelectorAll("[data-map-node]").forEach(node => {
    const stationX = parseFloat(node.style.left);
    const stationY = parseFloat(node.style.top);
    const covered = panels.some(panel => stationX >= panel.offsetLeft && stationX <= panel.offsetLeft + panel.offsetWidth
      && stationY >= panel.offsetTop && stationY <= panel.offsetTop + panel.offsetHeight);
    node.tabIndex = covered ? -1 : 0;
  });
}

function updatePopupLayers() {
  [...openPanels.keys()].forEach((id, index) => {
    const panel = document.getElementById(`popup-${id}`);
    if (panel) panel.style.zIndex = index + 2;
  });
}

function raisePopup(id) {
  if ([...openPanels.keys()].at(-1) === id) return;
  const panel = openPanels.get(id);
  openPanels.delete(id);
  openPanels.set(id, panel);
  updatePopupLayers();
}

function updatePopupPreset(panel, preset) {
  const id = panel.dataset.popup;
  const placement = { ...popupPlacements.get(id) };
  if (preset === "reset") {
    popupPlacements.delete(id);
  } else {
    if (preset === "left" || preset === "right") {
      delete placement.left;
      placement.side = preset;
    } else {
      placement.width = preset === "compact" ? 354 : 720;
    }
    popupPlacements.set(id, placement);
  }
  fitPopup(panel);
  updateMapTabStops();
}

preview.addEventListener("pointerdown", event => {
  const panel = event.target.closest(".popup");
  if (!panel || !event.isPrimary || event.button !== 0) return;
  raisePopup(panel.dataset.popup);
  const handle = event.target.closest("[data-popup-gesture]");
  if (!handle || popupGesture || event.target.closest("button, select, label")) return;
  const { origin } = popupBounds(panel);
  const { left, top, width, height } = panel.getBoundingClientRect();
  popupGesture = {
    handle, panel, pointerId: event.pointerId, mode: handle.dataset.popupGesture,
    startX: event.clientX, startY: event.clientY, left: left - origin.left, top: top - origin.top,
    width, height, placement: { ...popupPlacements.get(panel.dataset.popup) }, next: null,
  };
  handle.setPointerCapture(event.pointerId);
  panel.dataset.interacting = handle.dataset.popupGesture;
  event.preventDefault();
});

preview.addEventListener("pointermove", event => {
  if (event.pointerId !== popupGesture?.pointerId) return;
  const { panel, startX, startY, left, top, width, height, mode, placement } = popupGesture;
  const dx = event.clientX - startX;
  const dy = event.clientY - startY;
  const { right, bottom } = popupBounds(panel);
  const next = { ...placement, left, top };
  delete next.side;
  if (mode === "move") {
    next.left = Math.max(popupInset, Math.min(left + dx, right - width));
    next.top = Math.max(popupInset, Math.min(top + dy, bottom - height));
  } else {
    const leftHandle = mode === "resize-left";
    const maxWidth = leftHandle ? left + width - popupInset : right - left;
    const maxHeight = bottom - top;
    next.width = Math.max(Math.min(minPopupWidth, maxWidth), Math.min(width + (leftHandle ? -dx : dx), maxWidth));
    if (leftHandle) next.left = left + width - next.width;
    next.height = Math.max(Math.min(minPopupHeight, maxHeight), Math.min(height + dy, maxHeight));
  }
  popupGesture.next = next;
  fitPopup(panel, next);
  updateMapTabStops();
});

function finishPopupGesture(event) {
  if (event.pointerId !== popupGesture?.pointerId) return;
  const { handle, panel, next } = popupGesture;
  popupGesture = null;
  if (handle.hasPointerCapture(event.pointerId)) handle.releasePointerCapture(event.pointerId);
  if (event.type === "pointerup" && next) popupPlacements.set(panel.dataset.popup, next);
  delete panel.dataset.interacting;
  fitPopup(panel);
  updateMapTabStops();
}

["pointerup", "pointercancel", "lostpointercapture"].forEach(type => preview.addEventListener(type, finishPopupGesture));

function placeFocus(focus) {
  if (!focus) return;
  const [scope, key] = typeof focus === "string"
    ? [focus.startsWith("task-") ? workTools : preview, focus]
    : [document.getElementById(`popup-${focus.popup}`), focus.key];
  const target = scope?.querySelector(`[data-focus="${key}"]`);
  const fallback = scope?.querySelector('[data-focus="popup-title"]') ?? preview.querySelector('[data-focus="map"]');
  (target && !target.disabled && !target.matches('[data-map-node][tabindex="-1"]') ? target : fallback)?.focus({ preventScroll: true });
}

function render({ keep = true, focus } = {}) {
  popupGesture = null;
  const active = document.activeElement;
  const activePanel = active?.closest(".popup");
  const key = keep && preview.contains(active) ? active.dataset.focus : null;
  const previousFocus = focus ?? (key && activePanel ? panelFocus(activePanel.dataset.popup, key) : key);
  const previous = new Map();
  if (keep) preview.querySelectorAll(".popup").forEach(panel => {
    const body = panel.querySelector(".popup-body");
    previous.set(panel.dataset.popup, { scroll: body.scrollTop, details: detailsState(body) });
  });
  const popups = [...openPanels.keys()].map(renderPopup).join("");
  preview.innerHTML = `${hud()}<div class="scene">${mapMarkup()}${popups}</div>`;
  syncWorkTools();
  scenarioControl.value = state.scene === "operations" && state.scenario === "normal" ? "operations" : state.scenario;
  paintMap();
  preview.querySelectorAll(".popup").forEach(panel => {
    const saved = previous.get(panel.dataset.popup);
    const body = panel.querySelector(".popup-body");
    if (saved) restoreDetails(body, saved.details);
    fitPopup(panel);
    if (saved) body.scrollTop = saved.scroll;
  });
  updatePopupLayers();
  updateMapTabStops();
  placeFocus(previousFocus);
}

function registerPopup(id, opener) {
  const used = new Set([...openPanels.values()].map(panel => panel.slot));
  const slot = popupSlots.findIndex((_, index) => !used.has(index));
  openPanels.set(id, { slot, opener });
}

function openPopup(id, opener = popupLauncher(id)) {
  if (openPanels.has(id)) {
    raisePopup(id);
    placeFocus(panelFocus(id));
    return;
  }
  registerPopup(id, opener);
  render({ focus: panelFocus(id) });
}

function closePopup(id, focus = openPanels.get(id).opener) {
  openPanels.delete(id);
  openPanels.forEach(panel => {
    if (panel.returnTo?.popup === id) delete panel.returnTo;
  });
  render({ focus });
}

function followToJobs(from) {
  const alreadyOpen = openPanels.has("jobs");
  if (!alreadyOpen) registerPopup("jobs", from);
  const jobs = openPanels.get("jobs");
  jobs.returnTo = { ...from, closeOnBack: jobs.returnTo?.closeOnBack ?? !alreadyOpen };
  const previousView = jobs.view;
  const returningToList = Boolean(jobs.tender);
  delete jobs.tender;
  delete jobs.operation;
  delete jobs.construction;
  jobs.view = from.popup === "finance" ? "market" : "chooser";
  raisePopup("jobs");
  render({ focus: panelFocus("jobs") });
  if (returningToList || previousView !== jobs.view) {
    preview.querySelector("#popup-jobs .popup-body").scrollTop = jobs.view === "market" ? jobs.listScroll ?? 0 : 0;
  }
}

function returnFromJobs() {
  const jobs = openPanels.get("jobs");
  const source = jobs.returnTo;
  if (!source || source.closeOnBack) {
    closePopup("jobs", source ?? jobs.opener);
    return;
  }
  delete jobs.returnTo;
  render({ focus: source });
}

function showJobsPath(view) {
  const jobs = openPanels.get("jobs");
  const previousView = jobs.view;
  jobs.view = view;
  if (view === "proposal") jobs.proposalPage = "analysis";
  const focus = view === "chooser" ? `job-route-${previousView}` : "popup-title";
  render({ focus: panelFocus("jobs", focus) });
  preview.querySelector("#popup-jobs .popup-body").scrollTop = view === "market" ? jobs.listScroll ?? 0 : 0;
}

function showProposalPage(page, focus = "popup-title") {
  openPanels.get("jobs").proposalPage = page;
  render({ focus: panelFocus("jobs", focus) });
  preview.querySelector("#popup-jobs .popup-body").scrollTop = 0;
}

function chooseProposalSlot(slot) {
  if (!Object.hasOwn(state.proposalDrafts, slot)) return;
  state.proposalSlot = slot;
  render({ focus: panelFocus("jobs", `proposal-slot-${slot}`) });
}

function changeProposalRoute(draft, operation) {
  const index = draft.route.indexOf(draft.station);
  switch (operation) {
    case "add":
      if (!draft.station || index !== -1 || draft.route.length >= 8) return false;
      draft.route.push(draft.station);
      break;
    case "remove":
      if (index < 0) return false;
      draft.route.splice(index, 1);
      break;
    case "up": case "down": {
      const next = index + (operation === "up" ? -1 : 1);
      if (index < 0 || next < 0 || next >= draft.route.length) return false;
      [draft.route[index], draft.route[next]] = [draft.route[next], draft.route[index]];
      break;
    }
    case "load":
      if (state.proposalSlot !== "P-A") return false;
      draft.route = [...proposalSample.route];
      break;
    default: return false;
  }
  draft.prediction = draft.prediction === "ready" || draft.prediction === "stale" ? "stale" : "uncalculated";
  return true;
}

function handleProposalAction(action, slot) {
  const jobs = openPanels.get("jobs");
  if (jobs?.view !== "proposal") return;
  if (action === "slot") {
    chooseProposalSlot(slot);
    return;
  }
  const draft = state.proposalDrafts[state.proposalSlot];
  if (!draft || (showingOperations() && state.proposalSlot === "P-A")) return;
  if (action === "analysis") {
    showProposalPage("analysis", draft.review ? "proposal-review" : "proposal-submission");
    return;
  }
  if (draft.review) {
    if (action === "review") showProposalPage("review");
    if (action === "advance" && jobs.proposalPage === "review") {
      const next = draft.review === "governmentReview"
        ? { normal: "permitted", persuasion: "governmentHeld", retry: "governmentRejected" }[draft.example]
        : proposalReviewSteps[draft.review].next;
      if (!next) return;
      draft.review = next;
      showProposalPage("review");
      live.textContent = proposalReviewSteps[next].title;
    }
    return;
  }
  if (action === "submit" && jobs.proposalPage === "submission" && draft.prediction === "ready") {
    draft.submitted = [...draft.route];
    draft.review = "cityRequested";
    showProposalPage("review");
    live.textContent = proposalReviewSteps[draft.review].title;
    return;
  }
  if (jobs.proposalPage !== "analysis") return;
  if (action === "submission" && draft.prediction === "ready") {
    showProposalPage("submission");
  } else if (action === "predict" && !routeIssue(draft.route)) {
    const matchesSample = state.proposalSlot === "P-A" && isReferenceRoute(draft.route);
    draft.prediction = matchesSample ? "ready" : "missing";
    render({ focus: panelFocus("jobs", matchesSample ? "proposal-submission" : "proposal-predict") });
    live.textContent = matchesSample ? "현재 노선의 예측을 확인했습니다." : "이 노선의 예측 자료가 공급되지 않았습니다.";
  } else if (changeProposalRoute(draft, action)) {
    render({ focus: panelFocus("jobs", action === "load" ? "proposal-predict" : "proposal-station") });
  }
}

function openTender(id) {
  if (!Object.hasOwn(tenders, id)) return;
  const jobs = openPanels.get("jobs");
  if (jobs.operation?.page === "market") {
    jobs.operation.tender = id;
    showOperationPage("detail");
    return;
  }
  jobs.listScroll = preview.querySelector("#popup-jobs .popup-body").scrollTop;
  jobs.tender = jobs.selectedTender = id;
  render({ focus: panelFocus("jobs") });
  preview.querySelector("#popup-jobs .popup-body").scrollTop = 0;
}

function showTenderList() {
  const jobs = openPanels.get("jobs");
  delete jobs.tender;
  render({ focus: panelFocus("jobs", `tender-${jobs.selectedTender}`) });
  preview.querySelector("#popup-jobs .popup-body").scrollTop = jobs.listScroll ?? 0;
}

const bidExampleActions = {
  "request-bid-example": { from: "ready", to: "pending", focus: "confirm-bid-example" },
  "confirm-bid-example": { from: "pending", to: "accepted", focus: "close-bid-example" },
  "close-bid-example": { from: "accepted", to: "decided", focus: "popup-title" },
};

function advanceBidExample(action) {
  const { from, to, focus } = bidExampleActions[action];
  if (openPanels.get("jobs")?.tender !== "B01" || state.scene !== "planning" || state.bidStep !== from) return;
  state.bidStep = to;
  render({ focus: panelFocus("jobs", focus) });
  preview.querySelector("#popup-jobs .popup-body").scrollTop = 0;
  live.textContent = tenderGuidance[tenderStage("B01")][0];
}

function openConstruction() {
  const jobs = openPanels.get("jobs");
  if (!jobs || jobs.construction || showingOperations()) return;
  const fromTender = jobs.tender === "B01" && tenderStage("B01") === "won";
  const draft = state.proposalDrafts[state.proposalSlot];
  const fromProposal = jobs.view === "proposal" && jobs.proposalPage === "review" && draft?.review === "contracted";
  if (!fromTender && !fromProposal) return;
  const source = fromTender ? "tender" : "proposal";
  state.constructionRuns[source] ??= {
    source, step: "choose", mode: null, repairPaid: 0,
    payment: fromTender ? tenderTerms.government : proposalPermission(draft),
    route: [...(fromTender ? tenders.B01.stations : draft.submitted)],
  };
  const body = preview.querySelector("#popup-jobs .popup-body");
  jobs.construction = { source, scroll: body.scrollTop, details: detailsState(body) };
  showConstructionStep();
}

function showConstructionStep() {
  render({ focus: panelFocus("jobs") });
  preview.querySelector("#popup-jobs .popup-body").scrollTop = 0;
}

function handleConstructionAction(action, mode) {
  const jobs = openPanels.get("jobs");
  const saved = jobs?.construction;
  if (!saved) return;
  if (action === "construction-back") {
    delete jobs.construction;
    render({ focus: panelFocus("jobs", "open-construction") });
    const body = preview.querySelector("#popup-jobs .popup-body");
    restoreDetails(body, saved.details);
    body.scrollTop = saved.scroll;
    return;
  }
  const run = state.constructionRuns[saved.source];
  if (action === "construction-mode" && run.step === "choose" && Object.hasOwn(constructionModes, mode)) {
    if (constructionModes[mode].cost > run.payment) return;
    run.mode = mode;
    render({ focus: panelFocus("jobs", `construction-mode-${mode}`) });
    return;
  }
  if (action === "construction-payment-example" && run.step === "building" && run.mode === "standard") {
    run.paymentExample = true;
    run.step = "suspended";
    showConstructionStep();
    return;
  }
  if (action !== "construction-advance" || !run.mode) return;
  const next = run.step === "safetyRunning" ? (run.mode === "fast" ? "defect" : "safetyPassed")
    : constructionSteps[run.step].next;
  if (!next) return;
  if (next === "repairRunning") run.repairPaid = 20000;
  run.step = next;
  showConstructionStep();
  live.textContent = constructionSteps[next].title;
}

function operationBody() {
  return preview.querySelector("#popup-jobs .popup-body");
}

function readOperationContext() {
  const body = operationBody();
  return { scroll: body.scrollTop, details: detailsState(body) };
}

function restoreOperationContext(saved) {
  const body = operationBody();
  if (saved) restoreDetails(body, saved.details);
  body.scrollTop = saved?.scroll ?? 0;
}

function openOperation() {
  const jobs = openPanels.get("jobs");
  if (!jobs?.construction || jobs.operation || state.constructionRuns[jobs.construction.source]?.step !== "opened") return;
  jobs.operation = { page: "opening", sample: null, contexts: {}, origin: readOperationContext() };
  render({ focus: panelFocus("jobs") });
  restoreOperationContext();
}

function showOperationPage(page, focus = "popup-title") {
  const flow = openPanels.get("jobs").operation;
  flow.contexts[flow.page] = readOperationContext();
  flow.page = page;
  render({ focus: panelFocus("jobs", focus) });
  restoreOperationContext(flow.contexts[page]);
}

function handleOperationAction(action, sample) {
  const jobs = openPanels.get("jobs");
  if (action === "operation-open") {
    openOperation();
    return;
  }
  const flow = jobs?.operation;
  if (!flow) return;
  switch (action) {
    case "operation-back":
      delete jobs.operation;
      render({ focus: panelFocus("jobs", "operation-open") });
      restoreOperationContext(flow.origin);
      break;
    case "operation-example":
      flow.sample = "active";
      showOperationPage("operations");
      break;
    case "operation-own":
      flow.sample = null;
      showOperationPage("opening", "operation-example");
      break;
    case "operation-sample":
      if (flow.page !== "operations" || !Object.hasOwn(operationSamples, sample)) break;
      flow.sample = sample;
      render({ focus: panelFocus("jobs", `operation-sample-${sample}`) });
      break;
    case "operation-report":
      if (flow.page === "operations" && !["empty", "error"].includes(state.scenario)) showOperationPage("report");
      break;
    case "operation-query":
      if (flow.page === "report") showOperationPage("market");
      break;
    case "operation-list-back": showOperationPage("market", `tender-${flow.tender}`); break;
    case "operation-report-back": showOperationPage("report", "operation-query"); break;
    case "operation-status": showOperationPage("operations", "operation-report"); break;
  }
}

function stationSelect(id, key) {
  if (!stationById.has(id)) return;
  state.station = id;
  state.planNotice = "";
  if (!openPanels.has("plan")) registerPopup("plan", key);
  raisePopup("plan");
  render({ focus: panelFocus("plan", key.startsWith("list-") ? key : "popup-title") });
  const station = stationById.get(id);
  live.textContent = `${station.name}, ${station.id}, ${station.ward} 동. 계획 변경 없음.`;
}

preview.addEventListener("click", event => {
  const button = event.target.closest("button");
  if (!button || button.disabled) return;
  if (button.hasAttribute("data-time-toggle") || button.dataset.rate) {
    advanceClock();
    if (button.dataset.rate) playback.rate = Number(button.dataset.rate);
    else playback.running = !playback.running;
    render({ focus: button.dataset.focus });
    return;
  }
  if (button.dataset.station) {
    stationSelect(button.dataset.station, button.dataset.focus);
    return;
  }
  const selected = button.dataset.action;
  const popup = button.closest(".popup")?.dataset.popup;
  if (popup === "jobs" && selected?.startsWith("proposal-")) {
    handleProposalAction(selected.slice("proposal-".length), button.dataset.slot);
    return;
  }
  if (popup === "jobs" && selected?.startsWith("construction-")) {
    handleConstructionAction(selected, button.dataset.mode);
    return;
  }
  if (popup === "jobs" && selected?.startsWith("operation-")) {
    handleOperationAction(selected, button.dataset.sample);
    return;
  }
  switch (selected) {
    case "asset-details":
      if (openPanels.has("assets")) closePopup("assets");
      else openPopup("assets");
      break;
    case "close": closePopup(popup); break;
    case "back": returnFromJobs(); break;
    case "job-route-market": showJobsPath("market"); break;
    case "job-route-proposal": showJobsPath("proposal"); break;
    case "jobs-home": showJobsPath("chooser"); break;
    case "open-tender": openTender(button.dataset.tender); break;
    case "tender-list": showTenderList(); break;
    case "open-construction": openConstruction(); break;
    case "request-bid-example": case "confirm-bid-example": case "close-bid-example":
      advanceBidExample(selected);
      break;
    case "edit":
      state.editing = !state.editing;
      render();
      if (state.editing) preview.querySelector('[data-detail="stations"]').open = true;
      break;
    case "add": case "remove": case "up": case "down":
      if (state.editing && state.scenario !== "locked" && routeOperation(selected)) render();
      break;
    case "plan-undo":
      if (state.editing && state.scenario !== "locked" && state.planHistory.length) {
        updatePlanRoute(state.planHistory.pop(), true);
        render({ focus: panelFocus("plan", state.planHistory.length ? "plan-undo" : "edit") });
      }
      break;
    case "plan-predict": calculatePlanForecast(); break;
    case "next-plan": if (!routeIssue(state.route)) followToJobs(panelFocus("plan", selected)); break;
    case "query": if (state.reportVisible && !["empty", "error"].includes(state.scenario)) followToJobs(panelFocus("finance", selected)); break;
    case "first-report":
      state.reportVisible = true;
      state.financeNotice = "마감일 4 첫 실적 보고를 표시했습니다.";
      render();
      break;
    case "refresh":
      state.financeNotice = state.scenario === "error" ? "예시 상태에서는 보고 자료 오류가 유지됩니다."
        : "표시 자료를 다시 확인했습니다.";
      render();
      break;
    case "company-finance": openPopup("finance", panelFocus("company", selected)); break;
  }
});

preview.addEventListener("focusin", event => {
  const panel = event.target.closest(".popup");
  if (panel) raisePopup(panel.dataset.popup);
});

preview.addEventListener("input", event => {
  const slider = event.target;
  if (slider.type !== "range") return;
  const panel = slider.closest(".popup");
  const value = Number(slider.value);
  popupTransparency.set(panel.dataset.popup, value);
  panel.style.setProperty("--popup-surface-opacity", `${100 - value}%`);
  panel.dataset.translucent = String(value > 0);
  slider.setAttribute("aria-valuetext", `${value}% 투명`);
  panel.querySelector("[data-transparency-value]").textContent = `${value}%`;
});

document.addEventListener("keydown", event => {
  if (event.key === "Escape" && openPanels.size && !event.defaultPrevented && event.target.tagName !== "SELECT") {
    event.preventDefault();
    closePopup([...openPanels.keys()].at(-1));
  }
});
workTools.innerHTML = taskItems.map(([id, symbol, label]) => `<button type="button" data-task="${id}"
  ${focusKey(`task-${id}`)} aria-label="${label}">${icon(symbol)}<span class="work-tooltip" aria-hidden="true">${label}</span></button>`).join("");
workTools.addEventListener("click", event => {
  const button = event.target.closest("button[data-task]");
  if (!button) return;
  const id = button.dataset.task;
  if (openPanels.has(id)) closePopup(id, button.dataset.focus);
  else openPopup(id);
});
preview.addEventListener("change", event => {
  if (event.target.matches(".popup-layout-control")) {
    const { value } = event.target;
    updatePopupPreset(event.target.closest(".popup"), value);
    live.textContent = `${event.target.selectedOptions[0].textContent} 적용`;
    event.target.value = "";
  }
  if (event.target.id === "report-day") {
    state.reportVisible = event.target.value === "4";
    render();
  }
  if (event.target.id === "bid-example" && Object.hasOwn(bidCases, event.target.value)) {
    state.bidCase = event.target.value;
    state.bidStep = "ready";
    delete state.constructionRuns.tender;
    render({ focus: panelFocus("jobs", "bid-example") });
  }
  if (event.target.id === "proposal-station") {
    const draft = state.proposalDrafts[state.proposalSlot];
    draft.station = stationById.has(event.target.value) ? event.target.value : null;
    render({ focus: panelFocus("jobs", "proposal-station") });
  }
  if (event.target.id === "proposal-example" && Object.hasOwn(proposalExamples, event.target.value)) {
    const draft = state.proposalDrafts[state.proposalSlot];
    if (draft && !draft.review && openPanels.get("jobs").proposalPage === "submission") draft.example = event.target.value;
  }
});
scenarioControl.addEventListener("change", () => {
  const selected = scenarioControl.value;
  const jobs = openPanels.get("jobs");
  const keepOperation = jobs?.operation && selected === "normal" && state.scene === "planning";
  if ((selected === "normal" || selected === "operations") && !keepOperation) {
    state.scene = selected === "operations" ? "operations" : "planning";
    state.reportVisible = state.scene === "operations";
    state.bidCase = "normal";
    state.bidStep = "ready";
    delete state.constructionRuns.tender;
    if (jobs) {
      delete jobs.operation;
      delete jobs.construction;
    }
    resetClock();
  }
  state.scenario = selected === "operations" ? "normal" : selected;
  state.planNotice = "";
  state.financeNotice = "";
  if (state.scenario === "locked") state.editing = false;
  if (jobs?.operation && ["empty", "error"].includes(state.scenario) && jobs.operation.sample) {
    jobs.operation.page = "operations";
  }
  render();
});
document.querySelector("#reset").addEventListener("click", () => {
  Object.assign(state, { scenario: "normal", station: "S12", route: [...initialRoute], revision: 6,
    editing: false, planNotice: "", financeNotice: "", reportVisible: false, bidCase: "normal", bidStep: "ready",
    planHistory: [], planForecast: { status: "idle" },
    proposalSlot: null, proposalDrafts: newProposalDrafts(), constructionRuns: {} });
  if (openPanels.has("jobs")) {
    const jobs = openPanels.get("jobs");
    jobs.proposalPage = "analysis";
    delete jobs.operation;
    delete jobs.construction;
  }
  openPanels.forEach(panel => delete panel.returnTo);
  popupPlacements.clear();
  popupTransparency.clear();
  resetClock();
  render({ keep: false });
});

function pointMap(width, height) {
  const narrow = width <= 690;
  const left = narrow ? 43 : 73;
  const right = width - (narrow ? 47 : 76);
  const top = narrow ? 62 : 105;
  const bottom = narrow ? 255 : Math.max(top + 160, height - 108);
  const shift = [11, -8, 9, -8, -12, 8, -6, 10, 4, -14, 9, 0];
  return new Map(stations.map((station, i) => [
    station.id,
    { x: left + (right - left) * station.x / 3, y: top + (bottom - top) * station.y / 2 + shift[i] },
  ]));
}

function stroke(ctx, points) {
  ctx.beginPath();
  points.forEach(({ x, y }, i) => i ? ctx.lineTo(x, y) : ctx.moveTo(x, y));
  ctx.stroke();
}

function cartography(ctx, width, height, palette) {
  ctx.strokeStyle = "#aebbab48";
  ctx.lineWidth = 1;
  for (let j = 0; j < 3; j += 1) {
    const dir = j % 2 ? 1 : -1;
    for (let i = -5; i < 36; i += 1) {
      const x = i * (j % 2 ? 74 : 52);
      const shift = (i % 4) * 9 + j * 5;
      stroke(ctx, [{ x, y: -30 }, { x: x + dir * (110 + shift), y: height * .45 },
        { x: x + dir * (200 + shift), y: height + 30 }]);
    }
  }
  const districts = [
    ["#e0e8dec5", [.03,.18,.22,.11,.31,.23,.25,.42,.11,.42]],
    ["#ebe7dacb", [.4,.04,.74,.06,.9,.2,.7,.31,.39,.25]],
    ["#e6e9dfca", [.01,.51,.28,.47,.44,.67,.33,.92,.09,.97]],
    ["#dae4e1cc", [.55,.43,.8,.3,1,.48,1,.92,.71,.88,.61,.73]],
  ];
  districts.forEach(([color, coordinates]) => {
    ctx.fillStyle = color;
    ctx.beginPath();
    for (let i = 0; i < coordinates.length; i += 2) {
      const x = coordinates[i] * width;
      const y = coordinates[i + 1] * height;
      if (i === 0) ctx.moveTo(x, y);
      else ctx.lineTo(x, y);
    }
    ctx.closePath();
    ctx.fill();
    ctx.strokeStyle = palette.grid;
    ctx.stroke();
  });
}

function paintMap() {
  const canvas = preview.querySelector("#map-art");
  if (!canvas) return;
  const { width, height } = canvas.getBoundingClientRect();
  if (!width || !height) return;
  const scale = window.devicePixelRatio || 1;
  canvas.width = Math.round(width * scale);
  canvas.height = Math.round(height * scale);
  const ctx = canvas.getContext("2d");
  ctx.scale(scale, scale);
  const palette = mapPalette;
  ctx.fillStyle = palette.background;
  ctx.fillRect(0, 0, width, height);
  cartography(ctx, width, height, palette);
  const points = pointMap(width, height);
  ctx.lineJoin = "round";
  ctx.lineCap = "round";
  ctx.strokeStyle = palette.connection;
  ctx.lineWidth = 1.5;
  ctx.setLineDash([4, 6]);
  links.forEach(([a, b]) => stroke(ctx, [points.get(a), points.get(b)]));
  ctx.setLineDash([]);
  ctx.strokeStyle = palette.route;
  ctx.lineWidth = 7;
  const { route } = mapRoute();
  route.slice(1).forEach((id, i) => {
    const prior = route[i];
    if (!connected(prior, id)) ctx.setLineDash([8, 6]);
    else ctx.setLineDash([]);
    stroke(ctx, [points.get(prior), points.get(id)]);
  });
  ctx.setLineDash([]);
  ctx.fillStyle = palette.labels;
  ctx.font = "700 11px Consolas, monospace";
  [["G01", "S01"], ["G02", "S03"], ["G03", "S05"], ["G04", "S07"]].forEach(([district, id]) => {
    const { x, y } = points.get(id);
    ctx.fillText(district, x - 15, y - 32);
  });
  preview.querySelectorAll("[data-map-node]").forEach(button => {
    const point = points.get(button.dataset.mapNode);
    button.style.left = `${point.x}px`;
    button.style.top = `${point.y}px`;
  });
}

new ResizeObserver(() => {
  paintMap();
  preview.querySelectorAll(".popup").forEach(panel => {
    fitPopup(panel, popupGesture?.panel === panel ? popupGesture.next ?? undefined : undefined);
  });
  updateMapTabStops();
}).observe(preview);
render({ keep: false });
window.setInterval(() => {
  if (!playback.running) return;
  advanceClock();
  refreshClockReadout();
}, 80);
